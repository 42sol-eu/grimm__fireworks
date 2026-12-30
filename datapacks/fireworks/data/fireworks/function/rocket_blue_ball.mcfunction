# first rocket 9.75 s after a player arrives, then every 'interval' ticks
execute unless entity @a[distance=..10] run scoreboard players set wait_rocket_blue_ball FeuerwerkTicks 0
execute if entity @a[distance=..10] run scoreboard players add wait_rocket_blue_ball FeuerwerkTicks 1
execute if score wait_rocket_blue_ball FeuerwerkTicks matches 195 run summon firework_rocket ~ ~5 ~ {LifeTime:45,FireworksItem:{id:firework_rocket,count:1,components:{fireworks:{flight_duration:1,explosions:[{shape:"small_ball",has_twinkle:0,has_trail:0,colors:[I;2437522],fade_colors:[I;6719955]}]}}}}
execute if score wait_rocket_blue_ball FeuerwerkTicks matches 195.. run scoreboard players operation wait_rocket_blue_ball FeuerwerkTicks -= interval FeuerwerkTicks
