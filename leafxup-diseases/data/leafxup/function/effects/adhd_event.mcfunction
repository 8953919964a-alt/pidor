execute store result score @s ld_adhd_cd run random value 15..35
execute store result score #r ld_var run random value 0..8
execute store result entity @s SelectedItemSlot int 1 run scoreboard players get #r ld_var
tellraw @s {"text":"СДВГ: слот хотбара переключился сам.","color":"gray","italic":true}
