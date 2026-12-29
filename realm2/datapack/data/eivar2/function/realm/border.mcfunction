execute store result score #x r2tmp run data get entity @s Pos[0] 1
execute store result score #z r2tmp run data get entity @s Pos[2] 1
execute if score #x r2tmp matches ..-1 run scoreboard players operation #x r2tmp *= #-1 r2c
execute if score #z r2tmp matches ..-1 run scoreboard players operation #z r2tmp *= #-1 r2c
execute store result score #m r2tmp run scoreboard players get #x r2tmp
execute if score #z r2tmp > #m r2tmp run scoreboard players operation #m r2tmp = #z r2tmp
execute if score #m r2tmp matches 1501.. run tp @s 0 200 0
execute if score #m r2tmp matches 1501.. run title @s actionbar {"text":"Граница Реалма — 3000×3000. Возврат в центр.","color":"red"}
execute store result score #y r2tmp run data get entity @s Pos[1] 1
execute if score #y r2tmp matches ..-50 run tp @s 0 200 0
