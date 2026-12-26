execute if score @s lvl matches ..9 run return run tellraw @s ["",{"text":"Третий навык открывается на 10 уровне.","color":"red","italic":false}]
execute if score @s cls matches 1 run function eivar:skill/c1_3_try
execute if score @s cls matches 2 run function eivar:skill/c2_3_try
execute if score @s cls matches 3 run function eivar:skill/c3_3_try
