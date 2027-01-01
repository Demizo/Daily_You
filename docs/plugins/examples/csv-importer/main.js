/// <reference path="../../daily-you-plugin.d.ts" />

/**
 * Imports files such as:
 *
 *   date,mood,tags,text
 *   2026-03-04,4,walk;friends,"Sunny, at last"
 *
 * Only the date column is required.
 *
 * @param {ImportInput} input
 * @returns {ImportResult}
 */
export function importEntries(input) {
  const [header, ...rows] = parseCsv(host.readText(input.files[0].path));
  const columns = (header ?? []).map((name) => name.trim().toLowerCase());
  if (!columns.includes("date")) {
    throw new Error("The file has no date column");
  }

  const entries = rows.map((row) => {
    const cell = (name) => (row[columns.indexOf(name)] ?? "").trim();
    const mood = cell("mood");
    return {
      timeCreate: cell("date"),
      mood: mood === "" ? null : Number(mood),
      text: cell("text"),
      tags: cell("tags")
        .split(";")
        .filter((name) => name.trim() !== "")
        .map((name) => ({ name })),
    };
  });
  host.log(`Read ${entries.length} entries from ${input.fileName}`);
  return { entries };
}

function parseCsv(text) {
  const rows = [];
  let row = [];
  let cell = "";
  let quoted = false;

  const endCell = () => {
    row.push(cell);
    cell = "";
  };
  const endRow = () => {
    endCell();
    if (row.some((value) => value !== "")) rows.push(row);
    row = [];
  };

  for (let i = 0; i < text.length; i++) {
    const character = text[i];
    if (quoted) {
      if (character !== '"') cell += character;
      else if (text[i + 1] === '"') cell += text[++i];
      else quoted = false;
    } else if (character === '"') quoted = true;
    else if (character === ",") endCell();
    else if (character === "\n") endRow();
    else if (character !== "\r") cell += character;
  }
  endRow();
  return rows;
}
