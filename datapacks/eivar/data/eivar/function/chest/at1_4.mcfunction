setblock -85 0 155 minecraft:chest{LootTable:"eivar:chest/4"}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Заброшенная ферма","color":"yellow","italic":false}]
