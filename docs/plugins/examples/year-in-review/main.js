/// <reference path="../../daily-you-plugin.d.ts" />

// Plugins can't read or encode media, so this one exports a web page that
// plays the reel and lets the browser record it. `player` below is that page's
// script: it runs in the browser, not in the app.

const MAXIMUM_MEDIA = 36;
// Phones can only have a few videos open at once
const MAXIMUM_VIDEOS = 8;
const MOOD_COLORS = ["#f44336", "#039be5", "#607d8b", "#43a047", "#ffa000"];

/**
 * @param {ExportInput} input
 * @returns {ExportResult}
 */
export function exportEntries(input) {
  const year = pickYear(input);
  const entries = input.entries.filter((entry) => yearOf(entry) === year);
  const media = pickMedia(entries);
  host.log(`${year}: ${entries.length} entries, ${media.length} highlights`);

  const reel = {
    year,
    locale: input.locale,
    moods: input.moods.map(({ mood, label, icon, iconType, color }) => ({
      mood,
      label,
      // Material icons need a font that the page doesn't have
      icon: iconType === "character" ? icon : null,
      color: cssColor(color) ?? MOOD_COLORS[mood - 1],
    })),
    stats: countStats(entries),
    days: averageMoodByDay(entries),
    moodCounts: [1, 2, 3, 4, 5].map(
      (mood) => entries.filter((entry) => entry.mood === mood).length),
    tags: countTags(entries, input.tags),
    media: media.map(({ entry, attachment }) => ({
      path: attachment.suggestedPath,
      type: attachment.type,
      date: entry.timeCreate.slice(0, 10),
      mood: entry.mood,
      tags: entry.tags
        .filter((tag) => tag.type === "label")
        .slice(0, 4)
        .map((tag) => tag.name),
    })),
  };

  return {
    files: [{ path: "year-in-review.html", text: renderPage(reel) }],
    attachments: media.map(({ attachment }) => ({
      id: attachment.id,
      path: attachment.suggestedPath,
    })),
  };
}

function yearOf(entry) {
  return Number(entry.timeCreate.slice(0, 4));
}

/** The latest year, but in January the one that just ended. */
function pickYear(input) {
  const years = new Set(input.entries.map(yearOf));
  if (years.size === 0) throw new Error("There are no logs to export");
  const lastYear = Number(input.exportedAt.slice(0, 4)) - 1;
  const isJanuary = input.exportedAt.slice(5, 7) === "01";
  return isJanuary && years.has(lastYear) ? lastYear : Math.max(...years);
}

/** Takes turns between the months, so that a busy one can't crowd out others. */
function pickMedia(entries) {
  const months = Array.from({ length: 12 }, () => []);
  for (const entry of entries) {
    entry.attachments
      .filter((attachment) => attachment.type !== "audio")
      .forEach((attachment, index) => {
        // Good moods first, and another day before a second photo of one
        const score = (entry.mood ?? 3) - index * 2;
        const month = Number(entry.timeCreate.slice(5, 7)) - 1;
        months[month].push({ entry, attachment, score });
      });
  }
  for (const month of months) month.sort((a, b) => b.score - a.score);

  const picked = new Set();
  let videos = 0;
  for (let round = 0; months.some((month) => month.length > round); round++) {
    for (const month of months) {
      if (month.length <= round || picked.size === MAXIMUM_MEDIA) continue;
      const { attachment } = month[round];
      if (attachment.type === "video" && ++videos > MAXIMUM_VIDEOS) continue;
      picked.add(attachment.id);
    }
  }
  return entries.flatMap((entry) =>
    entry.attachments
      .filter((attachment) => picked.has(attachment.id))
      .map((attachment) => ({ entry, attachment })));
}

function countStats(entries) {
  const days = [...new Set(entries.map((entry) => entry.timeCreate.slice(0, 10)))];
  let streak = 0;
  let longestStreak = 0;
  let previous = NaN;
  for (const day of days.sort()) {
    const number = Date.parse(day) / 86400000;
    streak = number === previous + 1 ? streak + 1 : 1;
    longestStreak = Math.max(longestStreak, streak);
    previous = number;
  }
  const count = (type) => entries
    .flatMap((entry) => entry.attachments)
    .filter((attachment) => attachment.type === type).length;
  return {
    entries: entries.length,
    longestStreak,
    photos: count("image"),
    videos: count("video"),
  };
}

function averageMoodByDay(entries) {
  const moods = {};
  for (const { mood, timeCreate } of entries) {
    if (mood !== null) (moods[timeCreate.slice(0, 10)] ??= []).push(mood);
  }
  return Object.fromEntries(Object.entries(moods).map(([day, values]) => [
    day,
    Math.round(values.reduce((sum, value) => sum + value, 0) / values.length),
  ]));
}

function countTags(entries, definitions) {
  const colors = new Map(definitions.map((tag) => [tag.name, cssColor(tag.color)]));
  const counts = new Map();
  for (const tag of entries.flatMap((entry) => entry.tags)) {
    if (tag.type === "label") counts.set(tag.name, (counts.get(tag.name) ?? 0) + 1);
  }
  return [...counts]
    .sort(([, a], [, b]) => b - a)
    .slice(0, 8)
    .map(([name, count]) => ({ name, count, color: colors.get(name) ?? null }));
}

function cssColor(color) {
  return color === null
    ? null
    : `#${(color & 0xffffff).toString(16).padStart(6, "0")}`;
}

function renderPage(reel) {
  // Keeps a "</script>" in a tag name from ending the script
  const data = JSON.stringify(reel).replace(/</g, "\\u003c");
  return `<!DOCTYPE html>
<html>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width">
<title>${reel.year} in review</title>
<style>
  body { margin: 0; padding: 1rem; box-sizing: border-box; min-height: 100vh; display: grid; place-content: center;
    gap: 1rem; background: #0b0d10; color: #dde3ea; font: 16px system-ui, sans-serif }
  canvas { display: block; width: min(100vw - 2rem, 130vh); border-radius: 12px; background: #000 }
  .row { display: flex; flex-wrap: wrap; gap: .75rem; align-items: center }
  #seek { flex: 1; min-width: 0 }
  button, .button { padding: .6rem 1.1rem; border: 0; border-radius: 99px;
    background: #94cdf7; color: #06283d; font: inherit; cursor: pointer }
  .button input { display: none }
  .quiet { background: #252b32; color: inherit }
  button:disabled { opacity: .4 }
  p { margin: 0; max-width: 60rem; color: #9aa5b1 }
  a { color: #94cdf7 }
</style>
<div id="stage"></div>
<div class="row">
  <button id="play" disabled>Play</button>
  <input id="seek" type="range" min="0" max="1" step="any" value="0">
  <button id="fullscreen" class="quiet">Fullscreen</button>
</div>
<div class="row">
  <label class="button quiet"><span id="music-name">Add music (optional)</span>
    <input id="music" type="file" accept="audio/*"></label>
  <button id="open" hidden>Open exported zip</button>
  <button id="save">Save as video</button>
  <input id="files" type="file" multiple hidden>
</div>
<p id="status">Loading…</p>
<script>
(${player.toString()})(${data});
</script>
</html>
`;
}

/* eslint-env browser */
function player(reel) {
  const WIDTH = 1920;
  const HEIGHT = 1080;
  // Everything is drawn in 1920 x 1080 units, but phones get a 720p picture
  const SCALE = matchMedia("(pointer: coarse)").matches ? 2 / 3 : 1;
  const FADE = 1;
  const SANS = "system-ui, 'Segoe UI', Roboto, 'Noto Sans', sans-serif";
  const SERIF = "Georgia, 'Noto Serif', serif";
  const byId = (id) => document.getElementById(id);
  const moodOf = (value) => reel.moods.find(({ mood }) => mood === value);

  function dateText(day, options) {
    const date = new Date(`${day}T12:00:00`);
    try {
      return date.toLocaleDateString(reel.locale.replace("_", "-"), options);
    } catch {
      return date.toLocaleDateString(undefined, options);
    }
  }

  function newCanvas(width, height) {
    const canvas = document.createElement("canvas");
    canvas.width = width;
    canvas.height = height;
    return canvas;
  }

  // ---- Media ----

  async function loadImage(url) {
    const image = new Image();
    image.src = url;
    await image.decode();
    // Full-size photos would take gigabytes of memory
    const scale = Math.min(1,
      (WIDTH * SCALE * 1.1) / image.naturalWidth,
      (HEIGHT * SCALE * 1.1) / image.naturalHeight);
    const canvas = newCanvas(
      Math.max(1, Math.round(image.naturalWidth * scale)),
      Math.max(1, Math.round(image.naturalHeight * scale)));
    canvas.getContext("2d").drawImage(image, 0, 0, canvas.width, canvas.height);
    return { source: canvas, width: canvas.width, height: canvas.height, seconds: 3.8 };
  }

  async function loadVideo(url) {
    const video = document.createElement("video");
    video.muted = true;
    video.playsInline = true;
    video.loop = true;
    video.preload = "auto";
    await new Promise((resolve, reject) => {
      video.onloadeddata = resolve;
      video.onerror = reject;
      setTimeout(reject, 15000);
      video.src = url;
    });
    if (!video.videoWidth) throw new Error("No picture");
    const length = Number.isFinite(video.duration) ? video.duration : 6;
    return {
      source: video,
      video,
      width: video.videoWidth,
      height: video.videoHeight,
      seconds: Math.min(Math.max(length, 3.5), 6),
    };
  }

  const MIME_TYPES = {
    jpg: "image/jpeg", jpeg: "image/jpeg", png: "image/png", webp: "image/webp",
    gif: "image/gif", avif: "image/avif", heic: "image/heic",
    mp4: "video/mp4", m4v: "video/mp4", mov: "video/quicktime",
    webm: "video/webm", mkv: "video/x-matroska", "3gp": "video/3gpp",
  };

  /** The files in a zip by name. Reads only what is needed from the disk. */
  async function readZip(zip) {
    const view = async (start, end) =>
      new DataView(await zip.slice(Math.max(start, 0), end).arrayBuffer());
    const invalid = () => new Error(`${zip.name} is not a zip file this page can read.`);

    // The end record is the last 22 bytes, or earlier if there is a comment
    const tail = await view(zip.size - 65557, zip.size);
    let end = tail.byteLength - 22;
    while (end >= 0 && tail.getUint32(end, true) !== 0x06054b50) end--;
    if (end < 0) throw invalid();
    const count = tail.getUint16(end + 10, true);
    const size = tail.getUint32(end + 12, true);
    const start = tail.getUint32(end + 16, true);
    if (start === 0xffffffff) {
      throw new Error("The zip file is too large. Extract it and choose the files in it.");
    }

    const directory = await view(start, start + size);
    const files = new Map();
    for (let index = 0, at = 0; index < count; index++) {
      if (directory.getUint32(at, true) !== 0x02014b50) throw invalid();
      const method = directory.getUint16(at + 10, true);
      const length = directory.getUint32(at + 20, true);
      const nameLength = directory.getUint16(at + 28, true);
      const offset = directory.getUint32(at + 42, true);
      const path = new TextDecoder().decode(
        new Uint8Array(directory.buffer, at + 46, nameLength));
      files.set(path.split("/").pop(), async () => {
        const header = await view(offset, offset + 30);
        const data = offset + 30
          + header.getUint16(26, true) + header.getUint16(28, true);
        const type = MIME_TYPES[path.split(".").pop().toLowerCase()] ?? "";
        const content = zip.slice(data, data + length, type);
        if (method === 0) return content;
        const inflated = content.stream().pipeThrough(new DecompressionStream("deflate-raw"));
        return new Blob([await new Response(inflated).blob()], { type });
      });
      at += 46 + nameLength + directory.getUint16(at + 30, true)
        + directory.getUint16(at + 32, true);
    }
    return files;
  }

  /** Accepts the exported zip as well as the files in it. */
  async function readChoice(chosen) {
    const files = new Map();
    for (const file of chosen) {
      if (/\.zip$/i.test(file.name) || /zip/.test(file.type)) {
        for (const [name, open] of await readZip(file)) files.set(name, open);
      } else {
        files.set(file.name, async () => file);
      }
    }
    if (!reel.media.some(({ path }) => files.has(path.split("/").pop()))) {
      throw new Error("None of the photos and videos are in there. "
        + "Choose the zip file that you exported from Daily You.");
    }
    return files;
  }

  async function loadMedia(urlOf) {
    const loaded = [];
    for (const [index, item] of reel.media.entries()) {
      byId("status").textContent =
        `Loading ${index + 1} of ${reel.media.length}…`;
      try {
        const load = item.type === "video" ? loadVideo : loadImage;
        loaded.push({ ...item, ...(await load(await urlOf(item.path))) });
      } catch {
        console.warn(`Skipped ${item.path}`);
      }
    }
    return loaded;
  }

  // ---- Drawing ----

  const clamp = (x) => Math.min(Math.max(x, 0), 1);
  const ease = (x) => 1 - (1 - clamp(x)) ** 3;
  const easeInOut = (x) => clamp(x) ** 2 * (3 - 2 * clamp(x));
  /** Overshoots a little before it settles. */
  const pop = (x) => 1 + 2.7 * (clamp(x) - 1) ** 3 + 1.7 * (clamp(x) - 1) ** 2;
  /** Looks random, but is the same every time a frame is drawn. */
  const random = (seed) => {
    const x = Math.sin(seed * 127.1 + 11.7) * 43758.5453;
    return x - Math.floor(x);
  };
  const moodColors = reel.moods.map(({ color }) => color);

  function text(ctx, value, x, y, size, options = {}) {
    const {
      color = "#fff", align = "left", weight = 600, font = SANS, maxWidth, spacing = 0,
    } = options;
    ctx.font = `${weight} ${size}px ${font}`;
    ctx.letterSpacing = `${spacing}px`;
    ctx.fillStyle = color;
    ctx.textAlign = align;
    ctx.textBaseline = "middle";
    let shown = value;
    while (maxWidth && shown.length > 1 && ctx.measureText(shown).width > maxWidth) {
      shown = `${[...shown.replace(/…$/, "")].slice(0, -1).join("").trimEnd()}…`;
    }
    ctx.fillText(shown, x, y);
    ctx.letterSpacing = "0px";
  }

  /** Slides a line of text up from behind an invisible edge. */
  function rise(ctx, time, delay, value, x, y, size, options) {
    const progress = ease((time - delay) / 0.9);
    if (progress === 0) return;
    ctx.save();
    ctx.beginPath();
    ctx.rect(0, y - size * 0.75, WIDTH, size * 1.45);
    ctx.clip();
    ctx.globalAlpha *= progress;
    text(ctx, value, x, y + (1 - progress) * size * 1.3, size, options);
    ctx.restore();
  }

  function appear(ctx, time, delay, draw) {
    const progress = ease((time - delay) / 0.7);
    if (progress === 0) return;
    ctx.save();
    ctx.globalAlpha *= progress;
    ctx.translate(0, (1 - progress) * 40);
    draw();
    ctx.restore();
  }

  function scaled(ctx, x, y, scale, draw) {
    if (scale <= 0) return;
    ctx.save();
    ctx.translate(x, y);
    ctx.scale(scale, scale);
    draw();
    ctx.restore();
  }

  function roundedRect(ctx, x, y, width, height, radius, color) {
    ctx.fillStyle = color;
    ctx.beginPath();
    ctx.roundRect(x, y, width, height, radius);
    ctx.fill();
  }

  function circle(ctx, x, y, radius, color) {
    ctx.fillStyle = color;
    ctx.beginPath();
    ctx.arc(x, y, Math.max(radius, 0), 0, Math.PI * 2);
    ctx.fill();
  }

  /** Draws the middle of a picture so that it fills the given area. */
  function cover(ctx, item, x, y, width, height, zoom = 1, panX = 0.5, panY = 0.5) {
    const scale = Math.max(width / item.width, height / item.height) * zoom;
    const sourceWidth = width / scale;
    const sourceHeight = height / scale;
    ctx.drawImage(item.source,
      (item.width - sourceWidth) * panX, (item.height - sourceHeight) * panY,
      sourceWidth, sourceHeight, x, y, width, height);
  }

  // Blurs and gradients are slow, so they are painted once, or tiny and enlarged
  const glow = newCanvas(64, 64);
  {
    const ctx = glow.getContext("2d");
    const gradient = ctx.createRadialGradient(32, 32, 0, 32, 32, 32);
    gradient.addColorStop(0, "rgba(255, 255, 255, 1)");
    gradient.addColorStop(0.35, "rgba(255, 255, 255, 0.45)");
    gradient.addColorStop(1, "rgba(255, 255, 255, 0)");
    ctx.fillStyle = gradient;
    ctx.fillRect(0, 0, 64, 64);
  }

  // Darker corners and film grain, in a few versions so that the grain moves
  const films = [0, 1, 2, 3].map(() => {
    const canvas = newCanvas(WIDTH * SCALE, HEIGHT * SCALE);
    const ctx = canvas.getContext("2d");
    const noise = ctx.createImageData(256, 256);
    for (let at = 0; at < noise.data.length; at += 4) {
      noise.data.fill(Math.random() < 0.5 ? 0 : 255, at, at + 3);
      noise.data[at + 3] = Math.random() * 9;
    }
    const tile = newCanvas(256, 256);
    tile.getContext("2d").putImageData(noise, 0, 0);
    ctx.fillStyle = ctx.createPattern(tile, "repeat");
    ctx.fillRect(0, 0, canvas.width, canvas.height);

    ctx.scale(SCALE, SCALE);
    const gradient = ctx.createRadialGradient(
      WIDTH / 2, HEIGHT / 2, 500, WIDTH / 2, HEIGHT / 2, 1180);
    gradient.addColorStop(0, "rgba(0, 0, 0, 0)");
    gradient.addColorStop(1, "rgba(0, 0, 0, 0.32)");
    ctx.fillStyle = gradient;
    ctx.fillRect(0, 0, WIDTH, HEIGHT);
    return canvas;
  });

  const aurora = newCanvas(96, 54);

  /** Slowly drifting clouds of color with floating specks of light. */
  function backdrop(ctx, time, colors = moodColors) {
    const small = aurora.getContext("2d");
    small.globalAlpha = 1;
    small.fillStyle = "#12101c";
    small.fillRect(0, 0, 96, 54);
    for (let index = 0; index < 5; index++) {
      const x = 48 + Math.sin(time * 0.22 + index * 2.1) * 46;
      const y = 27 + Math.cos(time * 0.27 + index * 1.7) * 27;
      const gradient = small.createRadialGradient(x, y, 0, x, y, 38);
      const color = colors[index % colors.length];
      gradient.addColorStop(0, `${color}80`);
      gradient.addColorStop(1, `${color}00`);
      small.fillStyle = gradient;
      small.fillRect(0, 0, 96, 54);
    }
    small.fillStyle = "rgba(20, 16, 36, 0.22)";
    small.fillRect(0, 0, 96, 54);
    ctx.imageSmoothingQuality = "medium";
    ctx.drawImage(aurora, 0, 0, WIDTH, HEIGHT);
    specks(ctx, time);
  }

  function specks(ctx, time) {
    ctx.save();
    const alpha = ctx.globalAlpha;
    for (let index = 0; index < 24; index++) {
      const size = 14 + random(index) ** 3 * 110;
      const x = random(index + 50) * WIDTH + Math.sin(time * 0.4 + index) * 50;
      const travel = random(index + 90) * 1300 + time * (18 + size * 0.35);
      const y = HEIGHT + 100 - (travel % 1300);
      ctx.globalAlpha = alpha * (0.1 + 0.22 * random(index + 7))
        * (0.7 + 0.3 * Math.sin(time * 1.5 + index * 3));
      ctx.drawImage(glow, x - size / 2, y - size / 2, size, size);
    }
    ctx.restore();
  }

  /** The finishing touch on every frame. */
  function develop(ctx, time) {
    ctx.drawImage(films[Math.floor(time * 12) % films.length], 0, 0, WIDTH, HEIGHT);
  }

  // ---- Scenes: each draws itself for a time since its start ----

  /** A wall of all the photos, used behind the first and the last words. */
  function makeWall(media) {
    if (media.length < 4) return null;
    const wall = newCanvas(WIDTH * 1.2 * SCALE, HEIGHT * 1.2 * SCALE);
    const ctx = wall.getContext("2d");
    ctx.scale(SCALE, SCALE);
    const width = (WIDTH * 1.2) / 6;
    const height = (HEIGHT * 1.2) / 5;
    for (let index = 0; index < 30; index++) {
      // Moves on by a few in every row, so that no column repeats a photo
      const item = media[(index + Math.floor(index / 6) * 2) % media.length];
      cover(ctx, item, (index % 6) * width + 5, Math.floor(index / 6) * height + 5,
        width - 10, height - 10);
    }
    return wall;
  }

  function drawWall(ctx, wall, time, shade) {
    if (wall === null) return;
    ctx.save();
    ctx.translate(WIDTH / 2, HEIGHT / 2);
    ctx.rotate(-0.06);
    const scale = 1.12 + time * 0.012;
    ctx.scale(scale, scale);
    ctx.globalAlpha *= shade;
    ctx.drawImage(wall, -WIDTH * 0.6, -HEIGHT * 0.6, WIDTH * 1.2, HEIGHT * 1.2);
    ctx.restore();
  }

  const titleScene = (wall) => ({
    seconds: 4.6,
    draw(ctx, time) {
      backdrop(ctx, time);
      drawWall(ctx, wall, time, 0.28 * ease(time / 2));
      const digits = [...String(reel.year)];
      digits.forEach((digit, index) => rise(ctx, time, 0.3 + index * 0.13, digit,
        WIDTH / 2 + (index - (digits.length - 1) / 2) * 235, 470, 400,
        { align: "center", weight: 700, font: SERIF }));
      const line = 520 * ease((time - 1) / 1);
      roundedRect(ctx, WIDTH / 2 - line / 2, 716, line, 5, 2.5, "rgba(255, 255, 255, 0.75)");
      rise(ctx, time, 1.2, "YOUR YEAR IN REVIEW", WIDTH / 2, 800, 46,
        { align: "center", weight: 500, spacing: 16 });
    },
  });

  function numbersScene() {
    const { entries, photos, videos, longestStreak } = reel.stats;
    const facts = [
      [entries, entries === 1 ? "log" : "logs"],
      [photos, photos === 1 ? "photo" : "photos"],
      [videos, videos === 1 ? "video" : "videos"],
      [longestStreak > 1 ? longestStreak : 0, "day streak"],
    ].filter(([count]) => count > 0);
    return {
      seconds: 4.2,
      draw(ctx, time) {
        backdrop(ctx, time + 9);
        rise(ctx, time, 0.35, "The year in numbers", WIDTH / 2, 300, 84,
          { align: "center", font: SERIF, weight: 500 });
        facts.forEach(([count, label], index) => {
          const delay = 0.6 + index * 0.18;
          const x = WIDTH / 2 + (index - (facts.length - 1) / 2) * 430;
          const shown = Math.round(count * ease((time - delay) / 1.7));
          rise(ctx, time, delay, shown.toLocaleString(), x, 560, 190,
            { align: "center", font: SERIF, weight: 700 });
          appear(ctx, time, delay + 0.25, () => {
            const color = moodColors[(index + 3) % 5];
            roundedRect(ctx, x - 40, 690, 80, 6, 3, color);
            text(ctx, label, x, 750, 42, { align: "center", color: "#dcd9e8", weight: 500 });
          });
        });
      },
    };
  }

  function monthScene(month) {
    const prefix = `${reel.year}-${String(month).padStart(2, "0")}`;
    const days = Object.keys(reel.days).filter((day) => day.startsWith(prefix)).sort();
    const counts = [1, 2, 3, 4, 5].map(
      (mood) => days.filter((day) => reel.days[day] === mood).length);
    // The colors of the month's most common moods
    const colors = [5, 4, 3, 2, 1]
      .filter((mood) => counts[mood - 1] > 0)
      .sort((a, b) => counts[b - 1] - counts[a - 1])
      .slice(0, 3)
      .map((mood) => moodOf(mood).color);
    const points = days.map((day) => ({
      x: 360 + ((Number(day.slice(8)) - 1) / 30) * 1200,
      y: 890 - reel.days[day] * 34,
      color: moodOf(reel.days[day]).color,
    }));
    return {
      seconds: 2.8,
      wipe: true,
      draw(ctx, time) {
        backdrop(ctx, time + month * 7, colors.length > 0 ? colors : moodColors);
        ctx.save();
        ctx.globalAlpha *= 0.07;
        text(ctx, String(month), WIDTH / 2 + 60 - time * 40, 520, 1000,
          { align: "center", font: SERIF, weight: 700 });
        ctx.restore();
        rise(ctx, time, 0.4, dateText(`${prefix}-15`, { month: "long" }),
          WIDTH / 2, 480, 220,
          { align: "center", font: SERIF, weight: 700, maxWidth: 1700 });

        // The month's moods as a line that draws itself
        const edge = 330 + 1290 * easeInOut((time - 0.6) / 1.5);
        ctx.save();
        ctx.beginPath();
        ctx.rect(0, 600, edge, 480);
        ctx.clip();
        ctx.strokeStyle = "rgba(255, 255, 255, 0.35)";
        ctx.lineWidth = 5;
        ctx.beginPath();
        points.forEach(({ x, y }, index) => {
          if (index === 0) return ctx.moveTo(x, y);
          const before = points[index - 1];
          const middle = (before.x + x) / 2;
          ctx.bezierCurveTo(middle, before.y, middle, y, x, y);
        });
        ctx.stroke();
        ctx.restore();
        for (const { x, y, color } of points) {
          circle(ctx, x, y, 13 * pop((edge - x) / 160), color);
        }
      },
    };
  }

  function drawMood(ctx, mood, x, y, radius, scale) {
    scaled(ctx, x, y, scale, () => {
      circle(ctx, 0, 0, radius * 1.16, "rgba(255, 255, 255, 0.22)");
      circle(ctx, 0, 0, radius, mood.color);
      if (mood.icon) {
        text(ctx, mood.icon, 0, radius * 0.09, radius * 1.15, { align: "center" });
      }
    });
  }

  /** Tags pop up one by one, in rows no wider than `width`. */
  function drawTags(ctx, time, delay, tags, left, top, width) {
    let x = left;
    let y = top;
    tags.forEach((tag, index) => {
      ctx.font = `600 32px ${SANS}`;
      const tagWidth = Math.min(ctx.measureText(tag).width, 380) + 50;
      if (x > left && x + tagWidth > left + width) {
        x = left;
        y += 74;
      }
      scaled(ctx, x + tagWidth / 2, y, pop((time - delay - index * 0.12) / 0.5), () => {
        roundedRect(ctx, -tagWidth / 2, -29, tagWidth, 58, 29, "rgba(255, 255, 255, 0.2)");
        text(ctx, tag, 0, 2, 32, { align: "center", maxWidth: 380 });
      });
      x += tagWidth + 14;
    });
  }

  /** A tiny copy of a picture, which becomes a blurred background. */
  function makeBlur(item) {
    const small = newCanvas(32, 18);
    const ctx = small.getContext("2d");
    return () => {
      cover(ctx, item, 0, 0, 32, 18);
      ctx.fillStyle = "rgba(12, 10, 20, 0.5)";
      ctx.fillRect(0, 0, 32, 18);
      return small;
    };
  }

  /** Fills the screen and moves slowly across the picture. */
  function fullScene(item, index) {
    const mood = moodOf(item.mood);
    const weekday = dateText(item.date, { weekday: "long" });
    const date = dateText(item.date, { day: "numeric", month: "long" });
    const textLeft = mood ? 250 : 100;
    return {
      seconds: item.seconds,
      video: item.video,
      draw(ctx, time) {
        const progress = time / (item.seconds + FADE);
        const zoom = index % 2 === 0 ? 1.03 + 0.1 * progress : 1.13 - 0.1 * progress;
        const pan = index % 4 < 2 ? 0.3 + 0.4 * progress : 0.7 - 0.4 * progress;
        // Faces are more often above the middle than below it
        cover(ctx, item, 0, 0, WIDTH, HEIGHT, item.video ? 1 : zoom, pan, 0.42);

        const shade = ctx.createLinearGradient(0, HEIGHT - 460, 0, HEIGHT);
        shade.addColorStop(0, "rgba(10, 8, 18, 0)");
        shade.addColorStop(1, "rgba(10, 8, 18, 0.82)");
        ctx.fillStyle = shade;
        ctx.fillRect(0, HEIGHT - 460, WIDTH, 460);

        if (mood) drawMood(ctx, mood, 160, HEIGHT - 205, 54, pop((time - 0.6) / 0.6));
        rise(ctx, time, 0.6, weekday, textLeft, HEIGHT - 258, 34,
          { color: "#e4e0ef", weight: 500 });
        rise(ctx, time, 0.7, date, textLeft, HEIGHT - 185, 84, { font: SERIF, weight: 700 });
        drawTags(ctx, time, 1, item.tags, 100, HEIGHT - 90, 1700);
      },
    };
  }

  /** A paper print with its shadow, painted once. */
  function makePrint(item, maxWidth, maxHeight) {
    const scale = Math.min(maxWidth / item.width, maxHeight / item.height);
    const width = item.width * scale;
    const height = item.height * scale;
    const canvas = newCanvas((width + 160) * SCALE, (height + 160) * SCALE);
    const ctx = canvas.getContext("2d");
    ctx.scale(SCALE, SCALE);
    ctx.shadowColor = "rgba(0, 0, 0, 0.55)";
    ctx.shadowBlur = 45 * SCALE;
    ctx.shadowOffsetY = 18 * SCALE;
    roundedRect(ctx, 60, 60, width + 40, height + 40, 8, "#faf7f0");
    ctx.shadowColor = "transparent";
    if (!item.video) ctx.drawImage(item.source, 80, 80, width, height);
    return {
      width,
      height,
      draw(target, x, y, angle, size) {
        target.save();
        target.translate(x, y);
        target.rotate(angle);
        target.scale(size, size);
        target.drawImage(canvas, -width / 2 - 80, -height / 2 - 80, width + 160, height + 160);
        if (item.video) {
          target.drawImage(item.video, -width / 2, -height / 2, width, height);
        }
        target.restore();
      },
    };
  }

  /** A print on one side and its story on the other. */
  function splitScene(item, index) {
    const print = makePrint(item, 1050, 840);
    const blur = makeBlur(item);
    const still = item.video ? null : blur();
    const { date, tags, seconds, video } = item;
    const mood = moodOf(item.mood);
    const isLeft = index % 2 === 0;
    const tilt = (isLeft ? -1 : 1) * (0.018 + 0.02 * random(index));
    const photoX = isLeft ? 130 + print.width / 2 : WIDTH - 130 - print.width / 2;
    const textLeft = isLeft ? 130 + print.width + 110 : 130;
    const textWidth = WIDTH - print.width - 370;
    return {
      seconds,
      video,
      draw(ctx, time) {
        const drift = 1.15 + time * 0.02;
        ctx.imageSmoothingQuality = "medium";
        ctx.drawImage(still ?? blur(), (WIDTH - WIDTH * drift) / 2,
          (HEIGHT - HEIGHT * drift) / 2, WIDTH * drift, HEIGHT * drift);
        specks(ctx, time + index * 5);
        const landed = ease((time - 0.1) / 1);
        print.draw(ctx, photoX + (1 - landed) * (isLeft ? -300 : 300), HEIGHT / 2,
          tilt * (1 + (1 - landed) * 5), 1.06 - 0.06 * landed + time * 0.006);

        if (mood) drawMood(ctx, mood, textLeft + 62, 360, 54, pop((time - 0.6) / 0.6));
        const line = { maxWidth: textWidth };
        rise(ctx, time, 0.7, dateText(date, { weekday: "long" }), textLeft, 480, 38,
          { ...line, color: "#e4e0ef", weight: 500 });
        rise(ctx, time, 0.8, dateText(date, { day: "numeric" }), textLeft, 590, 150,
          { ...line, font: SERIF, weight: 700 });
        rise(ctx, time, 0.9, dateText(date, { month: "long" }), textLeft, 712, 74,
          { ...line, font: SERIF, weight: 500 });
        drawTags(ctx, time, 1.2, tags, textLeft, 820, textWidth);
      },
    };
  }

  /** Three prints that land on top of each other. */
  function collageScene(items, index) {
    const places = [[500, 470, -0.07], [1430, 460, 0.06], [960, 560, -0.015]];
    const prints = items.map((item) => makePrint(item, 820, 640));
    const still = makeBlur(items[2])();
    const moods = [...new Set(items.map(({ mood }) => mood))].map(moodOf).filter(Boolean);
    const tags = [...new Set(items.flatMap((item) => item.tags))].slice(0, 4);
    const month = dateText(items[0].date, { month: "long" });
    return {
      seconds: 5.4,
      draw(ctx, time) {
        ctx.imageSmoothingQuality = "medium";
        ctx.drawImage(still, -100, -60, WIDTH + 200, HEIGHT + 120);
        specks(ctx, time + index * 5);
        prints.forEach((print, at) => {
          const landed = ease((time - 0.15 - at * 0.55) / 0.8);
          if (landed === 0) return;
          const [x, y, angle] = places[at];
          ctx.save();
          ctx.globalAlpha *= clamp(landed * 2);
          print.draw(ctx, x + Math.sin(time * 0.5 + at) * 8, y - (1 - landed) * 140,
            angle + (1 - landed) * 0.25, 1.35 - 0.35 * landed + time * 0.004);
          ctx.restore();
        });
        appear(ctx, time, 1.9, () => {
          const shade = ctx.createLinearGradient(0, HEIGHT - 260, 0, HEIGHT);
          shade.addColorStop(0, "rgba(10, 8, 18, 0)");
          shade.addColorStop(1, "rgba(10, 8, 18, 0.85)");
          ctx.fillStyle = shade;
          ctx.fillRect(0, HEIGHT - 260, WIDTH, 300);
        });
        moods.forEach((mood, at) => drawMood(ctx, mood, 140 + at * 84, HEIGHT - 92, 42,
          pop((time - 2.1 - at * 0.1) / 0.6)));
        const left = 120 + moods.length * 84;
        rise(ctx, time, 2.1, month, left, HEIGHT - 90, 66,
          { font: SERIF, weight: 700, maxWidth: 560 });
        ctx.font = `700 66px ${SERIF}`;
        const tagLeft = left + Math.min(ctx.measureText(month).width, 560) + 60;
        drawTags(ctx, time, 2.4, tags.slice(0, 3), tagLeft, HEIGHT - 90, 5000);
      },
    };
  }

  function moodScene() {
    const total = reel.moodCounts.reduce((sum, count) => sum + count, 0);
    const favorite = moodOf(reel.moodCounts.indexOf(Math.max(...reel.moodCounts)) + 1);
    const months = Array.from({ length: 12 }, (_, index) => {
      const prefix = `${reel.year}-${String(index + 1).padStart(2, "0")}`;
      return {
        name: dateText(`${prefix}-15`, { month: "short" }),
        colors: Array.from({ length: new Date(reel.year, index + 1, 0).getDate() },
          (_, day) =>
            moodOf(reel.days[`${prefix}-${String(day + 1).padStart(2, "0")}`])?.color),
      };
    });
    return {
      seconds: 7.5,
      draw(ctx, time) {
        backdrop(ctx, time + 20);
        rise(ctx, time, 0.3, "How it felt", 120, 125, 96, { font: SERIF, weight: 700 });
        appear(ctx, time, 2.8, () => {
          text(ctx, `Most often: ${favorite.label}`, 1680, 128, 42,
            { align: "right", weight: 500, maxWidth: 800, color: "#e4e0ef" });
        });
        drawMood(ctx, favorite, 1750, 125, 44, pop((time - 2.9) / 0.6));

        months.forEach(({ name, colors }, row) => {
          const y = 244 + row * 52;
          appear(ctx, time, 0.4 + row * 0.05, () => text(ctx, name, 120, y, 30,
            { color: "#c9c5d8", weight: 500, maxWidth: 115 }));
          colors.forEach((color, day) => {
            const x = 271 + day * 50;
            const delay = 0.5 + (row + day) * 0.045;
            // A glint runs over the finished calendar
            const glint = Math.max(0, 1 - Math.abs(time - 3.6 - (row + day) * 0.03) / 0.22);
            scaled(ctx, x, y, pop((time - delay) / 0.45) * (1 + glint * 0.18), () => {
              roundedRect(ctx, -21, -21, 42, 42, 11, color ?? "rgba(255, 255, 255, 0.07)");
              if (color && glint > 0) {
                roundedRect(ctx, -21, -21, 42, 42, 11, `rgba(255, 255, 255, ${glint * 0.4})`);
              }
            });
          });
        });

        const grow = easeInOut((time - 2) / 1.4);
        ctx.save();
        ctx.beginPath();
        ctx.roundRect(120, 892, 1680 * grow, 40, 20);
        ctx.clip();
        let x = 120;
        reel.moods.forEach((mood, index) => {
          const width = (1680 * reel.moodCounts[index]) / total;
          ctx.fillStyle = mood.color;
          ctx.fillRect(x, 892, width + 1, 40);
          x += width;
        });
        ctx.restore();
        reel.moods.forEach((mood, index) => appear(ctx, time, 2.5 + index * 0.12, () => {
          const left = 120 + index * 340;
          const percent = Math.round((reel.moodCounts[index] / total) * 100);
          circle(ctx, left + 12, 990, 12, mood.color);
          text(ctx, `${percent}%  ${mood.label}`, left + 38, 992, 32,
            { maxWidth: 290, weight: 500 });
        }));
      },
    };
  }

  /** Places circles around the middle without overlaps, largest first. */
  function packBubbles() {
    const bubbles = [];
    reel.tags.forEach((tag, index) => {
      const radius = 95 + 145 * Math.sqrt(tag.count / reel.tags[0].count);
      for (let step = 0; ; step++) {
        const angle = step * 0.3 + index * 2.4;
        const x = Math.cos(angle) * step * 1.1;
        const y = Math.sin(angle) * step * 0.6;
        if (bubbles.every((other) =>
          Math.hypot(other.x - x, other.y - y) > other.radius + radius + 14)) {
          bubbles.push({ ...tag, x, y, radius });
          return;
        }
      }
    });
    const edge = (sign, axis) => sign * Math.max(
      ...bubbles.map((bubble) => sign * bubble[axis] + bubble.radius));
    const [left, right, top, bottom] =
      [edge(-1, "x"), edge(1, "x"), edge(-1, "y"), edge(1, "y")];
    const scale = Math.min(1.5, 1700 / (right - left), 790 / (bottom - top));
    return bubbles.map((bubble, index) => ({
      ...bubble,
      x: WIDTH / 2 + (bubble.x - (left + right) / 2) * scale,
      y: 620 + (bubble.y - (top + bottom) / 2) * scale,
      radius: bubble.radius * scale,
      color: bubble.color ?? moodColors[(index * 2 + 3) % 5],
    }));
  }

  /** Dark text on light colors and the other way around. */
  function textColorOn(color) {
    const [red, green, blue] = [1, 3, 5].map((at) => parseInt(color.slice(at, at + 2), 16));
    return red * 0.3 + green * 0.59 + blue * 0.11 > 165 ? "#1b1828" : "#fff";
  }

  function tagScene() {
    const bubbles = packBubbles();
    return {
      seconds: 5.8,
      draw(ctx, time) {
        backdrop(ctx, time + 31, [bubbles[0].color, ...moodColors.slice(3)]);
        rise(ctx, time, 0.3, "What filled your days", WIDTH / 2, 125, 96,
          { align: "center", font: SERIF, weight: 700 });
        bubbles.forEach(({ name, count, x, y, radius, color }, index) => {
          const delay = 0.5 + index * 0.14;
          scaled(ctx, x + Math.sin(time * 0.9 + index * 2) * 5,
            y + Math.cos(time * 1.1 + index * 1.3) * 6, pop((time - delay) / 0.7), () => {
              circle(ctx, 0, 0, radius, color);
              ctx.save();
              ctx.globalAlpha *= 0.3;
              ctx.drawImage(glow, -radius * 0.95, -radius * 1.05, radius * 1.3, radius * 1.1);
              ctx.restore();
              const style = { align: "center", color: textColorOn(color) };
              text(ctx, name, 0, -radius * 0.1, Math.max(radius * 0.25, 26),
                { ...style, maxWidth: radius * 1.65 });
              text(ctx, Math.round(count * ease((time - delay) / 1.4)).toLocaleString(),
                0, radius * 0.32, radius * 0.34, { ...style, font: SERIF, weight: 700 });
            });
        });
      },
    };
  }

  function confetti(ctx, time) {
    if (time <= 0) return;
    for (let index = 0; index < 110; index++) {
      const speed = 190 + random(index + 300) * 230;
      const y = -60 - random(index) * 900 + time * speed;
      if (y < -40 || y > HEIGHT + 40) continue;
      const x = random(index + 100) * WIDTH + Math.sin(time * 1.6 + index) * 46;
      ctx.save();
      ctx.translate(x, y);
      ctx.rotate(time * (random(index + 200) * 5 - 2.5) + index);
      // Turning around its long side makes it flutter
      ctx.scale(1, Math.cos(time * 5 + index));
      const size = 20 + random(index + 400) * 20;
      roundedRect(ctx, -size / 2, -size / 4, size, size / 2, 3, moodColors[index % 5]);
      ctx.restore();
    }
  }

  const endScene = (wall) => ({
    seconds: 5.5,
    draw(ctx, time) {
      backdrop(ctx, time + 40);
      drawWall(ctx, wall, time, 0.34);
      const center = { align: "center", font: SERIF };
      rise(ctx, time, 0.5, `That was ${reel.year}`, WIDTH / 2, 480, 190,
        { ...center, weight: 700 });
      rise(ctx, time, 1.3, `Here's to ${reel.year + 1}`, WIDTH / 2, 670, 76,
        { ...center, weight: 500, color: "#e4e0ef" });
      confetti(ctx, time - 0.6);
      ctx.fillStyle = `rgba(0, 0, 0, ${easeInOut((time - 4.5) / 0.9)})`;
      ctx.fillRect(0, 0, WIDTH, HEIGHT);
    },
  });

  // ---- Transitions: each goes from one picture to the next ----

  function zoomed(ctx, picture, scale, alpha) {
    ctx.save();
    ctx.globalAlpha = alpha;
    ctx.translate(WIDTH / 2, HEIGHT / 2);
    ctx.scale(scale, scale);
    ctx.drawImage(picture, -WIDTH / 2, -HEIGHT / 2, WIDTH, HEIGHT);
    ctx.restore();
  }

  function dissolve(ctx, from, to, progress) {
    const eased = easeInOut(progress);
    zoomed(ctx, from, 1 + eased * 0.14, 1);
    zoomed(ctx, to, 1.1 - eased * 0.1, eased);
  }

  function push(ctx, from, to, progress) {
    const x = WIDTH * (1 - easeInOut(easeInOut(progress)));
    ctx.drawImage(from, (x - WIDTH) * 0.35, 0, WIDTH, HEIGHT);
    ctx.fillStyle = `rgba(0, 0, 0, ${0.55 * (1 - x / WIDTH)})`;
    ctx.fillRect(0, 0, x, HEIGHT);
    ctx.drawImage(to, x, 0, WIDTH, HEIGHT);
  }

  function iris(ctx, from, to, progress, color) {
    const radius = 1110 * easeInOut(progress);
    zoomed(ctx, from, 1 + progress * 0.06, 1);
    circle(ctx, WIDTH / 2, HEIGHT / 2, radius * 1.08 + 20 * progress, color);
    ctx.save();
    ctx.beginPath();
    ctx.arc(WIDTH / 2, HEIGHT / 2, radius, 0, Math.PI * 2);
    ctx.clip();
    zoomed(ctx, to, 1.12 - 0.12 * easeInOut(progress), 1);
    ctx.restore();
  }

  function ribbons(ctx, from, to, progress) {
    ctx.drawImage(from, 0, 0, WIDTH, HEIGHT);
    const slant = 380;
    const reach = WIDTH + slant + 620;
    const edge = (delay) => reach * easeInOut((progress - delay) / 0.8) - slant;
    const area = (x) => {
      ctx.beginPath();
      ctx.moveTo(0, 0);
      ctx.lineTo(x + slant, 0);
      ctx.lineTo(x, HEIGHT);
      ctx.lineTo(0, HEIGHT);
      ctx.closePath();
    };
    [4, 3, 1].forEach((mood, index) => {
      area(edge(index * 0.05) - index * 8);
      ctx.fillStyle = moodColors[mood];
      if (progress > index * 0.05) ctx.fill();
    });
    ctx.save();
    area(edge(0.2));
    ctx.clip();
    if (progress > 0.2) ctx.drawImage(to, 0, 0, WIDTH, HEIGHT);
    ctx.restore();
  }

  function blinds(ctx, from, to, progress) {
    zoomed(ctx, from, 1 + progress * 0.05, 1);
    const width = WIDTH / 10;
    ctx.save();
    ctx.beginPath();
    for (let index = 0; index < 10; index++) {
      const open = easeInOut((progress - index * 0.045) / 0.59);
      if (open > 0) ctx.rect(index * width, 0, width * open + (open === 1 ? 1 : 0), HEIGHT);
    }
    ctx.clip();
    ctx.drawImage(to, 0, 0, WIDTH, HEIGHT);
    ctx.restore();
  }

  function lightLeak(ctx, from, to, progress) {
    const eased = easeInOut(progress);
    zoomed(ctx, from, 1 + eased * 0.05, 1);
    zoomed(ctx, to, 1, eased);
    const strength = Math.sin(progress * Math.PI);
    ctx.save();
    ctx.globalCompositeOperation = "lighter";
    for (const [color, offset, size] of [
      ["255, 120, 40", 0, 1500], ["255, 60, 110", -420, 1100], ["255, 210, 120", 300, 800],
    ]) {
      const x = -300 + (WIDTH + 600) * progress + offset;
      const gradient = ctx.createRadialGradient(x, 380, 0, x, 380, size / 2);
      gradient.addColorStop(0, `rgba(${color}, ${0.6 * strength})`);
      gradient.addColorStop(1, `rgba(${color}, 0)`);
      ctx.fillStyle = gradient;
      ctx.fillRect(0, 0, WIDTH, HEIGHT);
    }
    ctx.restore();
  }

  // ---- Playback ----

  /** Mixes the layouts, so that the same one is rarely seen twice in a row. */
  function makeScenes(media) {
    const wall = makeWall(media);
    const scenes = [titleScene(wall), numbersScene()];
    let months = 0;
    for (let month = 1; month <= 12; month++) {
      const items = media.filter(({ date }) => Number(date.slice(5, 7)) === month);
      if (items.length === 0) continue;
      scenes.push(monthScene(month));
      const photos = items.filter(({ video }) => !video);
      const collage = photos.length >= 3 && months++ % 2 === 0 ? photos.slice(-3) : [];
      for (const item of items) {
        if (collage.includes(item)) continue;
        // Filling the screen would cut too much off narrower pictures
        const makeScene = item.width / item.height >= 1.45 ? fullScene : splitScene;
        scenes.push(makeScene(item, scenes.length));
      }
      if (collage.length > 0) scenes.push(collageScene(collage, scenes.length));
    }
    if (reel.moodCounts.some((count) => count > 0)) scenes.push(moodScene());
    if (reel.tags.length > 0) scenes.push(tagScene());
    scenes.push(endScene(wall));

    const between = [dissolve, push, lightLeak, blinds];
    const intoMonth = [ribbons, iris];
    let start = 0;
    return scenes.map((scene, index) => {
      const transition = scene.wipe
        ? intoMonth[scenes.slice(0, index).filter(({ wipe }) => wipe).length % 2]
        : index === scenes.length - 1 ? lightLeak : between[index % between.length];
      const placed = { ...scene, start, transition, color: moodColors[index % 5] };
      start += scene.seconds;
      return placed;
    });
  }

  class Reel {
    constructor(media) {
      [this.canvas, this.from, this.to] = [0, 1, 2].map(() => {
        const canvas = newCanvas(WIDTH * SCALE, HEIGHT * SCALE);
        canvas.getContext("2d").scale(SCALE, SCALE);
        return canvas;
      });
      this.time = 0;
      this.playing = false;
      this.onEnd = () => {};
      this.scenes = makeScenes(media);
      const last = this.scenes.at(-1);
      this.duration = last.start + last.seconds;
    }

    draw() {
      const ctx = this.canvas.getContext("2d");
      const found = this.scenes.findIndex(
        ({ start, seconds }) => this.time < start + seconds);
      const index = found < 0 ? this.scenes.length - 1 : found;
      const scene = this.scenes[index];
      const time = this.time - scene.start;
      const previous = time < FADE ? this.scenes[index - 1] : undefined;

      for (const other of this.scenes) {
        if (!other.video) continue;
        const visible = this.playing && (other === scene || other === previous);
        if (visible && other.video.paused) other.video.play().catch(() => {});
        if (!visible && !other.video.paused) other.video.pause();
      }

      if (previous) {
        previous.draw(this.from.getContext("2d"), this.time - previous.start);
        scene.draw(this.to.getContext("2d"), time);
        scene.transition(ctx, this.from, this.to, time / FADE, scene.color);
      } else {
        scene.draw(ctx, time);
      }
      develop(ctx, this.time);
      byId("seek").value = this.time / this.duration;
    }

    play() {
      if (this.time >= this.duration) this.time = 0;
      this.playing = true;
      let last = performance.now();
      const tick = (now) => {
        if (!this.playing) return;
        this.time = Math.min(this.time + Math.max(now - last, 0) / 1000, this.duration);
        last = now;
        if (this.time >= this.duration) this.playing = false;
        this.draw();
        if (this.playing) requestAnimationFrame(tick);
        else this.onEnd();
      };
      requestAnimationFrame(tick);
    }

    pause() {
      this.playing = false;
      this.draw();
    }

    seek(time) {
      this.time = time;
      this.draw();
    }
  }

  // ---- Recording ----

  async function addMusic(stream, seconds) {
    const file = byId("music").files[0];
    if (!file) return null;
    const audio = new AudioContext();
    audio.resume();
    const source = audio.createBufferSource();
    source.buffer = await audio.decodeAudioData(await file.arrayBuffer());
    source.loop = true;
    const volume = audio.createGain();
    const output = audio.createMediaStreamDestination();
    source.connect(volume).connect(output);
    stream.addTrack(output.stream.getAudioTracks()[0]);
    return {
      audio,
      start() {
        volume.gain.setValueAtTime(1, audio.currentTime + Math.max(seconds - 3, 0));
        volume.gain.linearRampToValueAtTime(0, audio.currentTime + seconds);
        source.start();
      },
    };
  }

  function pickFormat(hasAudio) {
    return [
      `video/mp4;codecs=avc1.640028${hasAudio ? ",mp4a.40.2" : ""}`,
      `video/mp4;codecs=avc1.42E028${hasAudio ? ",mp4a.40.2" : ""}`,
      `video/webm;codecs=vp9${hasAudio ? ",opus" : ""}`,
      `video/webm;codecs=vp8${hasAudio ? ",opus" : ""}`,
      "video/webm",
    ].find((type) => MediaRecorder.isTypeSupported(type));
  }

  async function record() {
    const recording = current;
    recording.seek(0);
    const stream = recording.canvas.captureStream(30);
    const music = await addMusic(stream, recording.duration);
    const type = pickFormat(music !== null);
    const recorder = new MediaRecorder(stream,
      { mimeType: type, videoBitsPerSecond: SCALE < 1 ? 4_000_000 : 8_000_000 });
    const chunks = [];
    recorder.ondataavailable = ({ data }) => chunks.push(data);

    // Browsers stop drawing in hidden tabs
    const onVisibility = () => {
      if (document.hidden) {
        recording.pause();
        recorder.pause();
        music?.audio.suspend();
      } else {
        recorder.resume();
        music?.audio.resume();
        recording.play();
      }
    };

    // Not available everywhere, and only saves the user from tapping the screen
    const wakeLock = await navigator.wakeLock?.request("screen").catch(() => null);
    const progress = setInterval(() => {
      const left = Math.ceil(recording.duration - recording.time);
      byId("status").textContent =
        `Recording, ${left} seconds left. Keep this tab visible.`;
    }, 250);
    try {
      await new Promise((resolve, reject) => {
        recorder.onstop = resolve;
        recorder.onerror = ({ error }) => reject(error);
        recording.onEnd = () => recorder.stop();
        document.addEventListener("visibilitychange", onVisibility);
        recorder.start(1000);
        music?.start();
        recording.play();
      });
    } finally {
      clearInterval(progress);
      wakeLock?.release();
      document.removeEventListener("visibilitychange", onVisibility);
      recording.onEnd = () => {};
      recording.pause();
      stream.getTracks().forEach((track) => track.stop());
      music?.audio.close();
    }

    const link = document.createElement("a");
    link.href = URL.createObjectURL(new Blob(chunks, { type }));
    link.download = `${reel.year}-in-review.${type.includes("mp4") ? "mp4" : "webm"}`;
    link.textContent = `Download ${link.download}`;
    link.click();
    byId("status").replaceChildren("Done. If the download didn't start: ", link);
  }

  // ---- Page ----

  let current;
  // Browsers don't let a page record pictures that it loaded from the disk by
  // itself, only those in files that the user handed over
  let canRecord = reel.media.length === 0;
  let saveAfterOpening = false;

  function updatePlayButton() {
    byId("play").textContent = current.playing ? "Pause" : "Play";
  }

  function setBusy(busy) {
    for (const id of ["play", "seek", "open", "save", "music"]) {
      byId(id).disabled = busy;
    }
  }

  async function open(urlOf) {
    const media = await loadMedia(urlOf);
    current?.pause();
    current = new Reel(media);
    current.onEnd = updatePlayButton;
    byId("stage").replaceChildren(current.canvas);
    current.seek(Math.min(2.5, current.duration));
    updatePlayButton();
    return reel.media.length - media.length;
  }

  /** Runs a task with the controls disabled and shows what went wrong. */
  async function run(task) {
    setBusy(true);
    try {
      await task();
    } catch (error) {
      byId("status").textContent = error.message;
    }
    updatePlayButton();
    setBusy(false);
  }

  async function save() {
    try {
      await record();
    } finally {
      current.onEnd = updatePlayButton;
    }
  }

  byId("play").onclick = () => {
    if (current.playing) {
      current.pause();
    } else {
      if (!current.started) current.time = 0;
      current.started = true;
      current.play();
    }
    updatePlayButton();
  };
  byId("seek").oninput = ({ target }) => {
    current.started = true;
    current.seek(target.value * current.duration);
  };
  byId("fullscreen").onclick = () => current.canvas.requestFullscreen?.();
  byId("music").onchange = ({ target }) => {
    byId("music-name").textContent = target.files[0]?.name ?? "Add music (optional)";
  };
  byId("open").onclick = () => {
    saveAfterOpening = false;
    byId("files").click();
  };
  byId("save").onclick = () => {
    if (canRecord) {
      run(save);
    } else {
      saveAfterOpening = true;
      byId("files").click();
    }
  };
  byId("files").onchange = ({ target }) => {
    const chosen = [...target.files];
    target.value = "";
    if (chosen.length === 0) return;
    run(async () => {
      const files = await readChoice(chosen);
      const skipped = await open(async (path) =>
        URL.createObjectURL(await files.get(path.split("/").pop())()));
      canRecord = true;
      byId("open").hidden = true;
      byId("status").textContent = skipped === 0
        ? "Ready."
        : `Ready. This browser can't show ${skipped} of ${reel.media.length} `
          + "photos and videos, so they are left out.";
      if (saveAfterOpening) await save();
    });
  };

  run(async () => {
    const skipped = await open(encodeURI);
    // Phones, and Windows from inside a zip, open this page without its photos
    const isAlone = skipped > 0 && skipped === reel.media.length;
    byId("open").hidden = !isAlone;
    byId("status").textContent = isAlone
      ? "Open the zip file that you exported from Daily You to add your photos "
        + "and videos. Nothing leaves your device."
      : "To save a video, choose the exported zip file when asked. The video is "
        + "recorded while it plays, and nothing leaves your device.";
  });
}
