scoreboard players set #bit19 e2_tmp 524288
scoreboard players operation @s e2_recipes |= #bit19 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Доспех рыцаря шторма","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
