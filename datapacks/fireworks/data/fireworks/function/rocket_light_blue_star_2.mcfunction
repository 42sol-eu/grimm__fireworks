# first rocket 3.80 s after a player arrives, then every 'interval' ticks
execute unless entity @a[distance=..10] run scoreboard players set wait_rocket_light_blue_star_2 FeuerwerkTicks 0
execute if entity @a[distance=..10] run scoreboard players add wait_rocket_light_blue_star_2 FeuerwerkTicks 1
execute if score wait_rocket_light_blue_star_2 FeuerwerkTicks matches 76 run summon firework_rocket ~ ~5 ~ {LifeTime:45,FireworksItem:{id:firework_rocket,count:1,components:{fireworks:{flight_duration:2,explosions:[{shape:"star",colors:[I;11393254],fade_colors:[I;11591910],has_twinkle:0,has_trail:0}]}}}}
execute if score wait_rocket_light_blue_star_2 FeuerwerkTicks matches 76.. run scoreboard players operation wait_rocket_light_blue_star_2 FeuerwerkTicks -= interval FeuerwerkTicks
