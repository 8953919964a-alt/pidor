/* Reproducible natural-progression benchmark: first Infinity threshold. */
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');

const root = path.resolve(__dirname, '..');
const context = {
  console,
  Date,
  performance,
  localStorage: { getItem: () => null, setItem: () => {} },
};
context.window = context;
context.globalThis = context;
vm.createContext(context);
for (const file of ['decimal.js', 'data.js', 'engine.js']) {
  vm.runInContext(fs.readFileSync(path.join(root, 'src/js', file), 'utf8'), context, { filename: file });
}
const E = context.Engine;
E.init();
const S = E.S;
S.speed = 20;

const maxIterations = 50000;
let iterations = 0;
let prestiges = 0;
const started = performance.now();
let reached = false;
let threshold = null;

while (iterations < maxIterations) {
  E.tick(0.25);
  iterations++;

  for (let i = 0; i < S.circles.length; i++) {
    if (!S.circles[i].unlocked) continue;
    E.buyCircle(i, 10);
    if (E.canAscend(i)) E.ascend(i);
  }

  // Check Infinity before any reset action, so the benchmark measures the
  // threshold rather than accidentally prestige/promote past it.
  if (E.infinityAvailable()) {
    reached = true;
    threshold = {
      score: E.fmt(S.score),
      maxScore: E.fmt(S.maxScore),
      pMult: E.fmt(S.pMult),
      simulatedSeconds: S.runTime,
      prestiges,
    };
    E.doInfinity();
    break;
  }

  if (E.prestigeAvailable() && S.score.gte('1e10')) {
    const gain = E.prestigeGain();
    // Only prestige when it produces a real improvement. This avoids the
    // repeated-no-gain reset loop in a naive simulation strategy.
    if (gain.mult.gt(S.pMult.mul(2)) && E.doPrestige()) prestiges++;
  }
}

const report = {
  endpoint: reached ? 'first Infinity threshold' : 'iteration limit',
  reached,
  iterations,
  maxIterations,
  gameSpeed: S.speed,
  simulatedSeconds: threshold ? threshold.simulatedSeconds : S.runTime,
  simulatedDays: threshold ? threshold.simulatedSeconds / 86400 : S.runTime / 86400,
  wallMilliseconds: Math.round(performance.now() - started),
  prestiges,
  threshold,
  infinityPerformed: S.infinities === 1,
  ipAfterInfinity: E.fmt(S.ip),
  note: 'No explicit final game screen exists in this prototype; this benchmark ends at the first Infinity threshold.',
};
const reportPath = path.join(root, 'artifacts', 'simulation-report.json');
fs.mkdirSync(path.dirname(reportPath), { recursive: true });
fs.writeFileSync(reportPath, JSON.stringify(report, null, 2) + '\n');
console.log(JSON.stringify(report, null, 2));
if (!reached) process.exitCode = 1;
