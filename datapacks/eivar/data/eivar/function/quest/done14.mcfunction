scoreboard players set @s q14 2
scoreboard players add @s xp 850
scoreboard players add @s money 200
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Безумие в штольнях","color":"yellow","italic":false},{"text":"  (+850 опыта, +200 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
