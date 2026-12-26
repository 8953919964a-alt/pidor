scoreboard players operation #cntm1 ld_var = #cnt ld_var
scoreboard players remove #cntm1 ld_var 1
execute store result entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] Item.count int 1 run scoreboard players get #cntm1 ld_var
execute if score #cntm1 ld_var matches 1.. run item replace entity @s weapon.mainhand with entity @e[type=minecraft:item,tag=ld_upg,limit=1,sort=nearest] weapon.mainhand
execute unless score #cntm1 ld_var matches 1.. run item replace entity @s weapon.mainhand with air
kill @e[type=minecraft:item,tag=ld_upg]
tellraw @s {"text":"Апгрейдер: ставка проиграла и исчезла...","color":"red"}
