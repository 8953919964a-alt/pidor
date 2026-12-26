execute if entity @s[tag=seal] run return 0
scoreboard players set #12 mx 12
execute store result score #vh tmp run attribute @s minecraft:attack_damage get 10
scoreboard players operation #vh tmp *= #12 mx
scoreboard players operation #vh tmp /= #100 mx
function eivar:boss/baroness/heal_amt
