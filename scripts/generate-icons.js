/* Generate original orbital PNG artwork without external image libraries. */
const fs = require('node:fs');
const path = require('node:path');
const zlib = require('node:zlib');

const root = path.resolve(__dirname, '..');
const SIZE = 512;

function clamp(value) { return Math.max(0, Math.min(255, Math.round(value))); }
function mix(a, b, t) { return a.map((value, i) => value + (b[i] - value) * t); }
const cyan = [98, 168, 255], purple = [192, 132, 252], pink = [251, 113, 133];
function orbitColor(t) {
  const phase = (Math.sin(t) + 1) / 2;
  return phase < 0.5 ? mix(cyan, purple, phase * 2) : mix(purple, pink, (phase - 0.5) * 2);
}

function render() {
  const pixels = Buffer.alloc(SIZE * SIZE * 4);
  const set = (x, y, color, alpha = 1) => {
    x = Math.round(x); y = Math.round(y);
    if (x < 0 || y < 0 || x >= SIZE || y >= SIZE) return;
    const i = (y * SIZE + x) * 4;
    const oldAlpha = pixels[i + 3] / 255;
    const nextAlpha = alpha + oldAlpha * (1 - alpha);
    if (nextAlpha <= 0) return;
    for (let c = 0; c < 3; c++) pixels[i + c] = clamp((color[c] * alpha + pixels[i + c] * oldAlpha * (1 - alpha)) / nextAlpha);
    pixels[i + 3] = clamp(nextAlpha * 255);
  };
  const disc = (cx, cy, radius, color, alpha = 1) => {
    const r = Math.ceil(radius);
    for (let y = Math.floor(cy - r); y <= Math.ceil(cy + r); y++) {
      for (let x = Math.floor(cx - r); x <= Math.ceil(cx + r); x++) {
        const d = Math.hypot(x - cx, y - cy);
        if (d <= radius) set(x, y, color, alpha * Math.min(1, radius + 0.5 - d));
      }
    }
  };
  const ring = (cx, cy, rx, ry, rotation, width, phase) => {
    const steps = 1100;
    const cos = Math.cos(rotation), sin = Math.sin(rotation);
    for (let i = 0; i < steps; i++) {
      const t = i / steps * Math.PI * 2;
      const x = rx * Math.cos(t), y = ry * Math.sin(t);
      const px = cx + x * cos - y * sin, py = cy + x * sin + y * cos;
      disc(px, py, width / 2 + 5, orbitColor(t + phase), 0.10);
      disc(px, py, width / 2, orbitColor(t + phase), 0.96);
    }
  };

  // Rounded dark tile with a subtle diagonal gradient.
  const radius = 112;
  for (let y = 0; y < SIZE; y++) {
    for (let x = 0; x < SIZE; x++) {
      const dx = Math.max(radius - x, 0, x - (SIZE - 1 - radius));
      const dy = Math.max(radius - y, 0, y - (SIZE - 1 - radius));
      if (Math.hypot(dx, dy) > radius) continue;
      const t = (x + y) / (SIZE * 2);
      set(x, y, mix([23, 27, 49], [9, 10, 18], t));
    }
  }
  // Inner border.
  for (let i = 0; i < 1600; i++) {
    const t = i / 1600 * Math.PI * 2;
    const x = 256 + 238 * Math.cos(t), y = 256 + 238 * Math.sin(t);
    if (x > 30 && x < 482 && y > 30 && y < 482) set(x, y, [43, 48, 72], 0.8);
  }
  ring(256, 256, 164, 70, -28 * Math.PI / 180, 18, 0);
  ring(256, 256, 164, 70, 38 * Math.PI / 180, 18, 1.4);
  ring(256, 256, 164, 70, 98 * Math.PI / 180, 18, 2.8);
  disc(256, 256, 66, [237, 240, 255]);
  disc(256, 256, 57, [11, 13, 23]);
  disc(256, 256, 21, purple);
  for (const [x, y] of [[256, 90], [422, 256], [256, 422], [90, 256]]) disc(x, y, 14, [237, 240, 255]);
  return pixels;
}

function resize(source, size) {
  const output = Buffer.alloc(size * size * 4);
  const factor = SIZE / size;
  for (let y = 0; y < size; y++) {
    for (let x = 0; x < size; x++) {
      const sums = [0, 0, 0, 0]; let count = 0;
      const x0 = Math.floor(x * factor), x1 = Math.ceil((x + 1) * factor);
      const y0 = Math.floor(y * factor), y1 = Math.ceil((y + 1) * factor);
      for (let sy = y0; sy < y1; sy++) for (let sx = x0; sx < x1; sx++) {
        const i = (sy * SIZE + sx) * 4;
        for (let c = 0; c < 4; c++) sums[c] += source[i + c];
        count++;
      }
      const i = (y * size + x) * 4;
      for (let c = 0; c < 4; c++) output[i + c] = clamp(sums[c] / count);
    }
  }
  return output;
}

const crcTable = Array.from({ length: 256 }, (_, n) => {
  let c = n;
  for (let k = 0; k < 8; k++) c = c & 1 ? 0xedb88320 ^ (c >>> 1) : c >>> 1;
  return c >>> 0;
});
function crc32(buffer) {
  let c = 0xffffffff;
  for (const byte of buffer) c = crcTable[(c ^ byte) & 0xff] ^ (c >>> 8);
  return (c ^ 0xffffffff) >>> 0;
}
function chunk(type, data) {
  const name = Buffer.from(type);
  const length = Buffer.alloc(4); length.writeUInt32BE(data.length);
  const checksum = Buffer.alloc(4); checksum.writeUInt32BE(crc32(Buffer.concat([name, data])));
  return Buffer.concat([length, name, data, checksum]);
}
function png(rgba, size) {
  const raw = Buffer.alloc((size * 4 + 1) * size);
  for (let y = 0; y < size; y++) {
    raw[y * (size * 4 + 1)] = 0;
    rgba.copy(raw, y * (size * 4 + 1) + 1, y * size * 4, (y + 1) * size * 4);
  }
  const header = Buffer.alloc(13);
  header.writeUInt32BE(size, 0); header.writeUInt32BE(size, 4);
  header[8] = 8; header[9] = 6; // 8-bit RGBA
  return Buffer.concat([
    Buffer.from([137, 80, 78, 71, 13, 10, 26, 10]),
    chunk('IHDR', header), chunk('IDAT', zlib.deflateSync(raw, { level: 9 })), chunk('IEND', Buffer.alloc(0)),
  ]);
}

const source = render();
for (const size of [192, 512]) {
  const target = path.join(root, 'src', `icon-${size}.png`);
  fs.writeFileSync(target, png(size === SIZE ? source : resize(source, size), size));
  console.log(`generated ${target}`);
}
