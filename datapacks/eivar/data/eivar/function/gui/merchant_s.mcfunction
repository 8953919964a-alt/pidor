scoreboard players set @s gn 0
function eivar:gui/e/merchant_s_0
function eivar:gui/e/merchant_s_1
function eivar:gui/e/merchant_s_2
function eivar:gui/e/merchant_s_3
function eivar:gui/e/merchant_s_4
function eivar:gui/e/merchant_s_5
function eivar:gui/e/merchant_s_6
function eivar:gui/e/merchant_s_7
function eivar:gui/e/merchant_s_8
execute if score @s gtab matches 10 if score @s gn matches 19.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:265},max_stack_size=1]
execute if score @s gtab matches 11 if score @s gn matches 37.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:266},max_stack_size=1]
execute if score @s gtab matches 11 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:264},max_stack_size=1]
execute if score @s gtab matches 12 if score @s gn matches 55.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:267},max_stack_size=1]
execute if score @s gtab matches 12 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:265},max_stack_size=1]
execute if score @s gtab matches 13 if score @s gn matches 73.. run item replace entity @s container.26 with minecraft:arrow[custom_name='{"text":"Дальше ▶","color":"white","italic":false,"bold":true}',custom_data={gui:1b},max_stack_size=1]
execute if score @s gtab matches 13 run item replace entity @s container.25 with minecraft:arrow[custom_name='{"text":"◀ Назад","color":"white","italic":false,"bold":true}',custom_data={gui:1b,act:266},max_stack_size=1]
