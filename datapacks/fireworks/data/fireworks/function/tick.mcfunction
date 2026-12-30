# timer counts up by 1 every 10 s (200 ticks)
scoreboard players add ticks FeuerwerkTicks 1
execute if score ticks FeuerwerkTicks matches 200.. run scoreboard players add timer Feuerwerk 1
execute if score ticks FeuerwerkTicks matches 200.. run scoreboard players set ticks FeuerwerkTicks 0

# show timer and ticks on the sidebar
execute store result storage fireworks:display timer int 1 run scoreboard players get timer Feuerwerk
execute store result storage fireworks:display ticks int 1 run scoreboard players get ticks FeuerwerkTicks
function fireworks:display with storage fireworks:display

# proximity triggers
function fireworks:poi_before_outpost_check
function fireworks:poi_steg_check
function fireworks:poi_on_top_outpost_check
function fireworks:poi_cut_scene_check
function fireworks:poi_bridge_check
execute as @e[type=marker,tag=poi_show] at @s run function fireworks:poi_show_tick
