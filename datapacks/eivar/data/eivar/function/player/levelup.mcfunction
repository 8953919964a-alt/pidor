scoreboard players operation @s xp -= @s need
scoreboard players add @s lvl 1
scoreboard players add @s pts 1
execute if score @s lvl matches 2 run scoreboard players set @s need 1245
execute if score @s lvl matches 3 run scoreboard players set @s need 1350
execute if score @s lvl matches 4 run scoreboard players set @s need 1463
execute if score @s lvl matches 5 run scoreboard players set @s need 1585
execute if score @s lvl matches 6 run scoreboard players set @s need 1716
execute if score @s lvl matches 7 run scoreboard players set @s need 1858
execute if score @s lvl matches 8 run scoreboard players set @s need 2012
execute if score @s lvl matches 9 run scoreboard players set @s need 2780
execute if score @s lvl matches 10 run scoreboard players set @s need 3007
execute if score @s lvl matches 11 run scoreboard players set @s need 3253
execute if score @s lvl matches 12 run scoreboard players set @s need 3642
execute if score @s lvl matches 13 run scoreboard players set @s need 5462
execute if score @s lvl matches 14 run scoreboard players set @s need 5904
execute if score @s lvl matches 15 run scoreboard players set @s need 6381
execute if score @s lvl matches 16 run scoreboard players set @s need 6897
execute if score @s lvl matches 17 run scoreboard players set @s need 9528
execute if score @s lvl matches 18 run scoreboard players set @s need 10295
execute if score @s lvl matches 19 run scoreboard players set @s need 11557
execute if score @s lvl matches 20 run scoreboard players set @s need 13166
execute if score @s lvl matches 21 run scoreboard players set @s need 18272
execute if score @s lvl matches 22 run scoreboard players set @s need 20003
execute if score @s lvl matches 23 run scoreboard players set @s need 25797
execute if score @s lvl matches 24 run scoreboard players set @s need 27865
execute if score @s lvl matches 25 run scoreboard players set @s need 36089
execute if score @s lvl matches 26 run scoreboard players set @s need 41730
execute if score @s lvl matches 27 run scoreboard players set @s need 50783
execute if score @s lvl matches 28 run scoreboard players set @s need 61483
execute if score @s lvl matches 29 run scoreboard players set @s need 72371
execute if score @s lvl matches 30 run scoreboard players set @s need 88051
scoreboard players add @s mmax 4
scoreboard players operation @s mana = @s mmax
execute if score @s lvl matches 2 run attribute @s max_health base set 21
execute if score @s lvl matches 3 run attribute @s max_health base set 22
execute if score @s lvl matches 4 run attribute @s max_health base set 23
execute if score @s lvl matches 5 run attribute @s max_health base set 24
execute if score @s lvl matches 6 run attribute @s max_health base set 25
execute if score @s lvl matches 7 run attribute @s max_health base set 26
execute if score @s lvl matches 8 run attribute @s max_health base set 27
execute if score @s lvl matches 9 run attribute @s max_health base set 28
execute if score @s lvl matches 10 run attribute @s max_health base set 29
execute if score @s lvl matches 11 run attribute @s max_health base set 30
execute if score @s lvl matches 12 run attribute @s max_health base set 31
execute if score @s lvl matches 13 run attribute @s max_health base set 32
execute if score @s lvl matches 14 run attribute @s max_health base set 33
execute if score @s lvl matches 15 run attribute @s max_health base set 34
execute if score @s lvl matches 16 run attribute @s max_health base set 35
execute if score @s lvl matches 17 run attribute @s max_health base set 36
execute if score @s lvl matches 18 run attribute @s max_health base set 37
execute if score @s lvl matches 19 run attribute @s max_health base set 38
execute if score @s lvl matches 20 run attribute @s max_health base set 39
execute if score @s lvl matches 21 run attribute @s max_health base set 40
execute if score @s lvl matches 22 run attribute @s max_health base set 41
execute if score @s lvl matches 23 run attribute @s max_health base set 42
execute if score @s lvl matches 24 run attribute @s max_health base set 43
execute if score @s lvl matches 25 run attribute @s max_health base set 44
execute if score @s lvl matches 26 run attribute @s max_health base set 45
execute if score @s lvl matches 27 run attribute @s max_health base set 46
execute if score @s lvl matches 28 run attribute @s max_health base set 47
execute if score @s lvl matches 29 run attribute @s max_health base set 48
execute if score @s lvl matches 30 run attribute @s max_health base set 49
effect give @s instant_health 1 4
playsound minecraft:entity.player.levelup player @s
tellraw @s ["",{"text":"✦ Новый уровень: ","color":"gold","italic":false},{"score":{"name":"@s","objective":"lvl"},"color":"yellow"}]
tellraw @s ["",{"text":"Очки характеристик у тебя: ","color":"aqua","italic":false},{"score":{"name":"@s","objective":"pts"},"color":"yellow"}]
tellraw @s {"text":"Трать в чате: /trigger ev set 9001 — Сила | 9002 — Ловкость | 9003 — Мудрость","color":"gray","italic":false}
execute if score @s lvl matches 10 run tellraw @s ["",{"text":"Открыт третий навык: посмотри вверх и нажми ПКМ кристаллом.","color":"aqua","italic":false}]
tellraw @s ["",{"text":"Урон +3% за каждый уровень.","color":"green","italic":false}]
execute if score @s lvl matches 15 run tellraw @s ["",{"text":"Открыт 4-й навык: смотри вниз и нажми ПКМ кристаллом.","color":"aqua","italic":false}]
execute if score @s lvl matches 22 run tellraw @s ["",{"text":"Открыт ультимейт: смотри вниз, присядь и нажми ПКМ кристаллом.","color":"gold","italic":false}]
