scoreboard players set @s ld_seiz_cd 200
effect give @s minecraft:nausea 6 0 true
effect give @s minecraft:blindness 4 0 true
effect give @s minecraft:slowness 6 5 true
tellraw @s {"text":"⚡ Судорожный приступ!","color":"dark_red","bold":true}
playsound minecraft:entity.lightning_bolt.thunder player @s ~ ~ ~ 0.5 1.5
damage @s 1 minecraft:magic
