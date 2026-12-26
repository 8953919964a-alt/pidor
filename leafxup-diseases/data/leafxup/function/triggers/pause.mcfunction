scoreboard players set @s ld_pause 0
scoreboard players operation #was ld_var = #paused ld_var
execute if score #was ld_var matches 0 run scoreboard players set #paused ld_var 1
execute if score #was ld_var matches 1 run scoreboard players set #paused ld_var 0
execute if score #paused ld_var matches 1 run tellraw @s {"text":"Таймер болезней поставлен на паузу (для всех).","color":"gold"}
execute if score #paused ld_var matches 0 run tellraw @s {"text":"Таймер болезней запущен.","color":"green"}
