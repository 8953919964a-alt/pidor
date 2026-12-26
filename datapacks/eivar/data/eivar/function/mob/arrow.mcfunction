tag @s add ax
tag @s add ax_now
execute on origin if entity @s[tag=mob,tag=!boss] as @e[type=arrow,tag=ax_now,limit=1] run function eivar:mob/arrow3
tag @s remove ax_now
