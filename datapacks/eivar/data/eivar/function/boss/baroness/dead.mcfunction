advancement revoke @s only eivar:boss/baroness
data modify storage eivar:xp amt set value 10800
data modify storage eivar:xp mlvl set value 33
function eivar:xp/give with storage eivar:xp
execute as @a[distance=..10] run scoreboard players add @s money 3000
scoreboard players set #baroness bcd 300
bossbar set eivar:baroness visible false
execute as @a[distance=..10] at @s unless entity @s[tag=got_baroness] run give @s minecraft:paper[custom_name='{"text":"Осколок Крови","color":"gold","italic":false}',item_model="eivar:shard_baroness",lore=['{"text":"Осколок венца","color":"gray","italic":false}'],custom_data={mat:"shard_baroness"}] 1
execute as @a[distance=..10] at @s unless entity @s[tag=got_baroness] run give @s minecraft:paper[custom_name='{"text":"Кровавая печать","color":"light_purple","italic":false}',item_model="eivar:relic_baroness",lore=['{"text":"▶ В левой руке: Урон +50","color":"green","italic":false}','{"text":"Реликвия: держи в левой руке","color":"gray","italic":false}','{"text":"Трофей: Кровавая Баронесса","color":"gray","italic":false}'],custom_data={relic:"baroness"},max_stack_size=1,attribute_modifiers={modifiers:[{type:"attack_damage",id:"eivar:offhand_attack_damage",amount:5,operation:"add_value",slot:"offhand"}],show_in_tooltip:false}] 1
execute as @a[distance=..10] run tag @s add got_baroness
execute as @a[distance=..10] run give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 3
execute as @a[distance=..10] run title @s title {"text":"Победа!","color":"gold","italic":false}
execute as @a[distance=..10] run title @s subtitle {"text":"Кровавая Баронесса повержена","color":"yellow","italic":false}
execute as @a[distance=..10] run playsound minecraft:ui.toast.challenge_complete master @s
execute as @a[distance=..10] at @s run function eivar:drop/u_baroness
scoreboard players set #rmode tmp 0
execute as @a[distance=..10] at @s run function eivar:drop/t5
execute store result score #bs tmp run random value 1..100
execute as @a[distance=..10] at @s if score #bs tmp matches 100.. run give @s minecraft:paper[custom_name='{"text":"Благословенная заточка","color":"gold","italic":false}',item_model="eivar:star",lore=['{"text":"Не ломает оружие. Неудача: -1","color":"gray","italic":false}','{"text":"Кузнец Гордей или второй кузнец","color":"gray","italic":false}'],custom_data={mat:"bstar"},enchantment_glint_override=true] 5
execute as @a[distance=..10] at @s if score #bs tmp matches 100.. run tellraw @s ["",{"text":"✦ Выпала благословенная заточка!","color":"gold","italic":false}]
