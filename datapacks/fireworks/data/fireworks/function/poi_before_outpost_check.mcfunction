# runs every tick: fires once after a player stayed 5 s (100 ticks) within 10 blocks of 1760 72 545
execute in minecraft:overworld positioned 1760 72 545 run tag @a[distance=..10] add near_before_outpost
scoreboard players add @a[tag=near_before_outpost] poi_before_outpost 1
scoreboard players reset @a[tag=!near_before_outpost] poi_before_outpost
execute as @a[scores={poi_before_outpost=100}] at @s run function fireworks:poi_before_outpost_fire
tag @a remove near_before_outpost
