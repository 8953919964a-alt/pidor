execute as @a unless score @s init matches 1 at @s run function eivar:player/init
execute as @a[scores={ev=1..}] at @s run function eivar:ev/run
execute as @a[scores={rc=1..}] at @s run function eivar:player/rc
execute as @a[scores={deaths=1..}] run function eivar:player/died
scoreboard players remove @a[scores={cd1=1..}] cd1 1
scoreboard players remove @a[scores={cd2=1..}] cd2 1
scoreboard players remove @a[scores={cd3=1..}] cd3 1
scoreboard players remove @a[scores={cdb=1..}] cdb 1
execute at @a as @e[tag=mob,distance=..32] at @s run function eivar:hp/check
execute as @e[type=text_display,tag=pop] at @s run function eivar:hp/float
execute as @e[type=marker,tag=strike] at @s run function eivar:ab/strike
scoreboard players remove @a[scores={cd4=1..}] cd4 1
scoreboard players remove @a[scores={cd5=1..}] cd5 1
execute as @a[scores={hst=1..}] run scoreboard players remove @s hst 1
execute as @a[scores={hst=0}] if score @s hst matches 0 run function eivar:heal/done
scoreboard players remove @a[scores={vt=1..}] vt 1
execute as @a[scores={vshow=1..}] at @s run function eivar:heal/show
execute as @a[scores={hst=..0,pend=1..}] run function eivar:heal/apply
execute as @a at @s if items entity @s player.cursor *[custom_data~{gui:1b}] run function eivar:gui/click
execute as @a at @s if items entity @s container.* *[custom_data~{gui:1b}] run function eivar:gui/click
execute as @a at @s if items entity @s armor.* *[custom_data~{gui:1b}] run function eivar:gui/click
execute as @a at @s if items entity @s weapon.offhand *[custom_data~{gui:1b}] run function eivar:gui/click
scoreboard players remove @a[scores={lcd=1..}] lcd 1
execute as @a[scores={lp=1..}] at @s rotated ~ 0 run function eivar:leap/step
execute as @a[scores={curse=1}] run function eivar:curse/off
scoreboard players remove @a[scores={curse=1..}] curse 1
execute at @a[scores={curse=1..}] run particle minecraft:dust{color:[0.6,0.0,0.0],scale:1.0} ~ ~1 ~ 0.4 0.6 0.4 0 3 force
scoreboard players remove @a[scores={curw=1..}] curw 1
execute as @a[scores={curd=1..,curw=..0}] at @s run function eivar:curse/back
execute as @e[type=item] if data entity @s Thrower at @s run function eivar:item/thrown
execute as @a at @s if block ~ ~0.2 ~ minecraft:water run attribute @s minecraft:attack_damage modifier add eivar:wet -0.99 add_multiplied_total
execute as @a at @s unless block ~ ~0.2 ~ minecraft:water run attribute @s minecraft:attack_damage modifier remove eivar:wet
execute as @e[type=player,scores={dtitle=1}] at @s run function eivar:death/show
scoreboard players remove @e[type=player,scores={dtitle=1..}] dtitle 1
execute as @e[type=arrow,tag=!ax] run function eivar:mob/arrow
execute as @e[type=spider,tag=mob] at @s unless score @s eng matches 1.. if entity @a[distance=..12,gamemode=!spectator,gamemode=!creative] run function eivar:mob/hunt
execute as @e[type=cave_spider,tag=mob] at @s unless score @s eng matches 1.. if entity @a[distance=..12,gamemode=!spectator,gamemode=!creative] run function eivar:mob/hunt
execute as @a[scores={init=1}] at @s if items entity @s weapon.offhand *[custom_data~{wpn:1}] run function eivar:leap/fkey
execute as @a[scores={init=1}] at @s if items entity @s weapon.offhand *[custom_data~{wpn:2}] run function eivar:leap/fkey
execute as @a[scores={init=1}] at @s if items entity @s weapon.offhand *[custom_data~{wpn:3}] run function eivar:leap/fkey
