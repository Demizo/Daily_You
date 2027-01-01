/// <reference path="../../daily-you-plugin.d.ts" />

/**
 * @param {ExportInput} input
 * @returns {ExportResult}
 */
export function exportEntries(input) {
  const moodLabels = new Map(input.moods.map((mood) => [mood.mood, mood.label]));
  const attachments = input.entries.flatMap((entry) => entry.attachments);

  return {
    files: [
      {
        path: "journal.html",
        text: `<!DOCTYPE html>
<html lang="${escapeHtml(input.locale)}">
<meta charset="utf-8">
<title>Journal</title>
<style>
  body { max-width: 40rem; margin: auto; padding: 1rem; font-family: sans-serif }
  p { white-space: pre-wrap }
  img, video { max-width: 100% }
</style>
${input.entries.map((entry) => renderEntry(entry, moodLabels)).join("\n")}
</html>
`,
      },
    ],
    attachments: attachments.map(({ id, suggestedPath }) => ({
      id,
      path: suggestedPath,
    })),
  };
}

function renderEntry(entry, moodLabels) {
  const details = [
    moodLabels.get(entry.mood),
    ...entry.tags.map((tag) =>
      tag.type === "tracker" ? `${tag.name}: ${tag.value}` : tag.name),
  ].filter(Boolean);

  return `<article>
<h2>${entry.timeCreate.slice(0, 10)}</h2>
<small>${escapeHtml(details.join(" · "))}</small>
<p>${escapeHtml(entry.text)}</p>
${entry.attachments.map(renderAttachment).join("\n")}
</article>`;
}

function renderAttachment({ type, suggestedPath }) {
  const source = escapeHtml(encodeURI(suggestedPath));
  return type === "image"
    ? `<img src="${source}" alt="">`
    : `<${type} controls src="${source}"></${type}>`;
}

function escapeHtml(text) {
  const entities = { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" };
  return text.replace(/[&<>"]/g, (character) => entities[character]);
}
