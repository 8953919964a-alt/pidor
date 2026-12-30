scoreboard players set #alive_mage e2_state 0
scoreboard players set #bage_mage e2_state 0
scoreboard players set #t_mage e2_state 300
scoreboard players set #ph_mage e2_state 0
scoreboard players set #ph1_mage e2_state 0
scoreboard players set #ph2_mage e2_state 0
scoreboard players set #enr_mage e2_state 0
scoreboard players set #shstage e2_state 0
scoreboard players set #shield_up e2_state 0
scoreboard players set #ab_mage e2_state 0
bossbar set e2_bossbar visible false
execute positioned 991 69 48 as @a[distance=..45] run function eiv2:boss_reward_mage
tellraw @a[distance=..90] [{"text":"🏆 Босс повержен: Хранитель Маяка !","color":"gold","bold":true}]
playsound minecraft:ui.toast.challenge_complete master @a[distance=..45] 991 69 48
