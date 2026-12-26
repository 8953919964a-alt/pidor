execute if score #wave tmp matches 1 run scoreboard players add @s money 30
execute if score #wave tmp matches 2 run scoreboard players add @s money 60
execute if score #wave tmp matches 3 run scoreboard players add @s money 90
execute if score #wave tmp matches 4 run scoreboard players add @s money 120
execute if score #wave tmp matches 5 run scoreboard players add @s money 150
execute if score #wave tmp matches 6 run scoreboard players add @s money 180
execute if score #wave tmp matches 7 run scoreboard players add @s money 210
execute if score #wave tmp matches 8 run scoreboard players add @s money 240
execute if score #wave tmp matches 9 run scoreboard players add @s money 270
execute if score #wave tmp matches 10 run scoreboard players add @s money 300
execute if score #wave tmp matches 11 run scoreboard players add @s money 330
execute if score #wave tmp matches 12 run scoreboard players add @s money 360
execute if score #wave tmp matches 13 run scoreboard players add @s money 390
execute if score #wave tmp matches 14 run scoreboard players add @s money 420
execute if score #wave tmp matches 15 run scoreboard players add @s money 450
execute if score #wave tmp matches 1 run scoreboard players add @s xp 18
execute if score #wave tmp matches 2 run scoreboard players add @s xp 27
execute if score #wave tmp matches 3 run scoreboard players add @s xp 42
execute if score #wave tmp matches 4 run scoreboard players add @s xp 63
execute if score #wave tmp matches 5 run scoreboard players add @s xp 90
execute if score #wave tmp matches 6 run scoreboard players add @s xp 123
execute if score #wave tmp matches 7 run scoreboard players add @s xp 162
execute if score #wave tmp matches 8 run scoreboard players add @s xp 207
execute if score #wave tmp matches 9 run scoreboard players add @s xp 258
execute if score #wave tmp matches 10 run scoreboard players add @s xp 315
execute if score #wave tmp matches 11 run scoreboard players add @s xp 378
execute if score #wave tmp matches 12 run scoreboard players add @s xp 447
execute if score #wave tmp matches 13 run scoreboard players add @s xp 522
execute if score #wave tmp matches 14 run scoreboard players add @s xp 603
execute if score #wave tmp matches 15 run scoreboard players add @s xp 690
execute if score #wave tmp matches 5 run loot give @s loot eivar:arena/token
execute if score #wave tmp matches 10.. run loot give @s loot eivar:arena/champ
execute if score #wave tmp matches 15 run tellraw @s ["",{"text":"★ Ты прошёл все 15 волн!","color":"gold","italic":false}]
execute if score #wave tmp matches 15 run return run scoreboard players set #wave tmp 0
scoreboard players add #wave tmp 1
function eivar:arena/spawn
