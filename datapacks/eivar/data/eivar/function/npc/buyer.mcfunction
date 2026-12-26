advancement revoke @s only eivar:npc/buyer
scoreboard players enable @s ev
execute if score @s cls matches 0 run return run function eivar:player/choose
tellraw @s ["",{"text":"\n[Скупщик Нил] ","color":"gold","italic":false,"bold":true},{"text":"Беру всё, что отвалилось от чудовищ.","color":"white","italic":false}]
playsound minecraft:entity.villager.ambient neutral @s
tellraw @s ["",{"text":"  ","color":"white","italic":false},{"text":"[Продать все трофеи]","color":"gold","italic":false,"bold":true,"clickEvent":{"action":"run_command","value":"/trigger ev set 237"},"hoverEvent":{"action":"show_text","contents":"Кроме того, что нужно активным заданиям"}},{"text":"  ","color":"white","italic":false}]
