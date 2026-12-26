/* Build the single-file phone download and refresh the static download pages. */
const fs = require('node:fs');
const path = require('node:path');
const { spawnSync } = require('node:child_process');

const root = path.resolve(__dirname, '..');
const artifacts = path.join(root, 'artifacts');
const standalone = path.join(artifacts, 'standalone.html');
if (!fs.existsSync(standalone)) throw new Error('Run npm run build:win first to generate standalone.html');

const phone = path.join(artifacts, 'RevolutionIdle-Phone.html');
const phoneReadme = path.join(artifacts, 'README-PHONE.txt');
const phoneZip = path.join(artifacts, 'RevolutionIdle-Phone.zip');
fs.copyFileSync(standalone, phone);
fs.writeFileSync(phoneReadme,
  'Revolution Idle — fan-made prototype for phone\n\n' +
  'Open RevolutionIdle-Phone.html in Chrome, Safari or another mobile browser.\n' +
  'The file contains the game, styles, scripts and original geometric artwork; no installation or unpacking is needed.\n' +
  'Progress is saved locally by the browser. Achievements and automation settings are included in this prototype.\n' +
  'For installable PWA/offline use, host the contents of the PWA folder over HTTPS and use Add to Home Screen / Install app.\n' +
  'This is a fan-made prototype, not the original game or an exact copy. The achievement set is not the full original list.\n'
);
fs.rmSync(phoneZip, { force: true });
const zip = spawnSync('zip', ['-q', path.basename(phoneZip), path.basename(phone), path.basename(phoneReadme)], { cwd: artifacts, stdio: 'inherit' });
if (zip.error || zip.status !== 0) console.warn('Phone HTML was built; ZIP was not created because zip is unavailable.');

const pwa = path.join(artifacts, 'pwa');
const downloads = path.join(pwa, 'downloads');
fs.mkdirSync(downloads, { recursive: true });
fs.copyFileSync(phone, path.join(downloads, path.basename(phone)));
fs.copyFileSync(phoneReadme, path.join(downloads, path.basename(phoneReadme)));
const pwaZip = path.join(artifacts, 'revolution-idle-pwa.zip');
if (fs.existsSync(pwaZip)) fs.copyFileSync(pwaZip, path.join(downloads, path.basename(pwaZip)));
else console.warn('PWA ZIP is missing; run npm run build:pwa before build:phone for a complete download page.');

function downloadPage(prefix) {
  return `<!doctype html>
<html lang="ru">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="theme-color" content="#111216">
  <title>Скачать Revolution Idle на телефон</title>
  <style>
    *{box-sizing:border-box}body{margin:0;min-height:100vh;background:#111216;color:#edf0ff;font:16px/1.5 system-ui,-apple-system,"Segoe UI",sans-serif;display:grid;place-items:center;padding:20px}
    main{width:min(560px,100%);padding:24px;border:1px solid #34363d;border-radius:8px;background:#1b1d23}h1{font-size:25px;margin:0 0 8px}.subtitle{color:#a9adb7;margin:0 0 20px}.note{padding:12px;border-radius:5px;background:#141519;color:#c5c8d0;font-size:13px}
    a.button{display:block;margin:10px 0;padding:13px 16px;border-radius:5px;background:#65a9d8;color:#101820;text-decoration:none;font-weight:700;text-align:center}a.secondary{background:#292c33;color:#edf0ff;border:1px solid #41444d}small{display:block;color:#a9adb7;margin:6px 0 12px;font-size:12px}ol{padding-left:22px;color:#c5c8d0}li{margin:7px 0}
  </style>
</head>
<body><main>
  <h1>Скачать на телефон</h1>
  <p class="subtitle">Revolution Idle — fan-made прототип с достижениями и автоматизацией, не точная копия оригинальной игры.</p>
  <a class="button" href="${prefix}RevolutionIdle-Phone.html" download>Скачать HTML для телефона</a>
  <small>Один self-contained файл без распаковки.</small>
  <a class="button secondary" href="${prefix}RevolutionIdle-Phone.zip" download>Скачать HTML + инструкцию ZIP</a>
  <a class="button secondary" href="${prefix}revolution-idle-pwa.zip" download>Скачать PWA ZIP</a>
  <small>Для PWA нужен HTTPS-хостинг и «Установить приложение / На экран Домой».</small>
  <div class="note"><b>Как открыть HTML:</b><ol><li>Нажмите кнопку загрузки.</li><li>Откройте скачанный файл в мобильном браузере.</li><li>Прогресс сохраняется локально в браузере.</li></ol></div>
</main></body></html>`;
}
fs.writeFileSync(path.join(artifacts, 'index.html'), downloadPage(''));
fs.writeFileSync(path.join(pwa, 'download.html'), downloadPage('downloads/'));
console.log(`Phone HTML: ${phone} (${fs.statSync(phone).size} bytes)`);
console.log(`Phone ZIP: ${phoneZip}`);
console.log(`Download pages: ${path.join(artifacts, 'index.html')} and ${path.join(pwa, 'download.html')}`);
