// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

// Runs one exported function of one script in a fresh QuickJS runtime. A
// script can only reach the outside world through the `host` object, which
// forwards to the callback the caller provides.

#include <stdbool.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

#ifdef _WIN32
#include <windows.h>
#define PLUGIN_EXPORT __declspec(dllexport)
#else
#include <time.h>
#define PLUGIN_EXPORT __attribute__((visibility("default")))
#endif

#include "quickjs.h"

enum { HOST_LOG = 0, HOST_READ_TEXT = 1, HOST_READ_BYTES = 2 };

enum {
  RUN_OK = 0,
  RUN_SCRIPT_ERROR = 1,
  RUN_TIMED_OUT = 2,
  RUN_OUT_OF_MEMORY = 3,
};

// Buffers handed over in here are always allocated with plugin_engine_alloc.
typedef struct {
  int32_t failed;
  uint8_t *data;
  size_t length;
} HostResponse;

typedef void (*HostCallback)(int32_t operation, const char *argument,
                             size_t argument_length, HostResponse *response);

typedef struct {
  int32_t status;
  char *data;
  size_t length;
} RunResult;

typedef struct {
  int64_t deadline_ms;
  bool timed_out;
  HostCallback host;
} RunState;

static int64_t now_ms(void) {
#ifdef _WIN32
  return (int64_t)GetTickCount64();
#else
  struct timespec now;
  clock_gettime(CLOCK_MONOTONIC, &now);
  return (int64_t)now.tv_sec * 1000 + now.tv_nsec / 1000000;
#endif
}

PLUGIN_EXPORT void *plugin_engine_alloc(size_t size) {
  return malloc(size == 0 ? 1 : size);
}

PLUGIN_EXPORT void plugin_engine_free(void *pointer) { free(pointer); }

static int on_interrupt(JSContext *ctx, void *opaque) {
  RunState *state = opaque;
  if (now_ms() >= state->deadline_ms) state->timed_out = true;
  return state->timed_out;
}

static JSValue call_host(JSContext *ctx, JSValueConst this_value, int argc,
                         JSValueConst *argv, int operation) {
  RunState *state = JS_GetContextOpaque(ctx);
  size_t length;
  const char *argument = JS_ToCStringLen(ctx, &length, argv[0]);
  if (argument == NULL) return JS_EXCEPTION;

  HostResponse response = {0};
  state->host(operation, argument, length, &response);
  JS_FreeCString(ctx, argument);

  const char *data = response.data == NULL ? "" : (const char *)response.data;
  JSValue result;
  if (response.failed) {
    result = JS_ThrowTypeError(ctx, "%.*s", (int)response.length, data);
  } else if (operation == HOST_READ_TEXT) {
    result = JS_NewStringLen(ctx, data, response.length);
  } else if (operation == HOST_READ_BYTES) {
    result =
        JS_NewArrayBufferCopy(ctx, (const uint8_t *)data, response.length);
  } else {
    result = JS_UNDEFINED;
  }
  free(response.data);
  return result;
}

static void add_host_function(JSContext *ctx, JSValueConst target,
                              const char *name, int operation) {
  JS_SetPropertyStr(ctx, target, name,
                    JS_NewCFunctionMagic(ctx, call_host, name, 1,
                                         JS_CFUNC_generic_magic, operation));
}

static void add_globals(JSContext *ctx) {
  JSValue global = JS_GetGlobalObject(ctx);
  JSValue host = JS_NewObject(ctx);
  add_host_function(ctx, host, "log", HOST_LOG);
  add_host_function(ctx, host, "readText", HOST_READ_TEXT);
  add_host_function(ctx, host, "readBytes", HOST_READ_BYTES);
  JS_SetPropertyStr(ctx, global, "host", host);
  JS_FreeValue(ctx, global);
}

static void set_result(RunResult *result, int32_t status, const char *data,
                       size_t length) {
  result->status = status;
  result->data = plugin_engine_alloc(length);
  result->length = result->data == NULL ? 0 : length;
  if (result->data != NULL) memcpy(result->data, data, length);
}

static void set_message(RunResult *result, int32_t status,
                        const char *message) {
  set_result(result, status, message, strlen(message));
}

static void set_error(JSContext *ctx, const RunState *state, JSValue error,
                      RunResult *result) {
  if (state->timed_out) {
    set_message(result, RUN_TIMED_OUT, "");
    JS_FreeValue(ctx, error);
    return;
  }

  size_t length = 0;
  const char *message = JS_ToCStringLen(ctx, &length, error);
  if (message == NULL) {
    JS_FreeValue(ctx, JS_GetException(ctx));
    // Turning the error into text runs script code, which can time out as well
    set_message(result, state->timed_out ? RUN_TIMED_OUT : RUN_SCRIPT_ERROR,
                "Unknown error");
    JS_FreeValue(ctx, error);
    return;
  }
  // QuickJS throws null when it has no memory left for an Error object
  const bool out_of_memory =
      JS_IsNull(error) || strstr(message, "InternalError: out of memory") != NULL;

  JSValue stack = JS_IsError(error) ? JS_GetPropertyStr(ctx, error, "stack")
                                    : JS_UNDEFINED;
  size_t stack_length = 0;
  const char *stack_text =
      JS_IsString(stack) ? JS_ToCStringLen(ctx, &stack_length, stack) : NULL;
  if (stack_text == NULL) stack_length = 0;

  char *combined = malloc(length + 1 + stack_length);
  if (combined == NULL) {
    set_message(result, RUN_OUT_OF_MEMORY, "");
  } else {
    memcpy(combined, message, length);
    combined[length] = '\n';
    if (stack_length > 0) memcpy(combined + length + 1, stack_text, stack_length);
    set_result(result, out_of_memory ? RUN_OUT_OF_MEMORY : RUN_SCRIPT_ERROR,
               combined, length + 1 + stack_length);
    free(combined);
  }

  if (stack_text != NULL) JS_FreeCString(ctx, stack_text);
  JS_FreeCString(ctx, message);
  if (JS_IsException(stack)) JS_FreeValue(ctx, JS_GetException(ctx));
  JS_FreeValue(ctx, stack);
  JS_FreeValue(ctx, error);
}

// Takes ownership of value. Resolves it if it is a promise; there are no
// timers or I/O, so a promise that is pending with no job left never settles.
static JSValue settle(JSContext *ctx, const RunState *state, JSValue value) {
  if (!JS_IsPromise(value)) return value;

  while (JS_PromiseState(ctx, value) == JS_PROMISE_PENDING) {
    JSContext *job_ctx;
    const int ran = JS_ExecutePendingJob(JS_GetRuntime(ctx), &job_ctx);
    if (ran < 0 || state->timed_out) {
      JS_FreeValue(ctx, value);
      return JS_EXCEPTION;
    }
    if (ran == 0) {
      JS_FreeValue(ctx, value);
      return JS_ThrowTypeError(ctx, "The plugin returned a promise that never "
                                    "settles");
    }
  }

  JSValue settled = JS_PromiseResult(ctx, value);
  const bool rejected = JS_PromiseState(ctx, value) == JS_PROMISE_REJECTED;
  JS_FreeValue(ctx, value);
  return rejected ? JS_Throw(ctx, settled) : settled;
}

static JSValue run_script(JSContext *ctx, const RunState *state,
                          const char *script, size_t script_length,
                          const char *function_name, const char *argument,
                          size_t argument_length) {
  JSValue module = JS_Eval(ctx, script, script_length, "main.js",
                           JS_EVAL_TYPE_MODULE | JS_EVAL_FLAG_COMPILE_ONLY);
  if (JS_IsException(module)) return module;
  JSModuleDef *definition = JS_VALUE_GET_PTR(module);

  JSValue evaluated = settle(ctx, state, JS_EvalFunction(ctx, module));
  if (JS_IsException(evaluated)) return evaluated;
  JS_FreeValue(ctx, evaluated);

  JSValue exports = JS_GetModuleNamespace(ctx, definition);
  if (JS_IsException(exports)) return exports;
  JSValue function = JS_GetPropertyStr(ctx, exports, function_name);
  JS_FreeValue(ctx, exports);
  if (JS_IsException(function)) return function;
  if (!JS_IsFunction(ctx, function)) {
    JS_FreeValue(ctx, function);
    return JS_ThrowTypeError(ctx, "main.js does not export a function named %s",
                             function_name);
  }

  JSValue input = JS_ParseJSON(ctx, argument, argument_length, "input");
  if (JS_IsException(input)) {
    JS_FreeValue(ctx, function);
    return input;
  }
  JSValue returned = JS_Call(ctx, function, JS_UNDEFINED, 1, &input);
  JS_FreeValue(ctx, input);
  JS_FreeValue(ctx, function);

  returned = settle(ctx, state, returned);
  if (JS_IsException(returned)) return returned;
  JSValue json = JS_JSONStringify(ctx, returned, JS_UNDEFINED, JS_UNDEFINED);
  JS_FreeValue(ctx, returned);
  return json;
}

// script and argument must be zero terminated. result->data must be released
// with plugin_engine_free.
PLUGIN_EXPORT void plugin_engine_run(
    const char *script, size_t script_length, const char *function_name,
    const char *argument, size_t argument_length, size_t memory_limit,
    size_t stack_limit, int64_t timeout_ms, HostCallback host,
    RunResult *result) {
  RunState state = {
      .deadline_ms = now_ms() + timeout_ms, .timed_out = false, .host = host};

  JSRuntime *runtime = JS_NewRuntime();
  if (runtime == NULL) {
    set_message(result, RUN_OUT_OF_MEMORY, "");
    return;
  }
  JS_SetMemoryLimit(runtime, memory_limit);
  JS_SetMaxStackSize(runtime, stack_limit);
  JS_SetInterruptHandler(runtime, on_interrupt, &state);
  JS_SetCanBlock(runtime, false);

  JSContext *ctx = JS_NewContext(runtime);
  if (ctx == NULL) {
    JS_FreeRuntime(runtime);
    set_message(result, RUN_OUT_OF_MEMORY, "");
    return;
  }
  JS_SetContextOpaque(ctx, &state);
  add_globals(ctx);

  JSValue json = run_script(ctx, &state, script, script_length, function_name,
                            argument, argument_length);
  size_t length;
  const char *text = NULL;
  if (JS_IsUndefined(json)) {
    set_message(result, RUN_OK, "null");
  } else if (!JS_IsException(json) &&
             (text = JS_ToCStringLen(ctx, &length, json)) != NULL) {
    set_result(result, RUN_OK, text, length);
    if (result->data == NULL) result->status = RUN_OUT_OF_MEMORY;
    JS_FreeCString(ctx, text);
  } else {
    set_error(ctx, &state, JS_GetException(ctx), result);
  }

  JS_FreeValue(ctx, json);
  JS_FreeContext(ctx);
  JS_FreeRuntime(runtime);
}
