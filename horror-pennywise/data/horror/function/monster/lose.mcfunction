scoreboard players set #mstate horror_var 0
execute store result score #mtimer horror_var run random value 300..600
execute at @e[tag=horror_penny,limit=1] run particle minecraft:poof ~ ~1 ~ 0.8 0.8 0.8 0.2 25
tellraw @a {"text":"...он потерял твой след. Тишина. Пока что.","color":"gray","italic":true}
function horror:monster/to_den
