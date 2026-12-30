# summon end_crystal
summon end_crystal ~ ~ ~ {ShowBottom:0b,Tags:["crystal_balloon"]}
# summon armorstand
summon armor_stand ~ ~ ~ {Silent:1b,Invulnerable:1b,Invisible:1b,PersistenceRequired:1b,Tags:["particles_rotation_crystal_balloon"]}
# summon 2nd armorstand
execute as @e[tag=particles_rotation_crystal_balloon] run summon armor_stand ~ ~100 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,PersistenceRequired:1b,Tags:["particles_rotation_killer_crystal_balloon"]}
