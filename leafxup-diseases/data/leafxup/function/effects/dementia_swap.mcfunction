# свап слотов $(a) и $(b)
summon minecraft:item ~ ~-3 ~ {Tags:["ld_tmp"],Item:{id:"minecraft:stone",count:1},PickupDelay:32767,Invulnerable:1b}
item replace entity @e[type=minecraft:item,tag=ld_tmp,limit=1,sort=nearest] weapon.mainhand with entity @s inventory.$(a)
item replace entity @s inventory.$(a) with entity @s inventory.$(b)
item replace entity @s inventory.$(b) with entity @e[type=minecraft:item,tag=ld_tmp,limit=1,sort=nearest] weapon.mainhand
kill @e[type=minecraft:item,tag=ld_tmp]
