scoreboard players set #bit4 e2_tmp 16
scoreboard players operation @s e2_recipes |= #bit4 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Булава глубин","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
