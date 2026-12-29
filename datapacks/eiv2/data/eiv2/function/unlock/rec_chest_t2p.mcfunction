scoreboard players set #bit8 e2_tmp 256
scoreboard players operation @s e2_recipes |= #bit8 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Морская кираса","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
