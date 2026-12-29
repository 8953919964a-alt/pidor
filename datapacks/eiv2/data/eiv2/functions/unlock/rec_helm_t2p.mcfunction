scoreboard players set #bit7 e2_tmp 128
scoreboard players operation @s e2_recipes |= #bit7 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Морской армет","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
