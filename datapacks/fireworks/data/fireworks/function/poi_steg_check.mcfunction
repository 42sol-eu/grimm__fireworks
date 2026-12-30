# runs every tick: fires once after a player stayed 5 s (100 ticks) within 10 blocks of 1691 64 319
execute in minecraft:overworld positioned 1691 64 319 run tag @a[distance=..10] add near_steg
scoreboard players add @a[tag=near_steg] poi_steg 1
scoreboard players reset @a[tag=!near_steg] poi_steg
execute as @a[scores={poi_steg=100}] at @s run function fireworks:poi_steg_fire
tag @a remove near_steg
