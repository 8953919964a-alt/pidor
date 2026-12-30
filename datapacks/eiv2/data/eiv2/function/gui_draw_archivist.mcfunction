execute unless score #arch_sel e2_state matches 0.. run scoreboard players set #arch_sel e2_state 0
execute if score #arch_sel e2_state matches 0 run function eiv2:gui_draw_archivist_main
execute if score #arch_sel e2_state matches 1.. run function eiv2:gui_draw_archivist_page
