execute as @a[distance=..60] run tag @s add r2bd20
execute as @a[distance=..60] run function eivar2:xp/award_pct {pct:1400}
execute as @a[distance=..60] run scoreboard players add @s money 315
execute at @s run playsound minecraft:ui.toast.challenge_complete player @a ~ ~ ~ 1 1
