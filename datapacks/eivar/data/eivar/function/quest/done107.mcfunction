clear @s *[custom_data~{mat:"silk"}] 10
scoreboard players set @s q107 2
scoreboard players add @s xp 300
scoreboard players add @s money 200
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Шёлковый заказ","color":"yellow","italic":false},{"text":"  (+300 опыта, +200 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
