advancement revoke @s only eivar:boss/thunder
data modify storage eivar:xp amt set value 2464
data modify storage eivar:xp mlvl set value 21
function eivar:xp/give with storage eivar:xp
execute as @a[distance=..10] run scoreboard players add @s money 500
scoreboard players set #thunder bcd 180
bossbar set eivar:thunder visible false
execute as @a[distance=..10] at @s unless entity @s[tag=got_thunder] run give @s minecraft:paper[custom_name='{"text":"Осколок Грозы","color":"gold","italic":false}',item_model="eivar:shard_thunder",lore=['{"text":"Осколок венца","color":"gray","italic":false}'],custom_data={mat:"shard_thunder"}] 1
execute as @a[distance=..10] at @s unless entity @s[tag=got_thunder] run give @s minecraft:paper[custom_name='{"text":"Громовой амулет","color":"light_purple","italic":false}',item_model="eivar:relic_thunder",lore=['{"text":"▶ В левой руке: Урон +30","color":"green","italic":false}','{"text":"Реликвия: держи в левой руке","color":"gray","italic":false}','{"text":"Трофей: Громовой Жрец","color":"gray","italic":false}'],custom_data={relic:"thunder"},max_stack_size=1,attribute_modifiers={modifiers:[{type:"attack_damage",id:"eivar:offhand_attack_damage",amount:3,operation:"add_value",slot:"offhand"}],show_in_tooltip:false}] 1
execute as @a[distance=..10] run tag @s add got_thunder
execute as @a[distance=..10] run give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 2
execute as @a[distance=..10] run title @s title {"text":"Победа!","color":"gold","italic":false}
execute as @a[distance=..10] run title @s subtitle {"text":"Громовой Жрец повержен","color":"yellow","italic":false}
execute as @a[distance=..10] run playsound minecraft:ui.toast.challenge_complete master @s
execute as @a[distance=..10] if score @s q44 matches 1 run scoreboard players set @s p44 1
execute as @a[distance=..10] if score @s q355 matches 1 run scoreboard players set @s p355 1
execute as @a[distance=..10] at @s run function eivar:drop/u_thunder
scoreboard players set #rmode tmp 0
execute as @a[distance=..10] at @s run function eivar:drop/t5
execute store result score #bs tmp run random value 1..100
execute as @a[distance=..10] at @s if score #bs tmp matches 50.. run give @s minecraft:paper[custom_name='{"text":"Благословенная заточка","color":"gold","italic":false}',item_model="eivar:star",lore=['{"text":"Не ломает оружие. Неудача: -1","color":"gray","italic":false}','{"text":"Кузнец Гордей или второй кузнец","color":"gray","italic":false}'],custom_data={mat:"bstar"},enchantment_glint_override=true] 1
execute as @a[distance=..10] at @s if score #bs tmp matches 50.. run tellraw @s ["",{"text":"✦ Выпала благословенная заточка!","color":"gold","italic":false}]
