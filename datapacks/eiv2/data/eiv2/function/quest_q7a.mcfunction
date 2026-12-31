scoreboard players set @s e2_qstage 9
scoreboard players set @s e2_qneed 15
scoreboard players set @s e2_qprog 0
scoreboard players add @s e2_xp 10
playsound minecraft:ui.toast.challenge_complete master @s
tellraw @s [{"text":"✔ Квест «Новая граница»: Архаэль пал, но из Бездны выползают новые твари — за кольцом дорог: восток, север, юг и запад. Убей 15 обычных тварей (белые имена; старые тоже считаются). Сдай — Старейшине Ульрику.","color":"green"}]
