/**
 * Daily You plugin API, version 1.
 *
 * Put `/// <reference path="./daily-you-plugin.d.ts" />` at the top of main.js
 * to get completion and type checks in editors that understand TypeScript.
 */

/**
 * An ISO 8601 date. What the app hands out is local time without an offset
 * ("2026-03-04T21:30:00.000"). The app accepts the same, as well as dates with
 * an offset or "Z", which it converts to the device's time zone.
 */
type DateString = string;

/** 1 is the worst mood and 5 the best. */
type MoodValue = 1 | 2 | 3 | 4 | 5;

/** Labels are plain tags. Trackers have a number on every entry. */
type TagType = "label" | "tracker";

/** What an icon string is: text such as an emoji, or a Material icon name. */
type IconType = "character" | "materialIcon";

type AttachmentType = "image" | "audio" | "video";

interface Host {
  /** Adds a line to the log that is shown if the plugin fails. */
  log(message: unknown): void;
  /** Reads a file listed in the import input as UTF-8. Importers only. */
  readText(path: string): string;
  /** Reads a file listed in the import input. Importers only. */
  readBytes(path: string): ArrayBuffer;
}

declare const host: Host;

interface ImportInput {
  apiVersion: number;
  /** The app's language, such as "en". */
  locale: string;
  /** The name of the file that the user chose. */
  fileName: string;
  /** The chosen file, or the content of the chosen zip file, by path. */
  files: { path: string; size: number }[];
}

interface ImportResult {
  entries: ImportedEntry[];
  /** Only needed to give tags a category, color or icon. */
  tags?: ImportedTag[];
  /** Only needed to give categories a color or icon. */
  categories?: ImportedCategory[];
}

interface ImportedEntry {
  timeCreate: DateString;
  /** Defaults to timeCreate. */
  timeModified?: DateString | null;
  /** Markdown. Defaults to no text. */
  text?: string | null;
  mood?: MoodValue | null;
  tags?: ImportedEntryTag[];
  /** In the order in which the app should show them. */
  attachments?: ImportedAttachment[];
}

interface ImportedEntryTag {
  name: string;
  /** Defaults to "label". */
  type?: TagType;
  /** Required for trackers. Ignored for labels. */
  value?: number | null;
}

interface ImportedAttachment {
  type: AttachmentType;
  /** The path of one of the input's files. */
  path: string;
  /** Defaults to the entry's timeCreate. */
  timeCreate?: DateString | null;
}

interface ImportedTag {
  name: string;
  /** Defaults to "label". */
  type?: TagType;
  /** Created if there is no category with this name. */
  category?: string | null;
  /** 0xAARRGGBB */
  color?: number | null;
  icon?: string | null;
  /** Defaults to "character". */
  iconType?: IconType | null;
}

interface ImportedCategory {
  name: string;
  /** 0xAARRGGBB */
  color?: number | null;
  icon?: string | null;
  /** Defaults to "character". */
  iconType?: IconType | null;
}

interface ExportInput {
  apiVersion: number;
  /** The app's language, such as "en". */
  locale: string;
  exportedAt: DateString;
  /** The five moods with the user's own names and icons. */
  moods: {
    mood: MoodValue;
    label: string;
    icon: string | null;
    iconType: IconType | null;
    color: number | null;
  }[];
  categories: {
    name: string;
    icon: string | null;
    iconType: IconType;
    color: number | null;
  }[];
  tags: {
    name: string;
    type: TagType;
    category: string | null;
    icon: string | null;
    iconType: IconType;
    color: number | null;
  }[];
  /** Oldest first. */
  entries: ExportedEntry[];
}

interface ExportedEntry {
  /** Markdown. */
  text: string;
  mood: MoodValue | null;
  timeCreate: DateString;
  timeModified: DateString;
  tags: {
    name: string;
    type: TagType;
    category: string | null;
    value: number | null;
  }[];
  /** In the order in which the app shows them. */
  attachments: {
    /** Stands for the file in the result. Plugins can't read the file. */
    id: string;
    type: AttachmentType;
    /** A unique path, such as "Images/image_2026-03-04_0.jpg". */
    suggestedPath: string;
    timeCreate: DateString;
  }[];
}

interface ExportResult {
  files: { path: string; text: string }[];
  /** The attachments to copy into the export, and where to put them. */
  attachments?: { id: string; path: string }[];
}
