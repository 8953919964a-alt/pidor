scoreboard players set #bit12 e2_tmp 4096
scoreboard players operation @s e2_recipes |= #bit12 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Плащ глубин","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
