const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');

const root = path.resolve(__dirname, '..');
const storage = new Map();
const context = {
  console,
  Date,
  performance,
  localStorage: {
    getItem: (key) => storage.get(key) || null,
    setItem: (key, value) => storage.set(key, value),
  },
};
context.window = context;
context.globalThis = context;
vm.createContext(context);
for (const file of ['decimal.js', 'data.js', 'engine.js']) {
  vm.runInContext(fs.readFileSync(path.join(root, 'src/js', file), 'utf8'), context, { filename: file });
}
const E = context.Engine;
const D = E.D;
const fresh = () => { E.setS(E.newState()); return E.S; };
const big = (value) => new D(value);
const infinityScore = () => big('1.79e308');

// Revolution: starting state, income, purchases, ascension and prestige.
let S = fresh();
assert.equal(S.circles[0].level, 5);
assert.equal(S.circles[0].unlocked, true);
assert.equal(S.circles[1].unlocked, true);
assert.equal(S.circles[2].unlocked, false);
const initialScore = S.score.toNumber();
E.tick(0.1);
assert(S.score.toNumber() > initialScore, 'score should grow from circle laps');
S.score = big('1e6'); S.maxScore = big('1e6');
assert.equal(E.buyCircle(0, 1), 1);
S.circles[1].level = 5;
E.unlockNext();
assert.equal(S.circles[2].unlocked, true, 'yellow unlocks after five orange levels');
S.circles[0].level = E.circleCap(0);
assert.equal(E.ascend(0), true);
assert.equal(S.circles[0].asc, 1);
assert.equal(S.circles[0].level, 5);
S.score = big('1e10'); S.maxScore = big('1e10');
assert.equal(E.prestigeAvailable(), true);
assert(E.prestigeGain().mult.gt(1));
assert.equal(E.doPrestige(), true);
assert(S.pMult.gt(1));
assert.equal(S.maxScore.toNumber(), 4);

// Promotion formulas and reset.
S = fresh();
S.pMult = big(1000);
assert.equal(E.promotionXp(), 1);
assert.equal(E.promoBonus(2, 0), 10);
assert.equal(E.doPromote(2), true);
assert.equal(S.promotions[2], 1);
assert.equal(S.pMult.toNumber(), 1);

// Infinity, IU, generators and all nine challenges.
S = fresh();
S.score = infinityScore(); S.maxScore = infinityScore();
assert.equal(E.infinityAvailable(), true);
assert.equal(E.doInfinity(), true);
assert.equal(S.infinities, 1);
assert.equal(S.ip.toNumber(), 1);
assert.equal(S.maxScore.toNumber(), 4);
assert.equal(E.buyIU('1;1'), true);
S.ip = big('1e6');
assert.equal(E.buyGenerator(0), true);
E.updateGenerators(1);
assert(S.generatorPower.gte(1));
S = fresh();
S._infUnlocked = true;
S.iu['7;1'] = 1;
for (let id = 1; id <= 9; id++) {
  assert.equal(E.enterChallenge(id), true, `enter IC${id}`);
  S.score = infinityScore(); S.maxScore = infinityScore();
  assert.equal(E.doInfinity(), true, `complete IC${id}`);
}
assert.equal(S.challenges.every((challenge) => challenge.done), true);
assert.equal(S.canBreak, true);
E.toggleBreak();
assert.equal(S.broken, true);

// Stars and Stardust upgrades.
S = fresh();
S.iu['21;1'] = 1;
S.ip = big('1e40');
assert.equal(E.starsUnlocked(), true);
assert.equal(E.buyStar(), true);
S.stars.dust = big('1e6');
assert.equal(E.buyStarUpgrade('infGain'), true);
assert.equal(S.stars.up.infGain, 1);
assert(E.starDustPerSec().gt(0));

// Eternity resets the Infinity run but keeps permanent Eternity progress.
S = fresh();
S.ip = infinityScore();
assert.equal(E.eternityAvailable(), true);
assert.equal(E.doEternity(), true);
assert.equal(S.eternities, 1);
assert.equal(S.ep.toNumber(), 1);
assert.equal(S.ip.toNumber(), 0);
assert.equal(S.infinities, 0);
S.eternities = 3;
S.ep = big('1e6');
assert.equal(E.buyAP('ep'), true);
assert.equal(E.buyAnimal('11'), true);
// AP costs must remain finite Decimal values even after hundreds of purchases.
S.ap.ep = 1524;
const lateApCost = E.apCost('ep');
assert(lateApCost instanceof D);
assert(Number.isFinite(lateApCost.e), 'late AP cost should have a finite Decimal exponent');
S.ep = lateApCost;
assert.equal(E.buyAP('ep'), true);
S.animals = E.G.ANIMALS.slice(0, 7).map((animal) => animal.id);
assert.equal(E.labUnlocked(), true);
assert(E.labPerSec().gt(0));
S.rp = 1;
assert.equal(E.buyLab('ip'), true);

// Eternity Challenges: sequential unlocks, sixth difficulty and one AP per first clear.
S = fresh();
S.eternities = 8;
assert.equal(E.ecUnlocked(1, 1), true);
assert.equal(E.ecUnlocked(2, 1), false);
S.ec[0][1].done = true;
assert.equal(E.ecUnlocked(2, 1), true);
assert.equal(E.ecUnlocked(1, 6), false);
S.ec[3][3].done = true;
S.ec[0][4].done = true;
assert.equal(E.ecUnlocked(1, 6), true);
assert.equal(E.enterEC(1, 1), true);
S.maxScore = E.ecTarget(1, 1);
const apBefore = S.ap.free;
assert.equal(E.completeEC(), true);
assert.equal(S.ap.free, apBefore + 1);
assert.equal(E.enterEC(1, 1), true);
S.maxScore = E.ecTarget(1, 1);
assert.equal(E.completeEC(), true);
assert.equal(S.ap.free, apBefore + 1, 'replaying a cleared EC must not grant AP again');

// Supernova.
S = fresh();
S.eternities = 8;
for (let i = 0; i < 8; i++) S.ec[i][0].done = true;
assert.equal(E.supernovaUnlocked(), true);
S.maxScore = E.supernovaCost();
assert.equal(E.doSupernova(), true);
assert.equal(S.supernovae, 1);

// Dilation, DU, DTP and the tree.
S = fresh();
S.animals = E.G.ANIMALS.map((animal) => animal.id);
assert.equal(E.dilationUnlocked(), true);
S.maxScoreDil = big('1e100');
assert(E.dpIncome().gt(0));
S.dp = big('1e100');
assert.equal(E.buyDU(1), true);
for (const row of S.ec) for (const cell of row) cell.done = true;
assert.equal(E.dilationTreeUnlocked(), true);
assert.equal(E.buyDTP(), true);
assert.equal(E.buyDTU('center'), true);
assert.equal(E.buyDTP(), true);
assert.equal(E.buyDTU('top1'), true);

// Decimal and nested save data survive a round trip.
const encoded = E.serialize();
const restored = E.deserialize(encoded);
assert(restored.score instanceof D);
assert(restored.ip instanceof D);
assert(restored.maxScoreDil instanceof D);
assert.equal(restored.circles.length, 10);
assert.equal(restored.ec.length, 10);
assert.equal(restored.animals.length, 81);
assert.deepEqual(restored.du, S.du);
assert.deepEqual(restored.dilationTree, S.dilationTree);

console.log('Engine smoke: Revolution, Infinity, Eternity, Dilation and save/load passed');
