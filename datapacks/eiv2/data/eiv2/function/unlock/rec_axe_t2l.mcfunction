scoreboard players set #bit3 e2_tmp 8
scoreboard players operation @s e2_recipes |= #bit3 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Дробитель глубин","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
