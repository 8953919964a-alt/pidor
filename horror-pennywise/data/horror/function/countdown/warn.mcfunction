execute as @s rotated ~180 0 positioned ^ ^ ^3 run playsound minecraft:entity.zombie.step player @s ~ ~ ~ 1.5 0.6
effect give @s minecraft:darkness 1 0 true
tellraw @s {"text":"[5 секунд] Слышишь шаги за спиной? Что-то приближается...","color":"gray","italic":true}
