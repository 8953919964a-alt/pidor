summon minecraft:item ~ ~-3 ~ {Tags:["ld_upg"],Item:{id:"minecraft:stone",count:1},PickupDelay:32767,Invulnerable:1b}
data modify entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] Item set from entity @s SelectedItem
execute store result score #cnt ld_var run data get entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] Item.count
scoreboard players set #chance ld_var 50
execute if entity @e[type=minecraft:item,tag=ld_upg,limit=1] nbt={Item:{id:"minecraft:poppy"}} run scoreboard players set #chance ld_var 85
execute if entity @e[type=minecraft:item,tag=ld_upg,limit=1] nbt={Item:{id:"minecraft:dandelion"}} run scoreboard players set #chance ld_var 85
execute if entity @e[type=minecraft:item,tag=ld_upg,limit=1] nbt={Item:{id:"minecraft:sweet_berries"}} run scoreboard players set #chance ld_var 85
execute if entity @e[type=minecraft:item,tag=ld_upg,limit=1] nbt={Item:{id:"minecraft:cobblestone"}} run scoreboard players set #chance ld_var 80
execute if entity @e[type=minecraft:item,tag=ld_upg,limit=1] nbt={Item:{id:"minecraft:oak_log"}} run scoreboard players set #chance ld_var 65
execute if entity @e[type=minecraft:item,tag=ld_upg,limit=1] nbt={Item:{id:"minecraft:bread"}} run scoreboard players set #chance ld_var 60
execute if entity @e[type=minecraft:item,tag=ld_upg,limit=1] nbt={Item:{id:"minecraft:cooked_beef"}} run scoreboard players set #chance ld_var 55
execute if entity @e[type=minecraft:item,tag=ld_upg,limit=1] nbt={Item:{id:"minecraft:iron_ingot"}} run scoreboard players set #chance ld_var 35
execute if entity @e[type=minecraft:item,tag=ld_upg,limit=1] nbt={Item:{id:"minecraft:ender_eye"}} run scoreboard players set #chance ld_var 30
execute if entity @e[type=minecraft:item,tag=ld_upg,limit=1] nbt={Item:{id:"minecraft:emerald"}} run scoreboard players set #chance ld_var 30
execute if entity @e[type=minecraft:item,tag=ld_upg,limit=1] nbt={Item:{id:"minecraft:golden_apple"}} run scoreboard players set #chance ld_var 25
execute if entity @e[type=minecraft:item,tag=ld_upg,limit=1] nbt={Item:{id:"minecraft:iron_pickaxe"}} run scoreboard players set #chance ld_var 25
execute if entity @e[type=minecraft:item,tag=ld_upg,limit=1] nbt={Item:{id:"minecraft:diamond"}} run scoreboard players set #chance ld_var 20
execute if entity @e[type=minecraft:item,tag=ld_upg,limit=1] nbt={Item:{id:"minecraft:diamond_pickaxe"}} run scoreboard players set #chance ld_var 14
execute if entity @e[type=minecraft:item,tag=ld_upg,limit=1] nbt={Item:{id:"minecraft:diamond_sword"}} run scoreboard players set #chance ld_var 13
execute if entity @e[type=minecraft:item,tag=ld_upg,limit=1] nbt={Item:{id:"minecraft:dragon_egg"}} run scoreboard players set #chance ld_var 50
execute if entity @e[type=minecraft:item,tag=ld_upg,limit=1] nbt={Item:{id:"minecraft:netherite_ingot"}} run scoreboard players set #chance ld_var 8
execute store result score #r ld_var run random value 1..100
execute if score #r ld_var <= #chance ld_var run function leafxup:upgrader/win
execute unless score #r ld_var <= #chance ld_var run function leafxup:upgrader/lose
