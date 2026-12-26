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
  url: 'https://example.test/',
  runScripts: 'outside-only',
  pretendToBeVisual: true,
  virtualConsole,
});
const { window } = dom;
window.requestAnimationFrame = () => 0;
window.cancelAnimationFrame = () => {};
window.confirm = () => true;
for (const file of ['decimal.js', 'data.js', 'engine.js', 'ui.js']) {
  window.eval(fs.readFileSync(path.join(root, 'src/js', file), 'utf8'));
}

window.UI.initUI();
const Engine = window.Engine;
const state = Engine.S;
assert(state, 'engine state should initialize');
assert.equal(window.document.querySelectorAll('#circles .circle').length, 10);

// Open every layer and every sub-panel with a rich test state.
state._infUnlocked = true;
state._etUnlocked = true;
state.eternities = 100;
state.animals = Engine.G.ANIMALS.map((animal) => animal.id);
state.ip = new Engine.D('1e1000');
state.ep = new Engine.D('1e1000');
state.dp = new Engine.D('1e1000');
state.score = new Engine.D('1e1000');
state.maxScore = new Engine.D('1e1000');
state.ap.free = 10000;
for (const row of state.ec) for (const cell of row) cell.done = true;

for (const tab of ['revolution', 'infinity', 'eternity', 'dilation', 'achievements', 'automation']) {
  window.UI.showTab(tab);
  assert(window.document.querySelector('.panel.active'), `${tab} panel should render`);
}
for (const [selector, key] of [['#infSubtabs', 'sub'], ['#etSubtabs', 'et'], ['#dilSubtabs', 'dil']]) {
  for (const button of window.document.querySelectorAll(`${selector} .subtab`)) {
    button.dispatchEvent(new window.MouseEvent('click', { bubbles: true }));
    assert(button.classList.contains('active'), `${key} subtab should activate`);
  }
}

window.UI.showTab('achievements');
assert.equal(window.document.querySelectorAll('.achievement-row').length, Engine.G.ACHIEVEMENTS.length, 'all achievements should render');
window.UI.showTab('automation');
assert.equal(window.document.querySelectorAll('.automation-card').length, Engine.G.AUTOMATIONS.length, 'all automation controls should render');
Engine.S.iu['1;1'] = 1;
window.UI.refresh();
const autoBuy = window.document.querySelector('#automationContent [data-auto="buy"]');
autoBuy.checked = true;
autoBuy.dispatchEvent(new window.Event('change', { bubbles: true }));
assert.equal(Engine.S.auto.buy, true, 'automation checkbox should update engine state');
const autoSetting = window.document.querySelector('[data-auto-setting="autoPrestigeMult"]');
autoSetting.value = '42';
autoSetting.dispatchEvent(new window.Event('change', { bubbles: true }));
assert.equal(Engine.S.autoSettings.autoPrestigeMult, 42, 'automation settings should update engine state');

// A save made by the UI must round-trip through the engine.
const saved = Engine.serialize();
const restored = Engine.deserialize(saved);
assert(restored.score instanceof Engine.D);
assert.equal(restored.circles.length, 10);
assert.equal(restored.ec.length, 10);
assert.deepEqual(restored.du, state.du);

// Exercise delegated UI actions, not just rendering.
window.UI.showTab('revolution');
Engine.setS(Engine.newState());
Engine.S.score = new Engine.D('1e6');
Engine.S.maxScore = new Engine.D('1e6');
const levelBefore = Engine.S.circles[0].level;
window.document.querySelector('#circles [data-action="buyCircle"][data-id="0"]').dispatchEvent(new window.MouseEvent('click', { bubbles: true }));
assert(Engine.S.circles[0].level > levelBefore, 'circle click should buy a level');

Engine.S._infUnlocked = true;
Engine.S.ip = new Engine.D('100');
window.UI.showTab('infinity');
window.document.querySelector('#infSubtabs [data-sub="upgrades"]').dispatchEvent(new window.MouseEvent('click', { bubbles: true }));
window.document.querySelector('[data-action="buyIU"][data-id="1;1"]').dispatchEvent(new window.MouseEvent('click', { bubbles: true }));
assert(Engine.iuBought('1;1'), 'IU click should purchase the upgrade');

Engine.S.eternities = 3;
Engine.S.ep = new Engine.D('1000');
Engine.S.ap.free = 10;
window.UI.showTab('eternity');
window.document.querySelector('#etSubtabs [data-et="animals"]').dispatchEvent(new window.MouseEvent('click', { bubbles: true }));
window.document.querySelector('[data-action="buyAnimal"][data-id="11"]').dispatchEvent(new window.MouseEvent('click', { bubbles: true }));
assert(Engine.ownsAnimal('11'), 'animal click should purchase the animal');

Engine.S.animals = Engine.G.ANIMALS.map((animal) => animal.id);
Engine.S.dp = new Engine.D('1e6');
window.UI.showTab('dilation');
window.document.querySelector('#dilSubtabs [data-dil="upgrades"]').dispatchEvent(new window.MouseEvent('click', { bubbles: true }));
window.document.querySelector('[data-action="buyDU"][data-id="1"]').dispatchEvent(new window.MouseEvent('click', { bubbles: true }));
assert.equal(Engine.S.du[1], 1, 'DU click should purchase the upgrade');

window.document.querySelector('#settingsBtn').click();
window.document.querySelector('#exportBtn').click();
assert(window.document.querySelector('#saveBox').value.includes('circles'), 'export should produce a save code');
window.document.querySelector('#closeModal').click();

assert.deepEqual(errors.map((error) => error.message), [], 'DOM should not report errors');
console.log('UI smoke: all panels, subtabs, and save round-trip passed');
window.close();
