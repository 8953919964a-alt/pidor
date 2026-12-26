scoreboard players set @s q11 2
scoreboard players add @s xp 550
scoreboard players add @s money 140
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Мёртвая вода","color":"yellow","italic":false},{"text":"  (+550 опыта, +140 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
