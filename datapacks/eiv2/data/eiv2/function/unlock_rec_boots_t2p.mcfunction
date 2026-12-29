scoreboard players set #bit10 e2_tmp 1024
scoreboard players operation @s e2_recipes |= #bit10 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Морские сапоги","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
