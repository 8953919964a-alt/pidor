execute unless score @s lvl matches 15.. run return run tellraw @s ["",{"text":"Этот навык открывается на 15 уровне.","color":"red","italic":false}]
execute if score @s cls matches 1 run function eivar:skill/c1_4_try
execute if score @s cls matches 2 run function eivar:skill/c2_4_try
execute if score @s cls matches 3 run function eivar:skill/c3_4_try
