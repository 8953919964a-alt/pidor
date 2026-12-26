title @a[distance=..30] actionbar {"text":"⚠ Тяжесть! Выйди из красного круга","color":"red","italic":false,"bold":true}
effect give @a[distance=..14] slowness 2 1
execute at @a[distance=..24] run summon minecraft:marker ~ ~ ~ {Tags:["strike","st_straw_king"]}
