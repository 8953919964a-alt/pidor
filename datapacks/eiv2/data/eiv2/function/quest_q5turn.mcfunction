execute unless score @s e2_qprog >= @s e2_qneed run tellraw @s [{"text":"Цель ещё не выполнена (боссы 0/3).","color":"red"}]
execute unless score @s e2_qprog >= @s e2_qneed run return 0
scoreboard players set @s e2_qstage 6
scoreboard players set @s e2_qneed 1
scoreboard players set @s e2_qprog 0
scoreboard players add @s e2_xp 170
scoreboard players add @s e2_money 300
give @s minecraft:dragon_head[minecraft:custom_data={"e2_item":"star_b","e2_tier":0,"e2_enh":0,"e2_dp":0,"e2_dm":0,"e2_crit":0,"e2_vamp":0,"e2_tag":0,"e2_par":0,"e2_marm":0,"e2_res":0,"e2_hp":0,"e2_bdp":0,"e2_bdm":0,"e2_bpar":0,"e2_bmarm":0,"e2_bhp":0,"e2_bres":0,"e2_bcrit":0,"e2_bvamp":0},minecraft:custom_model_data={"floats":[2049.0f]},minecraft:custom_name='{"text":"Благословенная звезда заточки","color":"aqua","italic":false}',minecraft:lore=['{"text":"Материал • Ресурс","color":"gray","italic":false}','{"text":"","color":"gray","italic":false}','{"text":"Расходник заточки: у кузнеца или ПКМ звездой по оружию.","color":"gray","italic":false}','{"text":"При провале предмет НЕ ломается,","color":"aqua","italic":false}','{"text":"а теряет 1 уровень заточки.","color":"aqua","italic":false}'],minecraft:unbreakable={}] 1
function eiv2:player_levelup_check
tellraw @s [{"text":"✔ Три босса ур.4 пали! Перед финалом — крутая элитка Левиафан (ур.4).","color":"green"}]
