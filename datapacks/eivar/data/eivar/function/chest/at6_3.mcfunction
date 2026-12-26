setblock -60 0 158 minecraft:chest{LootTable:"eivar:chest/3"}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Заброшенная ферма","color":"yellow","italic":false}]
