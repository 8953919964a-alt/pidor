scoreboard players set #interval ld_var 12000
scoreboard players operation @a ld_interval = #interval ld_var
tellraw @a {"text":"Интервал болезней: 10 минут.","color":"gold"}
