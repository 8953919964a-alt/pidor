execute as @e[tag=e2_npc] at @s facing entity @a[sort=nearest,limit=1,distance=..14] feet run tp @s ~ ~ ~
weather clear 1000000
execute as @e[tag=e2_mob] run function eiv2:combat_nameplate_prep
clear @a *[custom_data~{e2_gui:1b}]
function eiv2:combat_leash
