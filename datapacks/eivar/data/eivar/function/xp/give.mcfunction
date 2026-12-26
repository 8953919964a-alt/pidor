$execute as @a[distance=..10] if score @s lvl <= $(mlvl) run scoreboard players add @s xp $(amt)
$execute as @a[distance=..10] if score @s lvl <= $(mlvl) run tellraw @s ["",{"text":"✦ +$(amt) опыта","color":"green","italic":false}]
$execute as @a[distance=..10] if score @s lvl > $(mlvl) run function eivar:xp/give_scaled with storage eivar:xp
