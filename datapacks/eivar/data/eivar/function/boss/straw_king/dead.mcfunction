advancement revoke @s only eivar:boss/straw_king
data modify storage eivar:xp amt set value 420
data modify storage eivar:xp mlvl set value 6
function eivar:xp/give with storage eivar:xp
execute as @a[distance=..10] run scoreboard players add @s money 110
scoreboard players set #straw_king bcd 180
bossbar set eivar:straw_king visible false
execute as @a[distance=..10] at @s unless entity @s[tag=got_straw_king] run give @s minecraft:paper[custom_name='{"text":"Осколок Голода","color":"gold","italic":false}',item_model="eivar:shard_straw_king",lore=['{"text":"Осколок венца","color":"gray","italic":false}'],custom_data={mat:"shard_straw_king"}] 1
execute as @a[distance=..10] at @s unless entity @s[tag=got_straw_king] run give @s minecraft:paper[custom_name='{"text":"Соломенный венок","color":"light_purple","italic":false}',item_model="eivar:relic_straw_king",lore=['{"text":"▶ В левой руке: Здоровье +40 HP","color":"green","italic":false}','{"text":"Реликвия: держи в левой руке","color":"gray","italic":false}','{"text":"Трофей: Соломенный Король","color":"gray","italic":false}'],custom_data={relic:"straw_king"},max_stack_size=1,attribute_modifiers={modifiers:[{type:"max_health",id:"eivar:offhand_max_health",amount:4,operation:"add_value",slot:"offhand"}],show_in_tooltip:false}] 1
execute as @a[distance=..10] run tag @s add got_straw_king
execute as @a[distance=..10] run give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 2
execute as @a[distance=..10] run title @s title {"text":"Победа!","color":"gold","italic":false}
execute as @a[distance=..10] run title @s subtitle {"text":"Соломенный Король повержен","color":"yellow","italic":false}
execute as @a[distance=..10] run playsound minecraft:ui.toast.challenge_complete master @s
execute as @a[distance=..10] if score @s q305 matches 1 run scoreboard players set @s p305 1
execute as @a[distance=..10] if score @s q347 matches 1 run scoreboard players set @s p347 1
execute as @a[distance=..10] at @s run function eivar:drop/u_straw_king
scoreboard players set #rmode tmp 0
execute as @a[distance=..10] at @s run function eivar:drop/t2
execute store result score #bs tmp run random value 1..100
execute as @a[distance=..10] at @s if score #bs tmp matches ..3 run give @s minecraft:paper[custom_name='{"text":"Благословенная заточка","color":"gold","italic":false}',item_model="eivar:star",lore=['{"text":"Не ломает оружие. Неудача: -1","color":"gray","italic":false}','{"text":"Кузнец Гордей или второй кузнец","color":"gray","italic":false}'],custom_data={mat:"bstar"},enchantment_glint_override=true] 1
execute as @a[distance=..10] at @s if score #bs tmp matches 3.. run tellraw @s ["",{"text":"✦ Выпала благословенная заточка!","color":"gold","italic":false}]
