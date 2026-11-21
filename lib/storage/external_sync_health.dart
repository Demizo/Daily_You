// Copyright (C) 2026 Demizo and contributors
// SPDX-License-Identifier: GPL-3.0-only
// Additional terms under GPLv3 section 7 apply; see ADDITIONAL_TERMS.md.

import 'package:daily_you/utils/wall_clock.dart';
import 'package:logging/logging.dart';

class ExternalSyncAttempt {
  const ExternalSyncAttempt({
    required this.time,
    required this.succeeded,
    this.failureReason,
  });

  final DateTime time;
  final bool succeeded;
  final String? failureReason;
}

/// Record and log external sync outcomes
class ExternalSyncHealth {
  ExternalSyncHealth(String loggerName) : _logger = Logger(loggerName);

  final Logger _logger;

  ExternalSyncAttempt? _lastAttempt;
  ExternalSyncAttempt? get lastAttempt => _lastAttempt;

  bool get isStale => _lastAttempt?.succeeded == false;

  Future<bool> record(String operation, Future<bool> Function() write) async {
    try {
      final succeeded = await write();
      if (succeeded) {
        _lastAttempt =
            ExternalSyncAttempt(time: WallClock.now(), succeeded: true);
      } else {
        _fail("$operation was rejected");
      }
      return succeeded;
    } catch (error) {
      _fail("$operation failed: $error");
      return false;
    }
  }

  void _fail(String reason) {
    _lastAttempt = ExternalSyncAttempt(
        time: WallClock.now(), succeeded: false, failureReason: reason);
    _logger.severe(reason);
  }
}
