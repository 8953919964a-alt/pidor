execute unless entity @e[tag=npc_buyer,distance=..8] run return 0
scoreboard players set #sum tmp 0
execute unless score @s q101 matches 1 run function eivar:sell/hide
execute unless score @s q4 matches 1 run function eivar:sell/badge
execute unless score @s q107 matches 1 run function eivar:sell/silk
execute unless score @s q105 matches 1 run function eivar:sell/venom
function eivar:sell/slime
execute unless score @s q109 matches 1 run function eivar:sell/toad
function eivar:sell/gear
execute unless score @s q111 matches 1 run function eivar:sell/core
function eivar:sell/frost
execute unless score @s q112 matches 1 run function eivar:sell/fang
function eivar:sell/ember
function eivar:sell/plate
function eivar:sell/sigil
execute unless score @s q102 matches 1 run function eivar:sell/sunleaf
execute unless score @s q106 matches 1 run function eivar:sell/moonbell
execute unless score @s q114 matches 1 run function eivar:sell/ashroot
execute unless score @s q108 matches 1 run function eivar:sell/copper
function eivar:sell/iron
execute unless score @s q110 matches 1 run function eivar:sell/mithril
function eivar:sell/dust
execute unless score @s q304 matches 1 run function eivar:sell/straw
execute unless score @s q302 matches 1 run function eivar:sell/sack
execute unless score @s q308 matches 1 run function eivar:sell/pearl
execute unless score @s q310 matches 1 run function eivar:sell/doubloon
execute unless score @s q314 matches 1 run function eivar:sell/moonfur
execute unless score @s q316 matches 1 run function eivar:sell/claw
execute unless score @s q320 matches 1 run function eivar:sell/rot
execute unless score @s q322 matches 1 run function eivar:sell/rune
execute unless score @s q326 matches 1 run function eivar:sell/voidshard
execute unless score @s q328 matches 1 run function eivar:sell/voidplate
scoreboard players operation @s money += #sum tmp
tellraw @s ["",{"text":"Скупщик заплатил: ","color":"gold","italic":false},{"score":{"name":"#sum","objective":"tmp"},"color":"yellow"}]
