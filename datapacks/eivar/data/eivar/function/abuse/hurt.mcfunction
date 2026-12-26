advancement revoke @s only eivar:hurt
execute on attacker run scoreboard players set @s nohit 0
execute on attacker if entity @s[tag=b_baroness] run function eivar:boss/baroness/vamp_hit
