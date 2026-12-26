execute unless entity @e[type=text_display,tag=bt_plague] run summon minecraft:text_display ~ ~2.2 ~ {Tags:["bt","bt_plague"],billboard:"center",see_through:1b}
scoreboard players operation #tm bt = #plague bcd
scoreboard players operation #ts bt = #tm bt
scoreboard players operation #tm bt /= #60 mx
scoreboard players operation #ts bt %= #60 mx
data remove storage eivar:tmp z
data modify storage eivar:tmp z set value ""
execute if score #ts bt matches ..9 run data modify storage eivar:tmp z set value "0"
execute store result storage eivar:tmp m int 1 run scoreboard players get #tm bt
execute store result storage eivar:tmp s int 1 run scoreboard players get #ts bt
data modify storage eivar:tmp n set value "Чумной Алхимик"
data modify storage eivar:tmp b set value "plague"
function eivar:boss/timer_text with storage eivar:tmp
