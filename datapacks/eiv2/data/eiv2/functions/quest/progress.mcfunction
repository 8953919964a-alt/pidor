scoreboard players add @s e2_qprog 1
execute if score @s e2_qprog >= @s e2_qneed run tellraw @s [{"text":"✔ Цель квеста выполнена! Возвращайся к Старейшине.","color":"green","bold":true}]
execute if score @s e2_qprog >= @s e2_qneed run playsound minecraft:ui.toast.challenge_complete master @s
