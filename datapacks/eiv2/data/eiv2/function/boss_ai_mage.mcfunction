scoreboard players add #ab_mage e2_state 1
execute store result score #hp e2_tmp run data get entity @s Health 1
execute store result score #mh e2_tmp run attribute @s minecraft:max_health get
scoreboard players operation #pct e2_tmp = #hp e2_tmp
scoreboard players operation #pct e2_tmp *= #c100 e2_tmp
execute if score #mh e2_tmp matches 1.. run scoreboard players operation #pct e2_tmp /= #mh e2_tmp
execute store result bossbar e2_bossbar value run scoreboard players get #pct e2_tmp
bossbar set e2_bossbar players @a[distance=..60]
execute if score #ab_mage e2_state matches 45 run tellraw @a[distance=..30] [{"text":"Хранитель Маяка заряжает заклинание!","color":"light_purple"}]
execute if score #ab_mage e2_state matches 50 as @a[distance=..7] at @s run damage @s 6 eiv2:magic by @e[tag=e2_boss_mage,limit=1]
execute if score #ab_mage e2_state matches 50 run particle minecraft:witch ~ ~1 ~ 0.5 0.5 0.5 0.1 26
execute if score #ab_mage e2_state matches 50 run playsound minecraft:entity.evoker.cast_spell master @a[distance=..30] ~ ~ ~
execute if score #ab_mage e2_state matches 190 run function eiv2:boss_blink_mage
execute if score #ab_mage e2_state matches 240.. run scoreboard players set #ab_mage e2_state 0
execute if score #pct e2_tmp matches ..50 if score #ph_mage e2_state matches 0 run function eiv2:boss_phase_mage
execute if score #pct e2_tmp matches ..25 if score #enr_mage e2_state matches 0 run function eiv2:boss_enrage_mage
