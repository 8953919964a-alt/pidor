scoreboard players add #ab_baron e2_state 1
execute store result score #hp e2_tmp run data get entity @s Health 1
execute store result score #mh e2_tmp run attribute @s minecraft:generic.max_health get
scoreboard players operation #pct e2_tmp = #hp e2_tmp
scoreboard players operation #pct e2_tmp *= #c100 e2_tmp
execute if score #mh e2_tmp matches 1.. run scoreboard players operation #pct e2_tmp /= #mh e2_tmp
execute store result bossbar e2_bossbar value run scoreboard players get #pct e2_tmp
bossbar set e2_bossbar players @a[distance=..60]
scoreboard players add #ab2_baron e2_state 1
execute if score #ab2_baron e2_state matches 20 run damage @a[distance=..5] 2 eiv2:magic by @s
execute if score #ab2_baron e2_state matches 20.. run scoreboard players set #ab2_baron e2_state 0
execute if score #ab_baron e2_state matches 50 run tellraw @a[distance=..30] [{"text":"Хозяйка Глубин взывает к бездне!","color":"dark_purple"}]
execute if score #ab_baron e2_state matches 55 run damage @a[distance=..6] 8 eiv2:magic by @s
execute if score #ab_baron e2_state matches 55 run particle minecraft:soul ~ ~1 ~ 0.6 0.4 0.6 0.05 24
execute if score #ab_baron e2_state matches 120.. run scoreboard players set #ab_baron e2_state 0
execute if score #pct e2_tmp matches ..66 if score #ph1_baron e2_state matches 0 run function eiv2:boss/phase_baron1
execute if score #pct e2_tmp matches ..33 if score #ph2_baron e2_state matches 0 run function eiv2:boss/phase_baron2
execute if score #pct e2_tmp matches ..25 if score #enr_baron e2_state matches 0 run function eiv2:boss/enrage_baron
