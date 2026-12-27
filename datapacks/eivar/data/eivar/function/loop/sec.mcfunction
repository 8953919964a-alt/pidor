schedule function eivar:loop/sec 20t replace
execute as @a[scores={init=1}] at @s run function eivar:player/sec
function eivar:boss/tick
function eivar:node/tick
execute as @e[tag=mob,tag=!boss,tag=!rolled,tag=!seal_add] at @s run function eivar:elite/roll
execute as @e[type=marker,tag=puddle] at @s run function eivar:ab/puddle
execute as @e[tag=boss] at @s run function eivar:boss/idle
execute as @e[type=chest_minecart,tag=gui] at @s unless entity @a[distance=..10] run scoreboard players set @s gtab 0
execute positioned 30 0 150 as @e[tag=sp0,distance=20..] run function eivar:mob/back
execute positioned -35 0 140 as @e[tag=sp1,distance=20..] run function eivar:mob/back
execute positioned 45 0 120 as @e[tag=sp2,distance=20..] run function eivar:mob/back
execute positioned 80 0 110 as @e[tag=sp3,distance=20..] run function eivar:mob/back
execute positioned 100 0 125 as @e[tag=sp4,distance=20..] run function eivar:mob/back
execute positioned 105 0 100 as @e[tag=sp5,distance=20..] run function eivar:mob/back
execute positioned 92 0 100 as @e[tag=sp6,distance=20..] run function eivar:mob/back
execute positioned -90 0 90 as @e[tag=sp7,distance=20..] run function eivar:mob/back
execute positioned -115 0 110 as @e[tag=sp8,distance=20..] run function eivar:mob/back
execute positioned -125 0 80 as @e[tag=sp9,distance=20..] run function eivar:mob/back
execute positioned -100 0 70 as @e[tag=sp10,distance=20..] run function eivar:mob/back
execute positioned -110 0 -20 as @e[tag=sp11,distance=20..] run function eivar:mob/back
execute positioned -135 0 -45 as @e[tag=sp12,distance=20..] run function eivar:mob/back
execute positioned -145 0 -20 as @e[tag=sp13,distance=20..] run function eivar:mob/back
execute positioned -115 0 -55 as @e[tag=sp14,distance=20..] run function eivar:mob/back
execute positioned 110 0 0 as @e[tag=sp15,distance=20..] run function eivar:mob/back
execute positioned 135 0 -25 as @e[tag=sp16,distance=20..] run function eivar:mob/back
execute positioned 140 0 5 as @e[tag=sp17,distance=20..] run function eivar:mob/back
execute positioned 115 0 -30 as @e[tag=sp18,distance=20..] run function eivar:mob/back
execute positioned -80 0 -115 as @e[tag=sp19,distance=20..] run function eivar:mob/back
execute positioned -110 0 -135 as @e[tag=sp20,distance=20..] run function eivar:mob/back
execute positioned -80 0 -145 as @e[tag=sp21,distance=20..] run function eivar:mob/back
execute positioned -120 0 -115 as @e[tag=sp22,distance=20..] run function eivar:mob/back
execute positioned 90 0 -105 as @e[tag=sp23,distance=20..] run function eivar:mob/back
execute positioned 125 0 -130 as @e[tag=sp24,distance=20..] run function eivar:mob/back
execute positioned 105 0 -140 as @e[tag=sp25,distance=20..] run function eivar:mob/back
execute positioned 80 0 -130 as @e[tag=sp26,distance=20..] run function eivar:mob/back
execute positioned -12 -20 -138 as @e[tag=sp27,distance=20..] run function eivar:mob/back
execute positioned 12 -20 -138 as @e[tag=sp28,distance=20..] run function eivar:mob/back
execute positioned 0 -20 -122 as @e[tag=sp29,distance=20..] run function eivar:mob/back
execute positioned -80 0 144 as @e[tag=sp30,distance=20..] run function eivar:mob/back
execute positioned -64 0 156 as @e[tag=sp31,distance=20..] run function eivar:mob/back
execute positioned -65 0 142 as @e[tag=sp32,distance=20..] run function eivar:mob/back
execute positioned -79 0 158 as @e[tag=sp33,distance=20..] run function eivar:mob/back
execute positioned 47 0 142 as @e[tag=sp34,distance=20..] run function eivar:mob/back
execute positioned 63 0 154 as @e[tag=sp35,distance=20..] run function eivar:mob/back
execute positioned 62 0 140 as @e[tag=sp36,distance=20..] run function eivar:mob/back
execute positioned 48 0 156 as @e[tag=sp37,distance=20..] run function eivar:mob/back
execute positioned -156 0 29 as @e[tag=sp38,distance=20..] run function eivar:mob/back
execute positioned -140 0 41 as @e[tag=sp39,distance=20..] run function eivar:mob/back
execute positioned -141 0 27 as @e[tag=sp40,distance=20..] run function eivar:mob/back
execute positioned -155 0 43 as @e[tag=sp41,distance=20..] run function eivar:mob/back
execute positioned 140 0 79 as @e[tag=sp42,distance=20..] run function eivar:mob/back
execute positioned 156 0 91 as @e[tag=sp43,distance=20..] run function eivar:mob/back
execute positioned 155 0 77 as @e[tag=sp44,distance=20..] run function eivar:mob/back
execute positioned 141 0 93 as @e[tag=sp45,distance=20..] run function eivar:mob/back
execute positioned 140 0 -81 as @e[tag=sp46,distance=20..] run function eivar:mob/back
execute positioned 156 0 -69 as @e[tag=sp47,distance=20..] run function eivar:mob/back
execute positioned 155 0 -83 as @e[tag=sp48,distance=20..] run function eivar:mob/back
execute positioned 141 0 -67 as @e[tag=sp49,distance=20..] run function eivar:mob/back
execute positioned 70 0 125 as @e[tag=sp50,distance=20..] run function eivar:mob/back
execute positioned -75 0 110 as @e[tag=sp51,distance=20..] run function eivar:mob/back
execute positioned -95 0 -50 as @e[tag=sp52,distance=20..] run function eivar:mob/back
execute positioned 105 0 15 as @e[tag=sp53,distance=20..] run function eivar:mob/back
execute positioned -60 0 -135 as @e[tag=sp54,distance=20..] run function eivar:mob/back
execute positioned 130 0 -100 as @e[tag=sp55,distance=20..] run function eivar:mob/back
execute positioned 75 0 -135 as @e[tag=sp56,distance=20..] run function eivar:mob/back
execute positioned 118 0 130 as @e[tag=add_rook,tag=!totem,distance=30..] run function eivar:mob/back
execute positioned -140 0 105 as @e[tag=add_morra,tag=!totem,distance=30..] run function eivar:mob/back
execute positioned -155 0 -60 as @e[tag=add_bog,tag=!totem,distance=30..] run function eivar:mob/back
execute positioned 155 0 -30 as @e[tag=add_stone,tag=!totem,distance=30..] run function eivar:mob/back
execute positioned -115 0 -160 as @e[tag=add_selga,tag=!totem,distance=30..] run function eivar:mob/back
execute positioned 135 0 -155 as @e[tag=add_tyrant,tag=!totem,distance=30..] run function eivar:mob/back
execute positioned 0 -20 -160 as @e[tag=add_king,tag=!totem,distance=30..] run function eivar:mob/back
execute positioned -68 0 149 as @e[tag=add_straw_king,tag=!totem,distance=30..] run function eivar:mob/back
execute positioned 59 0 147 as @e[tag=add_fang,tag=!totem,distance=30..] run function eivar:mob/back
execute positioned -144 0 34 as @e[tag=add_rena,tag=!totem,distance=30..] run function eivar:mob/back
execute positioned 152 0 84 as @e[tag=add_shepherd,tag=!totem,distance=30..] run function eivar:mob/back
execute positioned 152 0 -65 as @e[tag=add_arkh,tag=!totem,distance=30..] run function eivar:mob/back
execute positioned 150 0 145 as @e[tag=add_mirror,tag=!totem,distance=30..] run function eivar:mob/back
execute positioned -150 0 155 as @e[tag=add_shaman,tag=!totem,distance=30..] run function eivar:mob/back
execute positioned 155 0 50 as @e[tag=add_plague,tag=!totem,distance=30..] run function eivar:mob/back
execute positioned -150 0 -95 as @e[tag=add_thunder,tag=!totem,distance=30..] run function eivar:mob/back
execute positioned -156 0 -156 as @e[tag=add_baroness,tag=!totem,distance=30..] unless entity @e[tag=b_baroness,tag=p2] run function eivar:mob/back
execute positioned -156 -30 -156 as @e[tag=add_baroness,tag=!totem,distance=30..] if entity @e[tag=b_baroness,tag=p2] run function eivar:mob/back
execute as @e[tag=mob,tag=!totem,scores={eng=1..}] at @s run function eivar:abuse/sec
execute as @a[scores={init=1}] at @s run function eivar:heal/regen
execute as @a[scores={init=1}] run scoreboard players operation @s vbud = @s hpm
execute as @a[scores={init=1}] run scoreboard players operation @s vbud *= #5 mx
execute as @a[scores={init=1}] run scoreboard players operation @s vbud /= #100 mx
execute at @a as @e[tag=mob,tag=!totem,distance=..32] at @s run function eivar:mob/gap
execute as @e[type=vindicator,tag=mob,tag=!slowed] run function eivar:mob/slow_vindicator
execute as @e[type=pillager,tag=mob,tag=!slowed] run function eivar:mob/slow_pillager
execute as @e[type=spider,tag=mob,tag=!slowed] run function eivar:mob/slow_spider
execute as @e[type=cave_spider,tag=mob,tag=!slowed] run function eivar:mob/slow_cave_spider
execute as @e[tag=mob,tag=!boss,tag=!totem,tag=!r12] run function eivar:mob/range
execute unless score #dnpc bcd matches 2 positioned 7.5 0 133.5 if entity @a[distance=..24] if loaded ~ ~ ~ run function eivar:drops/spawn
execute as @e[type=spider,tag=mob,tag=!venomup] run function eivar:mob/sp20
execute as @e[type=cave_spider,tag=mob,tag=!venomup] run function eivar:mob/sp20
scoreboard players add @e[tag=mob,tag=!boss,tag=!totem] calm 1
execute as @e[tag=mob,tag=!boss,tag=!totem,scores={calm=10..}] at @s run function eivar:mob/calm
execute as @e[tag=mob,tag=!boss,tag=!totem] at @s run function eivar:trait/run
execute if entity @a run scoreboard players add #cht bcd 1
execute if score #cht bcd matches 600.. run function eivar:chest/move
execute unless score #castle bcd matches 1 if entity @a run function eivar:castle/start
execute as @e[tag=b_rook,limit=1] at @s if entity @a[distance=..16,gamemode=!spectator,gamemode=!creative] run function eivar:bs/rook
execute as @e[tag=b_straw_king,limit=1] at @s if entity @a[distance=..16,gamemode=!spectator,gamemode=!creative] run function eivar:bs/straw_king
execute as @e[tag=b_morra,limit=1] at @s if entity @a[distance=..16,gamemode=!spectator,gamemode=!creative] run function eivar:bs/morra
execute as @e[tag=b_mirror,limit=1] at @s if entity @a[distance=..16,gamemode=!spectator,gamemode=!creative] run function eivar:bs/mirror
execute as @e[tag=b_fang,limit=1] at @s if entity @a[distance=..16,gamemode=!spectator,gamemode=!creative] run function eivar:bs/fang
execute as @e[tag=b_rena,limit=1] at @s if entity @a[distance=..16,gamemode=!spectator,gamemode=!creative] run function eivar:bs/rena
execute as @e[tag=b_bog,limit=1] at @s if entity @a[distance=..16,gamemode=!spectator,gamemode=!creative] run function eivar:bs/bog
execute as @e[tag=b_shaman,limit=1] at @s if entity @a[distance=..16,gamemode=!spectator,gamemode=!creative] run function eivar:bs/shaman
execute as @e[tag=b_stone,limit=1] at @s if entity @a[distance=..16,gamemode=!spectator,gamemode=!creative] run function eivar:bs/stone
execute as @e[tag=b_shepherd,limit=1] at @s if entity @a[distance=..16,gamemode=!spectator,gamemode=!creative] run function eivar:bs/shepherd
execute as @e[tag=b_plague,limit=1] at @s if entity @a[distance=..16,gamemode=!spectator,gamemode=!creative] run function eivar:bs/plague
execute as @e[tag=b_selga,limit=1] at @s if entity @a[distance=..16,gamemode=!spectator,gamemode=!creative] run function eivar:bs/selga
execute as @e[tag=b_thunder,limit=1] at @s if entity @a[distance=..16,gamemode=!spectator,gamemode=!creative] run function eivar:bs/thunder
execute as @e[tag=b_tyrant,limit=1] at @s if entity @a[distance=..16,gamemode=!spectator,gamemode=!creative] run function eivar:bs/tyrant
execute as @e[tag=b_king,limit=1] at @s if entity @a[distance=..16,gamemode=!spectator,gamemode=!creative] run function eivar:bs/king
execute as @e[tag=b_arkh,limit=1] at @s if entity @a[distance=..16,gamemode=!spectator,gamemode=!creative] run function eivar:bs/arkh
execute positioned 268 0 0 as @e[tag=sp57,tag=!totem,distance=20..] run function eivar:mob/back
execute positioned 332 0 18 as @e[tag=sp58,tag=!totem,distance=20..] run function eivar:mob/back
execute positioned 302 0 -34 as @e[tag=sp59,tag=!totem,distance=20..] run function eivar:mob/back
execute positioned 2604 0 2304 run function eivar:ch2/tick
execute as @a run scoreboard players enable @s alvl
execute as @a run scoreboard players enable @s agive
execute as @a run scoreboard players enable @s asword
