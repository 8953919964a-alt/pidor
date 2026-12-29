execute unless score @s e2_qprog >= @s e2_qneed run tellraw @s [{"text":"Цель ещё не выполнена (Страж маяка).","color":"red"}]
execute unless score @s e2_qprog >= @s e2_qneed run return 0
scoreboard players set @s e2_qstage 5
scoreboard players set @s e2_qneed 3
scoreboard players set @s e2_qprog 0
scoreboard players add @s e2_xp 400
scoreboard players add @s e2_money 150
give @s minecraft:dragon_head{e2_item:"star_b",e2_tier:0,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0,CustomModelData:2049,display:'{"Name":"{\"text\":\"Благословенная звезда заточки\",\"color\":\"aqua\",\"bold\":false}","Lore":[]}'} 1
function eiv2:player/levelup_check
tellraw @s [{"text":"✔ Элитка готова. Следующее: три босса залива.","color":"green"}]
