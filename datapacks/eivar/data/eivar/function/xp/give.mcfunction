execute as @a[distance=..10] if score @s lvl <= #xpmlvl tmp run scoreboard players operation @s xp += #xpamt tmp
execute as @a[distance=..10] if score @s lvl <= #xpmlvl tmp run tellraw @s ["",{"text":"✦ +","color":"green","italic":false},{"score":{"name":"#xpamt","objective":"tmp"},"color":"green","italic":false},{"text":" опыта","color":"green","italic":false}]
execute as @a[distance=..10] if score @s lvl > #xpmlvl tmp run function eivar:xp/give_scaled
