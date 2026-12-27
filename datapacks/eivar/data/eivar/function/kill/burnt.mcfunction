advancement revoke @s only eivar:kill/burnt
data modify storage eivar:xp amt set value 135
data modify storage eivar:xp mlvl set value 21
function eivar:xp/give with storage eivar:xp
execute as @a[distance=..10] run scoreboard players add @s money 22
execute as @a[distance=..10] run loot give @s loot eivar:mob/burnt
execute as @a[distance=..10] run title @s actionbar {"text":"✦ +22 монет","color":"gold","italic":false}
execute as @a[distance=..10] if score @s q20 matches 1 if score @s p20 matches ..9 run scoreboard players add @s p20 1
execute as @a[distance=..10] if score @s q204 matches 1 if score @s p204 matches ..14 run scoreboard players add @s p204 1
execute store result score #l tmp run random value 1..100
scoreboard players set #rmode tmp 0
execute as @a[distance=..10] at @s if score #l tmp matches ..7 run function eivar:drop/t5
execute store result score #st tmp run random value 1..100
execute as @a[distance=..10] at @s if score #st tmp matches ..4 run give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 1
execute as @a[distance=..10] at @s if score #st tmp matches ..4 run tellraw @s {"text":"✦ Звезда заточки!","color":"gold","italic":false}
