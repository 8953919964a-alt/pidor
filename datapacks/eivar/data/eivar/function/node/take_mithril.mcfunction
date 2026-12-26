tag @s remove ready
scoreboard players set @s timer 45
setblock ~ ~ ~ stone
playsound minecraft:block.stone.break block @a ~ ~ ~
execute as @p run function eivar:node/give_mithril
