# first rocket 4.50 s after a player arrives, then every 'interval' ticks
execute unless entity @a[distance=..10] run scoreboard players set wait_rocket_blue_burst_2 FeuerwerkTicks 0
execute if entity @a[distance=..10] run scoreboard players add wait_rocket_blue_burst_2 FeuerwerkTicks 1
execute if score wait_rocket_blue_burst_2 FeuerwerkTicks matches 90 run summon firework_rocket ~ ~5 ~ {LifeTime:45,FireworksItem:{id:firework_rocket,count:1,components:{fireworks:{flight_duration:2,explosions:[{shape:"burst",has_twinkle:0,has_trail:0,colors:[I;2437522],fade_colors:[I;14544639]}]}}}}
execute if score wait_rocket_blue_burst_2 FeuerwerkTicks matches 90.. run scoreboard players operation wait_rocket_blue_burst_2 FeuerwerkTicks -= interval FeuerwerkTicks
