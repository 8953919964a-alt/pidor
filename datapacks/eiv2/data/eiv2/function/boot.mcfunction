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
scoreboard players operation #bs_sess e2_state = #hb_sess e2_state
execute if score #bs_sess e2_state = #bs_prev e2_state run scoreboard players add #bs_wait e2_state 1
execute unless score #bs_sess e2_state = #bs_prev e2_state run scoreboard players set #bs_wait e2_state 0
scoreboard players operation #bs_prev e2_state = #bs_sess e2_state
execute if score #bs_wait e2_state matches 30.. run function eiv2:main_load
execute if score #bs_wait e2_state matches 30.. run scoreboard players set #bs_wait e2_state 0
scoreboard players operation #bt_cur e2_state = #hb_tick e2_state
scoreboard players operation #bd_cur e2_state = #hb_drv e2_state
execute if score #bt_cur e2_state = #bt_prev e2_state if score #bd_cur e2_state = #bd_prev e2_state run scoreboard players add #bt_wait e2_state 1
execute unless score #bt_cur e2_state = #bt_prev e2_state run scoreboard players set #bt_wait e2_state 0
execute unless score #bd_cur e2_state = #bd_prev e2_state run scoreboard players set #bt_wait e2_state 0
scoreboard players operation #bt_prev e2_state = #bt_cur e2_state
scoreboard players operation #bd_prev e2_state = #bd_cur e2_state
execute if score #bt_wait e2_state matches 10.. run scoreboard players set #bt_wait e2_state 0
execute if score #bt_wait e2_state matches 10.. run scoreboard players set #bt_wait e2_state 0
scoreboard players operation #bl_cur e2_state = #hb_loop e2_state
execute if score #bl_cur e2_state = #bl_prev e2_state run scoreboard players add #bl_wait e2_state 1
execute unless score #bl_cur e2_state = #bl_prev e2_state run scoreboard players set #bl_wait e2_state 0
scoreboard players operation #bl_prev e2_state = #bl_cur e2_state
execute if score #bl_wait e2_state matches 30.. run schedule function eiv2:loop_fast 1t
execute if score #bl_wait e2_state matches 30.. run scoreboard players set #bl_wait e2_state 0
