execute store result score #by tmp run data get entity @e[tag=b_baroness,limit=1] Pos[1] 10
execute if score #by tmp matches ..-100 as @e[tag=b_baroness,limit=1] at @s run function eivar:boss/baroness/reset
