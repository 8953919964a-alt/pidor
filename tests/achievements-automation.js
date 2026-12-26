const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');

const root = path.resolve(__dirname, '..');
const context = { console, Date, performance };
context.window = context;
context.globalThis = context;
vm.createContext(context);
for (const file of ['decimal.js', 'data.js', 'engine.js']) {
  vm.runInContext(fs.readFileSync(path.join(root, 'src/js', file), 'utf8'), context, { filename: file });
}
const E = context.Engine;
const D = E.D;
const fresh = () => { E.setS(E.newState()); return E.S; };

// Achievements are permanent and their bonuses affect the engine.
let S = fresh();
assert.equal(E.checkAchievements().length, 0, 'a fresh game should not unlock achievements for free');
S.score = new D('1e6'); S.maxScore = new D('1e6');
assert(E.checkAchievements().includes(1), 'million score achievement should unlock');
assert.equal(S.achievements[1], true);
assert(E.achievementMultBonus() > 1, 'achievement reward should affect Mult Gain');
const saved = E.serialize();
const restored = E.deserialize(saved);
assert.equal(restored.achievements[1], true, 'achievements should survive save/load');
assert(restored.maxScore instanceof D);
const oldSave = JSON.parse(saved);
delete oldSave.autoSettings;
delete oldSave.achievements;
delete oldSave.flags;
const migrated = E.deserialize(JSON.stringify(oldSave));
assert(migrated.autoSettings && migrated.autoSettings.autoPrestigeMult === 1000, 'old saves should receive automation defaults');
assert(migrated.achievements && migrated.flags, 'old saves should receive achievement defaults');

// Achievement 50 counts the other 49 achievements, not itself.
S = fresh();
for (let id = 1; id <= 49; id++) S.achievements[id] = true;
E.checkAchievements();
assert.equal(S.achievements[50], true, 'achievement 50 should unlock at 49 other achievements');

// Autobuy buyables and ascension use their IU unlocks.
S = fresh();
S.iu['1;1'] = 1; S.iu['2;2'] = 1;
S.score = new D('1e6'); S.maxScore = new D('1e6');
S.auto.buy = true;
assert(E.runAutomations(), 'autobuy should purchase a circle');
assert(S.circles[0].level > 5);
S = fresh(); S.iu['1;1'] = 1; S.score = new D('1e6'); S.maxScore = new D('1e6'); S.auto.buy = true;
E.tick(0.1);
assert(S.circles[0].level > 5, 'the game tick should execute autobuy');
S = fresh(); S.iu['1;1'] = 1; S.iu['2;2'] = 1; S.score = new D('1e6'); S.maxScore = new D('1e6'); S.auto.buy = true;
E.runAutomations();
S.circles[0].level = E.circleCap(0); S.auto.ascend = true;
assert(E.runAutomations(), 'auto ascension should run');
assert.equal(S.circles[0].asc, 1);

// Reset automations respect their thresholds and run only once per pass.
S = fresh(); S.iu['5;3'] = 1; S.score = new D('1e10'); S.maxScore = new D('1e10');
S.auto.prestige = true; E.setAutoSetting('autoPrestigeMult', 1);
assert(E.runAutomations(), 'auto prestige should run');
assert.equal(S.totalPrestiges, 1);

S = fresh(); S.iu['15;1'] = 1; S.score = new D('1.79e308'); S.maxScore = new D('1.79e308');
S.auto.infinity = true;
assert(E.runAutomations(), 'auto Infinity should run');
assert.equal(S.infinities, 1);

S = fresh(); S.eternities = 16; S.ip = new D('1.79e308'); S.auto.eternity = true;
assert(E.runAutomations(), 'auto Eternity should run');
assert.equal(S.eternities, 17);

// Zoo, Lab and Dilation automations operate on their own resources.
S = fresh(); S.eternities = 3; S.ep = new D('1e6'); S.auto.ap = true;
E.setAutoSetting('autoAPResource', 'ep');
assert(E.runAutomations(), 'auto AP should buy EP-based AP');
assert.equal(S.ap.free, 1);

S = fresh(); S.eternities = 3; S.ap.free = 100; S.auto.animals = true;
assert(E.runAutomations(), 'auto animals should buy an animal');
assert.equal(E.animalCount(), 1);

S = fresh(); S.animals = E.G.ANIMALS.slice(0, 7).map((a) => a.id); S.ep = new D('1e6'); S.auto.lab = true;
assert(E.runAutomations(), 'auto Lab should buy a setting');
assert(S.lab.settings.base > 0);
S.rp = 1; S.auto.rp = true;
assert(E.runAutomations(), 'auto RP should buy an upgrade');
assert(S.lab.upgrades.ip > 0);

S = fresh(); S.animals = E.G.ANIMALS.map((a) => a.id); S.dp = new D('1e6'); S.auto.du = true;
assert(E.runAutomations(), 'auto DU should buy an upgrade');
assert(S.du[1] > 0);

S = fresh();
for (const row of S.ec) for (const cell of row) cell.done = true;
S.dp = new D('1e30'); S.auto.dtp = true; E.setAutoSetting('autoDTPLimit', 1);
assert(E.runAutomations(), 'auto DTP should buy DTP');
assert.equal(S.dtp, 1);
S = fresh();
for (const row of S.ec) for (const cell of row) cell.done = true;
S.dp = new D('1e30'); S.auto.dtp = true; E.setAutoSetting('autoDTPLimit', 0);
assert.equal(E.runAutomations(), false, 'zero DTP limit should disable DTP purchases');
assert.equal(S.dtp, 0);

S = fresh(); S.iu['5;3'] = 1; S.score = new D('1e10'); S.maxScore = new D('1e10'); S.auto.prestige = true;
E.setAutoSetting('autoPrestigeMult', '1e1000');
assert.equal(E.runAutomations(), false, 'large Decimal thresholds should be compared safely');

console.log('Achievements, rewards, save/load and automations passed');
