scoreboard players set #alive_phys e2_state 0
scoreboard players set #t_phys e2_state 300
scoreboard players set #ph_phys e2_state 0
scoreboard players set #ph1_{_k} e2_state 0
scoreboard players set #ph2_{_k} e2_state 0
scoreboard players set #enr_phys e2_state 0
scoreboard players set #shstage e2_state 0
scoreboard players set #shield_up e2_state 0
scoreboard players set #ab_phys e2_state 0
bossbar set e2_bossbar visible false
execute positioned 921 51 -144 as @a[distance=..45] run function eiv2:boss/reward_phys
tellraw @a[distance=..90] [{"text":"🏆 Босс повержен: Громила Залива !","color":"gold","bold":true}]
playsound minecraft:ui.toast.challenge_complete master @a[distance=..45] 921 51 -144
