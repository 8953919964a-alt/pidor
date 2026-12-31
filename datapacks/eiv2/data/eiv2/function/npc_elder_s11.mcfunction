advancement revoke @s only eiv2:npc_elder_s11
tellraw @s [{"text":"Старейшина Ульрик: ","color":"gold","bold":true},{"text":"Боссы границы: Владыка Штормов (восток), Морозный колосс (север), Матерь Панцирей (юг), Повелитель Ночи (запад). Троих — и Сердце Бездны на дальнем юго-востоке открыто для тебя.","color":"white"}]
tellraw @s [{"text":"✔ Завершить боссов","color":"gold","clickEvent":{"action":"run_command","value":"/function eiv2:quest_q9turn"},"hoverEvent":{"action":"show_text","contents":"Нажми!"}}]
