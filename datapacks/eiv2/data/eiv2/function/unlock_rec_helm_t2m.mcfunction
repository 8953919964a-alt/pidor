scoreboard players set #bit11 e2_tmp 2048
scoreboard players operation @s e2_recipes |= #bit11 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Капюшон глубин","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
