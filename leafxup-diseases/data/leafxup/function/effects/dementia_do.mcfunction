execute store result storage leafxup:tmp a int 1 run scoreboard players get @s ld_sel
execute store result storage leafxup:tmp b int 1 run scoreboard players get #r ld_var
function leafxup:effects/dementia_swap with storage leafxup:tmp
execute store result score @s ld_dement_cd run random value 45..90
tellraw @s {"text":"Деменция: предметы в инвентаре перемешались...","color":"gray","italic":true}
