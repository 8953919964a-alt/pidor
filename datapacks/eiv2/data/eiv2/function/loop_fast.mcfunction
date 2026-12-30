schedule function eiv2:loop_fast 10t replace
scoreboard players add #loopn e2_state 1
scoreboard players add #hb_loop e2_state 1
execute as @a[scores={e2_lvl=1..}] run function eiv2:hud_bar
execute as @a[scores={e2_lvl=1..}] run function eiv2:hud_quest
execute as @a[scores={e2_lvl=1..}] at @s as @e[type=minecraft:chest_minecart,tag=e2_gui,distance=..7] run function eiv2:gui_draw
tp @e[type=minecraft:chest_minecart,tag=e2_gui_elder] 988 70.85 178
tp @e[type=minecraft:chest_minecart,tag=e2_gui_merchant] 996 70.85 174
tp @e[type=minecraft:chest_minecart,tag=e2_gui_trainer] 991 70.85 186
tp @e[type=minecraft:chest_minecart,tag=e2_gui_smith] 984 70.85 171
tp @e[type=minecraft:chest_minecart,tag=e2_gui_crafter] 1000 70.85 182
tp @e[type=minecraft:chest_minecart,tag=e2_gui_archivist] 984 70.85 189
tp @e[tag=e2_elder,type=minecraft:zombie_villager] 988 70 178
tp @e[tag=e2_merchant,type=minecraft:zombie_villager] 996 70 174
tp @e[tag=e2_trainer,type=minecraft:zombie_villager] 991 70 186
tp @e[tag=e2_smith,type=minecraft:zombie_villager] 984 70 171
tp @e[tag=e2_crafter,type=minecraft:zombie_villager] 1000 70 182
tp @e[tag=e2_archivist,type=minecraft:zombie_villager] 984 70 189

execute as @a[scores={e2_lvl=1..}] store result score @s e2_mhpd run attribute @s minecraft:max_health get 1
execute as @a[scores={e2_lvl=1..}] run scoreboard players operation @s e2_hpd = @s e2_ph
execute as @a[scores={e2_lvl=1..}] run scoreboard players operation @s e2_hpd /= #c10 e2_tmp
execute as @a[scores={e2_lvl=1..}] run scoreboard players operation @s e2_heal10 = @s e2_heal100
execute as @a[scores={e2_lvl=1..}] run scoreboard players operation @s e2_heal10 += #c5 e2_tmp
execute as @a[scores={e2_lvl=1..}] run scoreboard players operation @s e2_heal10 /= #c10 e2_tmp
execute as @a[scores={e2_lvl=1..}] run scoreboard players operation @s e2_healw = @s e2_heal10
execute as @a[scores={e2_lvl=1..}] run scoreboard players operation @s e2_healw /= #c10 e2_tmp
execute as @a[scores={e2_lvl=1..}] run scoreboard players operation @s e2_healf = @s e2_heal10
execute as @a[scores={e2_lvl=1..}] run scoreboard players operation @s e2_healf %= #c10 e2_tmp
execute as @a[scores={e2_lvl=1..}] if score @s e2_heal10 matches ..9 run title @s actionbar ["",{"text":"+0.","color":"green","bold":true,"italic":false},{"score":{"name":"@s","objective":"e2_heal10"},"color":"green","bold":true},{"text":"  ❤ ","color":"red","italic":false},{"score":{"name":"@s","objective":"e2_hpd"},"color":"red"},{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_mhpd"},"color":"red"},{"text":" ◆ ","color":"gold","italic":false},{"score":{"name":"@s","objective":"e2_money"},"color":"gold"},{"text":"  Ур.","color":"aqua","italic":false},{"score":{"name":"@s","objective":"e2_lvl"},"color":"yellow"},{"text":"  XP ","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_xp"},"color":"green"},{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_need"},"color":"green"}]
execute as @a[scores={e2_lvl=1..}] unless score @s e2_heal10 matches ..9 run title @s actionbar ["",{"text":"+","color":"green","bold":true,"italic":false},{"score":{"name":"@s","objective":"e2_healw"},"color":"green","bold":true},{"text":".","color":"green","bold":true,"italic":false},{"score":{"name":"@s","objective":"e2_healf"},"color":"green","bold":true},{"text":"  ❤ ","color":"red","italic":false},{"score":{"name":"@s","objective":"e2_hpd"},"color":"red"},{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_mhpd"},"color":"red"},{"text":" ◆ ","color":"gold","italic":false},{"score":{"name":"@s","objective":"e2_money"},"color":"gold"},{"text":"  Ур.","color":"aqua","italic":false},{"score":{"name":"@s","objective":"e2_lvl"},"color":"yellow"},{"text":"  XP ","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_xp"},"color":"green"},{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_need"},"color":"green"}]