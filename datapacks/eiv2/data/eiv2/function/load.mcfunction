tellraw @a [{"text":"[EIV2] LOAD OK flat","color":"green"}]
function eiv2:npc_ensure
scoreboard objectives add e2_state dummy
kill @e[tag=e2test]
summon minecraft:villager 991 72 178 {Tags:["e2test"]}
execute if entity @e[tag=e2test] run tellraw @a [{"text":"[EIV2] TEST bare villager EXISTS","color":"green"}]
execute unless entity @e[tag=e2test] run tellraw @a [{"text":"[EIV2] TEST bare villager MISSING","color":"red"}]
execute unless entity @e[tag=e2_elder,type=minecraft:villager] run tellraw @a [{"text":"[EIV2] missing: elder","color":"red"}]
execute unless entity @e[tag=e2_merchant,type=minecraft:villager] run tellraw @a [{"text":"[EIV2] missing: merchant","color":"red"}]
execute unless entity @e[tag=e2_trainer,type=minecraft:villager] run tellraw @a [{"text":"[EIV2] missing: trainer","color":"red"}]
execute unless entity @e[tag=e2_smith,type=minecraft:villager] run tellraw @a [{"text":"[EIV2] missing: smith","color":"red"}]
execute unless entity @e[tag=e2_crafter,type=minecraft:villager] run tellraw @a [{"text":"[EIV2] missing: crafter","color":"red"}]
execute if entity @e[tag=e2_elder,type=minecraft:villager] run tellraw @a [{"text":"[EIV2] elder OK","color":"green"}]
kill @e[tag=e2test2]
summon minecraft:villager 994 72 178 {Tags:["e2test2"],Invulnerable:1b,PersistenceRequired:1b,NoAI:1b,Silent:1b,Rotation:[180f,0f]}
execute if entity @e[tag=e2test2] run tellraw @a [{"text":"[EIV2] TEST full-NBT villager EXISTS","color":"green"}]
execute unless entity @e[tag=e2test2] run tellraw @a [{"text":"[EIV2] TEST full-NBT villager MISSING","color":"red"}]
tellraw @a [{"text":"[EIV2] BUILD v5 diag","color":"light_purple"}]
setworldspawn 991 70 178
scoreboard objectives add e2_lvl dummy
scoreboard objectives add e2_xp dummy
scoreboard objectives add e2_need dummy
scoreboard objectives add e2_money dummy
scoreboard objectives add e2_cls dummy
scoreboard objectives add e2_state dummy
scoreboard objectives add e2_tmp dummy
scoreboard objectives add e2_mlvl dummy
scoreboard objectives add e2_mtype dummy
scoreboard objectives add e2_bossdmg dummy
scoreboard objectives add e2_ph dummy
scoreboard objectives add e2_marm dummy
scoreboard objectives add e2_gres dummy
scoreboard objectives add e2_qstage dummy
scoreboard objectives add e2_qprog dummy
scoreboard objectives add e2_qneed dummy
scoreboard objectives add e2_recipes dummy
scoreboard objectives add e2_raidkills dummy
scoreboard objectives add e2_trig trigger
scoreboard objectives add e2_rc minecraft.used:minecraft.carrot_on_a_stick
scoreboard objectives add e2_pit_mage dummy
scoreboard objectives add e2_pit_hybrid dummy
scoreboard objectives add e2_pit_phys dummy
scoreboard objectives add e2_pit_baron dummy
scoreboard objectives add e2_pit_raid dummy
bossbar add e2_bossbar {"text":"Эйвара II","color":"red"}
bossbar set e2_bossbar max 100
bossbar set e2_bossbar style progress
bossbar set e2_bossbar visible false
scoreboard players set #c3 e2_tmp 3
scoreboard players set #c1 e2_tmp 1
scoreboard players set #c2 e2_tmp 2
scoreboard players set #c4 e2_tmp 4
scoreboard players set #c20 e2_tmp 20
scoreboard players set #c5 e2_tmp 5
scoreboard players set #c10 e2_tmp 10
scoreboard players set #c75 e2_tmp 75
scoreboard players set #c100 e2_tmp 100
scoreboard players set #gt e2_state 0
execute unless entity @e[tag=e2_npc] run function eiv2:setup
