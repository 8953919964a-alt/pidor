scoreboard players set @s e2_qstage 1
scoreboard players set @s e2_qneed 10
scoreboard players set @s e2_qprog 0
scoreboard players add @s e2_xp 10
execute if score @s e2_xp >= @s e2_need run function eiv2:player_levelup_check
playsound minecraft:ui.toast.challenge_complete master @s
tellraw @s [{"text":"✔ Квест «Первые мобы»: убей 10 любых тварей за городом — Прибрежный вор, Топляк-грузчик, Тростниковая тварь, Озёрный слизень, Дикий вепрь или Утопленник-рыбак (белые имена, пачки у воды и полей). Сдай — Старейшине Ульрику на площади.","color":"green"}]
