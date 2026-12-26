execute at @e[tag=horror_penny,limit=1] run particle minecraft:explosion ~ ~1 ~ 0.8 0.8 0.8 0.2 3
execute at @e[tag=horror_penny,limit=1] run playsound minecraft:entity.zombie.death master @a ~ ~ ~ 1 0.7
execute at @e[tag=hden1,limit=1] run tp @e[tag=horror_penny,limit=1] ~ ~1 ~
tellraw @a {"text":"Он исчез. Но в доме что-то ещё шевелится на втором этаже...","color":"gray","italic":true}
