execute store result score #chp e2_tmp run data get entity @s Health 10
execute if score #chp e2_tmp = @s e2_lasthp run return 0
scoreboard players operation @s e2_lasthp = #chp e2_tmp
data remove storage e2:tmpname name
data remove storage e2:tmpname c
execute store result storage e2:tmpname lvl int 1 run scoreboard players get @s e2_mlvl
execute store result storage e2:tmpname hp int 1 run data get entity @s Health 1
execute store result storage e2:tmpname max int 1 run attribute @s minecraft:max_health get
execute if score @s e2_typeid matches 1 run data modify storage e2:tmpname name set value "Прибрежный вор"
execute if score @s e2_typeid matches 1 run data modify storage e2:tmpname c set value "white"
execute if score @s e2_typeid matches 2 run data modify storage e2:tmpname name set value "Топляк-грузчик"
execute if score @s e2_typeid matches 2 run data modify storage e2:tmpname c set value "white"
execute if score @s e2_typeid matches 3 run data modify storage e2:tmpname name set value "Тростниковая тварь"
execute if score @s e2_typeid matches 3 run data modify storage e2:tmpname c set value "white"
execute if score @s e2_typeid matches 4 run data modify storage e2:tmpname name set value "Озёрный слизень"
execute if score @s e2_typeid matches 4 run data modify storage e2:tmpname c set value "white"
execute if score @s e2_typeid matches 5 run data modify storage e2:tmpname name set value "Дикий вепрь"
execute if score @s e2_typeid matches 5 run data modify storage e2:tmpname c set value "white"
execute if score @s e2_typeid matches 6 run data modify storage e2:tmpname name set value "Утопленник-рыбак"
execute if score @s e2_typeid matches 6 run data modify storage e2:tmpname c set value "white"
execute if score @s e2_typeid matches 7 run data modify storage e2:tmpname name set value "Портовый надзиратель"
execute if score @s e2_typeid matches 7 run data modify storage e2:tmpname c set value "red"
execute if score @s e2_typeid matches 8 run data modify storage e2:tmpname name set value "Страж маяка"
execute if score @s e2_typeid matches 8 run data modify storage e2:tmpname c set value "red"
execute if score @s e2_typeid matches 9 run data modify storage e2:tmpname name set value "Тень под пирсом"
execute if score @s e2_typeid matches 9 run data modify storage e2:tmpname c set value "red"
execute if score @s e2_typeid matches 10 run data modify storage e2:tmpname name set value "Капитан утопленников"
execute if score @s e2_typeid matches 10 run data modify storage e2:tmpname c set value "red"
execute if score @s e2_typeid matches 11 run data modify storage e2:tmpname name set value "Левиафан-молодняк"
execute if score @s e2_typeid matches 11 run data modify storage e2:tmpname c set value "red"
execute if score @s e2_typeid matches 21 run data modify storage e2:tmpname name set value "Хранитель Маяка"
execute if score @s e2_typeid matches 21 run data modify storage e2:tmpname c set value "dark_red"
execute if score @s e2_typeid matches 22 run data modify storage e2:tmpname name set value "Страж Карьера"
execute if score @s e2_typeid matches 22 run data modify storage e2:tmpname c set value "dark_red"
execute if score @s e2_typeid matches 23 run data modify storage e2:tmpname name set value "Громила Залива"
execute if score @s e2_typeid matches 23 run data modify storage e2:tmpname c set value "dark_red"
execute if score @s e2_typeid matches 24 run data modify storage e2:tmpname name set value "Хозяйка Глубин"
execute if score @s e2_typeid matches 24 run data modify storage e2:tmpname c set value "dark_red"
execute if score @s e2_typeid matches 25 run data modify storage e2:tmpname name set value "Архаэль, Утопший Бог"
execute if score @s e2_typeid matches 25 run data modify storage e2:tmpname c set value "gold"
function eiv2:combat_nameplate with storage e2:tmpname
