execute unless score @s pts matches 1.. run return run tellraw @s {"text":"Нет очков характеристик. Они даются за каждый уровень.","color":"red","italic":false}
scoreboard players remove @s pts 1
scoreboard players add @s pwis 1
tellraw @s ["",{"text":"Мудрость +1 (теперь ","color":"gold","italic":false},{"score":{"name":"@s","objective":"pwis"},"color":"yellow"},{"text":"). Больше маны и быстрее регенерация маны.","color":"gold","italic":false}]
