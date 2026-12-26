scoreboard players set #interval ld_var 1200
scoreboard players operation @a ld_interval = #interval ld_var
tellraw @a {"text":"Интервал болезней: 1 минута.","color":"gold"}
