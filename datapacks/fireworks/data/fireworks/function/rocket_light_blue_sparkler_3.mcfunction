# first rocket 8.15 s after a player arrives, then every 'interval' ticks
execute unless entity @a[distance=..10] run scoreboard players set wait_rocket_light_blue_sparkler_3 FeuerwerkTicks 0
execute if entity @a[distance=..10] run scoreboard players add wait_rocket_light_blue_sparkler_3 FeuerwerkTicks 1
execute if score wait_rocket_light_blue_sparkler_3 FeuerwerkTicks matches 163 run summon firework_rocket ~ ~5 ~ {LifeTime:45,FireworksItem:{id:firework_rocket,count:1,components:{fireworks:{flight_duration:3,explosions:[{shape:"sparkler",colors:[I;11393254],fade_colors:[I;11591910],has_twinkle:0,has_trail:0}]}}}}
execute if score wait_rocket_light_blue_sparkler_3 FeuerwerkTicks matches 163.. run scoreboard players operation wait_rocket_light_blue_sparkler_3 FeuerwerkTicks -= interval FeuerwerkTicks
