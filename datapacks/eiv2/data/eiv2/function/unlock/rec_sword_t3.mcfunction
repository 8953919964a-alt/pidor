scoreboard players set #bit15 e2_tmp 32768
scoreboard players operation @s e2_recipes |= #bit15 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Клеймор шторма","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
