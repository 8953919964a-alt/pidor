scoreboard players set @s q23 2
scoreboard players add @s xp 5000
scoreboard players add @s money 2000
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Забытый Король","color":"yellow","italic":false},{"text":"  (+5000 опыта, +2000 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
