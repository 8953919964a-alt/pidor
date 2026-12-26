/* ============================================================
   ui.js — DOM,-rendering и обработчики фан-клона.
   ============================================================ */
(function (global) {
  "use strict";
  const E = global.Engine, D = E.D, G = E.G;
  const $ = (selector) => document.querySelector(selector);
  const $$ = (selector) => Array.from(document.querySelectorAll(selector));
  let activeTab = "revolution";
  let activeInf = "upgrades", activeEt = "milestones", activeDil = "upgrades";
  let activeAch = "all";
  let selectedPromo = 0, lastRender = 0, lastFast = 0, toastTimer = null;
  let achievementToastCount = -1;
  let tooltipTimer = null;

  function esc(value) { return String(value == null ? "" : value).replace(/[&<>"']/g, (c) => ({"&":"&amp;","<":"&lt;",">":"&gt;","\"":"&quot;","'":"&#39;"}[c])); }
  function fmt(v, p) { return E.fmt(v, p); }
  function int(v) { return E.fmtInt(v); }
  function pct(value, max) { const n = Number(value), d = Number(max); return d > 0 ? Math.max(0, Math.min(100, n / d * 100)) : 0; }
  function progress(value, max, cls) { return '<div class="progress-track ' + (cls || "") + '"><div class="progress-fill" style="width:' + pct(value, max) + '%"></div></div>'; }
  function cardTitle(title, tag) { return '<div class="card-title"><span>' + title + '</span>' + (tag ? '<span class="tag">' + tag + '</span>' : "") + '</div>'; }
  function lockPanel(icon, title, text) { return '<div class="lock-big">' + icon + '</div><h2>' + title + '</h2><p>' + text + '</p>'; }
  function button(label, action, id, extra) { return '<button data-action="' + action + '"' + (id != null ? ' data-id="' + esc(id) + '"' : "") + ' ' + (extra || "") + '>' + label + '</button>'; }

  // ---------- верхняя панель и вкладки ----------
  function updateTopbar() {
    const S = E.S;
    $("#scoreVal").textContent = fmt(S.score);
    $("#scoreRate").textContent = "+" + fmt(E.revolutionIncome()) + " /с";
    const inf = S._infUnlocked || S.infinities > 0 || S.ip.gt(0);
    const et = S._etUnlocked || S.eternities > 0;
    const ap = E.animalCount() > 0 || S.eternities >= 3;
    const dil = E.dilationUnlocked() || S.dp.gt(0) || S.maxScoreDil.gt(0);
    $("#ipBlock").classList.toggle("hidden", !inf);
    $("#infBlock").classList.toggle("hidden", !inf);
    $("#pmultBlock").classList.toggle("hidden", !(S.pMult.gt(1) || S.maxScore.gte("1e10")));
    $("#epBlock").classList.toggle("hidden", !et);
    $("#apBlock").classList.toggle("hidden", !ap);
    $("#dpBlock").classList.toggle("hidden", !dil);
    if (inf) { $("#ipVal").textContent = fmt(S.ip); $("#infVal").textContent = fmt(S.infinities); }
    if (S.pMult.gt(1) || S.maxScore.gte("1e10")) { $("#pmultVal").textContent = E.fmtX(S.pMult); $("#pexpVal").textContent = E.fmtPow(S.pExponent); }
    if (et) { $("#epVal").textContent = fmt(S.ep); $("#sigmaVal").textContent = int(S.eternities); }
    if (ap) { $("#apVal").textContent = int(S.ap.free); $("#rpVal").textContent = int(S.rp); }
    if (dil) $("#dpVal").textContent = fmt(S.dp);
    const achCount = E.achievementCount();
    $("#achTabCount").textContent = achCount + "/" + G.ACHIEVEMENTS.length;
    if (achievementToastCount < 0) achievementToastCount = achCount;
    else if (achCount > achievementToastCount) {
      achievementToastCount = achCount;
      toast("Новое достижение! Открыто " + achCount + "/" + G.ACHIEVEMENTS.length);
    }
    const tabState = { infinity:inf, eternity:et, dilation:dil };
    for (const id of Object.keys(tabState)) {
      const tab = document.querySelector('[data-tab="' + id + '"]');
      tab.classList.toggle("locked", !tabState[id]);
      const lock = tab.querySelector(".tab-lock"); if (lock) lock.textContent = tabState[id] ? "" : "🔒";
    }
    let status = "Новый запуск";
    if (S.activeChallenge) status = "IC" + S.activeChallenge + " · челлендж";
    else if (S.activeEC) status = "EC" + S.activeEC + "-" + S.activeECDifficulty;
    else if (S.inDilation) status = "Dilation активен";
    else if (S.eternities) status = "Eternity · Σ" + int(S.eternities);
    else if (S.infinities) status = "Infinity · ∞" + int(S.infinities);
    $("#runStatus").textContent = status;
    const t = Math.floor(S.runTime || 0);
    $("#runTime").textContent = Math.floor(t / 60) + ":" + String(t % 60).padStart(2, "0");
  }

  function showTab(id) {
    if (["revolution","infinity","eternity","dilation","achievements","automation"].indexOf(id) === -1) return;
    activeTab = id;
    $$(".tab").forEach((tab) => tab.classList.toggle("active", tab.dataset.tab === id));
    $$(".panel").forEach((panel) => panel.classList.toggle("active", panel.dataset.panel === id));
    lastRender = 0;
    renderActivePanel();
    updateTopbar();
  }

  // ---------- Revolution ----------
  function buildCircles() {
    const wrap = $("#circles"); wrap.innerHTML = "";
    G.CIRCLES.forEach((def, i) => {
      const card = document.createElement("div");
      card.className = "circle"; card.dataset.action = "buyCircle"; card.dataset.id = i;
      card.style.setProperty("--c", def.color);
      card.innerHTML = '<div class="ring"><div class="cmult">1</div></div>' +
        '<button class="asc hidden" data-action="ascend" data-id="' + i + '" title="Вознесение">A</button>' +
        '<div class="cname">' + esc(def.name) + '</div><div class="clvl"></div><div class="ccost"></div><div class="cstat"></div><div class="lock-label"></div>';
      wrap.appendChild(card);
    });
  }
  function updateCircles() {
    const cards = $("#circles").children;
    for (let i = 0; i < cards.length; i++) {
      const c = E.S.circles[i], card = cards[i], def = G.CIRCLES[i];
      card.classList.toggle("locked", !c.unlocked);
      card.classList.toggle("can-ascend", E.canAscend(i));
      card.querySelector(".cmult").textContent = c.unlocked ? fmt(c.mult) : "🔒";
      card.querySelector(".cname").textContent = def.name;
      card.querySelector(".clvl").textContent = c.unlocked ? "Ур. " + c.level + "/" + E.circleCap(i) + (c.asc ? " · A" + c.asc : "") : "Закрыт";
      card.querySelector(".ccost").textContent = c.unlocked ? "S " + fmt(E.nextCost(i)) : "Открой предыдущий цвет";
      const laps = E.num(E.circleLaps(i), 0);
      card.querySelector(".ring").style.setProperty("--spd", Math.max(.3, Math.min(20, laps > 0 ? 1 / laps : 20)) + "s");
      card.querySelector(".cstat").innerHTML = c.unlocked ? "Прирост: " + fmt(E.circleMultGain(i)) + "<br>Обороты: " + fmt(E.circleLaps(i)) + "/с" : "";
      card.querySelector(".lock-label").textContent = c.unlocked ? "" : "Нужно 5 уровней предыдущего";
      const asc = card.querySelector(".asc"); asc.classList.toggle("hidden", !E.canAscend(i)); asc.disabled = !E.canAscend(i);
    }
  }
  function renderRevSide() {
    const S = E.S, available = E.prestigeAvailable();
    $("#prestigeBtn").disabled = !available;
    $("#prestigeGain").classList.toggle("hidden", !available);
    if (available) {
      const gain = E.prestigeGain();
      $("#prestigeHint").textContent = "Престиж доступен. Бонусы сохранятся после сброса.";
      $("#prestigePMult").textContent = E.fmtX(gain.mult); $("#prestigePExp").textContent = E.fmtPow(gain.exp);
    } else $("#prestigeHint").textContent = "До престижа: " + fmt(S.maxScore) + " / 1e10 ⵙ";
    const canPromote = E.promoteAvailable();
    $("#promoteBtn").disabled = !canPromote;
    $("#promoList").innerHTML = G.PROMOTIONS.map((p, i) => '<div class="promo ' + (selectedPromo === i ? "sel" : "") + '" data-action="selectPromo" data-id="' + i + '"><b>' + p.icon + ' ' + esc(p.short) + '</b>Ур. ' + int(S.promotions[i]) + '<br>' + E.fmtX(E.promoBonus(i)) + '</div>').join("");
    $("#promoteBtn").textContent = canPromote ? "Промоция · +" + int(E.promotionXp()) + " ур." : "Промоция · P.Mult > 1000";
    const slow = E.slowdownUnlocked();
    $("#slowdownInfo").textContent = slow ? "Slowdown: " + int(S.slowdown) + ". Нужны обороты >10 у всех открытых цветов." : "Откроется после покупки первого животного.";
    $("#slowdownBtn").disabled = !E.canSlowdown(); $("#speedupBtn").disabled = S.slowdown <= 0;
    let product = new D(1); for (const c of S.circles) if (c.unlocked) product = product.mul(c.mult);
    const lines = [
      ["Всего множителей", E.fmtX(product)], ["Общий показатель", E.fmtPow(E.gCommonExponent())],
      ["Скорость оборотов", E.fmtX(E.gLapSpeed())], ["Сила вознесения", E.fmtX(E.gAscPower())],
      ["Прирост множителя", E.fmtX(E.gMultGain())], ["Сила генератора", E.fmt(S.generatorPower)],
    ];
    $("#revStats").innerHTML = cardTitle("Статистика") + lines.map((x) => '<div class="stat-line"><span>' + x[0] + '</span><span>' + x[1] + '</span></div>').join("");
  }

  // ---------- Infinity ----------
  function infinitySide() {
    const S = E.S, available = E.infinityAvailable(), challenge = S.activeChallenge;
    const threshold = E.log10(E.dec("1.79e308")), current = Math.max(0, E.log10(S.maxScore));
    const gain = E.ipGainFormula();
    return '<div class="card">' + cardTitle("Infinity", "1.79e308 ⵙ") +
      '<p class="hint">' + (challenge ? "Челлендж IC" + challenge + ": достигни порога и нажми Infinity, чтобы завершить его." : "Получай IP и ∞. IP тратится на дерево, генераторы и звёзды.") + '</p>' +
      progress(current, threshold) + '<div class="hint">' + fmt(S.maxScore) + " / 1.79e308 ⵙ</div>" +
      '<div class="gain-grid"><div>Прирост IP<br><b>' + fmt(gain) + '</b></div><div>Текущий ∞<br><b>' + int(S.infinities) + '</b></div></div>' +
      '<button class="bigbtn ' + (challenge ? "break" : "") + '" data-action="infinity" ' + (available ? "" : "disabled") + '>' + (available ? (challenge ? "Завершить IC" + challenge : "Infinity! +" + fmt(gain) + " IP") : "Infinity заблокирован") + '</button></div>' +
      '<div class="card stats-card">' + cardTitle("Текущий запуск") +
      '<div class="stat-line"><span>Время Infinity</span><span>' + E.fmtTime(S.infinityTime) + '</span></div>' +
      '<div class="stat-line"><span>Лучшее Infinity</span><span>' + (S.fastestInf ? E.fmtTime(S.fastestInf) : "—") + '</span></div>' +
      '<div class="stat-line"><span>Сумма времени IC</span><span>' + E.fmtTime(S.challengeTimeSum) + '</span></div>' +
      '<div class="stat-line"><span>Break Infinity</span><span>' + (S.broken ? "включен" : (S.canBreak ? "доступен" : "закрыт")) + '</span></div></div>';
  }
  function renderIU() {
    const S = E.S;
    let html = '<div class="section-title"><span>Infinity Upgrades <small>42 узла</small></span><small>IP: ' + fmt(S.ip) + '</small></div><div class="iu-grid">';
    for (const def of G.IU) {
      const bought = E.iuBought(def.id), available = E.iuAvailable(def.id), cost = E.iuCost(def.id), afford = S.ip.gte(cost);
      const cls = bought ? "bought" : (!available ? "locked" : (afford ? "afford" : ""));
      html += '<div class="iu ' + cls + '" data-action="buyIU" data-id="' + def.id + '"><div class="code">' + def.id + '</div><div class="nm">' + esc(def.name) + '</div><div class="eff">' + esc(def.desc) + '</div><div class="cost">' + (bought && !def.repeat ? "КУПЛЕНО" : "IP " + fmt(cost)) + '</div>' + (def.repeat && bought ? '<div class="lvl">Ур. ' + int(E.iuLevel(def.id)) + '</div>' : "") + '</div>';
    }
    return html + "</div>";
  }
  function renderGenerators() {
    const S = E.S;
    let html = '<div class="section-title"><span>Генераторы <small>GP × прирост множителя</small></span><small>GP: ' + fmt(S.generatorPower) + ' · показатель ^' + fmt(E.gGenExponent()) + '</small></div><div class="grid-cards">';
    G.GENERATORS.forEach((def, i) => {
      const g = S.generators[i], unlocked = E.genUnlocked(i), cost = E.genCost(i), afford = S.ip.gte(cost);
      html += '<div class="generator-card ' + (unlocked ? (afford ? "afford" : "") : "locked") + '"><h3>' + def.name + ' <small>· куплено ' + int(g.bought) + '</small></h3><div class="amount">Количество: ' + fmt(g.amount) + '</div><p>Интервал ×2 за каждую покупку. ' + (i === 0 ? "G1 производит GP." : "G" + (i + 1) + " производит G" + i + ".") + '</p><div class="cost">' + (unlocked ? "IP " + fmt(cost) : "🔒 Открой предыдущий генератор") + '</div>' + (unlocked ? button("Купить", "buyGen", i) : "") + '</div>';
    });
    return html + "</div>";
  }
  function renderChallenges() {
    const S = E.S;
    let html = '<div class="section-title"><span>Infinity Challenges <small>9 челленджей</small></span><small>' + int(S.challenges.filter((c) => c.done).length) + '/9</small></div><div class="grid-cards two">';
    for (const ch of G.CHALLENGES) {
      const st = S.challenges[ch.id - 1], active = S.activeChallenge === ch.id;
      html += '<div class="challenge-card ' + (st.done ? "done" : "") + (active ? " active" : "") + '"><h3>IC' + ch.id + ' · ' + esc(ch.name) + '</h3><div class="handicap">⚠ ' + esc(ch.handicap) + '</div><div class="reward">✓ ' + esc(ch.reward) + '</div>' + (st.done ? '<div class="time">Лучшее: ' + E.fmtTime(st.time) + '</div>' : "") + (active ? button("Выйти без награды", "exitChallenge", ch.id) : button("Войти", "enterChallenge", ch.id, (!E.iuBought("7;1") || S.activeChallenge) ? "disabled" : "")) + '</div>';
    }
    html += "</div>";
    if (S.canBreak) html += '<div class="card" style="margin-top:12px">' + cardTitle("Break Infinity", S.broken ? "включен" : "доступен") + '<p class="hint">После всех 9 челленджей IP растёт дальше порога 1.79e308. Каждые дополнительные e308 дают ×10 IP.</p>' + button(S.broken ? "Исправить Infinity" : "Сломать Infinity", "toggleBreak") + '</div>';
    return html;
  }
  function renderStars() {
    const S = E.S;
    if (!E.starsUnlocked()) return '<div class="locked-panel">' + lockPanel("⭐", "Звёзды закрыты", "Купи узел 21;1 «Падающая звезда» за 1e33 IP в дереве улучшений.") + '</div>';
    let html = '<div class="star-hero"><div class="star-icon">★</div><div><h3>Звёзды и стардуст</h3><p>Звёзд: <b>' + int(S.stars.count) + '</b> · база ' + fmt(E.starBase()) + ' · показатель ^' + fmt(E.starExp()) + '<br>Стардуст: <b>' + fmt(S.stars.dust) + '</b> (+' + fmt(E.starDustPerSec()) + '/с)</p></div></div>';
    const cost = E.starCost();
    html += '<div class="card" style="margin-top:11px">' + cardTitle("Купить звезду", fmt(cost) + " IP") + '<p class="hint">Каждая звезда увеличивает базу на 0.275 и показатель на 0.05.</p>' + button("Купить звезду", "buyStar", null, S.ip.gte(cost) ? "" : "disabled") + '</div>';
    const ups = [
      ["generators","Следующий генератор","Каждый уровень открывает следующий генератор (макс. G10).",9],
      ["infGain","Прирост Infinity","+1× к приросту IP за уровень, без ограничения.",null],
      ["expBox","Сила exponential box","+0.01 к общему показателю за уровень (макс. +0.5).",50],
      ["passive","Пассивные ∞","IU 18;1 быстрее на ×1.05 за уровень (макс. ×62.62).",85],
    ];
    html += '<div class="card" style="margin-top:11px">' + cardTitle("Stardust Upgrades") ;
    for (const [key,name,desc,max] of ups) {
      const level = S.stars.up[key] || 0, uc = E.starUpgradeCost(key), maxed = max != null && level >= max;
      html += '<div class="star-row"><div class="grow"><div class="name">' + name + ' · ур. ' + int(level) + (max != null ? '/' + max : "") + '</div><div class="desc">' + desc + '</div><div class="cost">Стардуст: ' + fmt(uc) + '</div></div>' + button(maxed ? "Max" : "Купить", "buyStarUp", key, maxed || !S.stars.dust.gte(uc) ? "disabled" : "") + '</div>';
    }
    return html + "</div>";
  }
  function renderInfinity() {
    const unlocked = E.S._infUnlocked || E.S.infinities > 0 || E.S.ip.gt(0);
    $("#infinityLocked").classList.toggle("hidden", unlocked); $("#infinityContent").classList.toggle("hidden", !unlocked);
    if (!unlocked) { $("#infinityLocked").innerHTML = lockPanel("∞", "Бесконечность закрыта", "Достигни 1.79e308 ⵙ. После первого Infinity откроются дерево улучшений, генераторы, челленджи и звёзды."); return; }
    $("#infinitySide").innerHTML = infinitySide();
    if (activeInf === "upgrades") $("#infContent").innerHTML = renderIU();
    else if (activeInf === "generators") $("#infContent").innerHTML = renderGenerators();
    else if (activeInf === "challenges") $("#infContent").innerHTML = renderChallenges();
    else $("#infContent").innerHTML = renderStars();
  }

  // ---------- Eternity ----------
  function eternitySide() {
    const S = E.S, available = E.eternityAvailable();
    return '<div class="card">' + cardTitle("Eternity", "1.79e308 IP") + '<p class="hint">Первая вечность даёт 1 EP и 1 Σ. Сбрасывает Infinity и lower-слои, сохраняет зоопарк, Lab и EC.</p><div class="gain-grid"><div>EP<br><b>' + fmt(S.ep) + '</b></div><div>Σ<br><b>' + int(S.eternities) + '</b></div></div><div class="hint">Прирост за вечность: <b>' + fmt(E.epGainFormula()) + ' EP</b></div><button class="bigbtn eternity" data-action="eternity" ' + (available ? "" : "disabled") + '>' + (available ? "Eternity!" : "Нужно 1.79e308 IP") + '</button></div>' +
      '<div class="card stats-card">' + cardTitle("Постоянный прогресс") + '<div class="stat-line"><span>Животные</span><span>' + int(E.animalCount()) + '/81</span></div><div class="stat-line"><span>EC пройдено</span><span>' + int(E.completedEC()) + '/60</span></div><div class="stat-line"><span>Supernova</span><span>' + int(S.supernovae) + '</span></div><div class="stat-line"><span>RP</span><span>' + int(S.rp) + '</span></div></div>';
  }
  function renderMilestones() {
    const S = E.S;
    let html = '<div class="section-title"><span>Вехи вечности <small>Σ = ' + int(S.eternities) + '</small></span></div><div class="milestone-list">';
    for (const m of G.ETERNITY_MILESTONES) {
      const done = S.eternities >= m.sigma;
      html += '<div class="milestone ' + (done ? "done" : "") + '"><div class="m-ic">' + (done ? "✓" : m.sigma) + '</div><div class="m-tx">' + esc(m.name) + '<small>' + esc(m.reward) + '</small></div><div class="m-state">' + (done ? "открыто" : m.sigma + " Σ") + '</div></div>';
    }
    html += '</div><div class="section-title" style="margin-top:16px"><span>Бонусы вечности</span></div><div class="grid-cards three">' +
      '<div class="card"><b>Mult gain</b><p class="hint">×' + fmt(E.eternityBonus("mult")) + '</p></div><div class="card"><b>Lap speed</b><p class="hint">×' + fmt(E.eternityBonus("lap")) + '</p></div><div class="card"><b>Asc. power</b><p class="hint">×' + fmt(E.eternityBonus("asc")) + '</p></div><div class="card"><b>Infinity gain</b><p class="hint">×' + fmt(E.eternityBonus("infinity")) + '</p></div><div class="card"><b>Generator power</b><p class="hint">×' + fmt(E.eternityBonus("gen")) + '</p></div><div class="card"><b>Stardust</b><p class="hint">×' + fmt(E.eternityBonus("dust")) + '</p></div></div>';
    html += '<div class="section-title" style="margin-top:16px"><span>Вехи животных</span></div><div class="milestone-list">';
    for (const m of G.ANIMAL_MILESTONES) { const done = E.animalCount() >= m.count; html += '<div class="milestone ' + (done ? "done" : "") + '"><div class="m-ic">' + (done ? "✓" : m.count) + '</div><div class="m-tx">' + esc(m.name) + '<small>' + esc(m.reward) + '</small></div><div class="m-state">' + (done ? "открыто" : m.count + " animals") + '</div></div>'; }
    return html + "</div>";
  }
  function renderAnimals() {
    const S = E.S;
    if (S.eternities < 3) return '<div class="locked-panel">' + lockPanel("🐾", "Зоопарк закрыт", "Добейся 3 Σ, чтобы открыть зоопарк и Animal Points.") + '</div>';
    let html = '<div class="section-title"><span>Зоопарк <small>' + int(E.animalCount()) + '/81 животных</small></span><small>Свободно AP: <b>' + int(S.ap.free) + '</b></small></div>';
    html += '<div class="animal-toolbar"><div class="grow hint">AP можно купить за EP, IP или ⵙ. Все 81 животное нужно для Dilation.</div>' + button("Respec", "respecAnimals", null, E.animalCount() ? "" : "disabled") + '</div><div class="grid-cards three" style="margin-bottom:12px">';
    for (const resource of ["ep","ip","score"]) {
      const cost = E.apCost(resource), wallet = resource === "score" ? S.score : S[resource];
      html += '<div class="card"><b>AP за ' + (resource === "score" ? "ⵙ" : resource.toUpperCase()) + '</b><p class="hint">Куплено: ' + int(S.ap[resource]) + '<br>Цена: ' + fmt(cost) + '</p>' + button("купить AP", "buyAP", resource, wallet.gte(cost) ? "" : "disabled") + '</div>';
    }
    html += '</div><div class="animal-grid">';
    for (const a of G.ANIMALS) {
      const owned = E.ownsAnimal(a.id), afford = S.ap.free >= a.cost;
      html += '<div class="animal ' + (owned ? "owned" : (afford ? "" : "locked")) + '" data-action="buyAnimal" data-id="' + a.id + '">' + (owned ? '<span class="owned-mark">✓</span>' : "") + '<span class="emoji">' + a.emoji + '</span><span class="aname">' + esc(a.name) + '</span><span class="aeffect">' + esc(a.effect) + '</span><span class="acost">' + (owned ? "куплено" : a.cost + " AP") + '</span></div>';
    }
    return html + "</div>";
  }
  function renderLab() {
    const S = E.S;
    if (!E.labUnlocked()) return '<div class="locked-panel">' + lockPanel("⚗", "Лаборатория закрыта", "Купи 7 животных в зоопарке, чтобы открыть лабораторию.") + '</div>';
    let html = '<div class="section-title"><span>Лаборатория <small>RP: ' + int(S.rp) + ' · уровень ' + int(S.lab.level) + '</small></span><small>LP/с: ' + fmt(E.labPerSec()) + '</small></div>';
    html += '<div class="lab-settings">';
    for (const [key,name] of [["base","Base"],["mult","Mult"],["power","Power"]]) html += '<div class="lab-setting"><div>' + name + '</div><div class="setting-value">' + int(S.lab.settings[key]) + '</div><div class="hint">+' + (key === "base" ? "0.20" : key === "mult" ? "0.50" : "0.01") + ' за уровень</div><div class="cost">EP ' + fmt(E.labCost(key)) + '</div>' + button("Купить", "buyLabSetting", key, S.ep.gte(E.labCost(key)) ? "" : "disabled") + '</div>';
    html += '</div><div class="lab-flask"><div class="flask-icon">⚗</div><h3>Колба laboratory</h3><p>LP: ' + fmt(S.lab.lp) + ' / ' + fmt(E.labFlaskRequirement()) + ' · следующая RP</p>' + progress(E.num(S.lab.lp), E.num(E.labFlaskRequirement())) + '</div>';
    html += '<div class="section-title" style="margin-top:15px"><span>RP улучшения <small>бесплатные уровни: ' + int(Math.max(0, E.labLevel("ip") - S.lab.upgrades.ip)) + '</small></span>' + button("Respec Lab", "respecLab") + '</div><div class="grid-cards two">';
    for (const def of G.LAB_UPGRADES) {
      const level = E.labLevel(def.key), bought = S.lab.upgrades[def.key] || 0;
      html += '<div class="lab-card ' + (S.rp >= 1 ? "afford" : "") + '"><h3>' + def.name + ' <small>· куплено ' + int(bought) + '</small></h3><p>' + esc(def.desc) + '</p><div class="cost">Эффективный уровень: ' + int(level) + '</div>' + button("+1 уровень · 1 RP", "buyLab", def.key, S.rp >= 1 ? "" : "disabled") + '</div>';
    }
    return html + "</div>";
  }
  function renderEC() {
    const S = E.S;
    if (S.eternities < 8) return '<div class="locked-panel">' + lockPanel("EC", "Eternity Challenges закрыты", "Добейся 8 Σ. Каждый EC имеет 6 difficulties и даёт 1 бесплатный AP за прохождение.") + '</div>';
    let html = '<div class="section-title"><span>Eternity Challenges <small>' + int(E.completedEC()) + '/60</small></span><small>Цель — достижение ⵙ</small></div><div class="grid-cards two">';
    for (const def of G.EC) {
      const active = S.activeEC === def.id;
      html += '<div class="ec-card"><h3>EC' + def.id + ' · ' + esc(def.name) + '</h3><div class="ec-stat">' + esc(def.stat) + '</div><div class="difficulty-row">';
      for (let d = 1; d <= 6; d++) {
        const cell = S.ec[def.id - 1][d - 1], unlocked = E.ecUnlocked(def.id, d), isActive = active && S.activeECDifficulty === d;
        html += '<button class="' + (cell.done ? "done" : "") + (isActive ? " active" : "") + '" data-action="enterEC" data-id="' + def.id + '" data-difficulty="' + d + '" ' + (!unlocked && !cell.done && !isActive ? "disabled" : "") + '>' + d + (cell.done ? " ✓" : "") + '</button>';
      }
      html += '</div>';
      const d = active ? S.activeECDifficulty : 1, target = E.ecTarget(def.id, d), reward = def.rewards[d - 1];
      html += '<div class="ec-target">Цель: ' + fmt(target) + ' ⵙ</div><div class="ec-reward">Награда: ' + esc(def.rewardText) + ' ' + fmt(reward) + '</div>';
      if (active) html += '<p class="hint">Текущий максимум: ' + fmt(S.maxScore) + '</p>' + progress(E.log10(S.maxScore), E.log10(target)) + button("Получить награду", "completeEC", null, E.ecReady(def.id, d) ? "" : "disabled") + button("Выйти", "exitEC");
      html += '</div>';
    }
    return html + "</div>";
  }
  function renderSupernova() {
    const S = E.S;
    if (!E.supernovaUnlocked()) return '<div class="locked-panel">' + lockPanel("✹", "Supernova закрыта", "Пройди 8 Eternity Challenges, чтобы открыть Supernova.") + '</div>';
    const cost = E.supernovaCost(), ready = S.maxScore.gte(cost);
    return '<div class="supernova-hero"><div class="sn-icon">✹</div><h2>Supernova</h2><p class="hint">Supernova: <b>' + int(S.supernovae) + '</b><br>Требование: <b>' + fmt(cost) + ' ⵙ</b></p>' + progress(E.log10(S.maxScore), E.log10(cost)) + '<button class="bigbtn eternity" data-action="supernova" ' + (ready ? "" : "disabled") + ' style="margin-top:15px">' + (ready ? "Go Supernova" : "Нужно больше ⵙ") + '</button></div><div class="grid-cards" style="margin-top:12px"><div class="card"><b>+0.50×</b><p class="hint">бонус mult gain за Supernova</p></div><div class="card"><b>+0.40×</b><p class="hint">база звезды</p></div><div class="card"><b>×2</b><p class="hint">база Lab</p></div><div class="card"><b>×3</b><p class="hint">прирост EP</p></div><div class="card"><b>+2 AP</b><p class="hint">за каждую Supernova</p></div></div>';
  }
  function renderEternity() {
    const S = E.S, unlocked = S._etUnlocked || S.eternities > 0;
    $("#eternityLocked").classList.toggle("hidden", unlocked); $("#eternityContent").classList.toggle("hidden", !unlocked);
    if (!unlocked) { $("#eternityLocked").innerHTML = lockPanel("Σ", "Вечность закрыта", "Накопи 1.79e308 IP и нажми Eternity. После первого сброса откроются вехи и зоопарк."); return; }
    $("#etSide").innerHTML = eternitySide();
    if (activeEt === "milestones") $("#etContent").innerHTML = renderMilestones();
    else if (activeEt === "animals") $("#etContent").innerHTML = renderAnimals();
    else if (activeEt === "lab") $("#etContent").innerHTML = renderLab();
    else if (activeEt === "ec") $("#etContent").innerHTML = renderEC();
    else $("#etContent").innerHTML = renderSupernova();
  }

  // ---------- Dilation ----------
  function dilationSide() {
    const S = E.S;
    let html = '<div class="card">' + cardTitle("Dilation", S.inDilation ? "активен" : "ожидание") + '<p class="hint">Вход начинает новый Eternity с штрафами. Выход сохраняет максимальный ⵙ Dilation для дохода DP.</p><div class="gain-grid"><div>DP<br><b>' + fmt(S.dp) + '</b></div><div>DP/с<br><b>' + fmt(E.dpIncome()) + '</b></div></div><div class="hint">Макс. Dilation ⵙ: <b>' + fmt(S.maxScoreDil) + '</b></div><button class="bigbtn dilation" data-action="dilation-toggle">' + (S.inDilation ? "Выйти и Eternity" : "Go Dilation") + '</button></div>';
    html += '<div class="card stats-card">' + cardTitle("Штрафы Dilation") + '<div class="stat-line"><span>Common Exponent</span><span>/ ' + fmt(1 + 24 / (1 + (S.du[1] || 0))) + '</span></div><div class="stat-line"><span>Gen Exponent</span><span>/ ' + fmt(1 + 999 / (1 + (S.du[1] || 0))) + '</span></div><div class="stat-line"><span>Star Exponent</span><span>/ ' + fmt(1 + 99 / (1 + (S.du[1] || 0))) + '</span></div><div class="stat-line"><span>Asc. Power</span><span>^' + fmt(1 - Math.pow(.9, 1 + (S.du[1] || 0))) + '</span></div><div class="stat-line"><span>IP gain</span><span>^' + fmt(1 - Math.pow(.99, 1 + (S.du[1] || 0))) + '</span></div></div>';
    return html;
  }
  function renderDU() {
    const S = E.S;
    let html = '<div class="section-title"><span>Dilation Upgrades <small>9 улучшений</small></span><small>DP: ' + fmt(S.dp) + '</small></div><div class="grid-cards two">';
    for (const def of G.DILATION) {
      const level = S.du[def.id] || 0, cost = E.duCost(def.id), afford = S.dp.gte(cost);
      html += '<div class="du-card ' + (afford ? "afford" : "") + '"><h3>DU' + def.id + ' · ' + esc(def.name) + ' <small>ур. ' + int(level) + '</small></h3><p>' + esc(def.desc) + '</p><div class="hint">База ' + esc(def.base) + ' · за уровень ' + esc(def.per) + '</div><div class="cost">DP ' + fmt(cost) + '</div>' + button("Купить уровень", "buyDU", def.id, afford ? "" : "disabled") + '</div>';
    }
    return html + "</div>";
  }
  function renderTree() {
    const S = E.S;
    if (!E.dilationTreeUnlocked()) return '<div class="locked-panel">' + lockPanel("⌘", "Dilation Tree закрыт", "Пройди 50 Eternity Challenges (первые 5 difficulties всех 10 EC).") + '</div>';
    let html = '<div class="section-title"><span>Dilation Tree <small>DTP: ' + int(S.dtp) + '</small></span><small>DP: ' + fmt(S.dp) + '</small></div><div class="animal-toolbar">' + button("Buy DTP · " + fmt(E.dtpCost()) + " DP", "buyDTP", null, S.dp.gte(E.dtpCost()) ? "" : "disabled") + button("Respec Tree", "respecTree") + '</div><div class="tree-wrap"><div class="tree-center">' + treeNode(G.DILATION_TREE[0]) + '</div><div class="tree-branches">';
    for (const axis of ["Top","Middle","Bottom"]) {
      html += '<div class="tree-branch ' + axis.toLowerCase() + '"><h3>' + axis + '</h3>';
      for (const def of G.DILATION_TREE.filter((x) => x.axis === axis)) html += treeNode(def);
      html += '</div>';
    }
    return html + '</div></div>';
  }
  function treeNode(def) {
    const level = E.dtLevel(def.id), unlocked = !def.requires || E.dtLevel(def.requires) > 0, maxed = level >= def.max;
    return '<div class="tree-node ' + (maxed ? "maxed" : "") + (unlocked ? "" : " locked") + '" data-action="buyDTU" data-id="' + def.id + '" title="' + esc(def.desc) + '"><span class="tn-name">' + def.axis + '-' + def.index + '</span><span class="tn-level">' + int(level) + '/' + def.max + '</span><small>' + esc(def.name) + '</small></div>';
  }
  function renderDilation() {
    const unlocked = E.dilationUnlocked();
    $("#dilationLocked").classList.toggle("hidden", unlocked); $("#dilationContent").classList.toggle("hidden", !unlocked);
    if (!unlocked) { $("#dilationLocked").innerHTML = lockPanel("⌛", "Временной закрыт", "Купи всех 81 животных в зоопарке. Сейчас куплено " + int(E.animalCount()) + "/81."); return; }
    $("#dilSide").innerHTML = dilationSide();
    $("#dilContent").innerHTML = activeDil === "upgrades" ? renderDU() : renderTree();
  }

  // ---------- achievements and automation ----------
  function achievementValue(def, value, done) {
    const booleanTypes = ["flag","blue","white","automation","iu","challenge","autoPrestige","dilation","allAscended","backwards"];
    if (booleanTypes.indexOf(def.type) !== -1) return done ? "✓" : "—";
    if (def.unit === "seconds") return value ? E.fmtTime(value) : "—";
    if (typeof value === "number" && ["ascensions","prestiges","promotions","playTime","infinities","promotionMax","allPromotions","animals","slowdowns","ec","rp","supernovae","du","achievementCount","generatorBought"].indexOf(def.type) !== -1) return int(value);
    return fmt(value);
  }
  function renderAchievements() {
    const all = G.ACHIEVEMENTS, count = E.achievementCount();
    const next = all.find((def) => !E.S.achievements[def.id]);
    $("#achievementSummary").innerHTML = '<div class="card achievement-hero"><div><div class="section-title"><span>Открыто достижений</span><small>' + count + ' / ' + all.length + '</small></div><div class="achievement-big">' + count + '<small>/' + all.length + '</small></div>' + progress(count, all.length) + '</div><div class="achievement-bonuses"><div><b>×' + fmt(E.achievementMultBonus()) + '</b><span>Mult Gain</span></div><div><b>×' + fmt(E.achievementGeneratorBonus()) + '</b><span>Generators</span></div><div><b>' + (next ? '#' + next.id : '✓') + '</b><span>' + (next ? 'следующее' : 'все открыты') + '</span></div></div></div>';
    const list = all.filter((def) => activeAch === "all" || (activeAch === "complete" ? E.S.achievements[def.id] : !E.S.achievements[def.id]));
    let html = "";
    for (const def of list) {
      const done = !!E.S.achievements[def.id], p = E.achievementProgress(def);
      const booleanRow = ["flag","blue","white","automation","iu","challenge","autoPrestige","dilation","allAscended","backwards"].indexOf(def.type) !== -1;
      html += '<div class="achievement-row ' + (done ? "done" : "") + '"><div class="ach-index">' + (done ? "✓" : def.id) + '</div><div class="ach-body"><div class="ach-title"><b>' + def.id + '. ' + esc(def.name) + '</b><span class="ach-reward">' + esc(def.reward || "Прогресс") + '</span></div><p>' + esc(def.description) + '</p>' + (booleanRow ? '' : progress(p.ratio, 1) + '<div class="ach-numbers">' + achievementValue(def, p.current, done) + ' / ' + achievementValue(def, p.target, done) + '</div>') + '</div><div class="ach-state">' + (done ? "открыто" : "в процессе") + '</div></div>';
    }
    $("#achContent").innerHTML = html || '<div class="locked-panel"><p>В этой категории пока нет достижений.</p></div>';
  }
  function renderAutomation() {
    const S = E.S, settings = S.autoSettings;
    const unlocked = G.AUTOMATIONS.filter((def) => E.autoUnlocked(def.key)).length;
    let html = '<div class="card automation-hero">' + cardTitle("Автоматизации", unlocked + ' / ' + G.AUTOMATIONS.length + ' открыто') + '<p class="hint">Авто-покупка и вознесение работают в Revolution. Сбросы выполняются не более одного за проход автоматики.</p></div><div class="automation-grid">';
    for (const def of G.AUTOMATIONS) {
      const open = E.autoUnlocked(def.key), on = !!S.auto[def.key];
      html += '<div class="automation-card ' + (open ? (on ? "enabled" : "") : "locked") + '"><label class="auto-toggle"><input type="checkbox" data-auto="' + def.key + '" ' + (on && open ? "checked" : "") + ' ' + (open ? "" : "disabled") + '><span><b>' + esc(def.name) + '</b><small>' + esc(def.description) + '</small></span></label><div class="auto-unlock">' + (open ? (on ? "включено" : "доступно") : "🔒 " + esc(def.unlock)) + '</div></div>';
    }
    html += '</div><div class="section-title automation-settings-title"><span>Параметры автоматики</span><small>изменения сохраняются</small></div><div class="automation-settings">';
    const rows = [
      {key:"buyAmount",label:"Авто-покупка цветов",kind:"select",options:[["1","×1"],["10","×10"],["100","×100"],["max","Max"]]},
      {key:"autoPrestigeMult",label:"Мин. P.Mult для авто-престижа",kind:"text"},
      {key:"autoPrestigeTime",label:"Мин. время для авто-престижа (с, 0 — выкл.)",kind:"number"},
      {key:"autoPromoteMult",label:"Мин. P.Mult для авто-промоции",kind:"text"},
      {key:"autoPromoteLevels",label:"Мин. уровень промоции",kind:"number"},
      {key:"autoPromoteOrder",label:"Порядок промоций (1–4)",kind:"text"},
      {key:"autoInfinityIP",label:"Мин. прирост IP для авто-Infinity",kind:"text"},
      {key:"autoInfinityTime",label:"Мин. время Infinity (с, 0 — выкл.)",kind:"number"},
      {key:"autoEternityEP",label:"Мин. прирост EP для авто-Eternity",kind:"text"},
      {key:"autoEternityTime",label:"Мин. время Eternity (с, 0 — выкл.)",kind:"number"},
      {key:"autoAPResource",label:"Ресурс для авто-AP",kind:"select",options:[["ep","EP"],["ip","IP"],["score","Score"]]},
      {key:"autoRPPriority",label:"Приоритет авто-RP",kind:"select",options:[["ip","IP gain"],["asc","Ascension Power"],["star","Stars"],["ep","EP gain"],["gen","Generator exponent"],["common","Common exponent"]]},
      {key:"autoDTPLimit",label:"Максимум авто-DTP",kind:"number"},
    ];
    for (const row of rows) {
      let control;
      if (row.kind === "select") {
        control = '<select data-auto-setting="' + row.key + '">' + row.options.map((option) => '<option value="' + option[0] + '" ' + (String(settings[row.key]) === option[0] ? "selected" : "") + '>' + option[1] + '</option>').join("") + '</select>';
      } else {
        control = '<input type="' + row.kind + '" data-auto-setting="' + row.key + '" value="' + esc(settings[row.key]) + '" ' + (row.kind === "number" ? 'min="0" step="any"' : "") + '>';
      }
      html += '<label class="setting-row"><span>' + row.label + '</span>' + control + '</label>';
    }
    $("#automationContent").innerHTML = html + '</div><p class="hint automation-note">Авто-AP покупает один AP за выбранный ресурс. Авто-животные и авто-Lab покупают доступные объекты по одному за проход. Это расширенная автоматизация прототипа, а не точная репликация всех макросов оригинала.</p>';
  }

  // ---------- общий render ----------
  function renderActivePanel() {
    if (!E.S) return;
    if (activeTab === "revolution") { updateCircles(); renderRevSide(); }
    else if (activeTab === "infinity") renderInfinity();
    else if (activeTab === "eternity") renderEternity();
    else if (activeTab === "dilation") renderDilation();
    else if (activeTab === "achievements") renderAchievements();
    else if (activeTab === "automation") renderAutomation();
  }
  function updateFloatAction() {
    const S = E.S, button = $("#floatAction");
    if (!E.infinityAvailable() || !$("#modal").classList.contains("hidden")) { button.classList.add("hidden"); return; }
    const challenge = S.activeChallenge;
    button.dataset.action = "infinity";
    button.textContent = challenge ? "Infinity для прохождения IC" + challenge + "!" : "Infinity! +" + fmt(E.ipGainFormula()) + " IP";
    button.classList.remove("hidden");
  }
  function update() {
    if (!E.S) return;
    const now = performance.now();
    if (now - lastFast > 90) { lastFast = now; updateTopbar(); if (activeTab === "revolution") updateCircles(); updateFloatAction(); }
    if (now - lastRender > 500 && $("#modal").classList.contains("hidden")) { lastRender = now; renderActivePanel(); }
  }
  function refresh() { lastRender = 0; if (E.S) E.checkAchievements(); renderActivePanel(); updateTopbar(); updateFloatAction(); }

  // ---------- действия ----------
  function toast(message) {
    const t = $("#toast"); t.textContent = message; t.classList.remove("hidden");
    clearTimeout(toastTimer); toastTimer = setTimeout(() => t.classList.add("hidden"), 1800);
  }
  function doAction(action, id, target) {
    const S = E.S; let changed = true;
    switch (action) {
      case "buyCircle": E.buyCircle(+id, S.buyMode); break;
      case "ascend": E.ascend(+id); break;
      case "selectPromo": selectedPromo = +id; break;
      case "prestige": changed = E.doPrestige(); break;
      case "promote": changed = E.doPromote(selectedPromo); break;
      case "slowdown": changed = E.doSlowdown(); break;
      case "speedup": changed = E.doSpeedup(); break;
      case "infinity": changed = E.doInfinity(); break;
      case "buyIU": changed = E.buyIU(id); break;
      case "buyGen": changed = E.buyGenerator(+id); break;
      case "enterChallenge": changed = E.enterChallenge(+id); break;
      case "exitChallenge": changed = E.exitChallenge(false); break;
      case "toggleBreak": E.toggleBreak(); break;
      case "buyStar": changed = E.buyStar(); break;
      case "buyStarUp": changed = E.buyStarUpgrade(id); break;
      case "eternity": changed = E.doEternity(); break;
      case "buyAP": changed = E.buyAP(id); break;
      case "buyAnimal": changed = E.buyAnimal(id); break;
      case "respecAnimals": changed = E.respecAnimals(); break;
      case "buyLabSetting": changed = E.buyLabSetting(id); break;
      case "buyLab": changed = E.buyLab(id); break;
      case "respecLab": changed = E.respecLab(); break;
      case "enterEC": changed = E.enterEC(+id, +target.dataset.difficulty); break;
      case "completeEC": changed = E.completeEC(); break;
      case "exitEC": changed = E.exitEC(); break;
      case "supernova": changed = E.doSupernova(); break;
      case "dilation-toggle": changed = S.inDilation ? E.exitDilation() : E.enterDilation(); break;
      case "buyDU": changed = E.buyDU(+id); break;
      case "buyDTP": changed = E.buyDTP(); break;
      case "buyDTU": changed = E.buyDTU(id); break;
      case "respecTree": changed = E.respecDilationTree(); break;
      default: changed = false;
    }
    if (!changed && ["prestige","promote","infinity","eternity","buyIU","buyGen","buyStar","buyAnimal","buyDU"].indexOf(action) !== -1) toast("Пока недоступно или не хватает ресурса");
    refresh();
  }

  function showTooltip(target, x, y) {
    if (!E.S.tooltip) return;
    const i = +target.dataset.id, c = E.S.circles[i];
    if (!c || !c.unlocked) return;
    const tip = $("#tooltip");
    tip.innerHTML = '<b>' + G.CIRCLES[i].name + '</b><br>Уровень: ' + c.level + '/' + E.circleCap(i) + '<br>Вознесений: ' + int(c.asc) + '<br>Mult gain: ' + fmt(E.circleMultGain(i)) + '<br>Обороты: ' + fmt(E.circleLaps(i)) + '/с<br>Asc. power: ' + fmt(E.gAscPower());
    tip.style.left = Math.min(global.innerWidth - 290, x + 12) + "px"; tip.style.top = Math.min(global.innerHeight - 150, y + 12) + "px"; tip.classList.remove("hidden");
  }

  function bindEvents() {
    $("#tabs").addEventListener("click", (e) => { const tab = e.target.closest(".tab"); if (tab) showTab(tab.dataset.tab); });
    for (const [selector, key] of [["#infSubtabs","inf"],["#etSubtabs","et"],["#dilSubtabs","dil"]]) {
      $(selector).addEventListener("click", (e) => {
        const b = e.target.closest(".subtab"); if (!b) return;
        $$(selector + " .subtab").forEach((x) => x.classList.toggle("active", x === b));
        if (key === "inf") activeInf = b.dataset.sub; else if (key === "et") activeEt = b.dataset.et; else activeDil = b.dataset.dil;
        refresh();
      });
    }
    $("#achSubtabs").addEventListener("click", (e) => {
      const b = e.target.closest(".subtab"); if (!b) return;
      activeAch = b.dataset.ach;
      $$("#achSubtabs .subtab").forEach((x) => x.classList.toggle("active", x === b));
      refresh();
    });
    $("#buyMode").addEventListener("click", (e) => {
      const b = e.target.closest("button"); if (!b) return;
      $$("#buyMode button").forEach((x) => x.classList.toggle("active", x === b)); E.S.buyMode = b.dataset.mode === "max" ? "max" : +b.dataset.mode;
    });
    document.addEventListener("click", (e) => {
      const target = e.target.closest("[data-action]"); if (!target) return;
      e.preventDefault(); doAction(target.dataset.action, target.dataset.id, target);
    });
    $("#circles").addEventListener("pointerover", (e) => { const c = e.target.closest(".circle"); if (c) showTooltip(c, e.clientX, e.clientY); });
    $("#circles").addEventListener("pointermove", (e) => { const c = e.target.closest(".circle"); if (c && E.S.tooltip) showTooltip(c, e.clientX, e.clientY); });
    $("#circles").addEventListener("pointerout", () => $("#tooltip").classList.add("hidden"));
    $("#settingsBtn").addEventListener("click", () => { $("#modal").classList.remove("hidden"); syncSettings(); });
    $("#closeModal").addEventListener("click", () => $("#modal").classList.add("hidden"));
    $("#modal").addEventListener("click", (e) => { if (e.target === $("#modal")) $("#modal").classList.add("hidden"); });
    $("#optSpeed").addEventListener("input", (e) => { E.S.speed = +e.target.value; $("#speedVal").textContent = e.target.value + "×"; });
    $("#optTooltip").addEventListener("change", (e) => { E.S.tooltip = e.target.checked; if (!e.target.checked) $("#tooltip").classList.add("hidden"); });
    document.addEventListener("change", (e) => {
      const input = e.target;
      if (input.matches("[data-auto]")) {
        if (!E.autoUnlocked(input.dataset.auto)) { input.checked = false; toast("Сначала открой автоматизацию"); return; }
        if (!E.setAuto(input.dataset.auto, input.checked)) { input.checked = false; toast("Автоматизация недоступна"); return; }
        E.save(); refresh(); toast(input.checked ? "Автоматизация включена" : "Автоматизация выключена");
      } else if (input.matches("[data-auto-setting]")) {
        const key = input.dataset.autoSetting;
        let value = input.value;
        if (["autoPrestigeTime","autoPromoteLevels","autoInfinityTime","autoEternityTime","autoDTPLimit"].indexOf(key) !== -1) value = Number(value);
        if (key === "autoPrestigeMult") { const n = Number(value); value = Number.isFinite(n) ? n : value; }
        if (key === "buyAmount" && value !== "max") value = Number(value);
        if (key.indexOf("Time") !== -1 || key === "autoPromoteLevels" || key === "autoDTPLimit") value = Math.max(0, Number(value) || 0);
        E.setAutoSetting(key, value); E.save(); refresh(); toast("Параметр сохранён");
      }
    });
    $("#saveBtn").addEventListener("click", () => { E.save(); $("#saveIndicator").textContent = "сохранено"; toast("Игра сохранена"); });
    $("#quickSave").addEventListener("click", () => { E.save(); toast("Сохранено"); });
    $("#exportBtn").addEventListener("click", () => { $("#saveBox").value = E.serialize(); $("#saveBox").focus(); $("#saveBox").select(); toast("Код сохранения готов"); });
    $("#importBtn").addEventListener("click", () => { try { E.setS(E.deserialize($("#saveBox").value)); E.save(); refresh(); toast("Сохранение импортировано"); } catch (err) { toast("Некорректный код сохранения"); } });
    $("#hardResetBtn").addEventListener("click", () => { if (global.confirm("Стереть весь прогресс?")) { E.hardReset(); global.location.reload(); } });
    $("#installPwa").addEventListener("click", async () => { if (global.deferredPwaPrompt) { global.deferredPwaPrompt.prompt(); const choice = await global.deferredPwaPrompt.userChoice; global.deferredPwaPrompt = null; if (choice.outcome === "accepted") toast("PWA установлена"); } else toast("Открой сайт в браузере и выбери «Установить приложение»"); });
    document.addEventListener("keydown", (e) => {
      if (e.target.matches("input,textarea")) return;
      if (e.key === "Escape") $("#modal").classList.add("hidden");
      if (e.key.toLowerCase() === "p" && activeTab === "revolution") doAction("prestige");
      if (["1","2","3","4"].indexOf(e.key) !== -1 && activeTab === "revolution") { selectedPromo = +e.key - 1; doAction("promote"); }
    });
  }
  function syncSettings() {
    $("#optSpeed").value = E.S.speed || 1; $("#speedVal").textContent = (E.S.speed || 1) + "×"; $("#optTooltip").checked = !!E.S.tooltip;
    $$("[data-auto]").forEach((input) => { const open = E.autoUnlocked(input.dataset.auto); input.checked = open && !!E.S.auto[input.dataset.auto]; input.disabled = !open; });
  }

  function initUI() {
    E.init(); buildCircles(); bindEvents(); syncSettings(); showTab("revolution");
    if ("serviceWorker" in navigator && global.location.protocol !== "file:") navigator.serviceWorker.register("sw.js").catch(() => {});
  }
  global.UI = { initUI, update, refresh, toast, showTab };
})(typeof window !== "undefined" ? window : globalThis);
