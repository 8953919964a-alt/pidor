$scoreboard players add @s e2_xp $(xp)
$scoreboard players add @s e2_money $(money)
function eiv2:player_levelup_check
tag @s add e2_killer
$execute store result storage e2:tmph xp int 1 run scoreboard players set #hx e2_tmp $(xp)
$execute store result storage e2:tmph money int 1 run scoreboard players set #hm e2_tmp $(money)
scoreboard players operation #hx e2_tmp /= #c2 e2_tmp
scoreboard players operation #hm e2_tmp /= #c2 e2_tmp
execute store result storage e2:tmph xp int 1 run scoreboard players get #hx e2_tmp
execute store result storage e2:tmph money int 1 run scoreboard players get #hm e2_tmp
execute as @a[distance=..32,limit=10,sort=nearest] unless entity @s[tag=e2_killer] run function eiv2:player_reward_half with storage e2:tmph
tag @s remove e2_killer
