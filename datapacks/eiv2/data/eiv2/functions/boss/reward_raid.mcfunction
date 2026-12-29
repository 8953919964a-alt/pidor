scoreboard players add @s e2_xp 22000
scoreboard players add @s e2_money 8000
scoreboard players add @s e2_pit_raid 1
execute if score @s e2_pit_raid e2_state matches 8.. run function eiv2:boss/pity_raid
scoreboard players add @s e2_raidkills 1
scoreboard players set #bit22 e2_tmp 4194304
scoreboard players operation @s e2_recipes |= #bit22 e2_tmp
tellraw @s [{"text":"🔓 Открыты рецепты артефактов у Алхимика!","color":"light_purple"}]
function eiv2:player/levelup_check
