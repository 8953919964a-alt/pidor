scoreboard players set @s ld_joined 1
scoreboard players operation @s ld_interval = #interval ld_var
scoreboard players operation @s ld_time = @s ld_interval
scoreboard players set @s ld_breath 10
scoreboard players set @s ld_cancer_stage 0
scoreboard players operation @s ld_jump_prev = @s ld_jump_stat
scoreboard players operation @s ld_sneak_prev = @s ld_sneak_stat
scoreboard players operation @s ld_sprint_prev = @s ld_sprint_stat
scoreboard players operation @s ld_prevhp = @s ld_health
scoreboard players set @s ld_sprintsec 0
spreadplayers 0 0 0 1 false @s
tellraw @s {"text":"=== МОД НА ЗАБОЛЕВАНИЯ (leafxup) ===","color":"dark_red","bold":true}
tellraw @s {"text":"Каждые 10 минут вы получите случайное заболевание. Болезни накапливаются и не пропадают после смерти — как в видео у Лификсапа.","color":"gray"}
tellraw @s {"text":"Команды (можно без оператора): ","color":"white","extra":[{"text":"[список болезней] ","color":"gold","clickEvent":{"action":"run_command","value":"/trigger ld_list"}},{"text":"[следующая болезнь] ","color":"gold","clickEvent":{"action":"run_command","value":"/trigger ld_next"}},{"text":"[сброс]","color":"gold","clickEvent":{"action":"run_command","value":"/trigger ld_reset"}}]}
