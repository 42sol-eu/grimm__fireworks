
# first rocket 8.30 s after a player arrives, then every 'interval' ticks
execute unless entity @a[distance=..10] run scoreboard players set wait_rocket_mc01 FeuerwerkTicks 0
execute if entity @a[distance=..10] run scoreboard players add wait_rocket_mc01 FeuerwerkTicks 1
execute if score wait_rocket_mc01 FeuerwerkTicks matches 166 run summon firework_rocket ~5 ~20 ~ {CustomNameVisible:1b,Life:10,LifeTime:10,Passengers:[{id:"minecraft:shulker_bullet"}],CustomName:{"bold":true,"color":"black","italic":true,"shadow_color":1680550699,"text":"Böller","underlined":true},FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"star",has_twinkle:true,has_trail:true,colors:[I;4051711,3387606,3254476,2258575,1926522,1727086,1594470],fade_colors:[I;8070399,7414251,6758102,6430156,6430156,6298823,5511341]}]}}}}
execute if score wait_rocket_mc01 FeuerwerkTicks matches 166.. run scoreboard players operation wait_rocket_mc01 FeuerwerkTicks -= interval FeuerwerkTicks
