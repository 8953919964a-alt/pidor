advancement revoke @s only eiv2:npc_merchant
tellraw @s [{"text":"Торговка Мира: ","color":"aqua","bold":true},{"text":"Торгую честно. Зелья, звёзды — и скупаю добычу.","color":"white"}]
tellraw @s [{"text":"🧪 Зелье лечения — 12 монет","color":"red","clickEvent":{"action":"run_command","command":"/function eiv2:shop_buy_potion_hp"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
tellraw @s [{"text":"⭐ Звезда заточки — 60 монет","color":"gold","clickEvent":{"action":"run_command","command":"/function eiv2:shop_buy_star_s"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
tellraw @s [{"text":"⭐ Благословенная звезда — 250 монет","color":"aqua","clickEvent":{"action":"run_command","command":"/function eiv2:shop_buy_star_b"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
tellraw @s [{"text":"🍞 Хлеб — 3 монеты","color":"white","clickEvent":{"action":"run_command","command":"/function eiv2:shop_buy_bread2"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
tellraw @s [{"text":"💰 Продать руду/цветы/железо/эссенцию/жемчуг/свечу","color":"green","clickEvent":{"action":"run_command","command":"/function eiv2:npc_sell_menu"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
