summon minecraft:armor_stand ~ ~ ~ {Tags:["swapbuf"],Invisible:1b,Marker:1b,NoGravity:1b}
item replace entity @e[type=armor_stand,tag=swapbuf,limit=1] weapon.mainhand from entity @s weapon.mainhand
item replace entity @s weapon.mainhand from entity @s weapon.offhand
item replace entity @s weapon.offhand from entity @e[type=armor_stand,tag=swapbuf,limit=1] weapon.mainhand
item replace entity @e[type=armor_stand,tag=swapbuf] weapon.mainhand with minecraft:air
kill @e[type=armor_stand,tag=swapbuf]
function eivar:leap/start
