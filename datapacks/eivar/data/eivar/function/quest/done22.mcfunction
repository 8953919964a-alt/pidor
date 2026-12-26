scoreboard players set @s q22 2
scoreboard players add @s xp 800
scoreboard players add @s money 200
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Врата склепа","color":"yellow","italic":false},{"text":"  (+800 опыта, +200 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
