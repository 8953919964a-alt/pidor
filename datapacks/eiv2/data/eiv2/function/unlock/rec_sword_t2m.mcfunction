scoreboard players set #bit2 e2_tmp 4
scoreboard players operation @s e2_recipes |= #bit2 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Двуруч глубин","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
