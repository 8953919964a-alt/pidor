scoreboard players operation #cntm1 ld_var = #cnt ld_var
scoreboard players remove #cntm1 ld_var 1
execute store result entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] Item.count int 1 run scoreboard players get #cntm1 ld_var
item replace entity @s weapon.mainhand with entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] weapon.mainhand
data modify entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] Item.count set value 2
data modify entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] PickupDelay set value 0
teleport @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] ~ ~0.5 ~
data modify entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] Tags set value []
tellraw @s {"text":"Апгрейдер: ВЫИГРЫШ! Ставка удвоила один предмет.","color":"green"}
