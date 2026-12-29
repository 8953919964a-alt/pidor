scoreboard players set #bit1 e2_tmp 2
scoreboard players operation @s e2_recipes |= #bit1 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Катана стража залива","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
