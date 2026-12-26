clear @s *[custom_data~{mat:"core"}] 8
scoreboard players set @s q111 2
scoreboard players add @s xp 800
scoreboard players add @s money 260
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Сердца камня","color":"yellow","italic":false},{"text":"  (+800 опыта, +260 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
