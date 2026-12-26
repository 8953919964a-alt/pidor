execute if score @s ld_sprintsec matches 200.. run scoreboard players remove @s ld_breath 2
execute unless score @s ld_sprintsec matches 200.. if score @s ld_breath matches ..9 run scoreboard players add @s ld_breath 2
scoreboard players set @s ld_sprintsec 0
execute if score @s ld_breath matches ..0 run function leafxup:effects/asthma_attack
