scoreboard players add #t r2clk 1
execute if score #t r2clk matches 20.. run function eivar2:core/tick_sec
execute if score #t r2clk matches 20.. run scoreboard players set #t r2clk 0
execute if score #t r2clk matches 4|8|12|16 run function eivar2:core/tick_fast
