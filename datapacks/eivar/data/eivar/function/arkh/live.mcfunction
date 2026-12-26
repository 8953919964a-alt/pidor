execute if entity @s[tag=seal,tag=!p2] unless entity @e[tag=seal_add] run function eivar:arkh/phase2
execute if entity @s[tag=seal,tag=!p2] run title @a[distance=..30] actionbar {"text":"Босс неуязвим: убей стражей печати","color":"red","italic":false,"bold":true}
execute if score #h tmp matches ..264 unless entity @s[tag=seal] run function eivar:arkh/seal
execute if entity @s[tag=p2] run scoreboard players add #p2 bcd 1
execute if entity @s[tag=p2] if score #p2 bcd matches 2 run function eivar:ab/arkh_meteor
execute if entity @s[tag=p2] if score #p2 bcd matches 4 run function eivar:ab/arkh_beam
execute if entity @s[tag=p2] if score #p2 bcd matches 5 run function eivar:ab/arkh_dark
execute if entity @s[tag=p2] if score #p2 bcd matches 7 run function eivar:ab/arkh_ring
execute if entity @s[tag=p2] if score #p2 bcd matches 9 run function eivar:ab/arkh_meteor
execute if entity @s[tag=p2] if score #p2 bcd matches 10 run function eivar:ab/arkh_heal
execute if score #p2 bcd matches 10.. run scoreboard players set #p2 bcd 0
