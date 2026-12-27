advancement revoke @s only eivar:kill/digger
data modify storage eivar:xp amt set value 74
data modify storage eivar:xp mlvl set value 12
function eivar:xp/give with storage eivar:xp
execute as @a[distance=..10] run scoreboard players add @s money 12
execute as @a[distance=..10] run loot give @s loot eivar:mob/digger
execute as @a[distance=..10] run title @s actionbar {"text":"✦ +12 монет","color":"gold","italic":false}
execute as @a[distance=..10] if score @s q14 matches 1 if score @s p14 matches ..9 run scoreboard players add @s p14 1
execute as @a[distance=..10] if score @s q203 matches 1 if score @s p203 matches ..14 run scoreboard players add @s p203 1
execute store result score #l tmp run random value 1..100
scoreboard players set #rmode tmp 0
execute as @a[distance=..10] at @s if score #l tmp matches ..7 run function eivar:drop/t3
execute store result score #st tmp run random value 1..100
execute as @a[distance=..10] at @s if score #st tmp matches ..4 run give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 1
execute as @a[distance=..10] at @s if score #st tmp matches ..4 run tellraw @s {"text":"✦ Звезда заточки!","color":"gold","italic":false}
