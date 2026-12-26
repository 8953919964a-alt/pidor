scoreboard players set @s q204 0
scoreboard players add @s xp 2400
scoreboard players add @s money 600
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Охота: Горелый латник","color":"yellow","italic":false},{"text":"  (+2400 опыта, +600 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
