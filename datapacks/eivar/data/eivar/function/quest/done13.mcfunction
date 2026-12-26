scoreboard players set @s q13 2
scoreboard players add @s xp 350
scoreboard players add @s money 80
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Медный кряж","color":"yellow","italic":false},{"text":"  (+350 опыта, +80 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
