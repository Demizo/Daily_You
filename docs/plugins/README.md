# Daily You plugins

Plugins add formats that Daily You can import from and export to. A plugin is a
zip file with two files at its top level:

| File | Content |
|---|---|
| `manifest.json` | What the plugin is and what it can do |
| `main.js` | The code: one JavaScript module |

This page describes **plugin API version 1**. The exact shape of all data is in
[`daily-you-plugin.d.ts`](daily-you-plugin.d.ts).

## Quick start

1. Copy one of the examples: [`csv-importer`](examples/csv-importer),
   [`html-exporter`](examples/html-exporter) or, for something bigger,
   [`year-in-review`](examples/year-in-review), which exports a page that turns
   photos, moods and tags into a highlight video.
2. Change `id` and `name` in `manifest.json`, then edit `main.js`.
3. Zip the two files, not the folder around them:

   ```bash
   zip -j my-plugin.zip manifest.json main.js
   ```

4. In the app, open **Settings > Plugins > Install Plugin** and choose the zip.
5. Your format is now listed under **Settings > Backup & Restore**, in the
   import or the export dialog.

Install a new zip with the same `id` to replace the plugin.

## Manifest

```json
{
  "apiVersion": 1,
  "id": "com.example.my-plugin",
  "name": "My plugin",
  "version": "1.0.0",
  "author": "Me",
  "description": "What it does.",
  "importer": { "source": "file", "extensions": ["csv"], "mimeTypes": ["text/csv"] },
  "exporter": { "document": { "name": "journal.html", "mimeType": "text/html" } }
}
```

| Field | Required | Meaning |
|---|---|---|
| `apiVersion` | yes | The API version the plugin is written for. Apps that only support older versions refuse to install it. |
| `id` | yes | Identifies the plugin for good. Lowercase letters and digits in at least two parts, separated by `.`, `-` or `_`. |
| `name` | yes | Shown to the user. At most 60 characters. |
| `version` | yes | Shown to the user. Any text of at most 30 characters. |
| `author`, `description` | no | Shown before installing. At most 100 and 500 characters. |
| `importer`, `exporter` | one of them | What the plugin adds. It can have both. |

**`importer`**

| Field | Meaning |
|---|---|
| `name` | Name in the import dialog, if it isn't the plugin's name. |
| `source` | `"file"` (default) hands over the chosen file as it is. `"archive"` is for zip files: the app extracts the file and hands over its content. |
| `extensions` | File extensions offered on desktop, in lowercase and without a dot. |
| `mimeTypes` | MIME types offered on Android. |

Leave out `extensions` and `mimeTypes` to allow any file.

**`exporter`**

| Field | Meaning |
|---|---|
| `name` | Name in the export dialog, if it isn't the plugin's name. |
| `document` | Set this if the plugin always writes exactly one file. An export without attachments is then saved as that file. Otherwise the user gets a zip file. |

## Importers

`main.js` exports a function named `importEntries`. It gets an `ImportInput`
and returns an `ImportResult`:

```js
export function importEntries(input) {
  const journal = JSON.parse(host.readText(input.files[0].path));
  return {
    entries: journal.days.map((day) => ({
      timeCreate: day.date,
      mood: day.rating,
      text: day.note,
      tags: [{ name: "walk" }, { name: "sleep", type: "tracker", value: 7.5 }],
    })),
  };
}
```

- The app checks the whole result before it saves anything. A mistake stops the
  import with a message such as `result.entries[3].mood must be a whole number
  from 1 to 5`.
- An entry is skipped if the journal already has one with exactly the same
  `timeCreate`. That makes it safe to import a file twice, but it also means
  that entries of one file need different times.
- Tags and categories are matched by name, ignoring case, and created if they
  are missing. Existing ones keep their color and icon.
- Tag names can't contain ``\ / " ` # [ ] { } , :``. These characters are
  removed, and a tag with nothing left is skipped.
- For attachments, return the `path` of an input file. The app copies the file,
  so there is no need to read it.

## Exporters

`main.js` exports a function named `exportEntries`. It gets an `ExportInput`
and returns an `ExportResult`:

```js
export function exportEntries(input) {
  return {
    files: input.entries.map((entry, index) => ({
      path: `entries/${index + 1}.txt`,
      text: entry.text,
    })),
    attachments: input.entries
      .flatMap((entry) => entry.attachments)
      .map(({ id, suggestedPath }) => ({ id, path: suggestedPath })),
  };
}
```

- The input only has the logs and the types of attachments that the user chose
  to export.
- On Android, and when opened from inside a zip on Windows, a web page can't
  load the files next to it. `year-in-review` lets the user choose the exported
  zip and reads the files from that.
- Files are text, saved as UTF-8. Attachments are copied by the app; leave one
  out of the result to leave it out of the export.
- Paths are relative, use `/`, and must be valid on every platform: no `..`, no
  ``\ : * ? " < > |``, no names that end with a dot or a space, and no two paths
  that only differ in case.

## The environment

Plugins run in [QuickJS](https://github.com/quickjs-ng/quickjs), which supports
modern JavaScript. Every import or export starts from scratch, so nothing is
remembered between runs. Functions can be `async`.

Besides the standard JavaScript objects there is one global, `host`:

| Function | |
|---|---|
| `host.readText(path)` | Returns an input file as a string, read as UTF-8 |
| `host.readBytes(path)` | Returns an input file as an `ArrayBuffer` |
| `host.log(message)` | Adds a line to the log that is shown if the plugin fails |

This is not a browser or Node.js: there is no `fetch`, `require`, `setTimeout`,
`console`, `TextDecoder` or DOM. `import` doesn't work either, so bundle
libraries into `main.js`, for example with
`esbuild src.js --bundle --format=esm --outfile=main.js`.

| Limit | |
|---|---|
| Run time | 2 minutes |
| Memory | 256 MB |
| Size of a file read by `host` | 64 MB |
| Plugin size | 10 MB |
| Log | 200 lines of 1000 characters |

## What plugins can access

- **Network:** none.
- **Files:** an importer can read the file the user chose. An exporter can't
  read any, not even the attachments it exports.
- **Journal:** an exporter sees the logs being exported. An importer can't see
  the journal.

What an exporter writes goes only to where the user saves or shares it. Still,
tell users to install only plugins they trust: an exported file can contain
anything, including a web page that loads something from the internet once it is
opened.

Plugins aren't part of the app's backups.

## Errors

Throw an `Error` to stop with a message for the user:

```js
throw new Error("This file is from an unsupported version");
```

The error dialog shows the message, the line in `main.js` and everything that
was logged with `host.log`.

## Compatibility

Within an API version, the app may add fields to the input and optional fields
to the result, but never removes or changes any. Ignore fields you don't know.
A change that could break plugins gets a new API version.
