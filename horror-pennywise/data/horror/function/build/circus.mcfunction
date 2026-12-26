execute at @e[tag=horror_origin,limit=1] run function horror:build/circus_at
tellraw @a {"text":"Особняк, канализация и цирк построены. Удачи... он уже знает, что ты здесь.","color":"dark_red","italic":true}
schedule function horror:intro/start 40t
