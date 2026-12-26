execute store result score #r horror_var run random value 1..8
execute if score #r horror_var matches 1 run tellraw @a {"text":"[Пеннивайз шепчет] Ты тоже будешь плавать...","color":"dark_purple","italic":true}
execute if score #r horror_var matches 2 run tellraw @a {"text":"[Пеннивайз шепчет] Обожаю запах страха...","color":"dark_purple","italic":true}
execute if score #r horror_var matches 3 run tellraw @a {"text":"[Пеннивайз шепчет] Останься поиграть со мной...","color":"dark_purple","italic":true}
execute if score #r horror_var matches 4 run tellraw @a {"text":"[Пеннивайз шепчет] Красные шарики ведут прямо ко мне...","color":"dark_purple","italic":true}
execute if score #r horror_var matches 5 run tellraw @a {"text":"[Пеннивайз шепчет] Не прячься. Я всё равно найду...","color":"dark_purple","italic":true}
execute if score #r horror_var matches 6 run tellraw @a {"text":"[Пеннивайз шепчет] Слышишь, как капает вода?","color":"dark_purple","italic":true}
execute if score #r horror_var matches 7 run tellraw @a {"text":"[Пеннивайз шепчет] Давай играть в прятки. Ты водишь — я ищу...","color":"dark_purple","italic":true}
execute if score #r horror_var matches 8 run tellraw @a {"text":"[Пеннивайз шепчет] Я вижу тебя. Там, в темноте...","color":"dark_purple","italic":true}
playsound minecraft:entity.witch.ambient player @a[limit=1] ~ ~ ~ 1 0.8
bossbar set horror:timer name {"text":"🎈 Он где-то рядом...","color":"red"}
schedule function horror:scare/bossbar_back 100t
