execute if data entity @s SelectedItem.id run function leafxup:upgrader/do_roll
execute unless data entity @s SelectedItem.id run tellraw @s {"text":"Апгрейдер: сначала возьми в руку предмет для ставки.","color":"red"}
