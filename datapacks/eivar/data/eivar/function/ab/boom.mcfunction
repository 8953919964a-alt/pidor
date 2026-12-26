particle minecraft:explosion ~ ~0.5 ~ 0.8 0.3 0.8 0 6 force
particle minecraft:soul_fire_flame ~ ~1 ~ 0.6 1 0.6 0.05 30 force
playsound minecraft:entity.generic.explode hostile @a ~ ~ ~ 0.5 1.3
execute if entity @s[tag=st_rook] run damage @a[distance=..2.3,limit=1] 5.5 minecraft:magic
execute if entity @s[tag=st_straw_king] run damage @a[distance=..2.3,limit=1] 6.6 minecraft:magic
execute if entity @s[tag=st_morra] run damage @a[distance=..2.3,limit=1] 7.7 minecraft:magic
execute if entity @s[tag=st_fang] run damage @a[distance=..2.3,limit=1] 8.8 minecraft:magic
execute if entity @s[tag=st_bog] run damage @a[distance=..2.3,limit=1] 9.9 minecraft:magic
execute if entity @s[tag=st_rena] run damage @a[distance=..2.3,limit=1] 11.0 minecraft:magic
execute if entity @s[tag=st_stone] run damage @a[distance=..2.3,limit=1] 12.1 minecraft:magic
execute if entity @s[tag=st_shepherd] run damage @a[distance=..2.3,limit=1] 13.2 minecraft:magic
execute if entity @s[tag=st_selga] run damage @a[distance=..2.3,limit=1] 14.3 minecraft:magic
execute if entity @s[tag=st_tyrant] run damage @a[distance=..2.3,limit=1] 16.5 minecraft:magic
execute if entity @s[tag=st_king] run damage @a[distance=..2.3,limit=1] 17.6 minecraft:magic
execute if entity @s[tag=st_arkh] run damage @a[distance=..2.3,limit=1] 19.8 minecraft:magic
execute if entity @s[tag=st_mirror] run damage @a[distance=..2.3,limit=1] 8.8 minecraft:magic
execute if entity @s[tag=st_shaman] run damage @a[distance=..2.3,limit=1] 11.0 minecraft:magic
execute if entity @s[tag=st_plague] run damage @a[distance=..2.3,limit=1] 12.1 minecraft:magic
execute if entity @s[tag=st_thunder] run damage @a[distance=..2.3,limit=1] 15.4 minecraft:magic
kill @s
