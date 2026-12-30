# first rocket 5.25 s after a player arrives, then every 'interval' ticks
execute unless entity @a[distance=..10] run scoreboard players set wait_rocket_yellow_creeper_2 FeuerwerkTicks 0
execute if entity @a[distance=..10] run scoreboard players add wait_rocket_yellow_creeper_2 FeuerwerkTicks 1
execute if score wait_rocket_yellow_creeper_2 FeuerwerkTicks matches 105 run summon firework_rocket ~ ~5 ~ {LifeTime:45,FireworksItem:{id:firework_rocket,count:1,components:{fireworks:{flight_duration:2,explosions:[{shape:"creeper",colors:[I;16776960],fade_colors:[I;16777130],has_twinkle:0,has_trail:0}]}}}}
execute if score wait_rocket_yellow_creeper_2 FeuerwerkTicks matches 105.. run scoreboard players operation wait_rocket_yellow_creeper_2 FeuerwerkTicks -= interval FeuerwerkTicks
