scoreboard players set #bit6 e2_tmp 64
scoreboard players operation @s e2_recipes |= #bit6 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Великий посох глубин","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
