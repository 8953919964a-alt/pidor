execute unless score #wave tmp matches 1.. run return 0
execute positioned 60 0 -60 unless entity @s[distance=..22] run return run function eivar:arena/stop
execute unless entity @e[tag=arena] run function eivar:arena/next
