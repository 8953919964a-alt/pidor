# horror: загрузка. Глобальные значения ставим только если ещё не заданы (/reload не сбрасывает прогресс)
gamerule sendCommandFeedback false
gamerule doMobSpawning false
difficulty hard
scoreboard objectives add horror_var dummy
scoreboard objectives add horror_prog dummy
scoreboard objectives add horror_joined dummy
scoreboard objectives add horror_deaths deathCount
scoreboard objectives add horror_lastdeath dummy
scoreboard objectives add horror_reset trigger
scoreboard objectives add hpx dummy
scoreboard objectives add hpy dummy
scoreboard objectives add hpz dummy
scoreboard objectives add horror_sec dummy
scoreboard objectives add horror_enter dummy
execute unless score #chapter horror_var matches 0.. run scoreboard players set #chapter horror_var 0
execute unless score #balloons horror_var matches 0.. run scoreboard players set #balloons horror_var 0
execute unless score #built horror_var matches 0.. run scoreboard players set #built horror_var 0
execute unless score #mstate horror_var matches 0.. run scoreboard players set #mstate horror_var 0
execute unless score #mtimer horror_var matches 0.. run scoreboard players set #mtimer horror_var 0
execute unless score #ambtimer horror_var matches 0.. run scoreboard players set #ambtimer horror_var 600
execute unless score #scareflag horror_var matches 0.. run scoreboard players set #scareflag horror_var 0
execute unless score #pages horror_var matches 0.. run scoreboard players set #pages horror_var 0
execute unless score #finaltimer horror_var matches 0.. run scoreboard players set #finaltimer horror_var 140
scoreboard players set #600 horror_var 600
scoreboard players set #1000 horror_var 1000
scoreboard players set #1800 horror_var 1800
bossbar add horror:timer {"text":"🎈 Пеннивайз где-то рядом...","color":"red","bold":true}
bossbar set horror:timer color red
bossbar set horror:timer max 10000
bossbar set horror:timer visible true
scoreboard objectives modify horror_prog displayname {"text":"🎈 Глав пройдено","color":"dark_red","bold":true}
scoreboard objectives setdisplay sidebar horror_prog
