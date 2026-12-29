scoreboard players set #bit9 e2_tmp 512
scoreboard players operation @s e2_recipes |= #bit9 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Морские поножи","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
