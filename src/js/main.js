/* main.js — игровой цикл, автосохранение и установка PWA. */
(function () {
  "use strict";
  const E = window.Engine, UI = window.UI;
  let last = performance.now(), saveAcc = 0;

  UI.initUI();

  function frame(now) {
    const dt = Math.max(0, (now - last) / 1000);
    last = now;
    try {
      E.tick(dt);
      UI.update();
      saveAcc += dt;
      if (saveAcc >= 10) {
        saveAcc = 0;
        E.save();
        const indicator = document.getElementById("saveIndicator");
        if (indicator) indicator.textContent = "сохранено";
      }
    } catch (error) {
      // Не даём одной ошибке рендера остановить игровой цикл.
      console.error(error);
    }
    requestAnimationFrame(frame);
  }
  requestAnimationFrame(frame);

  window.addEventListener("beforeunload", () => E.save());
  document.addEventListener("visibilitychange", () => { if (document.hidden) E.save(); else last = performance.now(); });

  window.addEventListener("beforeinstallprompt", (event) => {
    event.preventDefault();
    window.deferredPwaPrompt = event;
    const button = document.getElementById("installPwa");
    if (button) button.classList.remove("hidden");
  });
  window.addEventListener("appinstalled", () => {
    window.deferredPwaPrompt = null;
    const button = document.getElementById("installPwa");
    if (button) button.classList.add("hidden");
    UI.toast("Revolution Idle установлен на устройство");
  });
})();
