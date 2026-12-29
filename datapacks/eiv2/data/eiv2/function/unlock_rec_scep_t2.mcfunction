scoreboard players set #bit5 e2_tmp 32
scoreboard players operation @s e2_recipes |= #bit5 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Скипетр стража","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
