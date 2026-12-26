scoreboard players set @s ld_ocd_task 0
execute store result score @s ld_ocd_cd run random value 600..1200
tellraw @s {"text":"ОКР выполнено. Отпустило... до следующего раза.","color":"green"}
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.7 1.2
