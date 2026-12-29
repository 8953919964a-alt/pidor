execute unless entity @s[tag=r2_uinit] run function eivar2:use/init
scoreboard players operation #c r2tmp = @s r2use_book
scoreboard players operation #c r2tmp -= @s r2lb
scoreboard players operation @s r2lb = @s r2use_book
execute if score #c r2tmp matches 1.. run function eivar2:menu/open
scoreboard players operation #c r2tmp = @s r2use_key
scoreboard players operation #c r2tmp -= @s r2lk
scoreboard players operation @s r2lk = @s r2use_key
execute if score #c r2tmp matches 1.. if score @s lvl matches 30.. run function eivar2:realm/enter
scoreboard players operation #c r2tmp = @s r2use_seal
scoreboard players operation #c r2tmp -= @s r2ls
scoreboard players operation @s r2ls = @s r2use_seal
execute if score #c r2tmp matches 1.. if score @s r2seal matches 1.. run function eivar2:boss/from_seal
