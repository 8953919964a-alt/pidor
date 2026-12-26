scoreboard players set @s ld_ocd_task 0
execute store result score @s ld_ocd_cd run random value 600..1200
tellraw @s {"text":"ОКР НЕ выполнено вовремя!","color":"dark_red","bold":true}
damage @s 4 minecraft:magic
