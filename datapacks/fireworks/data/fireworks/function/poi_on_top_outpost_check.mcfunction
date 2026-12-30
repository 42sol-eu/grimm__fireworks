# runs every tick: fires once after a player stayed 5 s (100 ticks) within 10 blocks of 1770 92 538
execute in minecraft:overworld positioned 1770 92 538 run tag @a[distance=..10] add near_on_top_outpost
scoreboard players add @a[tag=near_on_top_outpost] poi_on_top_outpost 1
scoreboard players reset @a[tag=!near_on_top_outpost] poi_on_top_outpost
execute as @a[scores={poi_on_top_outpost=100}] at @s run function fireworks:poi_on_top_outpost_fire
tag @a remove near_on_top_outpost
