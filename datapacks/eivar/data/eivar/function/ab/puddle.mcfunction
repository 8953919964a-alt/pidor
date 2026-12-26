scoreboard players add @s life 1
particle minecraft:dust{color:[0.2,0.9,0.1],scale:2.0} ~ ~0.2 ~ 1.0 0.1 1.0 0 90 force
execute if score @s life matches 2.. run damage @a[distance=..2,limit=1] 4.4 minecraft:magic
kill @s[scores={life=16..}]
