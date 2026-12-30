tellraw @a ["",{"text":"Loading Fireworks...","color":"green"}]
scoreboard objectives add Feuerwerk dummy
scoreboard objectives add FeuerwerkTicks dummy
scoreboard objectives add poi_before_outpost dummy
scoreboard objectives add poi_steg dummy
scoreboard objectives add poi_on_top_outpost dummy
scoreboard objectives add poi_cut_scene dummy
scoreboard objectives add poi_bridge dummy
scoreboard objectives add poi_show dummy
scoreboard objectives add outpost_show dummy
scoreboard players set timer Feuerwerk 0
scoreboard players set ticks FeuerwerkTicks 0
# ticks between two rockets of one rocket_* function (48 = 2.4 s)
scoreboard players set interval FeuerwerkTicks 48
scoreboard objectives add FeuerwerkAnzeige dummy "Feuerwerk"
scoreboard players set timer FeuerwerkAnzeige 2
scoreboard players set ticks FeuerwerkAnzeige 1
scoreboard objectives setdisplay sidebar FeuerwerkAnzeige

tellraw @a ["",{"text":"done","color":"green"}]
