advancement revoke @s only eivar:boss/stone
data modify storage eivar:xp amt set value 1100
data modify storage eivar:xp mlvl set value 15
function eivar:xp/give with storage eivar:xp
execute as @a[distance=..10] run scoreboard players add @s money 280
scoreboard players set #stone bcd 180
bossbar set eivar:stone visible false
execute as @a[distance=..10] at @s unless entity @s[tag=got_stone] run give @s minecraft:paper[custom_name='{"text":"Осколок Упрямства","color":"gold","italic":false}',item_model="eivar:shard_stone",lore=['{"text":"Осколок венца","color":"gray","italic":false}'],custom_data={mat:"shard_stone"}] 1
execute as @a[distance=..10] at @s unless entity @s[tag=got_stone] run give @s minecraft:paper[custom_name='{"text":"Гранитная печать","color":"light_purple","italic":false}',item_model="eivar:relic_stone",lore=['{"text":"▶ В левой руке: Броня +4","color":"green","italic":false}','{"text":"Реликвия: держи в левой руке","color":"gray","italic":false}','{"text":"Трофей: Каменный Дозорный","color":"gray","italic":false}'],custom_data={relic:"stone"},max_stack_size=1,attribute_modifiers={modifiers:[{type:"armor",id:"eivar:offhand_armor",amount:4,operation:"add_value",slot:"offhand"}],show_in_tooltip:false}] 1
execute as @a[distance=..10] run tag @s add got_stone
execute as @a[distance=..10] run give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 2
execute as @a[distance=..10] run title @s title {"text":"Победа!","color":"gold","italic":false}
execute as @a[distance=..10] run title @s subtitle {"text":"Каменный Дозорный повержен","color":"yellow","italic":false}
execute as @a[distance=..10] run playsound minecraft:ui.toast.challenge_complete master @s
execute as @a[distance=..10] if score @s q15 matches 1 run scoreboard players set @s p15 1
execute as @a[distance=..10] if score @s q343 matches 1 run scoreboard players set @s p343 1
execute as @a[distance=..10] at @s run function eivar:drop/u_stone
scoreboard players set #rmode tmp 0
execute as @a[distance=..10] at @s run function eivar:drop/t4
execute store result score #bs tmp run random value 1..100
execute as @a[distance=..10] at @s if score #bs tmp matches 20.. run give @s minecraft:paper[custom_name='{"text":"Благословенная заточка","color":"gold","italic":false}',item_model="eivar:star",lore=['{"text":"Не ломает оружие. Неудача: -1","color":"gray","italic":false}','{"text":"Кузнец Гордей или второй кузнец","color":"gray","italic":false}'],custom_data={mat:"bstar"},enchantment_glint_override=true] 1
execute as @a[distance=..10] at @s if score #bs tmp matches 20.. run tellraw @s ["",{"text":"✦ Выпала благословенная заточка!","color":"gold","italic":false}]
