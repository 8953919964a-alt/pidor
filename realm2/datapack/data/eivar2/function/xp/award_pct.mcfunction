scoreboard players operation #a r2tmp = @s need
scoreboard players operation #a r2tmp /= #100 r2c
scoreboard players operation #a r2tmp *= $(pct)
scoreboard players operation #a r2tmp /= #100 r2c
scoreboard players operation @s xp += #a r2tmp
$tellraw @s ["",{"text":"✦ +$(pct)% опыта до уровня","color":"green"}]
