scoreboard players add #ab_hybrid e2_state 1
execute store result score #hp e2_tmp run data get entity @s Health 1
execute store result score #mh e2_tmp run attribute @s minecraft:max_health get
scoreboard players operation #pct e2_tmp = #hp e2_tmp
scoreboard players operation #pct e2_tmp *= #c100 e2_tmp
execute if score #mh e2_tmp matches 1.. run scoreboard players operation #pct e2_tmp /= #mh e2_tmp
execute store result bossbar e2_bossbar value run scoreboard players get #pct e2_tmp
bossbar set e2_bossbar players @a[distance=..60]
execute if score #ab_hybrid e2_state matches 60 run tellraw @a[distance=..30] [{"text":"Страж Карьера замахивается секирой...","color":"gold"}]
execute if score #ab_hybrid e2_state matches 70 as @a[distance=..4] at @s run damage @s 9 minecraft:mob_attack by @e[tag=e2_boss_hybrid,limit=1]
execute if score #ab_hybrid e2_state matches 70 run particle minecraft:large_smoke ~ ~0.5 ~ 1 0.3 1 0.1 24
execute if score #ab_hybrid e2_state matches 70 run playsound minecraft:entity.ravager.attack master @a[distance=..30] ~ ~ ~
execute if score #ab_hybrid e2_state matches 130 as @a[distance=..5] at @s run damage @s 5 eiv2:magic by @e[tag=e2_boss_hybrid,limit=1]
execute if score #ab_hybrid e2_state matches 130 run particle minecraft:witch ~ ~1 ~ 0.6 0.4 0.6 0.1 20
execute if score #ab_hybrid e2_state matches 200.. run scoreboard players set #ab_hybrid e2_state 0
execute if score #pct e2_tmp matches ..50 if score #ph_hybrid e2_state matches 0 run function eiv2:boss_phase_hybrid
execute if score #pct e2_tmp matches ..25 if score #enr_hybrid e2_state matches 0 run function eiv2:boss_enrage_hybrid
