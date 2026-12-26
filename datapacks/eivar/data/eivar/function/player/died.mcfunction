scoreboard players set @s deaths 0
tellraw @s ["",{"text":"Ты пал. Вещи и опыт сохранены.","color":"red","italic":false}]
scoreboard players set @s dtitle 5
scoreboard players set @e[tag=mob] eng 0
