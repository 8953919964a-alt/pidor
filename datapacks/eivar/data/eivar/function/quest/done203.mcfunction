scoreboard players set @s q203 0
scoreboard players add @s xp 1100
scoreboard players add @s money 320
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Охота: Обезумевший рудокоп","color":"yellow","italic":false},{"text":"  (+1100 опыта, +320 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
