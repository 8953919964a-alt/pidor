scoreboard players set @s q318 0
scoreboard players add @s xp 440
scoreboard players add @s money 165
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Охота: Лунный берсерк","color":"yellow","italic":false},{"text":"  (+440 опыта, +165 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
