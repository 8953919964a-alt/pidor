execute store result score @s ld_vert_cd run random value 30..60
effect give @s minecraft:nausea 10 0 true
teleport @s ~ ~ ~ ~30 ~
tellraw @s {"text":"Мир поплыл... головокружение.","color":"gray","italic":true}
