scoreboard players set @s q9 2
scoreboard players add @s xp 200
scoreboard players add @s money 40
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Летописец","color":"yellow","italic":false},{"text":"  (+200 опыта, +40 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
