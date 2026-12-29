scoreboard players add @s e2_hx 0
execute if score @s e2_hx matches 0 run return run kill @s
execute store result entity @s Pos[0] double 0.1 run scoreboard players get @s e2_hx
execute store result entity @s Pos[1] double 0.1 run scoreboard players get @s e2_hy
execute store result entity @s Pos[2] double 0.1 run scoreboard players get @s e2_hz
