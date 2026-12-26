execute if score #mtimer horror_var matches ..0 run function horror:monster/vanish
execute at @e[tag=horror_penny,limit=1] if entity @a[distance=35..] run function horror:monster/catchup
