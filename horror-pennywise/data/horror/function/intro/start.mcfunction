execute at @e[tag=horror_origin,limit=1] run summon minecraft:lightning_bolt ~8 ~5 ~0
execute at @e[tag=horror_origin,limit=1] run playsound minecraft:entity.lightning_bolt.thunder player @a ~ ~ ~ 1 0.7
effect give @a minecraft:darkness 1 0 true
title @a title {"text":"Глава 1: Особняк","color":"dark_red","bold":true}
title @a subtitle {"text":"Дождь. Тьма. Красные столбики ведут на восток.","color":"gray"}
tellraw @a {"text":"Молния разрезала небо. Где-то между деревьями что-то качнулось... красное.","color":"gray","italic":true}
schedule function horror:intro/step2 60t
