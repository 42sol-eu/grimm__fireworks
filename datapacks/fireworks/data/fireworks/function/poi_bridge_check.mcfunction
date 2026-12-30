# runs every tick: fires once after a player stayed 5 s (100 ticks) within 10 blocks of 1833 69 659
execute in minecraft:overworld positioned 1833 69 659 run tag @a[distance=..10] add near_bridge
scoreboard players add @a[tag=near_bridge] poi_bridge 1
scoreboard players reset @a[tag=!near_bridge] poi_bridge
execute as @a[scores={poi_bridge=100}] at @s run function fireworks:poi_bridge_fire
tag @a remove near_bridge
