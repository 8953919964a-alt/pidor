scoreboard players set #25 mx 25
scoreboard players set #100 mx 100
execute store result score #xpd tmp run scoreboard players get @s lvl
scoreboard players operation #xpd tmp -= #xpmlvl tmp
scoreboard players operation #xpd tmp *= #25 mx
scoreboard players set #xpp tmp 100
scoreboard players operation #xpp tmp -= #xpd tmp
execute if score #xpp tmp matches ..0 run return 0
scoreboard players operation #xpa tmp = #xpamt tmp
scoreboard players operation #xpa tmp *= #xpp tmp
scoreboard players operation #xpa tmp /= #100 mx
execute if score #xpa tmp matches ..0 run return 0
scoreboard players operation @s xp += #xpa tmp
tellraw @s ["",{"text":"✦ +","color":"green","italic":false},{"score":{"name":"#xpa","objective":"tmp"},"color":"green","italic":false},{"text":" опыта","color":"green","italic":false}]
