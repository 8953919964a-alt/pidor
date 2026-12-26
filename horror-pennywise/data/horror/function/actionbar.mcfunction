scoreboard players set @s horror_sec 0
bossbar set horror:timer players @a
execute if score #chapter horror_var matches 0 run title @s actionbar {"text":"Глава 1: иди на восток по красным столбикам к особняку","color":"gray","extra":[{"text":" 🎈","color":"red"}]}
execute if score #chapter horror_var matches 1 run title @s actionbar {"text":"Глава 1: найди ржавый ключ на втором этаже особняка","color":"white"}
execute if score #chapter horror_var matches 2 run title @s actionbar {"text":"Глава 2: ключ есть! Открой решётку у лестницы в подвал","color":"gold"}
execute if score #chapter horror_var matches 3 run title @s actionbar {"text":"Глава 3: собери красные шарики в канализации: ","color":"white","extra":[{"score":{"name":"#balloons","objective":"horror_var"},"color":"red"},{"text":"/5. Прячься за бочками!","color":"white"}]}
execute if score #chapter horror_var matches 4 run title @s actionbar {"text":"ФИНАЛ: БЕГИ К ВЫХОДУ У ЦИРКА! НЕ ДАЙ СЕБЯ ПОЙМАТЬ!","color":"red","bold":true}
execute if score #chapter horror_var matches 5 run title @s actionbar {"text":"🎈 Ты выбрался. Но клоун никогда не отпускает надолго...","color":"gold","italic":true}
