execute as @a unless score @s deaths matches 0.. run scoreboard players set @s deaths 0
execute as @a unless score @s ddth matches 0.. run scoreboard players operation @s ddth = @s deaths
execute as @a if score @s deaths > @s ddth run function eivar:player/deathsound
