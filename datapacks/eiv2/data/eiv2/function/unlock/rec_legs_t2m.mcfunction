scoreboard players set #bit13 e2_tmp 8192
scoreboard players operation @s e2_recipes |= #bit13 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Леггинсы глубин","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
