scoreboard players set @s e2_qstage 21
scoreboard players set @s e2_qneed 8
scoreboard players set @s e2_qprog 0
playsound minecraft:ui.toast.challenge_complete master @s
tellraw @s [{"text":"✔ Квест «Руки из озера»: собери 8 Цветков залива (красные маки у города и по берегу). Сдай — Ульрику.","color":"green"}]
