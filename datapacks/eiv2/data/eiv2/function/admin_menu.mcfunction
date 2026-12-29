execute if score @s e2_trig matches 1 run effect give @s minecraft:instant_health 1 4 true
execute if score @s e2_trig matches 1 run effect give @s minecraft:saturation 1 10 true
execute if score @s e2_trig matches 2 run give @s minecraft:nether_star[minecraft:custom_data={e2_item:"star_s",e2_tier:0,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0},minecraft:custom_model_data={floats:[2048.0]},minecraft:custom_name={text:"Звезда заточки",color:"white",bold:false},minecraft:lore=[]] 3
execute if score @s e2_trig matches 2 run give @s minecraft:dragon_head[minecraft:custom_data={e2_item:"star_b",e2_tier:0,e2_enh:0,e2_dp:0,e2_dm:0,e2_crit:0,e2_vamp:0,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0},minecraft:custom_model_data={floats:[2049.0]},minecraft:custom_name={text:"Благословенная звезда заточки",color:"aqua",bold:false},minecraft:lore=[]] 1
execute if score @s e2_trig matches 3 run scoreboard players add @s e2_money 500
execute if score @s e2_trig matches 4 run tp @s 991 71 178
execute if score @s e2_trig matches 5 run function eiv2:boss_spawn_mage
execute if score @s e2_trig matches 6 run scoreboard players set @s e2_lvl 8
execute if score @s e2_trig matches 100 run function eiv2:npc_ensure
execute if score @s e2_trig matches 101 run function eiv2:admin_give
execute if score @s e2_trig matches 100 unless entity @e[tag=e2_elder,type=minecraft:villager] run tellraw @s [{"text":"DIAG нет тела: elder","color":"red"}]
execute if score @s e2_trig matches 100 unless entity @e[tag=e2_hit_elder] run tellraw @s [{"text":"DIAG нет хитбокса: elder","color":"red"}]
execute if score @s e2_trig matches 100 unless entity @e[tag=e2_text_elder] run tellraw @s [{"text":"DIAG нет текста: elder","color":"red"}]
execute if score @s e2_trig matches 100 unless entity @e[tag=e2_merchant,type=minecraft:villager] run tellraw @s [{"text":"DIAG нет тела: merchant","color":"red"}]
execute if score @s e2_trig matches 100 unless entity @e[tag=e2_hit_merchant] run tellraw @s [{"text":"DIAG нет хитбокса: merchant","color":"red"}]
execute if score @s e2_trig matches 100 unless entity @e[tag=e2_text_merchant] run tellraw @s [{"text":"DIAG нет текста: merchant","color":"red"}]
execute if score @s e2_trig matches 100 unless entity @e[tag=e2_trainer,type=minecraft:villager] run tellraw @s [{"text":"DIAG нет тела: trainer","color":"red"}]
execute if score @s e2_trig matches 100 unless entity @e[tag=e2_hit_trainer] run tellraw @s [{"text":"DIAG нет хитбокса: trainer","color":"red"}]
execute if score @s e2_trig matches 100 unless entity @e[tag=e2_text_trainer] run tellraw @s [{"text":"DIAG нет текста: trainer","color":"red"}]
execute if score @s e2_trig matches 100 unless entity @e[tag=e2_smith,type=minecraft:villager] run tellraw @s [{"text":"DIAG нет тела: smith","color":"red"}]
execute if score @s e2_trig matches 100 unless entity @e[tag=e2_hit_smith] run tellraw @s [{"text":"DIAG нет хитбокса: smith","color":"red"}]
execute if score @s e2_trig matches 100 unless entity @e[tag=e2_text_smith] run tellraw @s [{"text":"DIAG нет текста: smith","color":"red"}]
execute if score @s e2_trig matches 100 unless entity @e[tag=e2_crafter,type=minecraft:villager] run tellraw @s [{"text":"DIAG нет тела: crafter","color":"red"}]
execute if score @s e2_trig matches 100 unless entity @e[tag=e2_hit_crafter] run tellraw @s [{"text":"DIAG нет хитбокса: crafter","color":"red"}]
execute if score @s e2_trig matches 100 unless entity @e[tag=e2_text_crafter] run tellraw @s [{"text":"DIAG нет текста: crafter","color":"red"}]
execute if score @s e2_trig matches 100 if entity @e[tag=e2_elder,type=minecraft:villager] if entity @e[tag=e2_hit_elder] if entity @e[tag=e2_text_elder] run tellraw @s [{"text":"DIAG: NPC-комплект Брана на месте","color":"green"}]
execute if score @s e2_trig matches 0 run tellraw @s [{"text":"Админ: /trigger e2_trig set 1=хил 2=звёзды 3=+500 монет 4=ТФ на площадь 5=спавн маг-босса 6=ур.8 101=все мечи","color":"gray"}]
execute if score @s e2_trig matches 102 run give @s minecraft:iron_sword[minecraft:custom_data={e2_item:"sword_t1",e2_tier:1,e2_enh:0,e2_dp:50,e2_dm:0,e2_crit:12,e2_vamp:4,e2_tag:0,e2_par:0,e2_marm:0,e2_res:0},minecraft:custom_model_data={floats:[1000.0]},minecraft:custom_name={text:"Прибрежный клинок",color:"green",bold:false},minecraft:lore=[{text:"Меч • Мечник",color:"gray"},{text:"Физ. урон: 5",color:"red"},{text:"Крит: 12%",color:"yellow"},{text:"Вампиризм: 4%",color:"dark_red"}]] 1
