advancement revoke @s only eiv2:npc/sell_menu
tellraw @s [{"text":"Торговка Мира: ","color":"aqua","bold":true},{"text":"Скупаю по честной цене:","color":"white"}]
tellraw @s [{"text":"Продать Озёрную руду (4)","color":"green","clickEvent":{"action":"run_command","command":"/function eiv2:shop/sell_lake_ore"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
tellraw @s [{"text":"Продать Цветок залива (3)","color":"green","clickEvent":{"action":"run_command","command":"/function eiv2:shop/sell_bay_flower"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
tellraw @s [{"text":"Продать Озёрное железо (10)","color":"green","clickEvent":{"action":"run_command","command":"/function eiv2:shop/sell_lake_iron"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
tellraw @s [{"text":"Продать Эссенцию цветка (9)","color":"green","clickEvent":{"action":"run_command","command":"/function eiv2:shop/sell_flower_essence"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
tellraw @s [{"text":"Продать Жемчужину левиафана (40)","color":"green","clickEvent":{"action":"run_command","command":"/function eiv2:shop/sell_pearl"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
tellraw @s [{"text":"Продать Свечу маяка (35)","color":"green","clickEvent":{"action":"run_command","command":"/function eiv2:shop/sell_candle"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
