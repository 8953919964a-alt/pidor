scoreboard players operation #zx1 horror_var = #ox horror_var
scoreboard players add #zx1 horror_var 52
scoreboard players operation #zx2 horror_var = #ox horror_var
scoreboard players add #zx2 horror_var 68
scoreboard players operation #zy1 horror_var = #oy horror_var
scoreboard players add #zy1 horror_var -2
scoreboard players operation #zy2 horror_var = #oy horror_var
scoreboard players add #zy2 horror_var 14
scoreboard players operation #zz1 horror_var = #oz horror_var
scoreboard players add #zz1 horror_var 4
scoreboard players operation #zz2 horror_var = #oz horror_var
scoreboard players add #zz2 horror_var 16
execute if score @s hpx >= #zx1 horror_var if score @s hpx <= #zx2 horror_var if score @s hpy >= #zy1 horror_var if score @s hpy <= #zy2 horror_var if score @s hpz >= #zz1 horror_var if score @s hpz <= #zz2 horror_var run function horror:ch1/enter
