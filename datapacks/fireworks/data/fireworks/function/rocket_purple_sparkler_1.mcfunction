# first rocket 6.35 s after a player arrives, then every 'interval' ticks
execute unless entity @a[distance=..10] run scoreboard players set wait_rocket_purple_sparkler_1 FeuerwerkTicks 0
execute if entity @a[distance=..10] run scoreboard players add wait_rocket_purple_sparkler_1 FeuerwerkTicks 1
execute if score wait_rocket_purple_sparkler_1 FeuerwerkTicks matches 127 run summon firework_rocket ~ ~5 ~ {LifeTime:45,FireworksItem:{id:firework_rocket,count:1,components:{fireworks:{flight_duration:1,explosions:[{shape:"sparkler",colors:[I;8388736],fade_colors:[I;15114495],has_twinkle:0,has_trail:0}]}}}}
execute if score wait_rocket_purple_sparkler_1 FeuerwerkTicks matches 127.. run scoreboard players operation wait_rocket_purple_sparkler_1 FeuerwerkTicks -= interval FeuerwerkTicks
