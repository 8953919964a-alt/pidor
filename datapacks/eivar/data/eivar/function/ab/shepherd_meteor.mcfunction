title @a[distance=..30] actionbar {"text":"⚠ Удар с неба! Уходи из красных кругов","color":"red","italic":false,"bold":true}
execute at @a[distance=..24] run summon minecraft:marker ~ ~ ~ {Tags:["strike","st_shepherd"]}
execute at @a[distance=..24] run summon minecraft:marker ~4 ~ ~1 {Tags:["strike","st_shepherd"]}
execute at @a[distance=..24] run summon minecraft:marker ~-3 ~ ~3 {Tags:["strike","st_shepherd"]}
execute at @a[distance=..24] run summon minecraft:marker ~1 ~ ~-4 {Tags:["strike","st_shepherd"]}
execute at @a[distance=..24] run summon minecraft:marker ~-4 ~ ~-2 {Tags:["strike","st_shepherd"]}
