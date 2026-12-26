attribute @e[tag=horror_penny,limit=1] minecraft:scale base set 1
scoreboard players set #mstate horror_var 0
execute store result score #mtimer horror_var run random value 600..1000
execute at @e[tag=horror_penny,limit=1] run particle minecraft:poof ~ ~1 ~ 0.8 0.8 0.8 0.2 30
playsound minecraft:entity.zombie.death player @a ~ ~ ~ 1 0.7
tellraw @a {"text":"Он отстал. Но ненадолго.","color":"gray","italic":true}
function horror:monster/to_den
