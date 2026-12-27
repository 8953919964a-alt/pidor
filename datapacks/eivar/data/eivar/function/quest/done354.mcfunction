tag @s add qrun354
scoreboard players set @s q354 0
scoreboard players add @s xp 375
scoreboard players add @s money 760
give @s minecraft:paper[custom_name='{"text":"Звезда заточки","color":"yellow","italic":false}',item_model="eivar:star",lore=['{"text":"Отнеси кузнецу: +1 к оружию","color":"gray","italic":false}'],custom_data={mat:"star"}] 3
tellraw @s ["",{"text":"★ Выполнено: ","color":"gold","italic":false},{"text":"Контракт: Чумной Алхимик","color":"yellow","italic":false},{"text":"  (+375 опыта, +760 монет)","color":"green","italic":false}]
playsound minecraft:entity.experience_orb.pickup master @s
execute as @a[scores={init=1}] if score @s q354 matches 1 unless entity @s[tag=qrun354] run function eivar:quest/done354
tag @s remove qrun354
