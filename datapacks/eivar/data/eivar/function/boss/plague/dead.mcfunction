advancement revoke @s only eivar:boss/plague
data modify storage eivar:xp amt set value 1500
data modify storage eivar:xp mlvl set value 17
function eivar:xp/give with storage eivar:xp
execute as @a[distance=..10] run scoreboard players add @s money 380
scoreboard players set #plague bcd 180
bossbar set eivar:plague visible false
execute as @a[distance=..10] at @s unless entity @s[tag=got_plague] run give @s minecraft:paper[custom_name='{"text":"Осколок Чумы","color":"gold","italic":false}',item_model="eivar:shard_plague",lore=['{"text":"Осколок венца","color":"gray","italic":false}'],custom_data={mat:"shard_plague"}] 1
execute as @a[distance=..10] at @s unless entity @s[tag=got_plague] run give @s minecraft:paper[custom_name='{"text":"Колба алхимика","color":"light_purple","italic":false}',item_model="eivar:relic_plague",lore=['{"text":"▶ В левой руке: Скорость бега +12%","color":"green","italic":false}','{"text":"Реликвия: держи в левой руке","color":"gray","italic":false}','{"text":"Трофей: Чумной Алхимик","color":"gray","italic":false}'],custom_data={relic:"plague"},max_stack_size=1,attribute_modifiers={modifiers:[{type:"movement_speed",id:"eivar:offhand_movement_speed",amount:0.012,operation:"add_value",slot:"offhand"}],show_in_tooltip:false}] 1
execute as @a[distance=..10] run tag @s add got_plague
execute as @a[distance=..10] run give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 2
execute as @a[distance=..10] run title @s title {"text":"Победа!","color":"gold","italic":false}
execute as @a[distance=..10] run title @s subtitle {"text":"Чумной Алхимик повержен","color":"yellow","italic":false}
execute as @a[distance=..10] run playsound minecraft:ui.toast.challenge_complete master @s
execute as @a[distance=..10] if score @s q43 matches 1 run scoreboard players set @s p43 1
execute as @a[distance=..10] if score @s q354 matches 1 run scoreboard players set @s p354 1
execute as @a[distance=..10] at @s run function eivar:drop/u_plague
scoreboard players set #rmode tmp 0
execute as @a[distance=..10] at @s run function eivar:drop/t4
execute store result score #bs tmp run random value 1..100
execute as @a[distance=..10] at @s if score #bs tmp matches 30.. run give @s minecraft:paper[custom_name='{"text":"Благословенная заточка","color":"gold","italic":false}',item_model="eivar:star",lore=['{"text":"Не ломает оружие. Неудача: -1","color":"gray","italic":false}','{"text":"Кузнец Гордей или второй кузнец","color":"gray","italic":false}'],custom_data={mat:"bstar"},enchantment_glint_override=true] 1
execute as @a[distance=..10] at @s if score #bs tmp matches 30.. run tellraw @s ["",{"text":"✦ Выпала благословенная заточка!","color":"gold","italic":false}]
