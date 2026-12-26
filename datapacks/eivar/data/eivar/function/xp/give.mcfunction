$execute as @a[distance=..10] run scoreboard players add @s xp $(amt)
$execute as @a[distance=..10] run tellraw @s ["",{"text":"✦ +$(amt) опыта","color":"green","italic":false}]
