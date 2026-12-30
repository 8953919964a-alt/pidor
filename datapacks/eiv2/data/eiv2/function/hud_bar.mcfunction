scoreboard players operation @s e2_mhpd = @s e2_mhpdisp
scoreboard players operation @s e2_hpd = @s e2_ph
scoreboard players operation @s e2_hpd /= #c10 e2_tmp
scoreboard players operation @s e2_heal10 = @s e2_heal100
execute if score @s e2_hflash matches 1.. run scoreboard players remove @s e2_hflash 1
scoreboard players operation @s e2_heal10 += #c5 e2_tmp
scoreboard players operation @s e2_heal10 /= #c10 e2_tmp
scoreboard players operation @s e2_healw = @s e2_heal10
scoreboard players operation @s e2_healw /= #c10 e2_tmp
scoreboard players operation @s e2_healf = @s e2_heal10
scoreboard players operation @s e2_healf %= #c10 e2_tmp
