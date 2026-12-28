advancement revoke @s only eivar:kill/voidknight
scoreboard players set #xpamt tmp 288
scoreboard players set #xpmlvl tmp 28
function eivar:xp/give
execute as @a[distance=..10] run scoreboard players add @s money 36
execute as @a[distance=..10] run loot give @s loot eivar:mob/voidknight
execute as @a[distance=..10] run title @s actionbar {"text":"✦ +36 монет","color":"gold","italic":false}
execute as @a[distance=..10] if score @s q327 matches 1 if score @s p327 matches ..7 run scoreboard players add @s p327 1
execute as @a[distance=..10] if score @s q330 matches 1 if score @s p330 matches ..9 run scoreboard players add @s p330 1
execute store result score #l tmp run random value 1..1000
scoreboard players set #rmode tmp 2
execute as @a[distance=..10] at @s if score #l tmp matches ..152 run function eivar:drop/t5
execute store result score #st tmp run random value 1..100
execute as @a[distance=..10] at @s if score #st tmp matches ..4 run give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 1
execute as @a[distance=..10] at @s if score #st tmp matches ..4 run tellraw @s {"text":"✦ Звезда заточки!","color":"gold","italic":false}
