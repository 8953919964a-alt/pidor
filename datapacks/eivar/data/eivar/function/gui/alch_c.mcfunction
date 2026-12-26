scoreboard players set @s gn 0
function eivar:gui/e/alch_c_0
function eivar:gui/e/alch_c_1
function eivar:gui/e/alch_c_2
function eivar:gui/e/alch_c_3
execute if score @s gtab matches 20 if score @s gn matches 19.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:269},max_stack_size=1]
execute if score @s gtab matches 21 if score @s gn matches 37.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:270},max_stack_size=1]
execute if score @s gtab matches 21 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:268},max_stack_size=1]
execute if score @s gtab matches 22 if score @s gn matches 55.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:271},max_stack_size=1]
execute if score @s gtab matches 22 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:269},max_stack_size=1]
execute if score @s gtab matches 23 if score @s gn matches 73.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b},max_stack_size=1]
execute if score @s gtab matches 23 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:270},max_stack_size=1]
