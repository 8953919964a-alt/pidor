execute unless score @s pts matches 1.. run return run tellraw @s {"text":"Нет очков характеристик. Они даются за каждый уровень.","color":"red","italic":false}
scoreboard players remove @s pts 1
scoreboard players add @s pstr 1
tellraw @s ["",{"text":"Сила +1 (теперь ","color":"gold","italic":false},{"score":{"name":"@s","objective":"pstr"},"color":"yellow"},{"text":"). Урон +1% за каждое очко силы.","color":"gold","italic":false}]
