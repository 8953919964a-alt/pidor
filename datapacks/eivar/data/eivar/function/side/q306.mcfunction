scoreboard players add #n tmp 1
execute store result storage eivar:side p int 1 run scoreboard players get @s p306
execute if score #n tmp matches 1 run function eivar:side/put306 {a:1,b:2,ra:18,rb:17}
execute if score #n tmp matches 2 run function eivar:side/put306 {a:3,b:4,ra:16,rb:15}
execute if score #n tmp matches 3 run function eivar:side/put306 {a:5,b:6,ra:14,rb:13}
execute if score #n tmp matches 4 run function eivar:side/put306 {a:7,b:8,ra:12,rb:11}
execute if score #n tmp matches 5 run function eivar:side/put306 {a:9,b:10,ra:10,rb:9}
execute if score #n tmp matches 6 run function eivar:side/put306 {a:11,b:12,ra:8,rb:7}
