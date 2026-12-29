scoreboard players set #bit21 e2_tmp 2097152
scoreboard players operation @s e2_recipes |= #bit21 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Ботфорты шторма","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
