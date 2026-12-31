scoreboard players set #c15 e2_tmp 15
execute unless entity @e[tag=e2_smith,distance=..7] run tellraw @s [{"text":"Нужен кузнец рядом (7 блоков).","color":"red"}]
execute unless entity @e[tag=e2_smith,distance=..7] run return 0
execute unless data entity @s SelectedItem.components."minecraft:custom_data".e2_enh run tellraw @s [{"text":"Держи в руке предмет Эйвары для заточки.","color":"red"}]
execute unless data entity @s SelectedItem.components."minecraft:custom_data".e2_enh run return 0
execute store result score #el e2_tmp run data get entity @s SelectedItem.components."minecraft:custom_data".e2_enh 1
execute if score #el e2_tmp matches 10.. run tellraw @s [{"text":"Предел заточки +10.","color":"red"}]
execute if score #el e2_tmp matches 10.. run return 0
scoreboard players operation #cost e2_tmp = #el e2_tmp
scoreboard players operation #cost e2_tmp *= #c15 e2_tmp
scoreboard players operation #cost e2_tmp += #c10 e2_tmp
execute unless score @s e2_money >= #cost e2_tmp run tellraw @s [{"text":"Не хватает монет на заточку.","color":"red"}]
execute unless score @s e2_money >= #cost e2_tmp run return 0
scoreboard players set #starok e2_tmp 0
scoreboard players set #bstar e2_tmp 0
scoreboard players set #degraded e2_tmp 0
execute if items entity @s container.* minecraft:nether_star[custom_data~{e2_item:"star_s"}] run scoreboard players set #starok e2_tmp 1
execute if score #starok e2_tmp matches 1 run clear @s minecraft:nether_star 1
execute if score #starok e2_tmp matches 0 if items entity @s container.* minecraft:dragon_head[custom_data~{e2_item:"star_b"}] run scoreboard players set #bstar e2_tmp 1
execute if score #bstar e2_tmp matches 1 run clear @s minecraft:dragon_head 1
execute if score #bstar e2_tmp matches 1 run scoreboard players set #starok e2_tmp 1
execute if score #starok e2_tmp matches 0 run tellraw @s [{"text":"Нужна Звезда заточки (с мобов/боссов или у Миры).","color":"red"}]
execute if score #starok e2_tmp matches 0 run return 0
scoreboard players operation @s e2_money -= #cost e2_tmp
execute store result score #roll e2_tmp run random value 1..100
scoreboard players set #succeed e2_tmp 0
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"sword_t1"}] run function eiv2:enhance_sword_t1
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"sword_t2l"}] run function eiv2:enhance_sword_t2l
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"sword_t2m"}] run function eiv2:enhance_sword_t2m
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"sword_t3"}] run function eiv2:enhance_sword_t3
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"sword_leg"}] run function eiv2:enhance_sword_leg
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"sword_art"}] run function eiv2:enhance_sword_art
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"axe_t1"}] run function eiv2:enhance_axe_t1
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"axe_t2l"}] run function eiv2:enhance_axe_t2l
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"axe_t2m"}] run function eiv2:enhance_axe_t2m
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"axe_t3"}] run function eiv2:enhance_axe_t3
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"axe_leg"}] run function eiv2:enhance_axe_leg
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"axe_art"}] run function eiv2:enhance_axe_art
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"wand_t1"}] run function eiv2:enhance_wand_t1
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"scep_t2"}] run function eiv2:enhance_scep_t2
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"staff_t2m"}] run function eiv2:enhance_staff_t2m
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"staff_t3"}] run function eiv2:enhance_staff_t3
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"wand_art"}] run function eiv2:enhance_wand_art
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"helm_t1"}] run function eiv2:enhance_helm_t1
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"chest_t1"}] run function eiv2:enhance_chest_t1
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"legs_t1"}] run function eiv2:enhance_legs_t1
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"boots_t1"}] run function eiv2:enhance_boots_t1
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"helm_t2p"}] run function eiv2:enhance_helm_t2p
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"chest_t2p"}] run function eiv2:enhance_chest_t2p
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"legs_t2p"}] run function eiv2:enhance_legs_t2p
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"boots_t2p"}] run function eiv2:enhance_boots_t2p
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"helm_t2m"}] run function eiv2:enhance_helm_t2m
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"chest_t2m"}] run function eiv2:enhance_chest_t2m
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"legs_t2m"}] run function eiv2:enhance_legs_t2m
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"boots_t2m"}] run function eiv2:enhance_boots_t2m
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"helm_t3"}] run function eiv2:enhance_helm_t3
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"chest_t3"}] run function eiv2:enhance_chest_t3
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"legs_t3"}] run function eiv2:enhance_legs_t3
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"boots_t3"}] run function eiv2:enhance_boots_t3
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"leg_helm"}] run function eiv2:enhance_leg_helm
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"leg_chest"}] run function eiv2:enhance_leg_chest
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"leg_legs"}] run function eiv2:enhance_leg_legs
execute if items entity @s weapon.mainhand *[custom_data~{e2_item:"leg_boots"}] run function eiv2:enhance_leg_boots
execute if score #succeed e2_tmp matches 0 if score #bstar e2_tmp matches 0 run item replace entity @s weapon.mainhand with minecraft:air
execute if score #succeed e2_tmp matches 0 if score #bstar e2_tmp matches 0 run tellraw @s [{"text":"💥 Предмет СЛОМАЛСЯ при заточке!","color":"red","bold":true}]
execute if score #succeed e2_tmp matches 0 if score #bstar e2_tmp matches 0 run playsound minecraft:entity.item.break master @s
execute if score #succeed e2_tmp matches 0 if score #degraded e2_tmp matches 1 run tellraw @s [{"text":"🛡 Благословенная звезда спасла предмет: заточка −1 уровень.","color":"gold"}]
execute if score #succeed e2_tmp matches 0 if score #degraded e2_tmp matches 1 run playsound minecraft:block.anvil.land master @s ~ ~ ~ 0.5 0.8
execute if score #succeed e2_tmp matches 0 if score #bstar e2_tmp matches 1 if score #degraded e2_tmp matches 0 run tellraw @s [{"text":"🛡 Предмет уцелел (заточка уже +0, падать некуда).","color":"gold"}]
execute if score #succeed e2_tmp matches 1 run tellraw @s [{"text":"✔ Заточка успешна!","color":"green"}]
execute if score #succeed e2_tmp matches 1 run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 0.5 1.4
