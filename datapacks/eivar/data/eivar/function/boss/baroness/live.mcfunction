# idle-reset stale boss stats
execute as @e[tag=b_baroness,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:max_health base set 2700
execute as @e[tag=b_baroness,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:attack_damage base set 43.2
execute as @e[tag=b_baroness,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor base set 0
execute as @e[tag=b_baroness,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:armor_toughness base set 0
execute as @e[tag=b_baroness,limit=1] at @s unless entity @a[distance=..32] store result entity @s Health float 1 run attribute @s minecraft:max_health get 1
execute as @e[tag=b_baroness,limit=1] at @s unless entity @a[distance=..32] run tag @s remove p2
execute as @e[tag=b_baroness,limit=1] at @s unless entity @a[distance=..32] run tag @s remove healed30
execute as @e[tag=b_baroness,limit=1] at @s unless entity @a[distance=..32] run tag @s remove rage
execute as @e[tag=b_baroness,limit=1] at @s unless entity @a[distance=..32] run attribute @s minecraft:movement_speed modifier remove eivar:baroness_p2
execute as @e[tag=b_baroness,limit=1] at @s unless entity @a[distance=..32] run tp @s -156 0 -156
execute at @e[tag=b_baroness,limit=1] unless entity @a[distance=..32] run kill @e[tag=add_baroness]
kill @e[tag=mob,tag=!boss,tag=!add_baroness,tag=!totem,distance=..24]
execute store result score #by tmp run data get entity @e[tag=b_baroness,limit=1] Pos[1] 10
execute as @e[tag=b_baroness,limit=1] if score #by tmp matches ..-100 unless entity @s[tag=p2] run tp @s -156 0 -156
execute as @e[tag=b_baroness,limit=1] unless entity @s[tag=p2] unless entity @s[x=-156,y=0,z=-156,distance=..30] run tp @s -156 0 -156
execute as @e[tag=b_baroness,limit=1] if entity @s[tag=p2] unless entity @s[x=-156,y=-30,z=-156,distance=..30] run tp @s -156 -30 -156
bossbar set eivar:baroness visible true
execute at @e[tag=b_baroness,limit=1] run bossbar set eivar:baroness players @a[distance=..30]
execute store result score #h tmp run data get entity @e[tag=b_baroness,limit=1] Health
execute store result bossbar eivar:baroness value run scoreboard players get #h tmp
execute unless score #baroness prevh matches 1.. run scoreboard players operation #baroness prevh = #h tmp
execute if score #h tmp matches ..1349 if score #by tmp matches -10.. if score #baroness prevh matches 1350.. as @e[tag=b_baroness,limit=1] unless entity @s[tag=p2] at @s if entity @a[distance=..32] run function eivar:boss/baroness/phase2
execute if score #h tmp matches ..810 as @e[tag=b_baroness,limit=1] unless entity @s[tag=healed30] at @s run function eivar:boss/baroness/heal30
execute store result score #h tmp run data get entity @e[tag=b_baroness,limit=1] Health
execute if score #h tmp matches ..134 as @e[tag=b_baroness,limit=1] unless entity @s[tag=rage] at @s run function eivar:boss/baroness/rage
scoreboard players add #baroness timer 1
execute if score #baroness timer matches 6 at @e[tag=b_baroness,limit=1] run particle minecraft:dust{color:[1.0,0.1,0.1],scale:2.0} ~ ~0.2 ~ 2.5 0.1 2.5 0 250 force
execute if score #baroness timer matches 6 at @e[tag=b_baroness,limit=1] run tellraw @a[distance=..12] ["",{"text":"Берегись удара! Отбеги!","color":"red","italic":false}]
execute if score #baroness timer matches 8 at @e[tag=b_baroness,limit=1] run function eivar:ab/baroness_slam
execute if score #baroness timer matches 14.. run scoreboard players set #baroness timer 0
scoreboard players remove #baroness ccd 1
execute if score #baroness ccd matches 1 at @e[tag=b_baroness,limit=1] run title @a[distance=..30] actionbar {"text":"☠ Сейчас будет Проклятье крови!","color":"dark_red","italic":false,"bold":true}
execute if score #baroness ccd matches ..0 at @e[tag=b_baroness,limit=1] if entity @a[distance=..24] as @e[tag=b_baroness,limit=1] at @s run function eivar:boss/baroness/curse
execute if entity @e[tag=add_baroness] as @e[tag=b_baroness,limit=1] unless entity @s[tag=seal] run function eivar:boss/baroness/serv_up
execute unless entity @e[tag=add_baroness] as @e[tag=b_baroness,limit=1] if entity @s[tag=seal] run function eivar:boss/baroness/serv_down
execute as @e[tag=b_baroness,limit=1] if entity @s[tag=seal] at @s run title @a[distance=..30] actionbar {"text":"Баронесса неуязвима: убей слуг крови","color":"red","italic":false,"bold":true}
execute if entity @e[tag=add_baroness] if entity @e[tag=b_baroness,tag=p2] run scoreboard players set #baroness servcd 16
execute if entity @e[tag=add_baroness] unless entity @e[tag=b_baroness,tag=p2] run scoreboard players set #baroness servcd 22
execute unless entity @e[tag=add_baroness] run scoreboard players remove #baroness servcd 1
execute if score #baroness servcd matches ..0 unless entity @e[tag=add_baroness] as @e[tag=b_baroness,limit=1] at @s run function eivar:boss/baroness/adds

scoreboard players operation #baroness prevh = #h tmp