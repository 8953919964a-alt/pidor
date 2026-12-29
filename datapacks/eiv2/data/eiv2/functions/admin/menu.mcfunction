execute if score @s e2_trig matches 1 run effect give @s minecraft:instant_health 1 4 true
execute if score @s e2_trig matches 1 run effect give @s minecraft:saturation 1 10 true
execute if score @s e2_trig matches 2 run give @s minecraft:nether_star{e2_item:"star_s",e2_tier:0,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0,CustomModelData:2048,display:'{"Name":"{\"text\":\"Звезда заточки\",\"color\":\"white\",\"bold\":false}","Lore":[]}'} 3
execute if score @s e2_trig matches 2 run give @s minecraft:dragon_head{e2_item:"star_b",e2_tier:0,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0,CustomModelData:2049,display:'{"Name":"{\"text\":\"Благословенная звезда заточки\",\"color\":\"aqua\",\"bold\":false}","Lore":[]}'} 1
execute if score @s e2_trig matches 3 run scoreboard players add @s e2_money 500
execute if score @s e2_trig matches 4 run tp @s 991 71 178
execute if score @s e2_trig matches 5 run function eiv2:boss/spawn_mage
execute if score @s e2_trig matches 6 run scoreboard players set @s e2_lvl 8
execute if score @s e2_trig matches 0 run tellraw @s [{"text":"Админ: /trigger e2_trig set 1=хил 2=звёзды 3=+500 монет 4=ТФ на площадь 5=спавн маг-босса 6=ур.8","color":"gray"}]
