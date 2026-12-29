advancement revoke @s only eiv2:npc/smith
tellraw @s [{"text":"Кузнец Гром: ","color":"red","bold":true},{"text":"Заточка — дело нервное: предмет МОЖЕТ СЛОМАТЬСЯ с +0. Благословенная звезда добавляет +12% к шансу. Звезды: с мобов и боссов, либо у Миры.","color":"white"}]
tellraw @s [{"text":"🔨 Заточить предмет в руке","color":"gold","clickEvent":{"action":"run_command","command":"/function eiv2:enhance/start"},"hoverEvent":{"action":"show_text","contents":{"text":"Нажми!"}}}]
