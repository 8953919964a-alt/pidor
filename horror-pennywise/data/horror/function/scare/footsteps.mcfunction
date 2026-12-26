execute as @a[limit=1] rotated ~ ~ positioned ^ ^ ^-3 run playsound minecraft:entity.zombie.step player @a[limit=1] ~ ~ ~ 2 0.8
tellraw @a {"text":"За спиной шаги. Медленные. Всё ближе...","color":"dark_purple","italic":true}
