tellraw @s [{"text":"=== DIAG v52 ===","color":"gold","bold":true}]
tellraw @s ["loop: ",{"score":{"name":"#loopn","objective":"e2_state"}}," tick20: ",{"score":{"name":"#t20n","objective":"e2_state"}}," loadn: ",{"score":{"name":"#loadn","objective":"e2_state"}}]
tellraw @s ["ты: lvl ",{"score":{"name":"@s","objective":"e2_lvl"}}," cls ",{"score":{"name":"@s","objective":"e2_cls"}}," stage ",{"score":{"name":"@s","objective":"e2_qstage"}}," loadid ",{"score":{"name":"@s","objective":"e2_loadid"}}," hp ",{"score":{"name":"@s","objective":"e2_hpd"}}," heal10 ",{"score":{"name":"@s","objective":"e2_heal10"}}]
execute if entity @e[tag=e2_elder,type=minecraft:zombie_villager] run tellraw @s [{"text":"Бран: тело OK","color":"green"}]
execute unless entity @e[tag=e2_elder,type=minecraft:zombie_villager] run tellraw @s [{"text":"Бран: НЕТ тела","color":"red"}]
execute if entity @e[type=minecraft:chest_minecart,tag=e2_gui_elder] run tellraw @s [{"text":"Бран: вагонетка OK","color":"green"}]
execute unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_elder] run tellraw @s [{"text":"Бран: НЕТ вагонетки","color":"red"}]
execute store result score #by e2_tmp run data get entity @e[tag=e2_elder,type=minecraft:zombie_villager,limit=1] Pos[1] 1
tellraw @s ["Бран тело Y: ",{"score":{"name":"#by","objective":"e2_tmp"}}]
execute if entity @e[tag=e2_merchant,type=minecraft:zombie_villager] run tellraw @s [{"text":"Мира: тело OK","color":"green"}]
execute unless entity @e[tag=e2_merchant,type=minecraft:zombie_villager] run tellraw @s [{"text":"Мира: НЕТ тела","color":"red"}]
execute if entity @e[type=minecraft:chest_minecart,tag=e2_gui_merchant] run tellraw @s [{"text":"Мира: вагонетка OK","color":"green"}]
execute unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_merchant] run tellraw @s [{"text":"Мира: НЕТ вагонетки","color":"red"}]
execute store result score #by e2_tmp run data get entity @e[tag=e2_merchant,type=minecraft:zombie_villager,limit=1] Pos[1] 1
tellraw @s ["Мира тело Y: ",{"score":{"name":"#by","objective":"e2_tmp"}}]
execute if entity @e[tag=e2_trainer,type=minecraft:zombie_villager] run tellraw @s [{"text":"Олаф: тело OK","color":"green"}]
execute unless entity @e[tag=e2_trainer,type=minecraft:zombie_villager] run tellraw @s [{"text":"Олаф: НЕТ тела","color":"red"}]
execute if entity @e[type=minecraft:chest_minecart,tag=e2_gui_trainer] run tellraw @s [{"text":"Олаф: вагонетка OK","color":"green"}]
execute unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_trainer] run tellraw @s [{"text":"Олаф: НЕТ вагонетки","color":"red"}]
execute store result score #by e2_tmp run data get entity @e[tag=e2_trainer,type=minecraft:zombie_villager,limit=1] Pos[1] 1
tellraw @s ["Олаф тело Y: ",{"score":{"name":"#by","objective":"e2_tmp"}}]
execute if entity @e[tag=e2_smith,type=minecraft:zombie_villager] run tellraw @s [{"text":"Гром: тело OK","color":"green"}]
execute unless entity @e[tag=e2_smith,type=minecraft:zombie_villager] run tellraw @s [{"text":"Гром: НЕТ тела","color":"red"}]
execute if entity @e[type=minecraft:chest_minecart,tag=e2_gui_smith] run tellraw @s [{"text":"Гром: вагонетка OK","color":"green"}]
execute unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_smith] run tellraw @s [{"text":"Гром: НЕТ вагонетки","color":"red"}]
execute store result score #by e2_tmp run data get entity @e[tag=e2_smith,type=minecraft:zombie_villager,limit=1] Pos[1] 1
tellraw @s ["Гром тело Y: ",{"score":{"name":"#by","objective":"e2_tmp"}}]
execute if entity @e[tag=e2_crafter,type=minecraft:zombie_villager] run tellraw @s [{"text":"Рем: тело OK","color":"green"}]
execute unless entity @e[tag=e2_crafter,type=minecraft:zombie_villager] run tellraw @s [{"text":"Рем: НЕТ тела","color":"red"}]
execute if entity @e[type=minecraft:chest_minecart,tag=e2_gui_crafter] run tellraw @s [{"text":"Рем: вагонетка OK","color":"green"}]
execute unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_crafter] run tellraw @s [{"text":"Рем: НЕТ вагонетки","color":"red"}]
execute store result score #by e2_tmp run data get entity @e[tag=e2_crafter,type=minecraft:zombie_villager,limit=1] Pos[1] 1
tellraw @s ["Рем тело Y: ",{"score":{"name":"#by","objective":"e2_tmp"}}]
execute if items entity @e[type=minecraft:chest_minecart,tag=e2_gui_trainer,limit=1] container.11 * run tellraw @s [{"text":"Олаф: кнопка на месте (слот 11 занят)","color":"green"}]
execute unless items entity @e[type=minecraft:chest_minecart,tag=e2_gui_trainer,limit=1] container.11 * run tellraw @s [{"text":"Олаф: слот 11 ПУСТ (окно не нарисовано)","color":"red"}]
execute if entity @e[tag=e2_hit_trainer] run tellraw @s [{"text":"Олаф: хитбокс OK","color":"green"}]
execute unless entity @e[tag=e2_hit_trainer] run tellraw @s [{"text":"Олаф: НЕТ хитбокса","color":"red"}]
scoreboard players set #dcnt e2_tmp 0
execute as @e[tag=e2_mob] run scoreboard players add #dcnt e2_tmp 1
tellraw @s ["E2_mob count: ",{"score":{"name":"#dcnt","objective":"e2_tmp"}}]
scoreboard players set #dcnt e2_tmp 0
execute as @e[tag=e2_npc] run scoreboard players add #dcnt e2_tmp 1
tellraw @s ["E2_npc count: ",{"score":{"name":"#dcnt","objective":"e2_tmp"}}]
scoreboard players set #dcnt e2_tmp 0
execute as @e[type=minecraft:text_display,tag=e2_pop] run scoreboard players add #dcnt e2_tmp 1
tellraw @s ["Pops: ",{"score":{"name":"#dcnt","objective":"e2_tmp"}}]
scoreboard players set #dcnt e2_tmp 0
execute as @e[type=minecraft:chest_minecart,tag=e2_gui] run scoreboard players add #dcnt e2_tmp 1
tellraw @s ["GUI carts: ",{"score":{"name":"#dcnt","objective":"e2_tmp"}}]
