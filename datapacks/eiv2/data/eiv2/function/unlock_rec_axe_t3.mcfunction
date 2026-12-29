scoreboard players set #bit16 e2_tmp 65536
scoreboard players operation @s e2_recipes |= #bit16 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Секира шторма","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
