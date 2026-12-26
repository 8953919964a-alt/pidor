# leafxup diseases: инициализация (/reload или вход в мир)
gamerule sendCommandFeedback false
scoreboard objectives add ld_var dummy
scoreboard objectives add ld_time dummy
scoreboard objectives add ld_interval dummy
scoreboard objectives add ld_count dummy
scoreboard objectives add ld_tsec dummy
scoreboard objectives add ld_bar dummy
scoreboard objectives add ld_joined dummy
scoreboard objectives add ld_next trigger
scoreboard objectives add ld_list trigger
scoreboard objectives add ld_reset trigger
scoreboard objectives add ld_pause trigger
scoreboard objectives add ld_upgrade trigger
scoreboard objectives add ld_min1 trigger
scoreboard objectives add ld_min10 trigger
scoreboard objectives add ld_health health
scoreboard objectives add ld_food food
scoreboard objectives add ld_jump_stat minecraft.custom:minecraft.jump
scoreboard objectives add ld_sneak_stat minecraft.custom:minecraft.sneak_time
scoreboard objectives add ld_sprint_stat minecraft.custom:minecraft.sprint_one_cm
scoreboard objectives add ld_jump_prev dummy
scoreboard objectives add ld_sneak_prev dummy
scoreboard objectives add ld_sprint_prev dummy
scoreboard objectives add ld_sprintsec dummy
scoreboard objectives add ld_breath dummy
scoreboard objectives add ld_prevhp dummy
scoreboard objectives add ld_tmp dummy
scoreboard objectives add ld_dmg dummy
scoreboard objectives add ld_fallcur dummy
scoreboard objectives add ld_fallmax dummy
scoreboard objectives add ld_seiz_cd dummy
scoreboard objectives add ld_sec_tick dummy
scoreboard objectives add ld_narco_cd dummy
scoreboard objectives add ld_schiz_cd dummy
scoreboard objectives add ld_vert_cd dummy
scoreboard objectives add ld_tour_cd dummy
scoreboard objectives add ld_cp_cd dummy
scoreboard objectives add ld_park_t dummy
scoreboard objectives add ld_adhd_cd dummy
scoreboard objectives add ld_dement_cd dummy
scoreboard objectives add ld_pollen_cd dummy
scoreboard objectives add ld_klepto_cd dummy
scoreboard objectives add ld_cancer_stage dummy
scoreboard objectives add ld_cancer_t dummy
scoreboard objectives add ld_ocd_task dummy
scoreboard objectives add ld_ocd_left dummy
scoreboard objectives add ld_ocd_prog dummy
scoreboard objectives add ld_ocd_time dummy
scoreboard objectives add ld_ocd_cd dummy
scoreboard objectives add ld_sel dummy
scoreboard objectives add d_blind dummy
scoreboard objectives add d_color dummy
scoreboard objectives add d_deaf dummy
scoreboard objectives add d_diab dummy
scoreboard objectives add d_schiz dummy
scoreboard objectives add d_mute dummy
scoreboard objectives add d_seiz dummy
scoreboard objectives add d_canc dummy
scoreboard objectives add d_ocd dummy
scoreboard objectives add d_off dummy
scoreboard objectives add d_leg dummy
scoreboard objectives add d_dyslex dummy
scoreboard objectives add d_short dummy
scoreboard objectives add d_dement dummy
scoreboard objectives add d_asthma dummy
scoreboard objectives add d_cp dummy
scoreboard objectives add d_narco dummy
scoreboard objectives add d_park dummy
scoreboard objectives add d_pollen dummy
scoreboard objectives add d_insom dummy
scoreboard objectives add d_arthr dummy
scoreboard objectives add d_bone dummy
scoreboard objectives add d_adhd dummy
scoreboard objectives add d_tour dummy
scoreboard objectives add d_vert dummy
scoreboard objectives add d_prosop dummy
scoreboard objectives add d_scolio dummy
scoreboard objectives add d_klepto dummy
scoreboard objectives add d_lact dummy
scoreboard objectives add d_anos dummy
scoreboard players set #paused ld_var 0
scoreboard players set #interval ld_var 12000
scoreboard players set #20 ld_var 20
scoreboard players set #60 ld_var 60
scoreboard players set #10000 ld_var 10000
bossbar add leafxup:timer {"text":"🦠 Следующая болезнь","color":"red","bold":true}
bossbar set leafxup:timer color red
bossbar set leafxup:timer max 10000
bossbar set leafxup:timer visible true
scoreboard objectives modify ld_count displayname {"text":"🦠 Болезней из 30","color":"gold","bold":true}
scoreboard objectives setdisplay sidebar ld_count
scoreboard players enable @a ld_next
scoreboard players enable @a ld_list
scoreboard players enable @a ld_reset
scoreboard players enable @a ld_pause
scoreboard players enable @a ld_upgrade
scoreboard players enable @a ld_min1
scoreboard players enable @a ld_min10
scoreboard players set #-1 ld_var -1
