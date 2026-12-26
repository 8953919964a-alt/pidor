scoreboard players add #balloons horror_var 1
give @s minecraft:red_wool 1
playsound minecraft:entity.firework_rocket.twinkle master @s ~ ~ ~ 1.5 0.8
experience add @s 2 levels
tellraw @s {"text":"🎈 Красный шарик! Собрано: ","color":"red","extra":[{"score":{"name":"#balloons","objective":"horror_var"},"color":"gold"},{"text":"/5","color":"red"}]}
execute if score #balloons horror_var matches 5 run function horror:ch4/start
