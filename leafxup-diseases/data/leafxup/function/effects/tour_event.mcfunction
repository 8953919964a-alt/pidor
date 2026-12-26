execute store result score @s ld_tour_cd run random value 25..50
execute store result score #r ld_var run random value 1..8
teleport @s ~ ~ ~ ~90 ~
execute if score #r ld_var matches 1 run tellraw @s {"text":"Вы случайно сказали в чат: ой","color":"yellow","italic":true}
execute if score #r ld_var matches 2 run tellraw @s {"text":"Вы случайно сказали в чат: да кто это вообще придумал?!","color":"yellow","italic":true}
execute if score #r ld_var matches 3 run tellraw @s {"text":"Вы случайно сказали в чат: КРИПЕР СЗАДИ! (нет)","color":"yellow","italic":true}
execute if score #r ld_var matches 4 run tellraw @s {"text":"Вы случайно сказали в чат: почему я говорю это вслух","color":"yellow","italic":true}
execute if score #r ld_var matches 5 run tellraw @s {"text":"Вы случайно сказали в чат: только не ещё одна болезнь","color":"yellow","italic":true}
execute if score #r ld_var matches 6 run tellraw @s {"text":"Вы случайно сказали в чат: Вишня! (вы не знаете почему)","color":"yellow","italic":true}
execute if score #r ld_var matches 7 run tellraw @s {"text":"Вы случайно сказали в чат: стоп. что я только что сказал","color":"yellow","italic":true}
execute if score #r ld_var matches 8 run tellraw @s {"text":"Вы случайно сказали в чат: это всё ОКР виновато, честно","color":"yellow","italic":true}
