execute unless score @s e2_money matches 60.. run tellraw @s [{"text":"Не хватает монет.","color":"red"}]
execute unless score @s e2_money matches 60.. run return 0
scoreboard players remove @s e2_money 60
give @s minecraft:nether_star{e2_item:"star_s",e2_tier:0,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0,CustomModelData:2048,display:'{"Name":"{\"text\":\"Звезда заточки\",\"color\":\"white\",\"bold\":false}","Lore":[]}'} 1
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 1.5
