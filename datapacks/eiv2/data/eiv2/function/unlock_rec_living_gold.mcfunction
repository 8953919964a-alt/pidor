scoreboard players set #bit0 e2_tmp 1
scoreboard players operation @s e2_recipes |= #bit0 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Живое злато","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
