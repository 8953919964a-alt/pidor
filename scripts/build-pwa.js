/* Build a self-contained, installable PWA folder and (when zip is available) a ZIP. */
const fs = require('node:fs');
const path = require('node:path');
const { spawnSync } = require('node:child_process');

const root = path.resolve(__dirname, '..');
const source = path.join(root, 'src');
const artifacts = path.join(root, 'artifacts');
const output = path.join(artifacts, 'pwa');
const archive = path.join(artifacts, 'revolution-idle-pwa.zip');

for (const required of ['index.html', 'style.css', 'manifest.webmanifest', 'sw.js', 'icon-192.png', 'icon-512.png', 'js/decimal.js', 'js/data.js', 'js/engine.js', 'js/ui.js', 'js/main.js']) {
  if (!fs.existsSync(path.join(source, required))) throw new Error(`Missing PWA asset: ${required}`);
}
fs.rmSync(output, { recursive: true, force: true });
fs.mkdirSync(output, { recursive: true });
fs.cpSync(source, output, { recursive: true });
fs.writeFileSync(path.join(output, 'README.txt'),
  'Revolution Idle — fan-made prototype with original code/interface/artwork.\n' +
  'This is not the original game and not an exact copy.\n' +
  'To install on a phone, serve this folder over HTTPS (or localhost during development),\n' +
  'open index.html in a browser, and choose Install app / Add to Home Screen.\n' +
  'Progress is stored locally in the browser. The service worker enables offline use after the first visit.\n'
);

fs.rmSync(archive, { force: true });
const result = spawnSync('zip', ['-qr', archive, '.'], { cwd: output, stdio: 'inherit' });
if (result.error || result.status !== 0) {
  console.warn('PWA folder was built; ZIP was not created because the zip command is unavailable.');
} else {
  console.log(`PWA folder: ${output}`);
  console.log(`PWA ZIP: ${archive}`);
}
