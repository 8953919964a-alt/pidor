setblock -56 0 152 minecraft:chest{LootTable:"eivar:chest/7"}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Заброшенная ферма","color":"yellow","italic":false}]
