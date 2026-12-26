scoreboard players set @s ld_breath 6
effect give @s minecraft:blindness 5 0 true
effect give @s minecraft:nausea 5 0 true
effect give @s minecraft:slowness 5 4 true
tellraw @s {"text":"Астма: вы задыхаетесь! Остановитесь и отдышитесь.","color":"red"}
playsound minecraft:entity.player.breathe master @s ~ ~ ~ 1 0.7
damage @s 1 minecraft:magic
