execute if score @s cls matches 0 run return run function eivar:player/choose
execute if entity @s[x_rotation=50..90] if predicate eivar:sneak run return run function eivar:skill/s5
execute if entity @s[x_rotation=50..90] run return run function eivar:skill/s4
execute if entity @s[x_rotation=-90..-50] run return run function eivar:skill/s3
execute if predicate eivar:sneak run return run function eivar:skill/s2
function eivar:skill/s1
