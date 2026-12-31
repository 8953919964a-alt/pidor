import numpy as np, soundfile as sf, os

sr = 44100
dur = 2.8
t = np.arange(int(sr * dur)) / sr
rng = np.random.default_rng(7)

def sweep(f0, f1, tau_attack, tau_decay, gain, harm=1.0):
    # exponential frequency glide f0 -> f1 over the whole note
    k = np.log(f1 / f0)
    phase = 2 * np.pi * f0 * (np.exp(k * t) - 1.0) / k
    env = (1 - np.exp(-t / tau_attack)) * np.exp(-t / tau_decay)
    return gain * env * np.sin(phase) * harm

out = np.zeros_like(t)
# удар в начале: глубокий синус + шумовой всплеск
out += sweep(58, 27, 0.008, 0.55, 0.95)
noise = rng.standard_normal(len(t))
# простой ФНЧ скользящим средним (имитация глухого удара)
kernel = np.ones(180) / 180
noise_lp = np.convolve(noise, kernel, mode='same')
out += 0.55 * np.exp(-t / 0.16) * noise_lp * 8
# главный тон: октавное скольжение вниз + гармоники
out += sweep(112, 54, 0.45, 1.05, 0.52)
out += sweep(224, 108, 0.45, 0.85, 0.16)
# расстроенный второй голос (хоровая дрожь)
out += sweep(118, 57, 0.5, 1.0, 0.30)
# суб-дрон
out += sweep(36, 33, 0.3, 1.5, 0.42)
# фейд-аут хвоста
fade = np.clip((dur - t) / 0.35, 0, 1)
out *= fade
peak = np.max(np.abs(out))
out = out / peak * 0.92

p = 'mod/eiv2spawn/src/main/resources/assets/eiv2spawn/sounds/death.ogg'
os.makedirs(os.path.dirname(p), exist_ok=True)
sf.write(p, out.astype('float32'), sr, format='OGG', subtype='VORBIS')
print('written', p, os.path.getsize(p), 'bytes; peak', round(float(peak), 3))
