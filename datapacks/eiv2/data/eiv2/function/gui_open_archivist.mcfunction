execute unless entity @e[type=minecraft:chest_minecart,tag=e2_gui_archivist] at @e[tag=e2_archivist,type=minecraft:zombie_villager] run summon minecraft:chest_minecart ~ ~0.85 ~ {Tags:["e2_gui","e2_gui_archivist","e2_v14"],NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,CustomName:'{"text":"Архивариус Таль","color":"yellow"}',CustomNameVisible:0b,Invisible:1b,CustomDisplayTile:1b,DisplayState:{Name:"minecraft:air"}}
execute as @e[type=minecraft:chest_minecart,tag=e2_gui_archivist] run function eiv2:gui_draw
playsound minecraft:entity.villager.yes master @s ~ ~ ~ 0.6 1.1
