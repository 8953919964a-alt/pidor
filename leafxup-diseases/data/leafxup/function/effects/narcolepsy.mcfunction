execute store result score @s ld_narco_cd run random value 45..90
effect give @s minecraft:blindness 5 0 true
effect give @s minecraft:darkness 5 0 true
effect give @s minecraft:slowness 5 10 true
effect give @s minecraft:nausea 4 0 true
tellraw @s {"text":"💤 Вы внезапно заснули на ходу...","color":"gray","italic":true}
