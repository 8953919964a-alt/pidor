advancement revoke @s only eivar:boss/king
data modify storage eivar:xp amt set value 4800
data modify storage eivar:xp mlvl set value 25
function eivar:xp/give with storage eivar:xp
execute as @a[distance=..10] run scoreboard players add @s money 1500
scoreboard players set #king bcd 180
bossbar set eivar:king visible false
execute as @a[distance=..10] at @s unless entity @s[tag=got_king] run give @s minecraft:paper[custom_name='{"text":"Венец Эйвара","color":"gold","italic":false}',item_model="eivar:shard_king",lore=['{"text":"Венец снова цел","color":"gray","italic":false}'],custom_data={mat:"shard_king"}] 1
execute as @a[distance=..10] at @s unless entity @s[tag=got_king] run give @s minecraft:paper[custom_name='{"text":"Корона странника","color":"light_purple","italic":false}',item_model="eivar:relic_king",lore=['{"text":"▶ В левой руке: Здоровье +100 HP","color":"green","italic":false}','{"text":"Реликвия: держи в левой руке","color":"gray","italic":false}','{"text":"Трофей: Забытый Король Эйвар","color":"gray","italic":false}'],custom_data={relic:"king"},max_stack_size=1,attribute_modifiers={modifiers:[{type:"max_health",id:"eivar:offhand_max_health",amount:10,operation:"add_value",slot:"offhand"}],show_in_tooltip:false}] 1
execute as @a[distance=..10] run tag @s add got_king
execute as @a[distance=..10] run give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 2
execute as @a[distance=..10] run title @s title {"text":"Победа!","color":"gold","italic":false}
execute as @a[distance=..10] run title @s subtitle {"text":"Забытый Король Эйвар повержен","color":"yellow","italic":false}
execute as @a[distance=..10] run playsound minecraft:ui.toast.challenge_complete master @s
execute as @a[distance=..10] if score @s q23 matches 1 run scoreboard players set @s p23 1
execute as @a[distance=..10] if score @s q346 matches 1 run scoreboard players set @s p346 1
execute as @a[distance=..10] run tellraw @s ["",{"text":"\n✦ Венец снова цел. Эйвар обрёл покой, а ты вспомнил имя: это ты когда-то расколол корону.\n","color":"gold","italic":false},{"text":"Сюжет пройден. Боссы вернутся, охоты и тайники остаются.","color":"gray","italic":false}]
execute as @a[distance=..10] at @s run function eivar:drop/u_king
scoreboard players set #rmode tmp 0
execute as @a[distance=..10] at @s run function eivar:drop/t5
execute store result score #bs tmp run random value 1..100
execute as @a[distance=..10] at @s if score #bs tmp matches ..80 run give @s minecraft:paper[custom_name='{"text":"Благословенная заточка","color":"gold","italic":false}',item_model="eivar:star",lore=['{"text":"Не ломает оружие. Неудача: -1","color":"gray","italic":false}','{"text":"Кузнец Гордей или второй кузнец","color":"gray","italic":false}'],custom_data={mat:"bstar"},enchantment_glint_override=true] 1
execute as @a[distance=..10] at @s if score #bs tmp matches ..80 run tellraw @s ["",{"text":"✦ Выпала благословенная заточка!","color":"gold","italic":false}]
