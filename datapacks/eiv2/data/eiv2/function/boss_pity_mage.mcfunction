scoreboard players set @s e2_pit_mage e2_state 0
give @s minecraft:netherite_boots[minecraft:custom_data={"e2_item":"leg_boots","e2_tier":4,"e2_enh":0,"e2_dp":0,"e2_dm":0,"e2_crit":0,"e2_vamp":0,"e2_tag":0,"e2_par":4,"e2_marm":12,"e2_res":3},minecraft:custom_model_data={"floats":[1036.0]},minecraft:custom_name={"text":"Боты Хранителя","color":"gold","bold":true},minecraft:lore=[{"text":"Броня","color":"gray"},{"text":"Физ. броня: +4","color":"white"},{"text":"Маг. броня: +12","color":"blue"},{"text":"Сопротивление: +3","color":"gray"},{"text":"Здоровье: +10","color":"green"}]] 1
tellraw @s [{"text":"🎁 Гарантированная легендарная часть за 8 убийств босса!","color":"gold","bold":true}]
playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.6 1.3
