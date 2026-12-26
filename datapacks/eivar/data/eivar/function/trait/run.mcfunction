scoreboard players remove @s[scores={abcd=1..}] abcd 1
execute if score @s abcd matches 1.. run return 0
execute if entity @s[tag=m_boar] if entity @a[distance=..10,gamemode=!spectator,gamemode=!creative] run return run function eivar:trait/boar
execute if entity @s[tag=m_poacher] if entity @a[distance=..12,gamemode=!spectator,gamemode=!creative] run return run function eivar:trait/poacher
execute if entity @s[tag=m_thief] if entity @a[distance=..10,gamemode=!spectator,gamemode=!creative] run return run function eivar:trait/thief
execute if entity @s[tag=m_scare] if entity @a[distance=..7,gamemode=!spectator,gamemode=!creative] run return run function eivar:trait/scare
execute if entity @s[tag=m_spider] if entity @a[distance=..8,gamemode=!spectator,gamemode=!creative] run return run function eivar:trait/spider
execute if entity @s[tag=m_venom] if entity @a[distance=..5,gamemode=!spectator,gamemode=!creative] run return run function eivar:trait/venom
execute if entity @s[tag=m_witch] if entity @a[distance=..14,gamemode=!spectator,gamemode=!creative] run return run function eivar:trait/witch
execute if entity @s[tag=m_stray] if entity @a[distance=..14,gamemode=!spectator,gamemode=!creative] run return run function eivar:trait/stray
execute if entity @s[tag=m_berserk] if entity @a[distance=..3.5,gamemode=!spectator,gamemode=!creative] run return run function eivar:trait/berserk
execute if entity @s[tag=m_ember] if entity @a[distance=..6,gamemode=!spectator,gamemode=!creative] run return run function eivar:trait/ember
execute if entity @s[tag=m_guard] if entity @a[distance=..14,gamemode=!spectator,gamemode=!creative] run return run function eivar:trait/guard
execute if entity @s[tag=m_imp] if entity @a[distance=..10,gamemode=!spectator,gamemode=!creative] run return run function eivar:trait/imp
