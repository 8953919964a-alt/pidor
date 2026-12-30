execute unless entity @s[hasitem={item=minecraft:poppy,components={"minecraft:custom_data":{e2_item:"bay_flower"}},count=8..}] run tellraw @s [{"text":"Не хватает Цветков залива (нужно 8).","color":"red"}]
execute unless entity @s[hasitem={item=minecraft:poppy,components={"minecraft:custom_data":{e2_item:"bay_flower"}},count=8..}] run return 0
clear @s minecraft:poppy 8
scoreboard players add @s e2_xp 150
scoreboard players add @s e2_money 60
scoreboard players set @s e2_qstage 3
scoreboard players set @s e2_qprog 0
scoreboard players set @s e2_qneed 10
give @s minecraft:nether_star[minecraft:custom_data={"e2_item":"star_s","e2_tier":0,"e2_enh":0,"e2_dp":0,"e2_dm":0,"e2_crit":0,"e2_vamp":0,"e2_tag":0,"e2_par":0,"e2_marm":0,"e2_res":0},minecraft:custom_model_data={"floats":[2048.0f]},minecraft:custom_name={"text":"Звезда заточки","color":"white","italic":false},minecraft:lore=[]] 1
function eiv2:player_levelup_check
tellraw @s [{"text":"✔ «Руки из озера» сдано! Дальше: убей 10 обычных тварей.","color":"green"}]
