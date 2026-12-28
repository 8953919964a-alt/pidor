advancement revoke @s only eivar:chest/open
function eivar:chest/freeslots
execute if score #free tmp matches ..5 run return run tellraw @s {"text":"✦ Инвентарь полон — сундук не тронут. Освободи место и открой снова.","color":"red"}
execute as @e[type=minecraft:interaction,tag=chpt,distance=..5,limit=1,sort=nearest] at @s run function eivar:chest/open_give
function eivar:chest/gear
execute as @e[type=minecraft:interaction,tag=chpt,distance=..5,limit=1,sort=nearest] at @s run setblock ~ ~ ~ minecraft:air
kill @e[type=minecraft:interaction,tag=chpt,distance=..5,limit=1,sort=nearest]
