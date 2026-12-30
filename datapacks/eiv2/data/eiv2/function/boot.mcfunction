advancement revoke @s only eiv2:boot_tick
execute unless score #loadn e2_state matches 1.. run function eiv2:main_load
execute unless score #hb_sess e2_state matches 0.. run scoreboard players set #hb_sess e2_state 0
execute unless score #hb_tick e2_state matches 0.. run scoreboard players set #hb_tick e2_state 0
execute unless score #hb_drv e2_state matches 0.. run scoreboard players set #hb_drv e2_state 0
execute unless score #hb_loop e2_state matches 0.. run scoreboard players set #hb_loop e2_state 0
execute unless score #bs_prev e2_state matches 0.. run scoreboard players set #bs_prev e2_state 0
execute unless score #bt_prev e2_state matches 0.. run scoreboard players set #bt_prev e2_state 0
execute unless score #bd_prev e2_state matches 0.. run scoreboard players set #bd_prev e2_state 0
execute unless score #bl_prev e2_state matches 0.. run scoreboard players set #bl_prev e2_state 0
scoreboard players add #bcnt e2_state 1
execute if score #bcnt e2_state matches 20.. run scoreboard players set #bcnt e2_state 0
execute if score #bcnt e2_state matches 0 run function eiv2:boot_watchdog
