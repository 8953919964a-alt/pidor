execute at @e[tag=horror_penny,limit=1] run particle minecraft:poof ~ ~1 ~ 0.8 0.8 0.8 0.2 25
playsound minecraft:entity.firework_rocket.blast player @a ~ ~ ~ 1 1.3
execute at @e[tag=hden1,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~1 ~
tellraw @a {"text":"ХЛОПОК. Шарик лопнул — и он исчез. Иди по красным столбикам на восток. Быстро.","color":"red","bold":true}
