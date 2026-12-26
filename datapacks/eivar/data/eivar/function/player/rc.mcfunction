execute if items entity @s weapon.mainhand *[custom_data~{leap:1b}] run scoreboard players set @s rc 0
execute if items entity @s weapon.mainhand *[custom_data~{leap:1b}] run return run function eivar:leap/start
scoreboard players set @s rc 0
execute if items entity @s weapon.mainhand *[custom_data~{journal:1b}] run return run function eivar:ui/journal
execute if items entity @s weapon.mainhand *[custom_data~{skill:1b}] run return run function eivar:skill/pick
execute if score @s cls matches 3 if score @s cdb matches ..0 if items entity @s weapon.mainhand *[custom_data~{wpn:3}] run function eivar:skill/bolt
execute unless score @s cls matches 3 if items entity @s weapon.mainhand *[custom_data~{wpn:3}] run tellraw @s ["",{"text":"Посох слушается только мага.","color":"red","italic":false}]
