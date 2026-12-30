scoreboard players add #ab_phys e2_state 1
execute store result score #hp e2_tmp run data get entity @s Health 1
execute store result score #mh e2_tmp run attribute @s minecraft:max_health get
scoreboard players operation #pct e2_tmp = #hp e2_tmp
scoreboard players operation #pct e2_tmp *= #c100 e2_tmp
execute if score #mh e2_tmp matches 1.. run scoreboard players operation #pct e2_tmp /= #mh e2_tmp
execute store result bossbar e2_bossbar value run scoreboard players get #pct e2_tmp
bossbar set e2_bossbar players @a[distance=..60]
execute if score #ab_phys e2_state matches 55 run tellraw @a[distance=..30] [{"text":"Громила топает землю...","color":"red"}]
execute if score #ab_phys e2_state matches 60 as @a[distance=..4] at @s run damage @s 14 minecraft:mob_attack by @e[tag=e2_boss_phys,limit=1]
execute if score #ab_phys e2_state matches 60 run particle minecraft:large_smoke ~ ~0.5 ~ 1.2 0.3 1.2 0.1 30
execute if score #ab_phys e2_state matches 60 run playsound minecraft:entity.ravager.roar master @a[distance=..30] ~ ~ ~
execute if score #ab_phys e2_state matches 150 run effect give @a[distance=..8] minecraft:slowness 2 1 true
execute if score #ab_phys e2_state matches 150 run tellraw @a[distance=..30] [{"text":"Громила ревёт! Земля дрожит!","color":"red"}]
execute if score #ab_phys e2_state matches 200.. run scoreboard players set #ab_phys e2_state 0
execute if score #pct e2_tmp matches ..66 if score #ph_phys e2_state matches 0 run function eiv2:boss_phase_phys
execute if score #pct e2_tmp matches ..25 if score #enr_phys e2_state matches 0 run function eiv2:boss_enrage_phys
