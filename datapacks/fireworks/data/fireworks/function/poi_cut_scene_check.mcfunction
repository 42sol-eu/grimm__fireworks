# runs every tick: fires once after a player stayed 5 s (100 ticks) within 10 blocks of 1785 83 730
execute in minecraft:overworld positioned 1785 83 730 run tag @a[distance=..10] add near_cut_scene
scoreboard players add @a[tag=near_cut_scene] poi_cut_scene 1
scoreboard players reset @a[tag=!near_cut_scene] poi_cut_scene
execute as @a[scores={poi_cut_scene=100}] at @s run function fireworks:poi_cut_scene_fire
tag @a remove near_cut_scene
