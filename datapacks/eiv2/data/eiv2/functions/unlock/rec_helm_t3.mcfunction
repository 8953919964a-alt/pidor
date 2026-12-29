scoreboard players set #bit18 e2_tmp 262144
scoreboard players operation @s e2_recipes |= #bit18 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Корона шторма","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
