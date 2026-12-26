item replace entity @s weapon.mainhand with air
data modify entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] Item.count set value 2
data modify entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] PickupDelay set value 0
teleport @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] ~ ~0.5 ~
data modify entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] Tags set value []
tellraw @s {"text":"Апгрейдер: ВЫИГРЫШ! Из одного предмета получилось два.","color":"green"}
