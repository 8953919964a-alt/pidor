execute as @a[distance=..60] run tag @s add r2bd28
execute as @a[distance=..60] run function eivar2:xp/award_pct {pct:1800}
execute as @a[distance=..60] run scoreboard players add @s money 435
execute at @s run playsound minecraft:ui.toast.challenge_complete player @a ~ ~ ~ 1 1
