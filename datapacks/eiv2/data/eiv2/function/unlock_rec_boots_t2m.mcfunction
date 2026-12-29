scoreboard players set #bit14 e2_tmp 16384
scoreboard players operation @s e2_recipes |= #bit14 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Сапоги глубин","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
