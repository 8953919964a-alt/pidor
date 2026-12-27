advancement revoke @s only eivar:kill/elite
execute as @a[distance=..10] run scoreboard players add @s money 40
execute store result score #st tmp run random value 1..100
execute as @a[distance=..10] at @s if score #st tmp matches ..17 run give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 1
execute as @a[distance=..10] at @s if score #st tmp matches ..17 run tellraw @s {"text":"✦ Звезда заточки!","color":"gold","italic":false}
execute as @a[distance=..10] run tellraw @s ["",{"text":"✦ Элитный враг повержен: 40 монет и снаряжение","color":"gold","italic":false}]
scoreboard players set #rmode tmp 1
execute as @a[distance=..10] at @s if score @s lvl matches 1..4 run function eivar:drop/t1
execute as @a[distance=..10] at @s if score @s lvl matches 5..9 run function eivar:drop/t2
execute as @a[distance=..10] at @s if score @s lvl matches 10..14 run function eivar:drop/t3
execute as @a[distance=..10] at @s if score @s lvl matches 15..19 run function eivar:drop/t4
execute as @a[distance=..10] at @s if score @s lvl matches 20..99 run function eivar:drop/t5
scoreboard players operation #x tmp = @s lvl
scoreboard players operation #x tmp *= #8 tmp
scoreboard players add #x tmp 30
execute store result storage eivar:xp amt int 1 run scoreboard players get #x tmp
execute store result storage eivar:xp mlvl int 1 run scoreboard players get @s lvl
function eivar:xp/give with storage eivar:xp
scoreboard players set #rmode tmp 0
