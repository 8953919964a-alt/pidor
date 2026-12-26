setblock -65 0 153 minecraft:chest{LootTable:"eivar:chest/2"}
scoreboard players add #chn tmp 1
tellraw @a ["",{"text":"  • Заброшенная ферма","color":"yellow","italic":false}]
