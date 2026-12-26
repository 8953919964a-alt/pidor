execute store result score @s cur run data get entity @s Health 10
execute unless score @s mhp = @s mhp run function eivar:hp/first
execute if score @s cur < @s mhp run function eivar:hp/hit
execute if score @s cur > @s mhp run function eivar:hp/name
execute store result score @s mhp run data get entity @s Health 10
