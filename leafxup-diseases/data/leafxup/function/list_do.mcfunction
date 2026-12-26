function leafxup:count
tellraw @s {"score":{"name":"@s","objective":"ld_count"},"color":"gold","extra":[{"text":" болезней из 30:","color":"gold"}]}
execute if score @s d_blind matches 1 run tellraw @s {"text":" • Слепота — вы почти ничего не видите: виден только ближайший блок","color":"red"}
execute if score @s d_color matches 1 run tellraw @s {"text":" • Дальтонизм — мир стал чёрно-белым","color":"red"}
execute if score @s d_deaf matches 1 run tellraw @s {"text":" • Глухота — вы больше ничего не слышите","color":"red"}
execute if score @s d_diab matches 1 run tellraw @s {"text":" • Диабет — сладкая еда наносит урон","color":"red"}
execute if score @s d_schiz matches 1 run tellraw @s {"text":" • Шизофрения — галлюцинации: фантомные звуки и сообщения","color":"red"}
execute if score @s d_mute matches 1 run tellraw @s {"text":" • Немота — вы не можете писать в чат и пользоваться триггерами","color":"red"}
execute if score @s d_seiz matches 1 run tellraw @s {"text":" • Эпилепсия — приступы судорог от урона и сильного голода","color":"red"}
execute if score @s d_canc matches 1 run tellraw @s {"text":" • Рак — максимальное здоровье медленно уменьшается","color":"red"}
execute if score @s d_ocd matches 1 run tellraw @s {"text":" • ОКР — выполняйте навязчивые задания вовремя, иначе будет больно","color":"red"}
execute if score @s d_off matches 1 run tellraw @s {"text":" • Ампутация второй руки — второй руки нет: всё во второй руке сразу пропадает","color":"red"}
execute if score @s d_leg matches 1 run tellraw @s {"text":" • Ампутация ноги — ходить почти невозможно — только прыжками","color":"red"}
execute if score @s d_dyslex matches 1 run tellraw @s {"text":" • Дислексия — текст почти невозможно прочитать","color":"red"}
execute if score @s d_short matches 1 run tellraw @s {"text":" • Карликовость — рост на полблока меньше, радиус взаимодействия уменьшен","color":"red"}
execute if score @s d_dement matches 1 run tellraw @s {"text":" • Деменция — предметы в инвентаре сами перемешиваются","color":"red"}
execute if score @s d_asthma matches 1 run tellraw @s {"text":" • Астма — долгий непрерывный спринт вызывает приступ удушья","color":"red"}
execute if score @s d_cp matches 1 run tellraw @s {"text":" • ДЦП — случайные рывки и движения без вашего желания","color":"red"}
execute if score @s d_narco matches 1 run tellraw @s {"text":" • Нарколепсия — вы внезапно засыпаете посреди дня","color":"red"}
execute if score @s d_park matches 1 run tellraw @s {"text":" • Болезнь Паркинсона — прицел постоянно трясётся","color":"red"}
execute if score @s d_pollen matches 1 run tellraw @s {"text":" • Аллергия на пыльцу — цветы рядом вызывают отравление","color":"red"}
execute if score @s d_insom matches 1 run tellraw @s {"text":" • Бессонница — вы не можете спать в кровати","color":"red"}
execute if score @s d_arthr matches 1 run tellraw @s {"text":" • Артрит — добыча блоков сильно замедлена","color":"red"}
execute if score @s d_bone matches 1 run tellraw @s {"text":" • Хрупкие кости — урон от падения удвоен","color":"red"}
execute if score @s d_adhd matches 1 run tellraw @s {"text":" • СДВГ — выбранный слот хотбара сам переключается","color":"red"}
execute if score @s d_tour matches 1 run tellraw @s {"text":" • Синдром Туретта — камера дёргается, и вы случайно что-то говорите в чат","color":"red"}
execute if score @s d_vert matches 1 run tellraw @s {"text":" • Головокружение — мир внезапно начинает крениться и вращаться","color":"red"}
execute if score @s d_prosop matches 1 run tellraw @s {"text":" • Прозопагнозия — все мобы выглядят одинаково","color":"red"}
execute if score @s d_scolio matches 1 run tellraw @s {"text":" • Сколиоз — экран постоянно перекошен набок","color":"red"}
execute if score @s d_klepto matches 1 run tellraw @s {"text":" • Клептомания — вы не можете выбрасывать предметы","color":"red"}
execute if score @s d_lact matches 1 run tellraw @s {"text":" • Непереносимость лактозы — молоко мгновенно убивает вас","color":"red"}
execute if score @s d_anos matches 1 run tellraw @s {"text":" • Анозогнозия — вы больше не видите список своих болезней","color":"red"}
