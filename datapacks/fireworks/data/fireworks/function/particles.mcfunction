# Invisible Armorstand summon
summon armor_stand ~ ~ ~ {Silent:1b,Invulnerable:1b,Invisible:1b,PersistenceRequired:1b,Tags:["particles_rotation"]}
# summon 2nd armorstand
execute as @e[tag=particles_rotation] run summon armor_stand ~ ~13 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,PersistenceRequired:1b,Tags:["particles_rotation_killer"]}
