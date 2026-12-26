tag @s add rolled
execute store result score #e tmp run random value 1..100
execute if score #e tmp matches ..5 run function eivar:elite/make
