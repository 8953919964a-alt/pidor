scoreboard players set #done e2_tmp 0
execute if score #done e2_tmp matches 0 if entity @e[tag=e2_elder,sort=nearest,limit=1,distance=..5] run function eiv2:npc_elder
execute if score #done e2_tmp matches 0 if entity @e[tag=e2_elder,sort=nearest,limit=1,distance=..5] run scoreboard players set #done e2_tmp 1
execute if score #done e2_tmp matches 0 if entity @e[tag=e2_merchant,sort=nearest,limit=1,distance=..5] run function eiv2:npc_merchant
execute if score #done e2_tmp matches 0 if entity @e[tag=e2_merchant,sort=nearest,limit=1,distance=..5] run scoreboard players set #done e2_tmp 1
execute if score #done e2_tmp matches 0 if entity @e[tag=e2_trainer,sort=nearest,limit=1,distance=..5] run function eiv2:npc_trainer
execute if score #done e2_tmp matches 0 if entity @e[tag=e2_trainer,sort=nearest,limit=1,distance=..5] run scoreboard players set #done e2_tmp 1
execute if score #done e2_tmp matches 0 if entity @e[tag=e2_smith,sort=nearest,limit=1,distance=..5] run function eiv2:npc_smith
execute if score #done e2_tmp matches 0 if entity @e[tag=e2_smith,sort=nearest,limit=1,distance=..5] run scoreboard players set #done e2_tmp 1
execute if score #done e2_tmp matches 0 if entity @e[tag=e2_crafter,sort=nearest,limit=1,distance=..5] run function eiv2:npc_crafter
execute if score #done e2_tmp matches 0 if entity @e[tag=e2_crafter,sort=nearest,limit=1,distance=..5] run scoreboard players set #done e2_tmp 1
execute if score #done e2_tmp matches 0 if entity @e[tag=e2_archivist,sort=nearest,limit=1,distance=..5] run function eiv2:npc_archivist
execute if score #done e2_tmp matches 0 if entity @e[tag=e2_archivist,sort=nearest,limit=1,distance=..5] run scoreboard players set #done e2_tmp 1
execute if score #done e2_tmp matches 0 run tellraw @s [{"text":"Рядом нет NPC (нужно ≤5 блоков).","color":"gray"}]
