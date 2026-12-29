scoreboard players set #bit17 e2_tmp 131072
scoreboard players operation @s e2_recipes |= #bit17 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Посох архимага шторма","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
