execute at @e[tag=horror_penny,limit=1] run particle minecraft:poof ~ ~1 ~ 0.8 0.8 0.8 0.2 25
playsound minecraft:entity.firework_rocket.blast player @a ~ ~ ~ 1 1.2
attribute @e[tag=horror_penny,limit=1] minecraft:movement_speed base set 0.25
execute at @e[tag=hden1,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~1 ~
tellraw @a {"text":"ХЛОПОК! Шарик лопнул — и он исчез. Иди на восток по красным столбикам. Сейчас.","color":"red","bold":true}
