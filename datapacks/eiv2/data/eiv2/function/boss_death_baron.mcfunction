scoreboard players set #alive_baron e2_state 0
scoreboard players set #bage_baron e2_state 0
scoreboard players set #t_baron e2_state 600
scoreboard players set #ph_baron e2_state 0
scoreboard players set #ph1_baron e2_state 0
scoreboard players set #ph2_baron e2_state 0
scoreboard players set #enr_baron e2_state 0
scoreboard players set #shstage e2_state 0
scoreboard players set #shield_up e2_state 0
scoreboard players set #ab_baron e2_state 0
bossbar set e2_bossbar visible false
execute positioned 1040 71 283 as @a[distance=..45] run function eiv2:boss_reward_baron
tellraw @a[distance=..90] [{"text":"🏆 Босс повержен: Хозяйка Глубин !","color":"gold","bold":true}]
playsound minecraft:ui.toast.challenge_complete master @a[distance=..45] 1040 71 283
