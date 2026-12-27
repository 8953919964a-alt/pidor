execute unless score @s pts matches 1.. run return run tellraw @s {"text":"Нет очков характеристик. Они даются за каждый уровень.","color":"red","italic":false}
scoreboard players remove @s pts 1
scoreboard players add @s pdex 1
tellraw @s ["",{"text":"Ловкость +1 (теперь ","color":"gold","italic":false},{"score":{"name":"@s","objective":"pdex"},"color":"yellow"},{"text":"). Шанс крита +1% за каждое очко ловкости.","color":"gold","italic":false}]
