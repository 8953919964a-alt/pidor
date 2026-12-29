scoreboard players set @s e2_qstage 21
scoreboard players set @s e2_qneed 8
scoreboard players set @s e2_qprog 0
execute if score @s e2_xp >= @s e2_need run function eiv2:player/levelup_check
playsound minecraft:ui.toast.challenge_complete master @s
tellraw @s [{"text":"✔ Квест принят/сдан!","color":"green"}]
