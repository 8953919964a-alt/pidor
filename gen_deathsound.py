#!/usr/bin/env python3
"""Оригинальный синтезированный звук смерти игрока (в духе тёмного стингера):
низкий колокол + суб-гул + нарастающий минорный пэд. Выход: /tmp/eldendied.ogg"""
import numpy as np
import soundfile as sf

SR = 44100
DUR = 3.4
t = np.arange(int(SR * DUR)) / SR


def smoothstep(x):
    x = np.clip(x, 0.0, 1.0)
    return x * x * (3 - 2 * x)


def swell(t, attack, rel_start, rel_end):
    e = smoothstep(t / attack)
    e *= 1.0 - smoothstep((t - rel_start) / (rel_end - rel_start))
    return e


rng = np.random.default_rng(7)
out = np.zeros_like(t)

# 1) Колокол: негармонические парциалы от A1=55 Гц
f0 = 55.0
for mult, amp, rate in [(0.5, 0.45, 0.7), (1.0, 1.0, 1.0), (2.02, 0.55, 1.5),
                        (2.74, 0.38, 2.1), (3.76, 0.22, 3.0), (5.43, 0.12, 4.5)]:
    out += amp * np.sin(2 * np.pi * f0 * mult * t) * np.exp(-t * rate)

# 2) Суб-удар
out += 0.7 * np.sin(2 * np.pi * 38 * t) * np.exp(-t * 2.2)

# 3) Шум удара (первые ~0.3 c), смягчённый скользящим средним
nz = rng.standard_normal(len(t)) * np.exp(-t * 28) * 0.22
k = np.ones(24) / 24
out += np.convolve(nz, k, mode="same")

# 4) Дрон: A1 + E2 + A2, долгое нарастание
drone = (np.sin(2 * np.pi * 55 * t)
         + 0.6 * np.sin(2 * np.pi * 82.41 * t)
         + 0.5 * np.sin(2 * np.pi * 110 * t))
out += 0.42 * drone * swell(t, 0.8, 2.3, DUR)

# 5) «Хор»: минорный пэд A2 C3 E3 A3 C4, детюн-пары, медленное нарастание
pad = np.zeros_like(t)
for f, a in [(110.0, 0.16), (130.81, 0.13), (164.81, 0.15), (220.0, 0.10), (261.63, 0.07)]:
    for det, w in [(1.0, 0.65), (1.003, 0.45)]:
        pad += a * w * (np.sin(2 * np.pi * f * det * t)
                        + 0.4 * np.sin(4 * np.pi * f * det * t)
                        + 0.15 * np.sin(6 * np.pi * f * det * t))
out += pad * swell(t, 1.4, 2.0, DUR)

# Мягкий клиппинг, нормализация, fade-in/out от щелчков
mix = np.tanh(out * 1.15)
mix *= 0.89 / np.max(np.abs(mix))
mix[:200] *= np.linspace(0, 1, 200)
tail = int(0.5 * SR)
mix[-tail:] *= (0.5 + 0.5 * np.cos(np.linspace(0, np.pi, tail)))

sf.write("/tmp/eldendied.ogg", mix, SR, format="OGG", subtype="VORBIS")
info = sf.info("/tmp/eldendied.ogg")
print(f"ogg: {info.duration:.2f}s, {info.samplerate} Hz, ch={info.channels}")
seg = int(0.5 * SR)
for i in range(0, len(mix), seg):
    s = mix[i:i + seg]
    print(f"  {i/SR:3.1f}s RMS={np.sqrt(np.mean(s**2)):.3f} peak={np.max(np.abs(s)):.3f}")
