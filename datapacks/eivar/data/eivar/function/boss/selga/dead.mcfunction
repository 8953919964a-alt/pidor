advancement revoke @s only eivar:boss/selga
data modify storage eivar:xp amt set value 1680
data modify storage eivar:xp mlvl set value 19
function eivar:xp/give with storage eivar:xp
execute as @a[distance=..10] run scoreboard players add @s money 360
scoreboard players set #selga bcd 180
bossbar set eivar:selga visible false
execute as @a[distance=..10] at @s unless entity @s[tag=got_selga] run give @s minecraft:paper[custom_name='{"text":"Осколок Скорби","color":"gold","italic":false}',item_model="eivar:shard_selga",lore=['{"text":"Осколок венца","color":"gray","italic":false}'],custom_data={mat:"shard_selga"}] 1
execute as @a[distance=..10] at @s unless entity @s[tag=got_selga] run give @s minecraft:paper[custom_name='{"text":"Ледяная слеза","color":"light_purple","italic":false}',item_model="eivar:relic_selga",lore=['{"text":"▶ В левой руке: Стойкость брони +4 (меньше урон от сильных ударов)","color":"green","italic":false}','{"text":"Реликвия: держи в левой руке","color":"gray","italic":false}','{"text":"Трофей: Стужная Сельга","color":"gray","italic":false}'],custom_data={relic:"selga"},max_stack_size=1,attribute_modifiers={modifiers:[{type:"armor_toughness",id:"eivar:offhand_armor_toughness",amount:4,operation:"add_value",slot:"offhand"}],show_in_tooltip:false}] 1
execute as @a[distance=..10] run tag @s add got_selga
execute as @a[distance=..10] run give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 2
execute as @a[distance=..10] run title @s title {"text":"Победа!","color":"gold","italic":false}
execute as @a[distance=..10] run title @s subtitle {"text":"Стужная Сельга повержен","color":"yellow","italic":false}
execute as @a[distance=..10] run playsound minecraft:ui.toast.challenge_complete master @s
execute as @a[distance=..10] if score @s q18 matches 1 run scoreboard players set @s p18 1
execute as @a[distance=..10] if score @s q344 matches 1 run scoreboard players set @s p344 1
execute as @a[distance=..10] at @s run function eivar:drop/u_selga
scoreboard players set #rmode tmp 0
execute as @a[distance=..10] at @s run function eivar:drop/t4
execute store result score #bs tmp run random value 1..100
execute as @a[distance=..10] at @s if score #bs tmp matches 40.. run give @s minecraft:paper[custom_name='{"text":"Благословенная заточка","color":"gold","italic":false}',item_model="eivar:star",lore=['{"text":"Не ломает оружие. Неудача: -1","color":"gray","italic":false}','{"text":"Кузнец Гордей или второй кузнец","color":"gray","italic":false}'],custom_data={mat:"bstar"},enchantment_glint_override=true] 1
execute as @a[distance=..10] at @s if score #bs tmp matches 40.. run tellraw @s ["",{"text":"✦ Выпала благословенная заточка!","color":"gold","italic":false}]
