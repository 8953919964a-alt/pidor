scoreboard players remove @s eng 1
scoreboard players add @s nohit 1
execute if score @s nohit matches 10.. if entity @a[distance=..32,gamemode=!spectator] run function eivar:abuse/pull
