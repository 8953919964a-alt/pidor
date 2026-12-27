advancement revoke @s only eivar:boss/rena
data modify storage eivar:xp amt set value 1008
data modify storage eivar:xp mlvl set value 12
function eivar:xp/give with storage eivar:xp
execute as @a[distance=..10] run scoreboard players add @s money 260
scoreboard players set #rena bcd 180
bossbar set eivar:rena visible false
execute as @a[distance=..10] at @s unless entity @s[tag=got_rena] run give @s minecraft:paper[custom_name='{"text":"Осколок Ярости","color":"gold","italic":false}',item_model="eivar:shard_rena",lore=['{"text":"Осколок венца","color":"gray","italic":false}'],custom_data={mat:"shard_rena"}] 1
execute as @a[distance=..10] at @s unless entity @s[tag=got_rena] run give @s minecraft:paper[custom_name='{"text":"Лунный клык","color":"light_purple","italic":false}',item_model="eivar:relic_rena",lore=['{"text":"▶ В левой руке: Урон +20","color":"green","italic":false}','{"text":"Реликвия: держи в левой руке","color":"gray","italic":false}','{"text":"Трофей: Лунная Волчица Рэна","color":"gray","italic":false}'],custom_data={relic:"rena"},max_stack_size=1,attribute_modifiers={modifiers:[{type:"attack_damage",id:"eivar:offhand_attack_damage",amount:2,operation:"add_value",slot:"offhand"}],show_in_tooltip:false}] 1
execute as @a[distance=..10] run tag @s add got_rena
execute as @a[distance=..10] run give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 2
execute as @a[distance=..10] run title @s title {"text":"Победа!","color":"gold","italic":false}
execute as @a[distance=..10] run title @s subtitle {"text":"Лунная Волчица Рэна повержен","color":"yellow","italic":false}
execute as @a[distance=..10] run playsound minecraft:ui.toast.challenge_complete master @s
execute as @a[distance=..10] if score @s q317 matches 1 run scoreboard players set @s p317 1
execute as @a[distance=..10] if score @s q349 matches 1 run scoreboard players set @s p349 1
execute as @a[distance=..10] at @s run function eivar:drop/u_rena
scoreboard players set #rmode tmp 0
execute as @a[distance=..10] at @s run function eivar:drop/t3
execute store result score #bs tmp run random value 1..100
execute as @a[distance=..10] at @s if score #bs tmp matches 10.. run give @s minecraft:paper[custom_name='{"text":"Благословенная заточка","color":"gold","italic":false}',item_model="eivar:star",lore=['{"text":"Не ломает оружие. Неудача: -1","color":"gray","italic":false}','{"text":"Кузнец Гордей или второй кузнец","color":"gray","italic":false}'],custom_data={mat:"bstar"},enchantment_glint_override=true] 1
execute as @a[distance=..10] at @s if score #bs tmp matches 10.. run tellraw @s ["",{"text":"✦ Выпала благословенная заточка!","color":"gold","italic":false}]
