tag @s remove ready
scoreboard players set @s timer 45
setblock ~ ~1 ~ air
playsound minecraft:block.grass.break block @a ~ ~1 ~
execute as @p run function eivar:node/give_moonbell
