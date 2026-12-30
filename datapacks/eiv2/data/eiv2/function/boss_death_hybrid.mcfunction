scoreboard players set #alive_hybrid e2_state 0
scoreboard players set #bage_hybrid e2_state 0
scoreboard players set #t_hybrid e2_state 300
scoreboard players set #ph_hybrid e2_state 0
scoreboard players set #ph1_hybrid e2_state 0
scoreboard players set #ph2_hybrid e2_state 0
scoreboard players set #enr_hybrid e2_state 0
scoreboard players set #shstage e2_state 0
scoreboard players set #shield_up e2_state 0
scoreboard players set #ab_hybrid e2_state 0
bossbar set e2_bossbar visible false
execute positioned 914 53 71 as @a[distance=..45] run function eiv2:boss_reward_hybrid
tellraw @a[distance=..90] [{"text":"🏆 Босс повержен: Страж Карьера !","color":"gold","bold":true}]
playsound minecraft:ui.toast.challenge_complete master @a[distance=..45] 914 53 71
