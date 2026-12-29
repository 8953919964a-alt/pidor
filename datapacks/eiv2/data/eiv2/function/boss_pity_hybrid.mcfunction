scoreboard players set @s e2_pit_hybrid e2_state 0
give @s minecraft:netherite_chestplate[minecraft:custom_data={"e2_item":"leg_chest","e2_tier":4,"e2_enh":0,"e2_dp":0,"e2_dm":0,"e2_crit":0,"e2_vamp":0,"e2_tag":0,"e2_par":14,"e2_marm":14,"e2_res":4},minecraft:custom_model_data={"floats":[1034.0]},minecraft:custom_name={"text":"Нагрудник Стража","color":"gold","bold":true},minecraft:lore=[{"text":"Броня","color":"gray"},{"text":"Физ. броня: +14","color":"white"},{"text":"Маг. броня: +14","color":"blue"},{"text":"Сопротивление: +4","color":"gray"},{"text":"Здоровье: +20","color":"green"}]] 1
tellraw @s [{"text":"🎁 Гарантированная легендарная часть за 8 убийств босса!","color":"gold","bold":true}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.3
