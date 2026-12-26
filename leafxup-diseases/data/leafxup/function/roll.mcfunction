execute store result score #r ld_var run random value 1..30
scoreboard players set #retry ld_var 0
execute if score #r ld_var matches 1 if score @s d_blind matches 0 run function leafxup:give/blind
execute if score #r ld_var matches 1 if score @s d_blind matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 2 if score @s d_color matches 0 run function leafxup:give/color_blind
execute if score #r ld_var matches 2 if score @s d_color matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 3 if score @s d_deaf matches 0 run function leafxup:give/deaf
execute if score #r ld_var matches 3 if score @s d_deaf matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 4 if score @s d_diab matches 0 run function leafxup:give/diabetes
execute if score #r ld_var matches 4 if score @s d_diab matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 5 if score @s d_schiz matches 0 run function leafxup:give/schizophrenia
execute if score #r ld_var matches 5 if score @s d_schiz matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 6 if score @s d_mute matches 0 run function leafxup:give/mute
execute if score #r ld_var matches 6 if score @s d_mute matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 7 if score @s d_seiz matches 0 run function leafxup:give/seizures
execute if score #r ld_var matches 7 if score @s d_seiz matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 8 if score @s d_canc matches 0 run function leafxup:give/cancer
execute if score #r ld_var matches 8 if score @s d_canc matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 9 if score @s d_ocd matches 0 run function leafxup:give/ocd
execute if score #r ld_var matches 9 if score @s d_ocd matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 10 if score @s d_off matches 0 run function leafxup:give/amputated_offhand
execute if score #r ld_var matches 10 if score @s d_off matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 11 if score @s d_leg matches 0 run function leafxup:give/amputated_leg
execute if score #r ld_var matches 11 if score @s d_leg matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 12 if score @s d_dyslex matches 0 run function leafxup:give/dyslexia
execute if score #r ld_var matches 12 if score @s d_dyslex matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 13 if score @s d_short matches 0 run function leafxup:give/short
execute if score #r ld_var matches 13 if score @s d_short matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 14 if score @s d_dement matches 0 run function leafxup:give/dementia
execute if score #r ld_var matches 14 if score @s d_dement matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 15 if score @s d_asthma matches 0 run function leafxup:give/asthma
execute if score #r ld_var matches 15 if score @s d_asthma matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 16 if score @s d_cp matches 0 run function leafxup:give/cerebral_palsy
execute if score #r ld_var matches 16 if score @s d_cp matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 17 if score @s d_narco matches 0 run function leafxup:give/narcolepsy
execute if score #r ld_var matches 17 if score @s d_narco matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 18 if score @s d_park matches 0 run function leafxup:give/parkinsons
execute if score #r ld_var matches 18 if score @s d_park matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 19 if score @s d_pollen matches 0 run function leafxup:give/pollen_allergy
execute if score #r ld_var matches 19 if score @s d_pollen matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 20 if score @s d_insom matches 0 run function leafxup:give/insomnia
execute if score #r ld_var matches 20 if score @s d_insom matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 21 if score @s d_arthr matches 0 run function leafxup:give/arthritis
execute if score #r ld_var matches 21 if score @s d_arthr matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 22 if score @s d_bone matches 0 run function leafxup:give/brittle_bones
execute if score #r ld_var matches 22 if score @s d_bone matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 23 if score @s d_adhd matches 0 run function leafxup:give/adhd
execute if score #r ld_var matches 23 if score @s d_adhd matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 24 if score @s d_tour matches 0 run function leafxup:give/tourettes
execute if score #r ld_var matches 24 if score @s d_tour matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 25 if score @s d_vert matches 0 run function leafxup:give/vertigo
execute if score #r ld_var matches 25 if score @s d_vert matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 26 if score @s d_prosop matches 0 run function leafxup:give/prosopagnosia
execute if score #r ld_var matches 26 if score @s d_prosop matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 27 if score @s d_scolio matches 0 run function leafxup:give/scoliosis
execute if score #r ld_var matches 27 if score @s d_scolio matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 28 if score @s d_klepto matches 0 run function leafxup:give/kleptomania
execute if score #r ld_var matches 28 if score @s d_klepto matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 29 if score @s d_lact matches 0 run function leafxup:give/lactose_intolerance
execute if score #r ld_var matches 29 if score @s d_lact matches 1.. run scoreboard players set #retry ld_var 1
execute if score #r ld_var matches 30 if score @s d_anos matches 0 run function leafxup:give/anosognosia
execute if score #r ld_var matches 30 if score @s d_anos matches 1.. run scoreboard players set #retry ld_var 1
execute if score #retry ld_var matches 1 run function leafxup:roll
