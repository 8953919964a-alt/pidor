execute unless function eivar:hp/byplayer run return run function eivar:hp/env
scoreboard players set @s calm 0
scoreboard players set @s idle 0
tag @a remove hitter
execute on attacker run tag @s add hitter
execute if entity @s[tag=mirror] run damage @a[tag=hitter,limit=1] 5.5 minecraft:magic
execute if entity @s[tag=mirror] run particle minecraft:end_rod ~ ~1.2 ~ 0.5 0.8 0.5 0.1 30
execute unless score @s mul matches 1.. run scoreboard players set @s mul 1
execute if entity @s[tag=b_arkh] run scoreboard players set @s mul 5
execute if entity @s[tag=b_baroness] run scoreboard players set @s mul 5
execute if entity @s[tag=b_bog] run scoreboard players set @s mul 1
execute if entity @s[tag=b_fang] run scoreboard players set @s mul 1
execute if entity @s[tag=b_king] run scoreboard players set @s mul 5
execute if entity @s[tag=b_mirror] run scoreboard players set @s mul 1
execute if entity @s[tag=b_morra] run scoreboard players set @s mul 1
execute if entity @s[tag=b_plague] run scoreboard players set @s mul 5
execute if entity @s[tag=b_rena] run scoreboard players set @s mul 1
execute if entity @s[tag=b_rook] run scoreboard players set @s mul 1
execute if entity @s[tag=b_selga] run scoreboard players set @s mul 5
execute if entity @s[tag=b_shaman] run scoreboard players set @s mul 5
execute if entity @s[tag=b_shepherd] run scoreboard players set @s mul 5
execute if entity @s[tag=b_stone] run scoreboard players set @s mul 1
execute if entity @s[tag=b_straw_king] run scoreboard players set @s mul 1
execute if entity @s[tag=b_thunder] run scoreboard players set @s mul 5
execute if entity @s[tag=b_tyrant] run scoreboard players set @s mul 5
scoreboard players operation #d tmp = @s mhp
scoreboard players operation #d tmp -= @s cur
execute if entity @s[tag=!aoe] run function eivar:abuse/arm
tag @s remove aoe
execute as @a[tag=hitter,limit=1] run function eivar:hp/stats
execute if score @a[tag=hitter,limit=1] req > @a[tag=hitter,limit=1] lvl run return run function eivar:hp/deny
scoreboard players operation #b tmp = #d tmp
scoreboard players operation #b tmp *= @a[tag=hitter,limit=1] lvl
scoreboard players operation #b tmp *= #1 mx
scoreboard players operation #b tmp /= #100 mx
scoreboard players operation #d tmp += #b tmp
scoreboard players operation @s cur -= #b tmp
execute at @a[tag=hitter,limit=1] if block ~ ~0.2 ~ minecraft:water run return run function eivar:hp/wet
data modify storage eivar:tmp c set value "white"
execute store result score #r tmp run random value 1..100
execute if score #r tmp <= @a[tag=hitter,limit=1] crit run function eivar:hp/crit
execute if score @s mlvl > @a[tag=hitter,limit=1] lvl run function eivar:hp/gap
scoreboard players operation #s tmp = #d tmp
scoreboard players operation #s tmp *= @s mul
scoreboard players operation @a[tag=hitter,limit=1,scores={curse=1..}] curd += #s tmp
execute store result storage eivar:tmp d int 1 run scoreboard players get #s tmp
execute store result storage eivar:tmp off float 0.1 run random value -5..5
function eivar:hp/popup with storage eivar:tmp
scoreboard players operation #v tmp = #d tmp
scoreboard players operation #v tmp *= @a[tag=hitter,limit=1] vamp
scoreboard players operation #v tmp /= #100 mx
scoreboard players operation @a[tag=hitter,limit=1] pend += #v tmp
execute if score #v tmp matches 1.. run scoreboard players operation @a[tag=hitter,limit=1] vshow += #v tmp
execute if score #v tmp matches 1.. at @a[tag=hitter,limit=1] run particle minecraft:heart ~ ~1.9 ~ 0.3 0.2 0.3 0 1
execute if score @s cur matches ..0 run return run damage @s 100000 minecraft:generic_kill by @a[tag=hitter,limit=1]
execute store result entity @s Health float 0.1 run scoreboard players get @s cur
function eivar:hp/name
