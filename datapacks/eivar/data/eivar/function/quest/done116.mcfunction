scoreboard players set @s q116 2
scoreboard players add @s xp 350
scoreboard players add @s money 130
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Дозор на стенах","color":"yellow","italic":false},{"text":"  (+350 опыта, +130 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
