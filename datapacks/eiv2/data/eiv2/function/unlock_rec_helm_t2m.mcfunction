scoreboard players set #bit11 e2_tmp 2048
scoreboard players operation #q e2_tmp = @s e2_recipes
scoreboard players operation #q e2_tmp /= #bit11 e2_tmp
scoreboard players operation #q e2_tmp %= #c2 e2_tmp
execute if score #q e2_tmp matches 0 run scoreboard players operation @s e2_recipes += #bit11 e2_tmp
tellraw @s [{"text":"📜 Изучен рецепт: Капюшон глубин","color":"yellow"}]
playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.7 1.2
