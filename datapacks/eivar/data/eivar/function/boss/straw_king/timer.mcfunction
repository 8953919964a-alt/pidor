execute unless entity @e[type=text_display,tag=bt_straw_king] run summon minecraft:text_display ~ ~2.2 ~ {Tags:["bt","bt_straw_king"],billboard:"center",see_through:1b}
scoreboard players operation #tm bt = #straw_king bcd
scoreboard players operation #ts bt = #tm bt
scoreboard players operation #tm bt /= #60 mx
scoreboard players operation #ts bt %= #60 mx
data remove storage eivar:tmp z
data modify storage eivar:tmp z set value ""
execute if score #ts bt matches ..9 run data modify storage eivar:tmp z set value "0"
execute store result storage eivar:tmp m int 1 run scoreboard players get #tm bt
execute store result storage eivar:tmp s int 1 run scoreboard players get #ts bt
data modify storage eivar:tmp n set value "Соломенный Король"
data modify storage eivar:tmp b set value "straw_king"
function eivar:boss/timer_text with storage eivar:tmp
