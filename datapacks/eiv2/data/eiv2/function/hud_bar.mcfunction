execute store result score @s e2_mhpd run attribute @s minecraft:max_health get 1
scoreboard players operation @s e2_hpd = @s e2_ph
scoreboard players operation @s e2_hpd /= #c10 e2_tmp
scoreboard players operation @s e2_heal10 = @s e2_heal100
scoreboard players operation @s e2_heal10 += #c5 e2_tmp
scoreboard players operation @s e2_heal10 /= #c10 e2_tmp
scoreboard players operation @s e2_healw = @s e2_heal10
scoreboard players operation @s e2_healw /= #c10 e2_tmp
scoreboard players operation @s e2_healf = @s e2_heal10
scoreboard players operation @s e2_healf %= #c10 e2_tmp
execute if score @s e2_heal10 matches ..9 run title @s actionbar ["",{"text":"+0.","color":"green","bold":true,"italic":false},{"score":{"name":"@s","objective":"e2_heal10"},"color":"green","bold":true},{"text":"  ❤ ","color":"red","italic":false},{"score":{"name":"@s","objective":"e2_hpd"},"color":"red"},{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_mhpd"},"color":"red"},{"text":" ◆ ","color":"gold","italic":false},{"score":{"name":"@s","objective":"e2_money"},"color":"gold"},{"text":"  Ур.","color":"aqua","italic":false},{"score":{"name":"@s","objective":"e2_lvl"},"color":"yellow"},{"text":"  XP ","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_xp"},"color":"green"},{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_need"},"color":"green"}]
execute unless score @s e2_heal10 matches ..9 run title @s actionbar ["",{"text":"+","color":"green","bold":true,"italic":false},{"score":{"name":"@s","objective":"e2_healw"},"color":"green","bold":true},{"text":".","color":"green","bold":true,"italic":false},{"score":{"name":"@s","objective":"e2_healf"},"color":"green","bold":true},{"text":"  ❤ ","color":"red","italic":false},{"score":{"name":"@s","objective":"e2_hpd"},"color":"red"},{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_mhpd"},"color":"red"},{"text":" ◆ ","color":"gold","italic":false},{"score":{"name":"@s","objective":"e2_money"},"color":"gold"},{"text":"  Ур.","color":"aqua","italic":false},{"score":{"name":"@s","objective":"e2_lvl"},"color":"yellow"},{"text":"  XP ","color":"green","italic":false},{"score":{"name":"@s","objective":"e2_xp"},"color":"green"},{"text":"/","color":"gray","italic":false},{"score":{"name":"@s","objective":"e2_need"},"color":"green"}]
