scoreboard players operation #qp e2_tmp = @s e2_qprog
scoreboard players operation #qn e2_tmp = @s e2_qneed
scoreboard players operation #ql e2_tmp = @s e2_lvl
team modify e2q5 prefix ["",{"text":"Ур. ","color":"aqua","italic":false},{"score":{"name":"#ql","objective":"e2_tmp"},"color":"yellow","italic":false}]
execute if score @s e2_qstage matches 0 run team modify e2q1 prefix {"text":"Первый шаг","color":"gold","bold":true,"italic":false}
execute if score @s e2_qstage matches 0 run team modify e2q2 prefix {"text":"возьми квест","color":"gray","italic":true}
execute if score @s e2_qstage matches 0 run team modify e2q3 prefix {"text":"Старейшина Ульрик · площадь","color":"gray","italic":true}
execute if score @s e2_qstage matches 0 run team modify e2q4 prefix {"text":"","color":"yellow","italic":false}
execute if score @s e2_qstage matches 1 run team modify e2q1 prefix {"text":"Первые мобы","color":"gold","bold":true,"italic":false}
execute if score @s e2_qstage matches 1 run team modify e2q2 prefix ["",{"score":{"name":"#qp","objective":"e2_tmp"},"color":"green","italic":false},{"text":"/","color":"dark_gray","italic":false},{"score":{"name":"#qn","objective":"e2_tmp"},"color":"green","italic":false}]
execute if score @s e2_qstage matches 1 run team modify e2q3 prefix {"text":"вор · топляк · тростник · слизень · вепрь · утопленник","color":"gray","italic":true}
execute if score @s e2_qstage matches 1 run team modify e2q4 prefix {"text":"Сдай: Ульрик","color":"yellow","italic":false}
execute if score @s e2_qstage matches 2 run team modify e2q1 prefix {"text":"Руки из озера","color":"gold","bold":true,"italic":false}
execute if score @s e2_qstage matches 2 run team modify e2q2 prefix {"text":"возьми квест","color":"gray","italic":true}
execute if score @s e2_qstage matches 2 run team modify e2q3 prefix {"text":"Ульрик · площадь","color":"gray","italic":true}
execute if score @s e2_qstage matches 2 run team modify e2q4 prefix {"text":"","color":"yellow","italic":false}
execute if score @s e2_qstage matches 21 run team modify e2q1 prefix {"text":"Руки из озера","color":"gold","bold":true,"italic":false}
execute if score @s e2_qstage matches 21 run team modify e2q2 prefix ["",{"score":{"name":"#qp","objective":"e2_tmp"},"color":"green","italic":false},{"text":"/","color":"dark_gray","italic":false},{"score":{"name":"#qn","objective":"e2_tmp"},"color":"green","italic":false}]
execute if score @s e2_qstage matches 21 run team modify e2q3 prefix {"text":"Цветок залива · маки у города","color":"gray","italic":true}
execute if score @s e2_qstage matches 21 run team modify e2q4 prefix {"text":"Сдай: Ульрик","color":"yellow","italic":false}
execute if score @s e2_qstage matches 3 run team modify e2q1 prefix {"text":"Слабая элитка · ур.3","color":"gold","bold":true,"italic":false}
execute if score @s e2_qstage matches 3 run team modify e2q2 prefix ["",{"score":{"name":"#qp","objective":"e2_tmp"},"color":"green","italic":false},{"text":"/","color":"dark_gray","italic":false},{"score":{"name":"#qn","objective":"e2_tmp"},"color":"green","italic":false}]
execute if score @s e2_qstage matches 3 run team modify e2q3 prefix {"text":"Надзиратель или Страж маяка","color":"gray","italic":true}
execute if score @s e2_qstage matches 3 run team modify e2q4 prefix {"text":"Сдай: Ульрик","color":"yellow","italic":false}
execute if score @s e2_qstage matches 4 run team modify e2q1 prefix {"text":"Босс ур.3","color":"gold","bold":true,"italic":false}
execute if score @s e2_qstage matches 4 run team modify e2q2 prefix ["",{"score":{"name":"#qp","objective":"e2_tmp"},"color":"green","italic":false},{"text":"/","color":"dark_gray","italic":false},{"score":{"name":"#qn","objective":"e2_tmp"},"color":"green","italic":false}]
execute if score @s e2_qstage matches 4 run team modify e2q3 prefix {"text":"Хранитель Маяка · северная арена","color":"gray","italic":true}
execute if score @s e2_qstage matches 4 run team modify e2q4 prefix {"text":"Сдай: Ульрик","color":"yellow","italic":false}
execute if score @s e2_qstage matches 5 run team modify e2q1 prefix {"text":"Боссы ур.4","color":"gold","bold":true,"italic":false}
execute if score @s e2_qstage matches 5 run team modify e2q2 prefix ["",{"score":{"name":"#qp","objective":"e2_tmp"},"color":"green","italic":false},{"text":"/","color":"dark_gray","italic":false},{"score":{"name":"#qn","objective":"e2_tmp"},"color":"green","italic":false}]
execute if score @s e2_qstage matches 5 run team modify e2q3 prefix {"text":"Страж Карьера · Громила Залива · Хозяйка Глубин","color":"gray","italic":true}
execute if score @s e2_qstage matches 5 run team modify e2q4 prefix {"text":"Сдай: Ульрик","color":"yellow","italic":false}
execute if score @s e2_qstage matches 6 run team modify e2q1 prefix {"text":"Крутая элитка · ур.4","color":"gold","bold":true,"italic":false}
execute if score @s e2_qstage matches 6 run team modify e2q2 prefix ["",{"score":{"name":"#qp","objective":"e2_tmp"},"color":"green","italic":false},{"text":"/","color":"dark_gray","italic":false},{"score":{"name":"#qn","objective":"e2_tmp"},"color":"green","italic":false}]
execute if score @s e2_qstage matches 6 run team modify e2q3 prefix {"text":"Левиафан-молодняк","color":"gray","italic":true}
execute if score @s e2_qstage matches 6 run team modify e2q4 prefix {"text":"Сдай: Ульрик","color":"yellow","italic":false}
execute if score @s e2_qstage matches 7 run team modify e2q1 prefix {"text":"Врата в Бездну","color":"gold","bold":true,"italic":false}
execute if score @s e2_qstage matches 7 run team modify e2q2 prefix {"text":"нужны 3 осколка","color":"gray","italic":true}
execute if score @s e2_qstage matches 7 run team modify e2q3 prefix {"text":"Юго-западная арена","color":"gray","italic":true}
execute if score @s e2_qstage matches 7 run team modify e2q4 prefix {"text":"Откроет Ульрик","color":"yellow","italic":false}
execute if score @s e2_qstage matches 8 run team modify e2q1 prefix {"text":"Архаэль · ур.5","color":"gold","bold":true,"italic":false}
execute if score @s e2_qstage matches 8 run team modify e2q2 prefix {"text":"финальный босс","color":"gray","italic":true}
execute if score @s e2_qstage matches 8 run team modify e2q3 prefix {"text":"Юго-западная арена","color":"gray","italic":true}
execute if score @s e2_qstage matches 8 run team modify e2q4 prefix {"text":"","color":"yellow","italic":false}
execute if score @s e2_qstage matches 9 run team modify e2q1 prefix {"text":"Новая граница","color":"gold","bold":true,"italic":false}
execute if score @s e2_qstage matches 9 run team modify e2q2 prefix {"text":"15 обычных тварей","color":"gray","italic":true}
execute if score @s e2_qstage matches 9 run team modify e2q3 prefix {"text":"За кольцом дорог","color":"gray","italic":true}
execute if score @s e2_qstage matches 9 run team modify e2q4 prefix {"text":"Ульрик","color":"yellow","italic":false}
execute if score @s e2_qstage matches 10 run team modify e2q1 prefix {"text":"Элитки границы","color":"gold","bold":true,"italic":false}
execute if score @s e2_qstage matches 10 run team modify e2q2 prefix {"text":"2 красные элитки","color":"gray","italic":true}
execute if score @s e2_qstage matches 10 run team modify e2q3 prefix {"text":"Новая граница","color":"gray","italic":true}
execute if score @s e2_qstage matches 10 run team modify e2q4 prefix {"text":"Ульрик","color":"yellow","italic":false}
execute if score @s e2_qstage matches 11 run team modify e2q1 prefix {"text":"Боссы границы","color":"gold","bold":true,"italic":false}
execute if score @s e2_qstage matches 11 run team modify e2q2 prefix {"text":"3 босса границы","color":"gray","italic":true}
execute if score @s e2_qstage matches 11 run team modify e2q3 prefix {"text":"Новая граница","color":"gray","italic":true}
execute if score @s e2_qstage matches 11 run team modify e2q4 prefix {"text":"Ульрик","color":"yellow","italic":false}
