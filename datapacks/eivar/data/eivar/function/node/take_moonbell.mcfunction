tag @s remove ready
scoreboard players set @s timer 45
setblock ~ ~ ~ air
playsound minecraft:block.grass.break block @a ~ ~ ~
execute as @p run function eivar:node/give_moonbell
