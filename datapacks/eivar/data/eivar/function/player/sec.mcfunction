scoreboard players add @s mana 5
scoreboard players operation @s mana < @s mmax
scoreboard players enable @s ev
execute if score @s q4 matches 1 store result score @s p4 run clear @a[distance=..10] *[custom_data~{mat:"badge"}] 0
execute if score @s q22 matches 1 positioned 0 -20 -135 if entity @s[distance=..10] run function eivar:quest/done22
execute if score @s q101 matches 1 store result score @s p101 run clear @a[distance=..10] *[custom_data~{mat:"hide"}] 0
execute if score @s q102 matches 1 store result score @s p102 run clear @a[distance=..10] *[custom_data~{mat:"sunleaf"}] 0
execute if score @s q103 matches 1 positioned -120 0 95 if entity @s[distance=..6] run function eivar:quest/done103
execute if score @s q104 matches 1 store result score @s p104 run clear @a[distance=..10] *[custom_data~{mat:"amulet"}] 0
execute if score @s q105 matches 1 store result score @s p105 run clear @a[distance=..10] *[custom_data~{mat:"venom"}] 0
execute if score @s q106 matches 1 store result score @s p106 run clear @a[distance=..10] *[custom_data~{mat:"moonbell"}] 0
execute if score @s q107 matches 1 store result score @s p107 run clear @a[distance=..10] *[custom_data~{mat:"silk"}] 0
execute if score @s q108 matches 1 store result score @s p108 run clear @a[distance=..10] *[custom_data~{mat:"copper"}] 0
execute if score @s q109 matches 1 store result score @s p109 run clear @a[distance=..10] *[custom_data~{mat:"toad"}] 0
execute if score @s q110 matches 1 store result score @s p110 run clear @a[distance=..10] *[custom_data~{mat:"mithril"}] 0
execute if score @s q111 matches 1 store result score @s p111 run clear @a[distance=..10] *[custom_data~{mat:"core"}] 0
execute if score @s q112 matches 1 store result score @s p112 run clear @a[distance=..10] *[custom_data~{mat:"fang"}] 0
execute if score @s q113 matches 1 positioned -60 0 -160 if entity @s[distance=..6] run function eivar:quest/done113
execute if score @s q114 matches 1 store result score @s p114 run clear @a[distance=..10] *[custom_data~{mat:"ashroot"}] 0
execute if score @s q115 matches 1 store result score @s p115 run clear @a[distance=..10] *[custom_data~{mat:"page"}] 0
execute if score @s q302 matches 1 store result score @s p302 run clear @a[distance=..10] *[custom_data~{mat:"sack"}] 0
execute if score @s q304 matches 1 store result score @s p304 run clear @a[distance=..10] *[custom_data~{mat:"straw"}] 0
execute if score @s q308 matches 1 store result score @s p308 run clear @a[distance=..10] *[custom_data~{mat:"pearl"}] 0
execute if score @s q310 matches 1 store result score @s p310 run clear @a[distance=..10] *[custom_data~{mat:"doubloon"}] 0
execute if score @s q314 matches 1 store result score @s p314 run clear @a[distance=..10] *[custom_data~{mat:"moonfur"}] 0
execute if score @s q316 matches 1 store result score @s p316 run clear @a[distance=..10] *[custom_data~{mat:"claw"}] 0
execute if score @s q320 matches 1 store result score @s p320 run clear @a[distance=..10] *[custom_data~{mat:"rot"}] 0
execute if score @s q322 matches 1 store result score @s p322 run clear @a[distance=..10] *[custom_data~{mat:"rune"}] 0
execute if score @s q326 matches 1 store result score @s p326 run clear @a[distance=..10] *[custom_data~{mat:"voidshard"}] 0
execute if score @s q328 matches 1 store result score @s p328 run clear @a[distance=..10] *[custom_data~{mat:"voidplate"}] 0
execute if score @s q331 matches 1 store result score @s p331 run clear @a[distance=..10] *[custom_data~{mat:"token"}] 0
execute if score @s q332 matches 1 store result score @s p332 run clear @a[distance=..10] *[custom_data~{mat:"champ"}] 0
execute positioned 0 0 130 if entity @s[distance=..28,tag=!z_village] run function eivar:zone/village
execute positioned 0 0 130 unless entity @s[distance=..32] run tag @s remove z_village
execute positioned 95 0 115 if entity @s[distance=..30,tag=!z_bandits] run function eivar:zone/bandits
execute positioned 95 0 115 unless entity @s[distance=..34] run tag @s remove z_bandits
execute positioned -105 0 95 if entity @s[distance=..45,tag=!z_forest] run function eivar:zone/forest
execute positioned -105 0 95 unless entity @s[distance=..49] run tag @s remove z_forest
execute positioned 0 0 5 if entity @s[distance=..40,tag=!z_city] run function eivar:zone/city
execute positioned 0 0 5 unless entity @s[distance=..44] run tag @s remove z_city
execute positioned -125 0 -35 if entity @s[distance=..42,tag=!z_swamp] run function eivar:zone/swamp
execute positioned -125 0 -35 unless entity @s[distance=..46] run tag @s remove z_swamp
execute positioned 125 0 -10 if entity @s[distance=..40,tag=!z_mines] run function eivar:zone/mines
execute positioned 125 0 -10 unless entity @s[distance=..44] run tag @s remove z_mines
execute positioned -95 0 -130 if entity @s[distance=..42,tag=!z_frost] run function eivar:zone/frost
execute positioned -95 0 -130 unless entity @s[distance=..46] run tag @s remove z_frost
execute positioned 105 0 -120 if entity @s[distance=..45,tag=!z_ash] run function eivar:zone/ash
execute positioned 105 0 -120 unless entity @s[distance=..49] run tag @s remove z_ash
execute positioned 0 -20 -135 if entity @s[distance=..26,tag=!z_crypt] run function eivar:zone/crypt
execute positioned 0 -20 -135 unless entity @s[distance=..30] run tag @s remove z_crypt
execute positioned -72 0 150 if entity @s[distance=..20,tag=!z_farm] run function eivar:zone/farm
execute positioned -72 0 150 unless entity @s[distance=..24] run tag @s remove z_farm
execute positioned 55 0 148 if entity @s[distance=..20,tag=!z_bay] run function eivar:zone/bay
execute positioned 55 0 148 unless entity @s[distance=..24] run tag @s remove z_bay
execute positioned -148 0 35 if entity @s[distance=..20,tag=!z_wolves] run function eivar:zone/wolves
execute positioned -148 0 35 unless entity @s[distance=..24] run tag @s remove z_wolves
execute positioned 148 0 85 if entity @s[distance=..20,tag=!z_grave] run function eivar:zone/grave
execute positioned 148 0 85 unless entity @s[distance=..24] run tag @s remove z_grave
execute positioned 60 0 -60 if entity @s[distance=..16,tag=!z_arena] run function eivar:zone/arena
execute positioned 60 0 -60 unless entity @s[distance=..20] run tag @s remove z_arena
execute positioned 148 0 -75 if entity @s[distance=..20,tag=!z_rift] run function eivar:zone/rift
execute positioned 148 0 -75 unless entity @s[distance=..24] run tag @s remove z_rift
execute if entity @s[tag=z_village] run effect give @s saturation 2 0 true
execute if entity @s[tag=z_city] run effect give @s saturation 2 0 true
execute if entity @s[tag=z_crypt] run effect give @s night_vision 15 0 true
execute if score @s q22 matches 0 positioned 0 0 -118 if entity @s[distance=..4] run title @s actionbar {"text":"Врата молчат. Нужны шесть осколков (задание летописца).","color":"dark_purple","italic":false}
execute if score @s q22 matches 1.. positioned 0 0 -118 if entity @s[distance=..3] run function eivar:crypt/down
execute positioned 0 -20 -112 if entity @s[distance=..2.5] run tp @s 0 0 -108 0 0
attribute @s minecraft:attack_speed base set 1024
execute store result score #a tmp run data get entity @s Inventory[{Slot:100b}].components."minecraft:custom_data".req
execute if score #a tmp > @s lvl run function eivar:hp/heavy
scoreboard players set #a tmp 0
execute store result score #a tmp run data get entity @s Inventory[{Slot:101b}].components."minecraft:custom_data".req
execute if score #a tmp > @s lvl run function eivar:hp/heavy
scoreboard players set #a tmp 0
execute store result score #a tmp run data get entity @s Inventory[{Slot:102b}].components."minecraft:custom_data".req
execute if score #a tmp > @s lvl run function eivar:hp/heavy
scoreboard players set #a tmp 0
execute store result score #a tmp run data get entity @s Inventory[{Slot:103b}].components."minecraft:custom_data".req
execute if score #a tmp > @s lvl run function eivar:hp/heavy
scoreboard players set #a tmp 0
execute if items entity @s weapon.mainhand *[custom_data~{var:1}] at @s run particle minecraft:crimson_spore ~ ~1 ~ 0.4 0.5 0.4 0.02 4
execute if items entity @s weapon.mainhand *[custom_data~{var:2}] at @s run particle minecraft:witch ~ ~1 ~ 0.4 0.5 0.4 0.02 4
execute if items entity @s weapon.mainhand *[custom_data~{var:3}] at @s run particle minecraft:wax_on ~ ~1 ~ 0.4 0.5 0.4 0.02 4
execute if items entity @s weapon.mainhand *[custom_data~{var:4}] at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.4 0.5 0.4 0.02 4
execute if items entity @s weapon.mainhand *[custom_data~{var:5}] at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.4 0.5 0.4 0.02 4
execute if items entity @s weapon.mainhand *[custom_data~{var:6}] at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.4 0.5 0.4 0.02 4
execute if items entity @s weapon.mainhand *[custom_data~{var:7}] at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.4 0.5 0.4 0.02 4
execute if items entity @s weapon.mainhand *[custom_data~{var:8}] at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.4 0.5 0.4 0.02 4
execute if items entity @s weapon.mainhand *[custom_data~{var:9}] at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.4 0.5 0.4 0.02 4
execute if items entity @s weapon.mainhand *[custom_data~{var:10}] at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.4 0.5 0.4 0.02 4
execute if items entity @s weapon.mainhand *[custom_data~{var:11}] at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.4 0.5 0.4 0.02 4
execute if items entity @s weapon.mainhand *[custom_data~{var:12}] at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.4 0.5 0.4 0.02 4
execute if items entity @s weapon.mainhand *[custom_data~{var:13}] at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.4 0.5 0.4 0.02 4
execute if items entity @s weapon.mainhand *[custom_data~{var:14}] at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.4 0.5 0.4 0.02 4
execute if items entity @s weapon.mainhand *[custom_data~{var:15}] at @s run particle minecraft:soul_fire_flame ~ ~1 ~ 0.4 0.5 0.4 0.02 4
function eivar:arena/tick
attribute @s minecraft:attack_damage base set 0
execute unless entity @s[tag=mig64] run function eivar:mig/run
clear @s minecraft:written_book[custom_data~{dropbook:1b}]
execute if score @s alvl matches 1.. run function eivar:admin/lvl
execute if score @s agive matches 1..5 run function eivar:admin/give
execute if score @s asword matches 1..5 run function eivar:admin/sword
