execute store result score @s ld_schiz_cd run random value 8..20
tellraw @s {"text":"В голове что-то шепчет... (галлюцинация)","color":"dark_purple","italic":true}
execute store result score #r ld_var run random value 1..6
execute if score #r ld_var matches 1 run playsound minecraft:entity.creeper.prime master @s ~3 ~ ~ 2 1
execute if score #r ld_var matches 2 run playsound minecraft:entity.zombie.ambient master @s ~-3 ~ ~ 1 0.8
execute if score #r ld_var matches 3 run playsound minecraft:entity.zombie.step master @s ~ ~ ~ 2 1
execute if score #r ld_var matches 4 run tellraw @s {"text":"<Steve> Эй, ты чего замер?","color":"gray","italic":true}
execute if score #r ld_var matches 5 run tellraw @s {"text":"<Alex> Я у тебя за спиной.","color":"gray","italic":true}
execute if score #r ld_var matches 6 run playsound minecraft:entity.skeleton.ambient master @s ~ ~ ~2 1 1.2
