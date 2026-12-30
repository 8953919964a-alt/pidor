tellraw @a [{"text":"[EIV2] v47 LOAD OK | diag: /trigger e2_trig set 200","color":"green"}]
title @a title {"text":"EIVARA II v47","color":"gold","bold":true}
gamerule doDaylightCycle false
time set day
weather clear 1000000
scoreboard objectives add e2_state dummy
setworldspawn 991 70 178
scoreboard objectives add e2_lvl dummy
scoreboard objectives add e2_xp dummy
scoreboard objectives add e2_need dummy
scoreboard objectives add e2_money dummy
scoreboard objectives add e2_cls dummy
scoreboard objectives add e2_state dummy
scoreboard objectives add e2_tmp dummy
scoreboard objectives add e2_mlvl dummy
scoreboard objectives add e2_mtype dummy
scoreboard objectives add e2_typeid dummy
scoreboard objectives add e2_bossdmg dummy
scoreboard objectives add e2_ph dummy
scoreboard objectives add e2_marm dummy
scoreboard objectives add e2_gres dummy
scoreboard objectives add e2_qstage dummy
scoreboard objectives add e2_qprog dummy
scoreboard objectives add e2_qneed dummy
scoreboard objectives add e2_recipes dummy
scoreboard objectives add e2_raidkills dummy
scoreboard objectives add e2_bk dummy
scoreboard objectives add e2_hpd dummy
scoreboard objectives add e2_mhpd dummy
scoreboard objectives add e2_heal100 dummy
scoreboard objectives add e2_heal10 dummy
scoreboard objectives add e2_healw dummy
scoreboard objectives add e2_healf dummy
scoreboard objectives add e2_hx dummy
scoreboard objectives add e2_hy dummy
scoreboard objectives add e2_hz dummy
scoreboard objectives add e2_hintcd dummy
scoreboard objectives add e2_loadid dummy
scoreboard objectives add e2_lasthp dummy
scoreboard objectives add e2_hflash dummy
scoreboard objectives add e2_ghp dummy
scoreboard objectives add e2_vrem dummy
scoreboard objectives add e2_swing dummy
scoreboard objectives add e2_side dummy
scoreboard objectives add e2_rega dummy
scoreboard objectives add e2_wdp dummy
scoreboard objectives add e2_wdm dummy
scoreboard objectives add e2_wcrit dummy
scoreboard objectives add e2_wvamp dummy
scoreboard objectives add e2_wtag dummy
scoreboard objectives add e2_pend dummy
scoreboard objectives add e2_hst dummy
scoreboard objectives add e2_mhp10 dummy
scoreboard objectives add e2_sat10 dummy
scoreboard objectives add e2_food dummy
scoreboard objectives add e2_fcd dummy
scoreboard objectives add e2_vflag dummy
scoreboard objectives add e2_mhpdisp dummy
scoreboard objectives modify e2_side displayname {"text":"⚔ Задания","color":"gold","bold":true,"italic":false}
scoreboard objectives setdisplay sidebar e2_side
team add e2q1
team join e2q1 #q1
scoreboard players set #q1 e2_side 5
team add e2q2
team join e2q2 #q2
scoreboard players set #q2 e2_side 4
team add e2q3
team join e2q3 #q3
scoreboard players set #q3 e2_side 3
team add e2q4
team join e2q4 #q4
scoreboard players set #q4 e2_side 2
team add e2q5
team join e2q5 #q5
scoreboard players set #q5 e2_side 1
scoreboard objectives add e2_trig trigger
scoreboard objectives add e2_rc minecraft.used:minecraft.carrot_on_a_stick
scoreboard objectives add e2_pit_mage dummy
scoreboard objectives add e2_pit_hybrid dummy
scoreboard objectives add e2_pit_phys dummy
scoreboard objectives add e2_pit_baron dummy
scoreboard objectives add e2_pit_raid dummy
bossbar add e2_bossbar {"text":"Эйвара II","color":"red"}
bossbar set e2_bossbar max 100
bossbar set e2_bossbar style progress
bossbar set e2_bossbar visible false
scoreboard players set #c3 e2_tmp 3
scoreboard players set #c1 e2_tmp 1
scoreboard players set #c2 e2_tmp 2
scoreboard players set #c4 e2_tmp 4
scoreboard players set #c20 e2_tmp 20
gamerule doDaylightCycle false
time set day
weather clear 1000000
difficulty normal
gamerule doMobSpawning false
gamerule doFireTick false
gamerule naturalRegeneration false
data modify storage e2:hud heal set value 0.0
scoreboard players set #c5 e2_tmp 5
scoreboard players set #c10 e2_tmp 10
scoreboard players set #c75 e2_tmp 75
scoreboard players set #c100 e2_tmp 100
scoreboard players set #c40 e2_tmp 40
scoreboard players set #gt e2_state 0
scoreboard players add #loadn e2_state 1
bossbar add eiv2:quest {"text":"","italic":false}
bossbar set eiv2:quest visible false
execute unless entity @e[tag=e2_npc] run function eiv2:setup
schedule function eiv2:loop_fast 10t replace
schedule function eiv2:sess_pulse 10t replace
schedule function eiv2:welcome 40t
scoreboard players set #hb_sess e2_state 0
scoreboard players set #hb_tick e2_state 0
scoreboard players set #hb_drv e2_state 0
scoreboard players set #hb_loop e2_state 0
function eiv2:load_reset
scoreboard objectives add e2_vshow dummy
scoreboard players set #10 e2_state 10
scoreboard players set #15 e2_state 15
bossbar add eiv2:quest {"text":"Квест","color":"yellow","italic":false}
bossbar set eiv2:quest color yellow
bossbar set eiv2:quest max 100
bossbar set eiv2:quest value 0
advancement revoke @a only eiv2:npc/elder
advancement revoke @a only eiv2:npc/merchant
advancement revoke @a only eiv2:npc/trainer
advancement revoke @a only eiv2:npc/smith
advancement revoke @a only eiv2:npc/crafter
advancement revoke @a only eiv2:combat/hurt_entity
advancement revoke @a only eiv2:combat/death
advancement revoke @a only eiv2:combat/hurt_magic
