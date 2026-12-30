scoreboard players add #ab_raid e2_state 1
execute store result score #hp e2_tmp run data get entity @s Health 1
execute store result score #mh e2_tmp run attribute @s minecraft:max_health get
scoreboard players operation #pct e2_tmp = #hp e2_tmp
scoreboard players operation #pct e2_tmp *= #c100 e2_tmp
execute if score #mh e2_tmp matches 1.. run scoreboard players operation #pct e2_tmp /= #mh e2_tmp
execute store result bossbar e2_bossbar value run scoreboard players get #pct e2_tmp
bossbar set e2_bossbar players @a[distance=..60]
execute if score #ab_raid e2_state matches 85 run tellraw @a[distance=..40] [{"text":"☄ Архаэль зовёт метеорит! Отойди!","color":"light_purple","bold":true}]
execute if score #ab_raid e2_state matches 90 run function eiv2:boss_meteor_cast
execute if score #ab_raid e2_state matches 140 as @a[distance=..8] at @s run damage @s 10 eiv2:magic by @e[tag=e2_boss_raid,limit=1]
execute if score #ab_raid e2_state matches 140 run particle minecraft:end_rod ~ ~1 ~ 0.8 0.4 0.8 0.1 30
execute if score #ab_raid e2_state matches 180.. run scoreboard players set #ab_raid e2_state 0
execute if score #pct e2_tmp matches ..66 if score #shstage e2_state matches 0 run function eiv2:boss_raid_shield1
execute if score #pct e2_tmp matches ..33 if score #shstage e2_state matches 1 run function eiv2:boss_raid_shield2
execute if score #shield_up e2_state matches 1 unless entity @e[tag=e2_raid_add,distance=..35] run function eiv2:boss_raid_shielddown
execute if score #pct e2_tmp matches ..20 if score #enr_raid e2_state matches 0 run function eiv2:boss_enrage_raid
