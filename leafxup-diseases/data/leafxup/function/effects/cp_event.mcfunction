execute store result score @s ld_cp_cd run random value 3..8
execute store result score #r ld_var run random value 1..4
execute if score #r ld_var matches 1 run teleport @s ~0.5 ~ ~0.2 ~
execute if score #r ld_var matches 2 run teleport @s ~-0.5 ~ ~-0.2 ~
execute if score #r ld_var matches 3 run teleport @s ~0.2 ~0.4 ~
execute if score #r ld_var matches 4 run teleport @s ~-0.2 ~ ~0.5 ~
tellraw @s {"text":"Тело дёрнулось само по себе...","color":"gray","italic":true}
