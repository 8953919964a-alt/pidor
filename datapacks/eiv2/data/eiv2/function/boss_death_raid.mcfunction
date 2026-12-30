scoreboard players set #alive_raid e2_state 0
scoreboard players set #bage_raid e2_state 0
scoreboard players set #t_raid e2_state 1200
scoreboard players set #ph_raid e2_state 0
scoreboard players set #ph1_raid e2_state 0
scoreboard players set #ph2_raid e2_state 0
scoreboard players set #enr_raid e2_state 0
scoreboard players set #shstage e2_state 0
scoreboard players set #shield_up e2_state 0
scoreboard players set #ab_raid e2_state 0
bossbar set e2_bossbar visible false
execute positioned 881 50 283 as @a[distance=..45] run function eiv2:boss_reward_raid
tellraw @a[distance=..90] [{"text":"🏆 Босс повержен: Архаэль, Утопший Бог !","color":"gold","bold":true}]
playsound minecraft:ui.toast.challenge_complete master @a[distance=..45] 881 50 283
