execute if score @s e2_fcd matches 1.. run scoreboard players remove @s e2_fcd 1
execute if score @s e2_fcd matches 1.. run return 0
execute if score @s e2_ph matches ..0 run return 0
execute if score @s e2_sat10 matches 1.. run scoreboard players set @s e2_fcd 10
execute if score @s e2_sat10 matches 1.. run scoreboard players operation @s e2_pend += #c100 e2_tmp
execute if score @s e2_sat10 matches 1.. run scoreboard players remove @s e2_sat10 20
execute if score @s e2_sat10 matches ..0 run scoreboard players set @s e2_sat10 0
execute if score @s e2_fcd matches 10 store result entity @s saturationLevel float 0.1 run scoreboard players get @s e2_sat10
execute if score @s e2_fcd matches 10 run return 0
execute if score @s e2_food matches 18.. run scoreboard players operation @s e2_pend += #c100 e2_tmp
execute if score @s e2_food matches 18.. run scoreboard players remove @s e2_food 1
execute if score @s e2_food matches 18.. run scoreboard players set @s e2_fcd 80
execute if score @s e2_fcd matches 80 store result entity @s foodLevel int 1 run scoreboard players get @s e2_food
