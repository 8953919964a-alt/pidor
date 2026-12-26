execute store result score #r ld_var run random value 1..120
execute if score #r ld_var matches 1 if score @s ld_seiz_cd matches ..0 run function leafxup:effects/seizure
