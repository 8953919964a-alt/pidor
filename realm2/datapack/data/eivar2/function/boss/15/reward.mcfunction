execute as @a[distance=..60] run tag @s add r2bd15
execute as @a[distance=..60] run function eivar2:xp/award_pct {pct:2200}
execute as @a[distance=..60] run scoreboard players add @s money 420
execute at @s run playsound minecraft:ui.toast.challenge_complete player @a ~ ~ ~ 1 1
