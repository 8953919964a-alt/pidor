scoreboard players set #bit20 e2_tmp 1048576
scoreboard players operation @s e2_recipes |= #bit20 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Поножи шторма","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
