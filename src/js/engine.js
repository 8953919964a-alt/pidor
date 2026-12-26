/* ============================================================
   engine.js — игровой движок фан-клона Revolution Idle.
   Все большие ресурсы хранятся в Decimal. Уровни и время — numbers.
   ============================================================ */
(function (global) {
  "use strict";
  const D = global.Decimal;
  const G = global.GAME_DATA;
  if (!D || !G) throw new Error("Decimal и GAME_DATA должны загрузиться до engine.js");
  let S = null;

  const INFINITY_SCORE = new D(G.UNLOCK.infinity);
  const INFINITY_IP = new D(G.UNLOCK.eternity);
  const INFINITY_LOG = log10(INFINITY_SCORE);

  // ---------- утилиты ----------
  function dec(v) {
    if (v instanceof D) return new D(v);
    return new D(v == null ? 0 : v);
  }
  function num(v, fallback) {
    if (typeof v === "number") return Number.isFinite(v) ? v : (fallback == null ? 0 : fallback);
    if (v == null) return fallback == null ? 0 : fallback;
    const n = dec(v).toNumber();
    return Number.isFinite(n) ? n : (fallback == null ? 0 : fallback);
  }
  function log10(v) {
    const d = dec(v);
    if (d.lte(0)) return -Infinity;
    const x = d.log10();
    return typeof x === "number" ? x : num(x, 0);
  }
  function pow10(x) { return new D(10).pow(x); }
  function maxDec(a, b) { const x = dec(a), y = dec(b); return x.gt(y) ? x : y; }
  function minDec(a, b) { const x = dec(a), y = dec(b); return x.lt(y) ? x : y; }
  function clamp(x, lo, hi) { return Math.max(lo, Math.min(hi, x)); }
  function product(nums) { let p = 1; for (const n of nums) p *= n; return p; }

  function fmt(v, p) {
    p = p == null ? 2 : p;
    if (v == null) return "0";
    if (typeof v === "number" && !Number.isFinite(v)) return v > 0 ? "∞" : "0";
    const d = dec(v);
    if (d.eq(0) || !isFinite(d.m)) return d.eq(0) ? "0" : "∞";
    const a = d.abs();
    if (a.lt(1000) && a.gte(0.001)) {
      const n = d.toNumber();
      if (Math.abs(n - Math.round(n)) < 1e-9) return String(Math.round(n));
      return n.toFixed(p).replace(/\.?0+$/, "");
    }
    return d.toExponential(p).replace("e+", "e").replace(/e(-?)0+(\d)/, "e$1$2");
  }
  const fmtX = (v) => "x" + fmt(v);
  const fmtPow = (v) => "^" + fmt(v);
  function fmtInt(v) {
    if (typeof v === "number" && !Number.isFinite(v)) return v > 0 ? "∞" : "0";
    const d = dec(v);
    if (d.abs().gte(1000)) return fmt(d, 0);
    return Math.floor(d.toNumber()).toLocaleString("ru-RU");
  }
  function fmtTime(seconds) {
    const n = Math.max(0, num(seconds, 0));
    if (n < 60) return n.toFixed(n < 10 ? 2 : 1) + " с";
    if (n < 3600) return Math.floor(n / 60) + "м " + Math.floor(n % 60) + "с";
    return Math.floor(n / 3600) + "ч " + Math.floor((n % 3600) / 60) + "м";
  }

  // ---------- новое состояние ----------
  function freshCircles() {
    return G.CIRCLES.map((c, i) => ({
      unlocked: i < 2, // red starts at 5; orange is available from the first run
      level: i === 0 ? 5 : 0,
      asc: 0,
      mult: dec(1),
      multGain: dec(0.01),
    }));
  }
  function freshGenerators() {
    return G.GENERATORS.map(() => ({ bought: 0, amount: dec(0) }));
  }
  function freshChallenges() { return G.CHALLENGES.map(() => ({ done: false, time: 0 })); }
  function freshEC() { return G.EC.map(() => Array.from({ length: 6 }, () => ({ done: false, time: 0 }))); }
  function freshStars() { return { count: 0, dust: dec(0), up: { generators: 0, infGain: 0, expBox: 0, passive: 0 } }; }
  function freshLab() {
    return {
      upgrades: { ip:0, asc:0, star:0, ep:0, gen:0, common:0 },
      settings: { base:0, mult:0, power:0 },
      lp: dec(0), level: 0,
    };
  }
  function newState() {
    return {
      version: 2,
      score: dec(4), maxScore: dec(4), circles: freshCircles(),
      pMult: dec(1), pExponent: 1, promotions: [0,0,0,0], promotionXp: 0, buyMode: 1,
      infinities: 0, ip: dec(0), iu: {}, generators: freshGenerators(), generatorPower: dec(1),
      challenges: freshChallenges(), activeChallenge: 0, challengeStart: 0,
      broken: false, canBreak: false, stars: freshStars(), challengeTimeSum: 0,
      fastestInf: null, runTime: 0, infinityTime: 0,
      eternities: 0, ep: dec(0), animals: [], ap: { free:0, spent:0, ep:0, ip:0, score:0 },
      lab: freshLab(), rp: 0, ec: freshEC(), activeEC: 0, activeECDifficulty: 1,
      supernovae: 0, fastestEternity: null,
      inDilation: false, dp: dec(0), du: {}, maxScoreDil: dec(0), dtp: 0, dilationTree: {},
      slowdown: 0, speed: 1, tooltip: false,
      // Achievement progress is permanent, including across layer resets.
      achievements: {}, flags: {},
      playTime: 0, totalAscensions: 0, totalPrestiges: 0, totalPromotions: 0,
      totalSlowdowns: 0, totalRP: 0, runPrestiges: 0, runAscensions: 0, runPromotions: 0,
      maxCircleMult: dec(1), maxPMult: dec(1), maxPExponent: 1,
      maxIP: dec(0), bestIPGain: dec(0), lastAchievementCheck: 0,
      auto: { buy:false, ascend:false, prestige:false, promote:false, infinity:false, eternity:false, iu:false, generators:false, stars:false, slowdown:false, ap:false, animals:false, lab:false, rp:false, supernova:false, du:false, dtp:false },
      autoPrestigeMult: 1000, autoPromoteLevels: 1,
      autoSettings: {
        buyAmount: 1, autoPrestigeMult: 1000, autoPrestigeTime: 0,
        autoPromoteLevels: 1, autoPromoteMult: "1e6", autoPromoteOrder: "1234",
        autoInfinityIP: 1, autoInfinityTime: 0, autoEternityEP: 1, autoEternityTime: 0,
        autoAPResource: "ep", autoRPPriority: "ip", autoDTPLimit: 65,
      },
      _infUnlocked: false, _etUnlocked: false, lastSave: Date.now(),
    };
  }

  // ---------- животные и награды ----------
  function animalCount() { return Array.isArray(S.animals) ? S.animals.length : 0; }
  function ownsAnimal(id) { return animalCount() > 0 && S.animals.indexOf(String(id)) !== -1; }
  function completedEM() { return G.ETERNITY_MILESTONES.filter((m) => S.eternities >= m.sigma).length; }
  function completedAM() { return G.ANIMAL_MILESTONES.filter((m) => animalCount() >= m.count).length; }
  function completedEC() {
    let n = 0;
    for (const row of S.ec) for (const cell of row) if (cell.done) n++;
    return n;
  }
  function ecCell(id, difficulty) { return S.ec[id - 1] && S.ec[id - 1][difficulty - 1]; }
  function ecRewardProduct(id) {
    const def = G.EC[id - 1]; let p = 1;
    for (let d = 1; d <= 6; d++) if (ecCell(id, d).done) p *= num(def.rewards[d - 1], 1);
    return p;
  }
  function ecRewardSum(id) {
    const def = G.EC[id - 1]; let n = 0;
    for (let d = 1; d <= 6; d++) if (ecCell(id, d).done) n += num(def.rewards[d - 1], 0);
    return n;
  }
  function animalSum(kind) {
    let n = 0;
    for (const id of S.animals) {
      const a = G.ANIMALS.find((x) => x.id === String(id));
      if (a && a.kind === kind) n += num(a.value, 0);
    }
    return n;
  }
  function animalProduct(kind) {
    let p = 1;
    for (const id of S.animals) {
      const a = G.ANIMALS.find((x) => x.id === String(id));
      if (a && a.kind === kind) p *= num(a.value, 1);
    }
    return p;
  }
  function animalIPMult() {
    let m = dec(1);
    for (const id of S.animals) {
      const a = G.ANIMALS.find((x) => x.id === String(id));
      if (!a) continue;
      if (a.kind === "ipSigma") m = m.mul(Math.max(1, S.eternities));
      else if (a.kind === "ipAnimals") m = m.mul(Math.max(1, animalCount()));
      else if (a.kind === "ipEC") m = m.mul(Math.max(1, completedEC()));
      else if (a.kind === "ipEM") m = m.mul(Math.max(1, completedEM()));
      else if (a.kind === "ipAM") m = m.mul(Math.max(1, completedAM()));
      else if (a.kind === "ipConst") m = m.mul(dec(a.value));
    }
    return m;
  }

  // ---------- достижения ----------
  function achievementCount() {
    return S && S.achievements ? Object.keys(S.achievements).filter((id) => S.achievements[id]).length : 0;
  }
  function completedAchievement(def) { return !!(S.achievements && S.achievements[def.id]); }
  function achievementMultBonus() {
    let n = 0;
    for (const def of G.ACHIEVEMENTS) {
      if (completedAchievement(def) && /Mult Gain/.test(def.reward || "")) n++;
    }
    return 1 + n * 0.01;
  }
  function achievementGeneratorBonus() {
    let m = 1;
    if (completedAchievement(G.ACHIEVEMENTS[33])) m *= 1.1; // QOL
    if (completedAchievement(G.ACHIEVEMENTS[35])) m *= 1.1; // Generators Power
    // Achievement 50 extends the normal achievement bonus to generators.
    if (completedAchievement(G.ACHIEVEMENTS[49])) m *= achievementMultBonus();
    return m;
  }
  function achievementIPMult() {
    let m = dec(1);
    if (completedAchievement(G.ACHIEVEMENTS[34])) m = m.mul(2); // Many of them
    if (completedAchievement(G.ACHIEVEMENTS[42])) m = m.mul(2); // Four of Nine
    return m;
  }
  function achievementDPMult() {
    return completedAchievement(G.ACHIEVEMENTS[49]) ? achievementMultBonus() : 1;
  }
  function updateAchievementStats() {
    if (!S) return;
    for (const c of S.circles) if (c.unlocked) S.maxCircleMult = maxDec(S.maxCircleMult, c.mult);
    S.maxPMult = maxDec(S.maxPMult, S.pMult);
    S.maxPExponent = Math.max(S.maxPExponent || 1, S.pExponent || 1);
    S.maxIP = maxDec(S.maxIP, S.ip);
  }
  function achievementRatio(current, target, lower) {
    if (lower) return 0;
    if (typeof current === "number" || typeof target === "number") {
      const c = Number(current), t = Number(target);
      if (!Number.isFinite(c) || !Number.isFinite(t) || t <= 0) return 0;
      return clamp(c / t, 0, 1);
    }
    const c = dec(current), t = dec(target);
    if (c.lte(0) || t.lte(0)) return 0;
    if (t.gte(1e6)) return clamp(log10(c) / Math.max(1, log10(t)), 0, 1);
    const n = num(c.div(t), 0);
    return clamp(n, 0, 1);
  }
  function achievementProgress(def) {
    const S0 = S;
    let current = 0, target = def.target == null ? 1 : def.target, lower = false, unit = def.unit || "";
    switch (def.type) {
      case "maxScore": current = S0.maxScore; break;
      case "ascensions": current = S0.totalAscensions || 0; break;
      case "blue": current = S0.circles[6].unlocked ? 1 : 0; break;
      case "white": current = S0.circles[9].unlocked ? 1 : 0; break;
      case "prestiges": current = S0.totalPrestiges || 0; break;
      case "maxCircleMult": current = S0.maxCircleMult; break;
      case "maxPMult": current = S0.maxPMult; break;
      case "maxPExponent": current = S0.maxPExponent || 1; break;
      case "promotions": current = S0.totalPromotions || 0; break;
      case "solidLap": {
        let best = dec(0);
        for (let i = 0; i < S0.circles.length; i++) if (S0.circles[i].unlocked) best = maxDec(best, circleLaps(i));
        current = best; break;
      }
      case "allCircleMult": {
        let worst = null;
        for (const c of S0.circles) {
          if (!c.unlocked) { worst = dec(0); break; }
          worst = worst == null ? dec(c.mult) : minDec(worst, c.mult);
        }
        current = worst == null || worst.lte(0) ? 0 : worst; break;
      }
      case "promotionMax": current = Math.max.apply(null, S0.promotions); break;
      case "allPromotions": current = Math.min.apply(null, S0.promotions); break;
      case "playTime": current = S0.playTime || 0; break;
      case "infinities": current = S0.infinities || 0; break;
      case "fastestInfinity": current = S0.fastestInf == null ? 0 : S0.fastestInf; lower = true; break;
      case "automation": current = autoUnlocked("buy") ? 1 : 0; break;
      case "maxGeneratorPower": current = S0.generatorPower; break;
      case "generatorBought": current = S0.generators[def.index] ? S0.generators[def.index].bought : 0; break;
      case "iu": current = iuBought(def.upgrade) ? 1 : 0; break;
      case "challenge": current = S0.challenges[def.challenge - 1].done ? 1 : 0; break;
      case "maxIP": current = S0.maxIP; break;
      case "autoPrestige": current = autoUnlocked("prestige") ? 1 : 0; break;
      case "challengeTimes": current = S0.challengeTimeSum || 0; lower = S0.challenges.every((c) => c.done); break;
      case "bestIPGain": current = S0.bestIPGain; break;
      case "genExponent": current = gGenExponent(); break;
      case "eternities": current = S0.eternities || 0; break;
      case "animals": current = animalCount(); break;
      case "slowdowns": current = S0.totalSlowdowns || 0; break;
      case "ec": current = completedEC(); break;
      case "rp": current = Math.max(S0.totalRP || 0, S0.rp || 0); break;
      case "supernovae": current = S0.supernovae || 0; break;
      case "dilation": current = dilationUnlocked() ? 1 : 0; break;
      case "du": current = Object.keys(S0.du).reduce((n, k) => n + (S0.du[k] || 0), 0); break;
      case "achievementCount": current = Math.min(achievementCount(), Number(target)); break;
      case "flag": current = S0.flags[def.flag] ? 1 : 0; break;
      case "allAscended": current = S0.circles.every((c) => c.unlocked && c.asc >= 1) ? 1 : 0; break;
      case "baseMultGain": current = S0.circles[0].multGain; break;
      case "backwards": {
        let backwards = true;
        for (let i = 0; i < S0.circles.length; i++) {
          if (!S0.circles[i].unlocked || (i > 0 && S0.circles[i].mult.lte(S0.circles[i - 1].mult))) backwards = false;
        }
        current = backwards ? 1 : 0; break;
      }
      default: current = 0;
    }
    let done = false;
    if (def.type === "flag") done = !!S0.flags[def.flag];
    else if (def.type === "fastestInfinity") done = S0.fastestInf != null && S0.fastestInf <= Number(target);
    else if (def.type === "challengeTimes") done = S0.challenges.every((c) => c.done) && (S0.challengeTimeSum || 0) < Number(target);
    else if (typeof current === "number") done = current >= Number(target);
    else done = dec(current).gte(dec(target));
    // Achievement 50 counts the other 49 achievements, not itself.
    if (def.type === "achievementCount") done = achievementCount() >= Number(target);
    const ratio = done ? 1 : achievementRatio(current, target, lower);
    return { current, target, done, ratio, unit, lower };
  }
  function checkAchievements() {
    if (!S || !G.ACHIEVEMENTS) return [];
    updateAchievementStats();
    const unlocked = [];
    for (const def of G.ACHIEVEMENTS) {
      if (!completedAchievement(def) && achievementProgress(def).done) {
        S.achievements[def.id] = true;
        unlocked.push(def.id);
      }
    }
    return unlocked;
  }

  // ---------- бонусы вечности ----------
  function eternityBonus(kind) {
    const e = Math.max(0, S.eternities);
    if (kind === "mult" || kind === "lap") {
      return e < 20 ? 1 + e : Math.pow((1 + e) / 21, 0.1) * 21;
    }
    if (kind === "asc") {
      return e < 20 ? 1 + e / 10 : Math.pow((1 + e / 10) / 3, 0.3) * 3;
    }
    if (kind === "infinity") {
      if (e < 20) return Math.max(1, Math.floor(Math.pow(1 + e, 1.2)));
      const base = Math.floor(Math.pow(1 + e, 1.2));
      return Math.max(1, Math.floor(Math.pow(base / Math.pow(21, 1.5), 0.1) * Math.pow(21, 1.5)));
    }
    if (kind === "gen") {
      if (e < 20) return Math.pow(e + 1, 1.1);
      return Math.pow(Math.pow(e + 1, 1.1) / Math.pow(21, 1.3), 0.1) * Math.pow(21, 1.3);
    }
    if (kind === "dust") return e < 10 ? Math.pow(10, e) : Math.pow(Math.max(1, e), 10);
    return 1;
  }
  function milestone100Bonus() {
    const e = Math.max(0, S.eternities);
    if (e < 100) return dec(1);
    if (e < 1000) return new D(1.05).pow(e);
    return new D(1.05).pow(Math.pow(e / 1000, 0.1) * 1000);
  }

  // ---------- промоции ----------
  function promotionPower() { return 1 + 0.05 * Math.pow(Math.max(0, S.promotions[3]), 0.48); }
  function promoBonus(idx, level) {
    const l = Math.max(0, level == null ? S.promotions[idx] : level);
    const p4 = 1 + 0.05 * Math.pow(Math.max(0, S.promotions[3]), 0.48);
    if (idx === 0) return p4 * (Math.floor(Math.pow(l, 1.5)) + 1);
    if (idx === 1) return p4 * (1 + Math.sqrt(l) / 2);
    if (idx === 2) return p4 * (10 + Math.pow(l, 0.8) / 2);
    return p4;
  }
  function promotionEffect(idx) {
    let m = promoBonus(idx);
    if (idx === 0) {
      m *= animalProduct("promo1Mult");
      if (iuBought("14;1")) m *= 1 + 0.1 * S.promotions[0] * iuLevel("14;1");
      if (S.challenges[0].done) m *= 1.1;
    } else if (idx === 1) {
      if (S.challenges[0].done) m *= 1.5;
    } else if (idx === 2) {
      m *= animalProduct("promo3Mult");
      if (iuBought("19;2")) m *= 1 + 0.01 * num(S.generatorPower.add(1)).toString().length * iuLevel("19;2");
      if (S.challenges[4].done) m *= 1.1;
    } else {
      m *= animalProduct("promo4Mult");
      if (iuBought("16;3")) {
        const t = S.challenges[8].time || 1;
        m *= 1 + 60 / (60 + t) * iuLevel("16;3");
      }
      if (S.challenges[0].done) m *= 1.5;
      if (S.challenges[4].done) m *= 1.1;
    }
    if (S.activeChallenge === 1 && (idx === 1 || idx === 3)) return 0;
    if (S.activeChallenge === 5) m *= 0.1;
    if (S.activeEC === 6) return 0;
    return Math.max(0, m);
  }

  // ---------- глобальные множители ----------
  function iuLevel(id) { return S.iu[id] || 0; }
  function iuBought(id) { return iuLevel(id) > 0; }
  function gMultGain() {
    let m = dec(promotionEffect(0));
    m = m.mul(achievementMultBonus());
    m = m.mul(eternityBonus("mult"));
    m = m.mul(S.generatorPower.gt(0) ? S.generatorPower : dec(1));
    if (S.activeChallenge === 6) m = maxDec(m, dec(1));
    if (S.activeChallenge === 7) m = m.div(Math.pow(Math.max(1, S.infinityTime), 2));
    if (S.activeChallenge === 7 && S.challenges[6].done) m = m.mul(Math.pow(Math.max(1, S.infinityTime), 0.2));
    return m;
  }
  function gLapSpeed() {
    let m = dec(promotionEffect(1));
    m = m.mul(eternityBonus("lap"));
    m = m.mul(animalProduct("lapMult"));
    m = m.mul(ecRewardProduct(1));
    if (iuBought("3;1")) m = m.mul(1.1);
    if (iuBought("4;1")) m = m.mul(1.2);
    if (iuBought("19;3")) m = m.mul(Math.pow(3, iuLevel("19;3")));
    if (S.activeChallenge === 7) m = m.div(Math.pow(Math.max(1, S.infinityTime), 2));
    if (S.activeEC === 1) m = m.div(num(G.EC[0].penalties[S.activeECDifficulty - 1], 1));
    if (S.inDilation) {
      const du1 = S.du[1] || 0;
      const exponent = 1 - Math.pow(0.9, 1 + du1);
      const divider = 1 + 9 / (1 + du1);
      m = m.pow(exponent).div(divider);
      if (S.activeEC === 10) m = m.pow(Math.pow(penaltyPower(10), 1));
    }
    m = m.div(Math.pow(10, S.slowdown || 0));
    return m;
  }
  function gAscPower() {
    if (S.activeChallenge === 8 || S.activeEC === 5 && G.EC[4].penalties[S.activeECDifficulty - 1] === 0) return dec(0);
    let m = dec(promotionEffect(2));
    if (iuBought("6;1")) m = m.add(2);
    if (iuBought("13;1")) m = m.add(1);
    if (iuBought("6;2")) m = m.mul(1 + 0.1 * Math.log10(1 + Math.max(0, S.infinities)) * iuLevel("6;2"));
    if (iuBought("16;2")) m = m.mul(1 + 0.1 * Math.log10(1 + Math.max(0, S.infinities)) * iuLevel("16;2"));
    m = m.mul(eternityBonus("asc"));
    m = m.mul(animalProduct("ascMult"));
    m = m.mul(1 + 0.25 * labLevel("asc"));
    m = m.mul(1 + (S.du[8] || 0));
    m = m.mul(ecRewardProduct(5));
    if (S.challenges[1].done) m = m.mul(1.2);
    if (S.challenges[7].done) m = m.add(2);
    if (S.activeChallenge === 2) m = m.div(4);
    if (S.activeEC === 5) m = m.pow(num(G.EC[4].penalties[S.activeECDifficulty - 1], 1));
    if (S.inDilation) {
      const du1 = S.du[1] || 0;
      m = m.pow(1 - Math.pow(0.9, 1 + du1));
    }
    return maxDec(m, dec(0));
  }
  function gCommonExponent() {
    let e = Math.max(0.01, S.pExponent || 1);
    if (iuBought("2;1")) e += 0.01 * (1 + Math.min(0.5, (S.stars.up.expBox || 0) * 0.01));
    if (iuBought("5;2")) e += 0.01 * Math.log10(1 + Math.max(0, S.infinities)) * iuLevel("5;2");
    e += 0.01 * Math.min(500, labLevel("common"));
    e += ecRewardSum(2);
    e += animalSum("scoreAdd");
    e *= animalProduct("scoreMult");
    e *= Math.pow(1.001, S.du[4] || 0);
    if (S.activeChallenge === 3) e -= 0.4;
    if (S.activeEC === 2) e *= num(G.EC[1].penalties[S.activeECDifficulty - 1], 1);
    if (S.inDilation) {
      const du1 = S.du[1] || 0;
      e /= 1 + 24 / (1 + du1);
    }
    return Math.max(0.001, e);
  }
  function gGenExponent() {
    let e = iuBought("19;1") ? 0.9 : (iuBought("14;2") ? 0.75 : 0.666);
    if (iuBought("20;2")) e += 0.05 * Math.max(0, log10(S.generatorPower.add(1))) * iuLevel("20;2");
    e += 0.02 * labLevel("gen");
    e *= animalProduct("genExpMult");
    e *= ecRewardProduct(4) * ecRewardProduct(9);
    e *= 1 + 0.01 * (S.du[6] || 0);
    if (S.activeChallenge === 9 || S.activeEC === 9) return 0.001;
    if (S.activeEC === 4) e /= num(G.EC[3].penalties[S.activeECDifficulty - 1], 1);
    if (S.inDilation) {
      const du1 = S.du[1] || 0;
      e /= 1 + 999 / (1 + du1);
    }
    return Math.max(0.0001, e);
  }
  function gIPMult() {
    let m = dec(1 + S.challenges.filter((c) => c.done).length);
    m = m.mul(achievementIPMult());
    if (iuBought("15;2")) m = m.mul(1 + 60 / (60 + Math.max(0, S.challengeTimeSum)) * iuLevel("15;2"));
    if (iuBought("16;1")) m = m.mul(1 + 0.15 * Math.log10(1 + Math.max(0, S.infinities)) * iuLevel("16;1"));
    m = m.mul(animalIPMult());
    m = m.mul(Math.pow(4, labLevel("ip")));
    m = m.mul(milestone100Bonus());
    m = m.mul(1 + (S.stars.up.infGain || 0));
    m = m.mul(ecRewardProduct(8));
    return m;
  }
  function gEPMult() {
    let m = dec(1 + completedEC() * 0.1);
    m = m.mul(1 + 0.5 * labLevel("ep"));
    m = m.mul(animalProduct("epConst"));
    if (ownsAnimal(44)) m = m.mul(1 + Math.sqrt(Math.max(0, S.eternities)));
    m = m.mul(new D(3).pow(S.supernovae * (1 + 0.02 * (S.du[5] || 0))));
    m = m.mul(new D(10).pow(S.du[7] || 0));
    return m;
  }

  // ---------- круги ----------
  function circleCap(i) { return 100 + 10 * (S.circles[i].asc || 0); }
  function nextCost(i) {
    const c = S.circles[i], def = G.CIRCLES[i];
    let cost = dec(def.cost);
    const asc = c.asc || 0;
    for (let k = 0; k < asc; k++) cost = cost.mul(new D(def.cm + 0.1 * k).pow(100));
    cost = cost.mul(new D(def.cm + 0.1 * asc).pow(c.level || 0));
    return cost;
  }
  function unlockNext() {
    // Orange is available from the first run. Every later color needs
    // at least five levels in the color immediately before it.
    for (let i = 0; i < S.circles.length - 1; i++) {
      if (!S.circles[i + 1].unlocked && S.circles[i].level >= 5) S.circles[i + 1].unlocked = true;
    }
  }
  function buyCircle(i, mode) {
    const c = S.circles[i];
    if (!c || !c.unlocked) return 0;
    const cap = circleCap(i), free = S.eternities >= 5;
    const requested = mode === "max" ? 100000 : Math.max(1, num(mode, 1));
    let bought = 0;
    while (bought < requested && c.level < cap) {
      const cost = nextCost(i);
      if (!free && S.score.lt(cost)) break;
      if (!free) S.score = S.score.sub(cost);
      c.level++;
      bought++;
      unlockNext();
    }
    return bought;
  }
  function canAscend(i) {
    const c = S.circles[i];
    return !!c && c.unlocked && c.level >= circleCap(i) && S.activeChallenge !== 8 && !(S.activeEC === 5 && num(G.EC[4].penalties[S.activeECDifficulty - 1], 1) === 0);
  }
  function ascend(i) {
    if (!canAscend(i)) return false;
    const c = S.circles[i];
    c.multGain = c.multGain.mul(gAscPower());
    c.level = 5;
    c.asc++;
    S.totalAscensions = (S.totalAscensions || 0) + 1;
    S.runAscensions = (S.runAscensions || 0) + 1;
    return true;
  }
  function circleMultGain(i) { return S.circles[i].multGain.mul(gMultGain()); }
  function circleLaps(i) {
    const c = S.circles[i];
    if (!c.unlocked || (S.activeChallenge === 9 && i >= 4)) return dec(0);
    return new D(G.CIRCLES[i].lap).mul(c.level || 0).mul(gLapSpeed());
  }
  function revolutionIncome() {
    let productMult = dec(1), laps = dec(0);
    for (let i = 0; i < S.circles.length; i++) {
      const c = S.circles[i];
      if (!c.unlocked || (S.activeChallenge === 9 && i >= 4)) continue;
      productMult = productMult.mul(c.mult);
      laps = laps.add(circleLaps(i));
    }
    return productMult.mul(S.pMult).pow(gCommonExponent()).mul(laps);
  }

  // ---------- престиж и промоция ----------
  function prestigeAvailable() { return S.maxScore.gte(G.UNLOCK.prestige); }
  function prestigeGain() {
    const score = S.score.gt(0) ? S.score : S.maxScore;
    const l = Math.max(0, log10(score) - 3);
    let mult = dec(Math.pow(2.56, l / 2.25));
    let exp = 1 + Math.max(0, log10(score) - 5) / 225;
    mult = mult.mul(ecRewardProduct(6));
    if (S.activeChallenge === 4) {
      mult = mult.pow(0.4);
      exp = 1 + (exp - 1) * 0.4;
    }
    if (S.activeEC === 6) { mult = dec(1); exp = 1; }
    return { mult: maxDec(mult, dec(1)), exp: Math.max(1, exp) };
  }
  function resetCirclesAndScore(preserveSlowdown) {
    updateAchievementStats();
    S.score = dec(4); S.maxScore = dec(4); S.circles = freshCircles();
    if (!preserveSlowdown) S.slowdown = 0;
  }
  function doPrestige() {
    if (!prestigeAvailable()) return false;
    const gain = prestigeGain();
    const oldPMult = S.pMult;
    S.pMult = maxDec(S.pMult, gain.mult);
    S.pExponent = Math.max(S.pExponent || 1, gain.exp);
    S.totalPrestiges = (S.totalPrestiges || 0) + 1;
    S.runPrestiges = (S.runPrestiges || 0) + 1;
    S.runAscensions = 0; S.runPromotions = 0;
    if (gain.mult.gte(1e6) && gain.mult.div(maxDec(oldPMult, 1)).gte(1e6)) S.flags.largePrestige = true;
    if (S.circles.filter((c) => c.unlocked).length === 3) S.flags.prestigeWithThree = true;
    resetCirclesAndScore(animalCount() >= 10 && completedEC() >= 5);
    return true;
  }
  function promotionXp() {
    const upcoming = prestigeGain().mult;
    const p = maxDec(S.pMult, upcoming);
    if (p.lt(1000)) return 0;
    // Do the exponentiation in log space: converting a large Decimal to a
    // JavaScript number first would turn valid late-game values into Infinity.
    const raw = Math.pow(10, (log10(p) - 3) * 0.75);
    if (!Number.isFinite(raw)) return Number.MAX_SAFE_INTEGER;
    return Math.max(1, Math.min(Number.MAX_SAFE_INTEGER, Math.floor(raw)));
  }
  function promoteAvailable() { return promotionXp() > 0; }
  function doPromote(idx) {
    if (!promoteAvailable() || idx < 0 || idx > 3) return false;
    const levels = Math.max(1, promotionXp());
    if (!S.runPrestiges && !S.runAscensions) S.flags.promotedWithoutPrestige = true;
    if (!S.runPrestiges && !S.runAscensions && !S.runPromotions) S.flags.promotedWithoutPrestigeAsc = true;
    S.promotions[idx] += levels;
    S.totalPromotions = (S.totalPromotions || 0) + 1;
    S.runPromotions = (S.runPromotions || 0) + 1;
    updateAchievementStats();
    S.pMult = dec(1); S.pExponent = 1;
    S.runPrestiges = 0; S.runAscensions = 0;
    resetCirclesAndScore(animalCount() >= 10);
    return true;
  }

  // ---------- Infinity ----------
  function infinityAvailable() { return S.maxScore.gte(INFINITY_SCORE); }
  function ipGainFormula() {
    if (!infinityAvailable()) return dec(0);
    let gain = dec(1);
    if (S.broken) {
      const extra = Math.max(0, (log10(S.score) - INFINITY_LOG) / 308);
      gain = pow10(extra);
    }
    gain = gain.mul(gIPMult());
    if (S.activeChallenge === 7) gain = gain.div(Math.pow(Math.max(1, S.infinityTime), 2));
    if (S.activeEC === 8) gain = gain.pow(num(G.EC[7].penalties[S.activeECDifficulty - 1], 1));
    if (S.inDilation) {
      const du1 = S.du[1] || 0;
      gain = gain.pow(1 - Math.pow(0.99, 1 + du1));
    }
    return gain;
  }
  function recordChallenge(id, time) {
    const st = S.challenges[id - 1];
    const t = Math.max(0.01, time);
    if (!st.done) { st.done = true; st.time = t; S.challengeTimeSum += t; }
    else if (t < st.time) { S.challengeTimeSum += t - st.time; st.time = t; }
  }
  function resetForInfinity() {
    resetCirclesAndScore();
    S.pMult = dec(1); S.pExponent = 1; S.promotions = [0,0,0,0];
    S.generatorPower = dec(1);
    for (const g of S.generators) g.amount = dec(g.bought || 0);
    S.stars.dust = dec(0);
    S.infinityTime = 0; S.runTime = 0;
  }
  function doInfinity() {
    if (!infinityAvailable()) return false;
    const challenge = S.activeChallenge;
    const elapsed = Math.max(0.01, S.infinityTime || (Date.now() - S.challengeStart) / 1000);
    const gain = ipGainFormula();
    S.bestIPGain = maxDec(S.bestIPGain, gain);
    S.maxIP = maxDec(S.maxIP, S.ip.add(gain));
    if (S.promotions.every((level) => level < 20)) S.flags.infinityLowPromotions = true;
    if (S.promotions.every((level) => level === 0)) S.flags.infinityNoPromotions = true;
    S.ip = S.ip.add(gain);
    let infGain = challenge === 9 ? 2 : 1;
    if (iuBought("17;2")) infGain *= 1 + 60 / (60 + Math.max(0, S.challengeTimeSum)) * iuLevel("17;2");
    S.infinities += infGain;
    if (S.fastestInf == null || elapsed < S.fastestInf) S.fastestInf = elapsed;
    if (challenge) recordChallenge(challenge, elapsed);
    resetForInfinity();
    if (challenge === 4) S.promotions = S.promotions.map((x) => x + 1);
    S.activeChallenge = 0;
    checkBreak();
    return true;
  }
  function enterChallenge(id) {
    if (!iuBought("7;1") || S.activeChallenge || id < 1 || id > 9) return false;
    resetForInfinity();
    S.activeChallenge = id;
    S.challengeStart = Date.now();
    S.infinityTime = 0;
    return true;
  }
  function exitChallenge(success) {
    if (!S.activeChallenge) return false;
    if (success) recordChallenge(S.activeChallenge, Math.max(0.01, S.infinityTime));
    S.activeChallenge = 0;
    resetForInfinity();
    checkBreak();
    return true;
  }
  function checkBreak() { S.canBreak = S.challenges.every((c) => c.done); }
  function toggleBreak() { if (S.canBreak) { S.broken = !S.broken; if (S.broken) S.flags.brokeInfinity = true; } }

  // ---------- генераторы ----------
  function genCost(i) { return dec(G.GENERATORS[i].base).mul(new D(2).pow(S.generators[i].bought || 0)); }
  function genUnlocked(i) {
    if (i === 0) return true;
    const fromStars = i <= (S.stars.up.generators || 0);
    return fromStars || S.generators[i - 1].bought > 0;
  }
  function genBonusMult() {
    let m = dec(1);
    if (iuBought("1;1")) m = m.mul(Math.max(1, S.infinities));
    if (iuBought("8;3")) m = m.mul(5);
    if (iuBought("9;2")) m = m.mul(3);
    if (iuBought("17;3")) m = m.mul(10);
    if (iuBought("11;1")) m = m.mul(1 + 0.01 * Math.max(0, log10(S.ip.add(1))) * iuLevel("11;1"));
    if (iuBought("11;2")) m = m.mul(1 + 0.01 * Math.max(0, log10(S.ip.add(1))) * iuLevel("11;2"));
    if (iuBought("12;1")) m = m.mul(1 + 0.1 * Math.max(0, S.infinities));
    if (iuBought("18;2")) m = m.mul(1 + 0.05 * S.generators[2].bought * iuLevel("18;2"));
    if (iuBought("18;3")) m = m.mul(1 + 0.05 * S.generators[1].bought * iuLevel("18;3"));
    if (iuBought("20;1") && S.fastestInf) m = m.mul(1 + 0.05 * Math.max(0, 1000 / S.fastestInf) * iuLevel("20;1"));
    if (S.challenges[5].done) m = m.mul(2);
    m = m.mul(achievementGeneratorBonus());
    m = m.mul(animalProduct("genMult"));
    m = m.mul(ecRewardProduct(6));
    if (S.activeChallenge === 7) m = m.mul(Math.pow(Math.max(1, S.infinityTime), 0.2));
    return m;
  }
  function buyGenerator(i) {
    if (!genUnlocked(i)) return false;
    const cost = genCost(i);
    if (S.ip.lt(cost)) return false;
    S.ip = S.ip.sub(cost);
    S.generators[i].bought++;
    S.generators[i].amount = maxDec(S.generators[i].amount, dec(S.generators[i].bought));
    return true;
  }
  function updateGenerators(dt) {
    if (S.activeEC === 9) { S.generatorPower = dec(1); return; }
    for (let i = 0; i < S.generators.length; i++) {
      const g = S.generators[i];
      if (!g.bought) continue;
      const interval = Math.pow(2, g.bought);
      g.amount = g.amount.add(dec(g.bought).mul(dt).div(interval));
    }
    for (let i = 1; i < S.generators.length; i++) {
      const upper = S.generators[i];
      if (!upper.bought) continue;
      const lower = S.generators[i - 1];
      lower.amount = lower.amount.add(upper.amount.mul(upper.bought).mul(dt).mul(0.1));
    }
    const base = S.generators[0].amount.pow(gGenExponent());
    S.generatorPower = maxDec(base.mul(genBonusMult()), dec(1));
  }

  // ---------- улучшения Infinity ----------
  function iuAvailable(id) {
    const def = G.IU.find((x) => x.id === id);
    if (!def || iuBought(id) && !def.repeat) return false;
    if (def.col > 1) {
      const previousColumn = G.IU.some((x) => x.col === def.col - 1 && iuBought(x.id));
      if (!previousColumn) return false;
    }
    const previousRow = G.IU.find((x) => x.col === def.col && x.row === def.row - 1);
    if (previousRow && !iuBought(previousRow.id)) return false;
    return true;
  }
  function iuCost(id) {
    const def = G.IU.find((x) => x.id === id);
    return dec(def.cost).mul(def.repeat ? pow10(iuLevel(id)) : dec(1));
  }
  function buyIU(id) {
    if (!iuAvailable(id)) return false;
    const cost = iuCost(id);
    if (S.ip.lt(cost)) return false;
    S.ip = S.ip.sub(cost);
    S.iu[id] = iuLevel(id) + 1;
    checkBreak();
    return true;
  }

  // ---------- звёзды ----------
  function starsUnlocked() { return iuBought("21;1"); }
  function starBase() {
    let base = G.STAR.baseStart + G.STAR.baseStep * S.stars.count;
    base += animalSum("starAdd") + ecRewardSum(3);
    base *= animalProduct("starMult");
    base *= 1 + 0.15 * labLevel("star");
    base *= 1 + 0.4 * S.supernovae * (1 + 0.02 * (S.du[5] || 0));
    return Math.max(1, base);
  }
  function starExp() {
    if (S.activeEC === 3) return 0;
    let e = G.STAR.expStart + G.STAR.expStep * S.stars.count;
    e *= animalProduct("dustExpMult");
    e += animalSum("dustExpAdd");
    if (S.inDilation) {
      const du1 = S.du[1] || 0;
      e /= 1 + 99 / (1 + du1);
    }
    return Math.max(0, e);
  }
  function starCost() {
    const n = S.stars.count;
    const exponent = n < 10 ? 33 + 3 * n : 60 + 7 * (n - 10);
    return pow10(exponent);
  }
  function starDustPerSec() {
    if (!starsUnlocked() || S.activeEC === 3) return dec(0);
    const base = starBase();
    const dustBase = animalProduct("dustBaseMult");
    return dec(G.STAR.dustPerSec).mul(new D(base).pow(starExp())).mul(eternityBonus("dust")).mul(dustBase);
  }
  function starUpgradeCost(kind) { return dec("1e3").mul(pow10(S.stars.up[kind] || 0)); }
  function buyStar() {
    if (!starsUnlocked()) return false;
    const cost = starCost();
    if (S.ip.lt(cost)) return false;
    S.ip = S.ip.sub(cost); S.stars.count++;
    return true;
  }
  function buyStarUpgrade(kind) {
    if (!starsUnlocked() || !(kind in S.stars.up)) return false;
    if (kind === "generators" && S.stars.up.generators >= 9) return false;
    if (kind === "expBox" && S.stars.up.expBox >= 50) return false;
    if (kind === "passive" && S.stars.up.passive >= 85) return false;
    const cost = starUpgradeCost(kind);
    if (S.stars.dust.lt(cost)) return false;
    S.stars.dust = S.stars.dust.sub(cost); S.stars.up[kind]++;
    return true;
  }
  function passiveInfinityRate() {
    if (!iuBought("18;1") || !S.fastestInf || S.fastestInf <= 0) return 0;
    return 2 / S.fastestInf * iuLevel("18;1") * Math.pow(1.05, S.stars.up.passive || 0);
  }

  // ---------- AP и животные ----------
  function apCost(resource) {
    const n = Math.max(0, S.ap[resource] || 0);
    if (resource === "ep") {
      let cost = dec(2).pow(n);
      if (n > 50) cost = cost.mul(new D(3).pow(n - 50));
      if (n > 150) cost = cost.mul(new D(5).pow(n - 150));
      return cost;
    }
    if (resource === "ip") {
      let cost = dec(292).mul(new D(8).pow(n));
      if (n >= 1e7) cost = cost.mul(new D(1000).pow((1 + (n - 1e7) / 1e6) * (n - 1e7)));
      return cost;
    }
    let cost = dec(25000).mul(new D(5000).pow(n));
    if (n >= 1e7) cost = cost.mul(new D(100).pow(Math.pow(1 + (n - 1e7) / 1e6, 2) * (n - 1e7)));
    return cost;
  }
  function buyAP(resource) {
    if (["ep","ip","score"].indexOf(resource) === -1 || S.eternities < 3) return false;
    const cost = apCost(resource), wallet = resource === "score" ? S.score : S[resource];
    if (wallet.lt(cost)) return false;
    if (resource === "score") S.score = S.score.sub(cost); else S[resource] = wallet.sub(cost);
    S.ap.free++; S.ap[resource]++;
    return true;
  }
  function buyAnimal(id) {
    id = String(id);
    const a = G.ANIMALS.find((x) => x.id === id);
    if (!a || S.eternities < 3 || ownsAnimal(id) || S.ap.free < a.cost) return false;
    S.ap.free -= a.cost; S.ap.spent += a.cost; S.animals.push(id);
    return true;
  }
  function respecAnimals() {
    if (!animalCount()) return false;
    S.ap.free += S.ap.spent; S.ap.spent = 0; S.animals = [];
    resetForEternityRun();
    return true;
  }

  // ---------- Lab ----------
  function labUnlocked() { return animalCount() >= 7; }
  function freeLabLevels() {
    if (S.activeEC === 7) return 0;
    let free = animalCount() >= 48 ? 10 : 0;
    free += ecRewardSum(7);
    free += 3 * (S.du[3] || 0) * (1 + 0.2 * dtLevel("bottom1"));
    free += Math.floor(S.ap.free * 0.01 * dtLevel("bottom2"));
    return free;
  }
  function labLevel(key) { return (S.lab.upgrades[key] || 0) + freeLabLevels(); }
  function labPerSec() {
    if (!labUnlocked() || S.activeEC === 7) return dec(0);
    const base = (1 + 0.2 * S.lab.settings.base) * Math.pow(2, S.supernovae);
    const mult = 1 + 0.5 * S.lab.settings.mult;
    const power = (1 + 0.01 * S.lab.settings.power) * (1 + 0.01 * (S.du[9] || 0));
    return dec(base * mult).pow(power);
  }
  function labFlaskRequirement() { return dec(100).mul(new D(2).pow(S.lab.level || 0)); }
  function updateLab(dt) {
    if (!labUnlocked() || S.activeEC === 7) return;
    S.lab.lp = S.lab.lp.add(labPerSec().mul(dt));
    let guard = 0;
    while (S.lab.lp.gte(labFlaskRequirement()) && guard++ < 1000) {
      S.lab.lp = S.lab.lp.sub(labFlaskRequirement());
      S.lab.level++; S.rp++;
      S.totalRP = (S.totalRP || 0) + 1;
    }
  }
  function labCost(kind) {
    const n = S.lab.settings[kind] || 0;
    // (2 * 1.01^n)^n = 2^n * 1.01^(n^2), kept in Decimal.
    return dec(250).mul(new D(2).pow(n)).mul(new D(1.01).pow(n * n));
  }
  function buyLabSetting(kind) {
    if (!labUnlocked() || !(kind in S.lab.settings)) return false;
    const cost = labCost(kind);
    if (S.ep.lt(cost)) return false;
    S.ep = S.ep.sub(cost); S.lab.settings[kind]++;
    return true;
  }
  function buyLabUpgrade(key) {
    if (!labUnlocked() || !(key in S.lab.upgrades) || S.rp < 1) return false;
    S.rp--; S.lab.upgrades[key]++; return true;
  }
  function buyLab(key) { return buyLabUpgrade(key); }
  function respecLab() {
    const refund = Object.values(S.lab.upgrades).reduce((a, b) => a + b, 0);
    S.rp += refund;
    for (const k of Object.keys(S.lab.upgrades)) S.lab.upgrades[k] = 0;
    resetForEternityRun();
    return true;
  }

  // ---------- Eternity Challenges ----------
  function ecUnlocked(id, difficulty) {
    if (S.eternities < 8 || id < 1 || id > 10 || difficulty < 1 || difficulty > 6) return false;
    // Insane Trial 4 is EC4, difficulty 4. It opens the sixth
    // difficulty row for every Eternity Challenge.
    if (difficulty === 6 && !ecCell(4, 4).done) return false;
    if (id > 1 && !ecCell(id - 1, 2).done) return false;
    if (difficulty > 1 && !ecCell(id, difficulty - 1).done) return false;
    return true;
  }
  function ecTarget(id, difficulty) { return dec(G.EC[id - 1].targets[difficulty - 1]); }
  function ecReady(id, difficulty) { return S.maxScore.gte(ecTarget(id, difficulty)); }
  function resetForEternityRun() {
    const keepChallenges = completedEC() >= 3;
    const keptChallenges = S.challenges;
    const keptChallengeTime = S.challengeTimeSum;
    resetCirclesAndScore();
    S.pMult = dec(1); S.pExponent = 1; S.promotions = [0,0,0,0];
    S.iu = {}; S.generators = freshGenerators(); S.generatorPower = dec(1);
    // IP and Infinities belong to the Infinity run and are spent/reset on
    // Eternity. The permanent Eternity/AP/Lab/EC progress is untouched.
    S.ip = dec(0); S.infinities = 0;
    S.challenges = keepChallenges ? keptChallenges : freshChallenges();
    S.challengeTimeSum = keepChallenges ? keptChallengeTime : 0;
    S.activeChallenge = 0;
    S.stars = freshStars(); S.broken = false; S.canBreak = false;
    S.fastestInf = completedEC() >= 10 ? S.fastestInf : null;
    S.infinityTime = 0; S.runTime = 0; S.activeEC = 0;
    checkBreak();
  }
  function enterEC(id, difficulty) {
    if (!ecUnlocked(id, difficulty) || S.activeEC) return false;
    resetForEternityRun();
    S.activeEC = id; S.activeECDifficulty = difficulty;
    return true;
  }
  function completeEC() {
    if (!S.activeEC || !ecReady(S.activeEC, S.activeECDifficulty)) return false;
    const id = S.activeEC, d = S.activeECDifficulty;
    const cell = ecCell(id, d);
    const firstClear = !cell.done;
    if (firstClear) {
      cell.done = true; cell.time = Math.max(0.01, S.runTime);
      S.ap.free++; // each individual EC clear grants one free AP
    } else if (S.runTime < cell.time || cell.time === 0) {
      cell.time = Math.max(0.01, S.runTime);
    }
    S.activeEC = 0;
    resetForEternityRun();
    return true;
  }
  function exitEC() { if (!S.activeEC) return false; S.activeEC = 0; resetForEternityRun(); return true; }

  // ---------- Eternity / Supernova ----------
  function eternityAvailable() { return S.ip.gte(INFINITY_IP); }
  function epGainFormula() {
    if (S.eternities < 32) return dec(1);
    const extra = Math.max(0, (log10(S.ip) - log10(INFINITY_IP)) / 308);
    return pow10(extra).mul(gEPMult());
  }
  function applyEternityMilestones() { /* milestones are derived from Σ */ }
  function doEternity(force) {
    if (!force && !eternityAvailable()) return false;
    const gain = force ? dec(1) : epGainFormula();
    S.ep = S.ep.add(gain);
    S.eternities++;
    const elapsed = Math.max(0.01, S.runTime);
    if (S.fastestEternity == null || elapsed < S.fastestEternity) S.fastestEternity = elapsed;
    resetForEternityRun();
    applyEternityMilestones();
    return true;
  }
  function supernovaUnlocked() { return completedEC() >= 8; }
  function supernovaCost() { return pow10(6 + S.supernovae * 2); }
  function doSupernova() {
    if (!supernovaUnlocked() || S.maxScore.lt(supernovaCost())) return false;
    S.supernovae++; S.ap.free += 2;
    return doEternity(true);
  }

  // ---------- Dilation ----------
  function dilationUnlocked() { return animalCount() >= 81; }
  function duCost(id) {
    const def = G.DILATION.find((x) => x.id === id);
    return dec(def.cost).mul(new D(def.growth).pow(S.du[id] || 0));
  }
  function buyDU(id) {
    if (!dilationUnlocked()) return false;
    const cost = duCost(id);
    if (S.dp.lt(cost)) return false;
    S.dp = S.dp.sub(cost); S.du[id] = (S.du[id] || 0) + 1;
    return true;
  }
  function penaltyPower(id) {
    if (id === 10) return num(G.EC[9].penalties[S.activeECDifficulty - 1], 3);
    return 1;
  }
  function dpIncome() {
    if (!dilationUnlocked() || S.maxScoreDil.lte(0)) return dec(0);
    const l = Math.max(0, log10(S.maxScoreDil.add(1)));
    if (l <= 0) return dec(0);
    let x = l / 5;
    // Check the higher softcap first; the old branch order made it unreachable.
    if (l >= 354219) x = Math.pow((Math.pow(l / 15000, 0.6) * 3) / 20, 0.4) * 20000;
    else if (l >= 15000) x = Math.pow(l / 15000, 0.6) * 3000;
    let income = dec(l / 20).pow(1.702).mul(new D(1.0006).pow(x));
    income = income.mul(new D(1.07).pow((S.du[2] || 0) * (1 + 0.1 * dtLevel("middle1"))));
    income = income.mul(ecRewardProduct(10));
    income = income.mul(achievementDPMult());
    income = income.mul(1 + 0.001 * S.ap.free * (1 + 0.0005 * dtLevel("center")));
    income = income.mul(new D(2).pow(0.25 * dtLevel("bottom3") * S.supernovae));
    income = income.mul(1 + 0.25 * dtLevel("top2") * Math.log10(1 + S.eternities));
    return income;
  }
  function updateDP(dt) { if (dilationUnlocked()) S.dp = S.dp.add(dpIncome().mul(dt)); }
  function enterDilation() {
    if (!dilationUnlocked() || S.inDilation) return false;
    resetForEternityRun();
    S.inDilation = true;
    return true;
  }
  function exitDilation() {
    if (!S.inDilation) return false;
    if (S.maxScore.gt(S.maxScoreDil)) S.maxScoreDil = S.maxScore;
    S.inDilation = false;
    return doEternity(true);
  }

  // ---------- Dilation Tree ----------
  function dtLevel(id) { return S.dilationTree[id] || 0; }
  function dilationTreeUnlocked() { return completedEC() >= 50; }
  function dtpCost() { return pow10(27 + S.dtp); }
  function buyDTP() {
    if (!dilationTreeUnlocked() || S.dp.lt(dtpCost())) return false;
    S.dp = S.dp.sub(dtpCost()); S.dtp++; return true;
  }
  function buyDTU(id) {
    const def = G.DILATION_TREE.find((x) => x.id === id);
    if (!def || !dilationTreeUnlocked() || S.dtp < 1 || dtLevel(id) >= def.max) return false;
    if (def.requires && dtLevel(def.requires) < 1) return false;
    S.dtp--; S.dilationTree[id] = dtLevel(id) + 1;
    return true;
  }
  function respecDilationTree() {
    let refund = 0;
    for (const k of Object.keys(S.dilationTree)) refund += S.dilationTree[k];
    S.dtp += refund; S.dilationTree = {}; S.dp = dec(0); S.maxScoreDil = dec(0);
    resetForEternityRun();
    return true;
  }

  // ---------- Slowdown ----------
  function slowdownUnlocked() { return animalCount() >= 1; }
  function canSlowdown() {
    if (!slowdownUnlocked()) return false;
    for (let i = 0; i < S.circles.length; i++) if (S.circles[i].unlocked && circleLaps(i).lte(10)) return false;
    return true;
  }
  function doSlowdown() {
    if (!canSlowdown()) return false;
    S.slowdown++;
    S.totalSlowdowns = (S.totalSlowdowns || 0) + 1;
    // Slowdown даёт бесплатное вознесение каждому открытому цвету.
    for (const c of S.circles) if (c.unlocked) { c.asc++; c.level = Math.min(c.level, circleCap(S.circles.indexOf(c))); }
    return true;
  }
  function doSpeedup() { if (S.slowdown > 0) { S.slowdown--; return true; } return false; }

  // ---------- разблокировки и автоматика ----------
  function checkUnlocks() {
    unlockNext();
    if (S.maxScore.gte(INFINITY_SCORE)) S._infUnlocked = true;
    if (S.ip.gte(INFINITY_IP)) S._etUnlocked = true;
    checkBreak();
  }
  function autoUnlocked(kind) {
    if (!S) return false;
    if (kind === "buy") return iuBought("1;1");
    if (kind === "ascend") return iuBought("2;2");
    if (kind === "prestige") return iuBought("5;3");
    if (kind === "promote") return iuBought("10;1");
    if (kind === "infinity") return iuBought("15;1");
    if (kind === "eternity") return S.eternities >= 16;
    if (kind === "iu") return S.eternities >= 12;
    if (kind === "generators") return S.eternities >= 14;
    if (kind === "stars") return S.eternities >= 16;
    if (kind === "slowdown") return animalCount() >= 4;
    if (kind === "ap" || kind === "animals") return S.eternities >= 3;
    if (kind === "lab" || kind === "rp") return labUnlocked();
    if (kind === "supernova") return supernovaUnlocked();
    if (kind === "du") return dilationUnlocked();
    if (kind === "dtp") return dilationTreeUnlocked();
    return false;
  }
  function setAuto(kind, value) {
    if (!S || !(kind in S.auto)) return false;
    if (value && !autoUnlocked(kind)) return false;
    S.auto[kind] = !!value;
    return true;
  }
  function setAutoSetting(key, value) {
    if (!S || !(key in S.autoSettings)) return false;
    S.autoSettings[key] = value;
    // Keep the original fields in sync for older saves and integrations.
    if (key === "autoPrestigeMult") { const n = Number(value); S.autoPrestigeMult = Number.isFinite(n) ? n : value; }
    if (key === "autoPromoteLevels") S.autoPromoteLevels = Number(value);
    return true;
  }
  function autoSettingValue(key, fallback) {
    const value = S.autoSettings[key];
    return value == null || value === "" ? fallback : value;
  }
  function autoTimeReady(key, current) {
    const setting = Number(S.autoSettings[key] || 0);
    return !Number.isFinite(setting) || setting <= 0 || current >= setting;
  }
  function runAutomations() {
    if (!S) return false;
    let changed = false;
    if (S.auto.buy && autoUnlocked("buy")) {
      const mode = S.autoSettings.buyAmount || 1;
      for (let i = 0; i < S.circles.length; i++) {
        if (S.circles[i].unlocked) changed = buyCircle(i, mode === "max" ? "max" : +mode) > 0 || changed;
      }
    }
    if (S.auto.ascend && autoUnlocked("ascend")) {
      for (let i = 0; i < S.circles.length; i++) if (canAscend(i)) changed = ascend(i) || changed;
    }
    if (S.auto.slowdown && autoUnlocked("slowdown") && canSlowdown()) changed = doSlowdown() || changed;
    if (S.auto.ap && autoUnlocked("ap")) {
      const resource = S.autoSettings.autoAPResource || "ep";
      if (["ep", "ip", "score"].indexOf(resource) !== -1) {
        const wallet = resource === "score" ? S.score : S[resource];
        if (wallet.gte(apCost(resource))) changed = buyAP(resource) || changed;
      }
    }
    if (S.auto.animals && autoUnlocked("animals") && animalCount() < 81) {
      const animal = G.ANIMALS.find((a) => !ownsAnimal(a.id) && S.ap.free >= a.cost);
      if (animal) changed = buyAnimal(animal.id) || changed;
    }
    if (S.auto.lab && autoUnlocked("lab")) {
      for (const key of ["base", "mult", "power"]) {
        if (S.ep.gte(labCost(key))) { changed = buyLabSetting(key) || changed; break; }
      }
    }
    if (S.auto.rp && autoUnlocked("rp") && S.rp >= 1) {
      const key = S.autoSettings.autoRPPriority || "ip";
      if (key in S.lab.upgrades) changed = buyLab(key) || changed;
      else changed = buyLab(Object.keys(S.lab.upgrades)[0]) || changed;
    }
    if (S.auto.iu && autoUnlocked("iu")) {
      const def = G.IU.find((x) => iuAvailable(x.id) && S.ip.gte(iuCost(x.id)));
      if (def) changed = buyIU(def.id) || changed;
    }
    if (S.auto.generators && autoUnlocked("generators")) {
      const i = S.generators.findIndex((g, i) => genUnlocked(i) && S.ip.gte(genCost(i)));
      if (i >= 0) changed = buyGenerator(i) || changed;
    }
    if (S.auto.stars && autoUnlocked("stars") && starsUnlocked()) {
      if (S.ip.gte(starCost())) changed = buyStar() || changed;
      else for (const k of Object.keys(S.stars.up)) if (S.stars.dust.gte(starUpgradeCost(k))) { changed = buyStarUpgrade(k) || changed; break; }
    }
    if (S.auto.du && autoUnlocked("du")) {
      const def = G.DILATION.find((x) => S.dp.gte(duCost(x.id)));
      if (def) changed = buyDU(def.id) || changed;
    }
    if (S.auto.dtp && autoUnlocked("dtp") && S.dtp < Number(autoSettingValue("autoDTPLimit", 65)) && S.dp.gte(dtpCost())) changed = buyDTP() || changed;

    // A reset ends this automation pass. This prevents a chain of resets in
    // one tick and makes each automation's threshold observable to the player.
    if (S.auto.supernova && autoUnlocked("supernova") && S.maxScore.gte(supernovaCost())) { doSupernova(); return true; }
    if (S.auto.eternity && autoUnlocked("eternity") && eternityAvailable() && epGainFormula().gte(dec(autoSettingValue("autoEternityEP", 1))) && autoTimeReady("autoEternityTime", S.runTime)) { doEternity(); return true; }
    if (S.auto.infinity && autoUnlocked("infinity") && infinityAvailable() && ipGainFormula().gte(dec(autoSettingValue("autoInfinityIP", 1))) && autoTimeReady("autoInfinityTime", S.infinityTime)) { doInfinity(); return true; }
    if (S.auto.promote && autoUnlocked("promote") && promoteAvailable() && S.pMult.gte(dec(autoSettingValue("autoPromoteMult", "1e6"))) && promotionXp() >= Number(autoSettingValue("autoPromoteLevels", 1))) {
      const order = String(S.autoSettings.autoPromoteOrder || "1234").split("").map(Number).filter((n) => n >= 1 && n <= 4);
      if (order.length) {
        const turn = (S.promotionTurn || 0) % order.length;
        const idx = order[turn] - 1;
        S.promotionTurn = (turn + 1) % order.length;
        if (doPromote(idx)) return true;
      }
    }
    if (S.auto.prestige && autoUnlocked("prestige") && prestigeAvailable() && prestigeGain().mult.gte(dec(autoSettingValue("autoPrestigeMult", 1000))) && autoTimeReady("autoPrestigeTime", S.infinityTime)) { doPrestige(); return true; }
    return changed;
  }

  // ---------- игровой цикл ----------
  function tick(rawDt, offline) {
    if (!S) return;
    let dt = Math.min(Math.max(0, rawDt), offline ? 8 * 3600 : 0.25) * (S.speed || 1);
    if (dt <= 0) return;
    S.runTime += dt; S.infinityTime += dt; S.playTime = (S.playTime || 0) + dt;
    updateAchievementStats();
    const globalMult = gMultGain();
    for (let i = 0; i < S.circles.length; i++) {
      const c = S.circles[i];
      if (!c.unlocked || (S.activeChallenge === 9 && i >= 4)) continue;
      const laps = circleLaps(i).mul(dt);
      c.mult = c.mult.add(c.multGain.mul(globalMult).mul(laps));
    }
    const income = revolutionIncome();
    S.score = S.score.add(income.mul(dt));
    if (S.score.gt(S.maxScore)) S.maxScore = S.score;
    if (S._infUnlocked) updateGenerators(dt);
    if (starsUnlocked()) S.stars.dust = S.stars.dust.add(starDustPerSec().mul(dt));
    updateLab(dt);
    updateDP(dt);
    const passive = passiveInfinityRate();
    if (passive > 0) S.infinities += passive * dt;
    if (animalCount() >= 20 && completedEC() >= 10 && infinityAvailable()) S.ip = S.ip.add(ipGainFormula().mul(dt));
    runAutomations();
    checkUnlocks();
    updateAchievementStats();
    if (S.playTime - (S.lastAchievementCheck || 0) >= 0.5) {
      S.lastAchievementCheck = S.playTime;
      checkAchievements();
    }
  }

  // ---------- сериализация ----------
  const MARK = "d:";
  function encode(value) {
    if (value instanceof D) return MARK + value.toString();
    if (Array.isArray(value)) return value.map(encode);
    if (value && typeof value === "object") {
      const out = {};
      for (const k of Object.keys(value)) out[k] = encode(value[k]);
      return out;
    }
    return value;
  }
  function serialize() { return JSON.stringify(encode(S)); }
  function hydrate(o) {
    const base = newState();
    const s = Object.assign(base, o || {});
    s.score = dec(o && o.score != null ? o.score : 4);
    s.maxScore = dec(o && o.maxScore != null ? o.maxScore : 4);
    s.pMult = dec(o && o.pMult != null ? o.pMult : 1);
    s.ip = dec(o && o.ip != null ? o.ip : 0); s.ep = dec(o && o.ep != null ? o.ep : 0);
    s.dp = dec(o && o.dp != null ? o.dp : 0); s.maxScoreDil = dec(o && o.maxScoreDil != null ? o.maxScoreDil : 0);
    s.generatorPower = dec(o && o.generatorPower != null ? o.generatorPower : 1);
    s.circles = freshCircles().map((c, i) => {
      const old = o && o.circles && o.circles[i] ? o.circles[i] : {};
      return Object.assign(c, old, { mult:dec(old.mult == null ? 1 : old.mult), multGain:dec(old.multGain == null ? 0.01 : old.multGain) });
    });
    s.generators = freshGenerators().map((g, i) => {
      const old = o && o.generators && o.generators[i] ? o.generators[i] : {};
      return Object.assign(g, old, { amount:dec(old.amount == null ? 0 : old.amount) });
    });
    s.stars = Object.assign(freshStars(), o && o.stars ? o.stars : {});
    s.stars.dust = dec(s.stars.dust == null ? 0 : s.stars.dust);
    s.stars.up = Object.assign({ generators:0,infGain:0,expBox:0,passive:0 }, s.stars.up || {});
    s.lab = Object.assign(freshLab(), o && o.lab ? o.lab : {});
    s.lab.lp = dec(s.lab.lp == null ? 0 : s.lab.lp);
    s.lab.upgrades = Object.assign({ ip:0,asc:0,star:0,ep:0,gen:0,common:0 }, s.lab.upgrades || {});
    s.lab.settings = Object.assign({ base:0,mult:0,power:0 }, s.lab.settings || {});
    s.ap = Object.assign({ free:0,spent:0,ep:0,ip:0,score:0 }, o && o.ap ? o.ap : {});
    s.challenges = freshChallenges().map((c, i) => Object.assign(c, o && o.challenges && o.challenges[i] ? o.challenges[i] : {}));
    s.ec = freshEC().map((row, i) => row.map((c, j) => Object.assign(c, o && o.ec && o.ec[i] && o.ec[i][j] ? o.ec[i][j] : {})));
    s.animals = Array.isArray(o && o.animals) ? o.animals.map(String) : [];
    s.iu = o && o.iu ? o.iu : {}; s.du = o && o.du ? o.du : {}; s.dilationTree = o && o.dilationTree ? o.dilationTree : {};
    s.auto = Object.assign({ buy:false,ascend:false,prestige:false,promote:false,infinity:false,eternity:false,iu:false,generators:false,stars:false,slowdown:false,ap:false,animals:false,lab:false,rp:false,supernova:false,du:false,dtp:false }, o && o.auto ? o.auto : {});
    s.autoSettings = Object.assign({ buyAmount:1,autoPrestigeMult:1000,autoPrestigeTime:0,autoPromoteLevels:1,autoPromoteMult:"1e6",autoPromoteOrder:"1234",autoInfinityIP:1,autoInfinityTime:0,autoEternityEP:1,autoEternityTime:0,autoAPResource:"ep",autoRPPriority:"ip",autoDTPLimit:65 }, o && o.autoSettings ? o.autoSettings : {});
    s.achievements = Object.assign({}, o && o.achievements ? o.achievements : {});
    s.flags = Object.assign({}, o && o.flags ? o.flags : {});
    s.maxCircleMult = dec(o && o.maxCircleMult != null ? o.maxCircleMult : 1);
    s.maxPMult = dec(o && o.maxPMult != null ? o.maxPMult : 1);
    s.maxIP = dec(o && o.maxIP != null ? o.maxIP : 0);
    s.bestIPGain = dec(o && o.bestIPGain != null ? o.bestIPGain : 0);
    s.lastAchievementCheck = o && o.lastAchievementCheck != null ? o.lastAchievementCheck : 0;
    s.maxPExponent = o && o.maxPExponent != null ? o.maxPExponent : 1;
    s.playTime = o && o.playTime != null ? o.playTime : 0;
    s.totalAscensions = o && o.totalAscensions != null ? o.totalAscensions : 0;
    s.totalPrestiges = o && o.totalPrestiges != null ? o.totalPrestiges : 0;
    s.totalPromotions = o && o.totalPromotions != null ? o.totalPromotions : 0;
    s.totalSlowdowns = o && o.totalSlowdowns != null ? o.totalSlowdowns : 0;
    s.totalRP = o && o.totalRP != null ? o.totalRP : 0;
    s.runPrestiges = o && o.runPrestiges != null ? o.runPrestiges : 0;
    s.runAscensions = o && o.runAscensions != null ? o.runAscensions : 0;
    s.runPromotions = o && o.runPromotions != null ? o.runPromotions : 0;
    s.autoPrestigeMult = s.autoSettings.autoPrestigeMult;
    s.autoPromoteLevels = s.autoSettings.autoPromoteLevels;
    s.lastSave = o && o.lastSave ? o.lastSave : Date.now();
    return s;
  }
  function deserialize(str) {
    const o = JSON.parse(str, (k, v) => {
      if (typeof v === "string" && (v.indexOf(MARK) === 0 || v.indexOf("\u0001D\u0001") === 0)) return new D(v.replace(/^d:|\u0001D\u0001/g, ""));
      return v;
    });
    return hydrate(o);
  }
  function save() {
    const text = serialize();
    try { if (global.localStorage) global.localStorage.setItem("revolution_idle_clone_v2", text); } catch (e) {}
    return text;
  }
  function load() {
    try {
      const text = global.localStorage && global.localStorage.getItem("revolution_idle_clone_v2");
      if (text) {
        S = deserialize(text);
        const elapsed = Math.max(0, (Date.now() - S.lastSave) / 1000);
        if (elapsed > 2) tick(Math.min(elapsed, 8 * 3600), true);
        return true;
      }
    } catch (e) { /* повреждённое сохранение не мешает запуску */ }
    S = newState(); return false;
  }
  function hardReset() { S = newState(); save(); }
  function init() { if (!S) load(); }
  function setS(value) { S = value && value.score ? hydrate(value) : newState(); }

  global.Engine = {
    D, fmt, fmtX, fmtPow, fmtInt, fmtTime, dec, num, log10,
    get S() { return S; }, setS, newState, init, tick, save, load, hardReset, serialize, deserialize,
    buyCircle, nextCost, circleCap, canAscend, ascend, revolutionIncome, circleMultGain, circleLaps, unlockNext,
    prestigeAvailable, prestigeGain, doPrestige, promoteAvailable, promotionXp, doPromote, promoBonus,
    infinityAvailable, ipGainFormula, doInfinity, genCost, genUnlocked, buyGenerator, updateGenerators, genBonusMult,
    iuAvailable, iuCost, buyIU, iuBought, iuLevel, enterChallenge, exitChallenge, toggleBreak, checkBreak,
    starsUnlocked, starCost, starDustPerSec, starBase, starExp, starUpgradeCost, buyStar, buyStarUpgrade, passiveInfinityRate,
    eternityAvailable, epGainFormula, doEternity, applyEternityMilestones,
    animalCount, ownsAnimal, completedEM, completedAM, completedEC, apCost, buyAP, buyAnimal, respecAnimals,
    labUnlocked, labPerSec, labFlaskRequirement, labCost, buyLabSetting, buyLab, buyLabUpgrade, respecLab, labLevel,
    ecUnlocked, ecTarget, ecReady, enterEC, completeEC, exitEC,
    supernovaUnlocked, supernovaCost, doSupernova,
    dilationUnlocked, dpIncome, buyDU, duCost, enterDilation, exitDilation,
    dilationTreeUnlocked, dtpCost, buyDTP, buyDTU, respecDilationTree, dtLevel,
    slowdownUnlocked, canSlowdown, doSlowdown, doSpeedup,
    gMultGain, gLapSpeed, gAscPower, gCommonExponent, gGenExponent, gIPMult, gEPMult,
    eternityBonus,
    achievementCount, achievementProgress, checkAchievements, updateAchievementStats,
    achievementMultBonus, achievementGeneratorBonus, achievementIPMult, achievementDPMult,
    autoUnlocked, setAuto, setAutoSetting, runAutomations,
    CIRCLES: G.CIRCLES, G,
  };
})(typeof window !== "undefined" ? window : globalThis);
