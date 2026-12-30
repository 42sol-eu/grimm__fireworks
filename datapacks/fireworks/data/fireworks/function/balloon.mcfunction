# summon armorstand
summon armor_stand ~ ~2 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,PersistenceRequired:1b,Tags:["balloons_stand"]}
# summon block_display
summon block_display ~ ~2 ~ {NoGravity:1b,Tags:["balloon"],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.75f,0.75f,0.75f]},block_state:{Name:"minecraft:shroomlight"}}
# summon 2nd armorstand
execute as @e[tag=balloons_stand] run summon armor_stand ~ ~113 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,PersistenceRequired:1b,Tags:["ballon_killer"]}
