const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { JSDOM, VirtualConsole } = require('jsdom');

const root = path.resolve(__dirname, '..');
const errors = [];
const virtualConsole = new VirtualConsole();
virtualConsole.on('jsdomError', (error) => errors.push(error));
virtualConsole.on('error', (error) => errors.push(error));
const dom = new JSDOM(fs.readFileSync(path.join(root, 'src/index.html'), 'utf8'), {
  url: 'https://example.test/', runScripts: 'outside-only', pretendToBeVisual: true, virtualConsole,
});
const { window } = dom;
window.requestAnimationFrame = () => 0;
window.cancelAnimationFrame = () => {};
window.confirm = () => true;
for (const file of ['decimal.js', 'data.js', 'engine.js', 'ui.js']) {
  window.eval(fs.readFileSync(path.join(root, 'src/js', file), 'utf8'));
}
window.UI.initUI();
const E = window.Engine;
const D = E.D;
const $ = (selector) => window.document.querySelector(selector);
const $$ = (selector) => [...window.document.querySelectorAll(selector)];
const big = (value) => new D(value);

function reset() {
  E.setS(E.newState());
  window.UI.refresh();
}
function show(tab, sub) {
  window.UI.showTab(tab);
  const selector = tab === 'infinity' ? '#infSubtabs' : tab === 'eternity' ? '#etSubtabs' : '#dilSubtabs';
  const key = tab === 'infinity' ? 'sub' : tab === 'eternity' ? 'et' : 'dil';
  if (sub) $(`${selector} [data-${key}="${sub}"]`).click();
}
function click(action, id, difficulty) {
  let selector = `.panel.active [data-action="${action}"]`;
  if (id !== undefined) selector += `[data-id="${id}"]`;
  if (difficulty !== undefined) selector += `[data-difficulty="${difficulty}"]`;
  const element = $(selector);
  assert(element, `missing UI action ${action} ${id || ''}`);
  element.dispatchEvent(new window.MouseEvent('click', { bubbles: true }));
}
function unlockInfinity() {
  E.S._infUnlocked = true;
  E.S.ip = big('1e100');
}
function unlockEternity() {
  E.S._etUnlocked = true;
  E.S.eternities = 8;
  E.S.ep = big('1e100');
}
function unlockDilation() {
  E.S.animals = E.G.ANIMALS.map((animal) => animal.id);
  E.S.dp = big('1e100');
  for (const row of E.S.ec) for (const cell of row) cell.done = true;
}

// Revolution actions.
reset(); E.S.score = big('1e6'); show('revolution'); click('buyCircle', 0);
assert(E.S.circles[0].level > 5);
reset(); E.S.circles[0].level = E.circleCap(0); show('revolution'); click('ascend', 0);
assert.equal(E.S.circles[0].asc, 1);
reset(); E.S.score = big('1e10'); E.S.maxScore = big('1e10'); show('revolution'); $('#prestigeBtn').click();
assert(E.S.pMult.gt(1));
reset(); E.S.pMult = big(1000); show('revolution'); $('#promoteBtn').click();
assert(E.S.promotions.some((level) => level > 0));

// Infinity actions.
reset(); unlockInfinity(); show('infinity', 'upgrades'); click('buyIU', '1;1');
assert(E.iuBought('1;1'));
reset(); unlockInfinity(); show('infinity', 'generators'); click('buyGen', 0);
assert.equal(E.S.generators[0].bought, 1);
reset(); unlockInfinity(); E.S.iu['7;1'] = 1; show('infinity', 'challenges'); click('enterChallenge', 1);
assert.equal(E.S.activeChallenge, 1); click('exitChallenge', 1);
assert.equal(E.S.activeChallenge, 0);
reset(); unlockInfinity(); for (const challenge of E.S.challenges) challenge.done = true; E.checkBreak(); show('infinity', 'challenges'); click('toggleBreak');
assert.equal(E.S.broken, true);
reset(); unlockInfinity(); E.S.iu['21;1'] = 1; E.S.ip = big('1e40'); show('infinity', 'stars'); click('buyStar');
assert.equal(E.S.stars.count, 1);
E.S.stars.dust = big('1e6'); click('buyStarUp', 'infGain');
assert.equal(E.S.stars.up.infGain, 1);
reset(); E.S._infUnlocked = true; E.S.score = big('1.79e308'); E.S.maxScore = big('1.79e308'); show('infinity'); click('infinity');
assert.equal(E.S.infinities, 1);

// Eternity, zoo, Lab and EC actions.
reset(); E.S._etUnlocked = true; E.S.ip = big('1.79e308'); show('eternity'); click('eternity');
assert.equal(E.S.eternities, 1);
reset(); unlockEternity(); E.S.eternities = 3; show('eternity', 'animals'); click('buyAP', 'ep');
assert.equal(E.S.ap.ep, 1);
E.S.ap.free = 10; click('buyAnimal', '11');
assert(E.ownsAnimal('11'));
reset(); unlockEternity(); E.S.animals = ['11']; E.S.ap.spent = 1; show('eternity', 'animals'); click('respecAnimals');
assert.equal(E.animalCount(), 0);
reset(); unlockEternity(); E.S.animals = E.G.ANIMALS.slice(0, 7).map((animal) => animal.id); show('eternity', 'lab'); click('buyLabSetting', 'base');
assert.equal(E.S.lab.settings.base, 1);
E.S.rp = 1; click('buyLab', 'ip');
assert.equal(E.S.lab.upgrades.ip, 1);
click('respecLab');
assert.equal(E.S.lab.upgrades.ip, 0);
reset(); unlockEternity(); show('eternity', 'ec'); click('enterEC', 1, 1);
assert.equal(E.S.activeEC, 1);
E.S.maxScore = E.ecTarget(1, 1); click('completeEC');
assert.equal(E.S.ec[0][0].done, true);
reset(); unlockEternity(); show('eternity', 'ec'); click('enterEC', 1, 1); click('exitEC');
assert.equal(E.S.activeEC, 0);
reset(); unlockEternity(); for (let i = 0; i < 8; i++) E.S.ec[i][0].done = true; E.S.maxScore = E.supernovaCost(); show('eternity', 'supernova'); click('supernova');
assert.equal(E.S.supernovae, 1);

// Dilation actions.
reset(); unlockDilation(); show('dilation', 'upgrades'); click('dilation-toggle');
assert.equal(E.S.inDilation, true); click('dilation-toggle');
assert.equal(E.S.inDilation, false);
reset(); unlockDilation(); show('dilation', 'upgrades'); click('buyDU', 1);
assert.equal(E.S.du[1], 1);
reset(); unlockDilation(); show('dilation', 'tree'); click('buyDTP'); click('buyDTU', 'center');
assert.equal(E.S.dilationTree.center, 1);
click('respecTree');
assert.equal(E.S.dilationTree.center, undefined);

// Slowdown/speedup and settings import/export.
reset(); E.S.animals = ['11']; for (const circle of E.S.circles) { circle.unlocked = true; circle.level = 100; } E.S.promotions[1] = 1000; show('revolution'); $('#slowdownBtn').click();
assert(E.S.slowdown > 0); $('#speedupBtn').click();
assert.equal(E.S.slowdown, 0);
$('#settingsBtn').click(); $('#exportBtn').click();
const exported = $('#saveBox').value;
assert(exported.length > 100);
E.S.score = big(999); $('#saveBox').value = exported; $('#importBtn').click();
assert.notEqual(E.S.score.toNumber(), 999);
$('#closeModal').click();

assert.deepEqual(errors.map((error) => error.message), [], 'DOM errors during action tests');
console.log('UI actions: purchases, resets, challenges, zoo, Lab, Dilation, slowdown and import/export passed');
window.close();
