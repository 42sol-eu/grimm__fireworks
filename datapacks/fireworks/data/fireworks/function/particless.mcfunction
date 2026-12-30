
# Make it spin
execute as @e[type=armor_stand,tag=particles_rotation] unless block ~ ~ ~ barrier run execute as @e[type=armor_stand,tag=particles_rotation] at @s run tp @s ~ ~ ~ ~15 ~
# Make it tp up
execute as @e[type=armor_stand,tag=particles_rotation] unless block ~ ~ ~ barrier run execute as @e[type=armor_stand,tag=particles_rotation] at @s run tp @s ~ ~0.1 ~
# add particles
execute as @e[type=armor_stand,tag=particles_rotation] unless block ~ ~ ~ barrier run execute as @e[type=armor_stand,tag=particles_rotation] at @s run particle flame ^ ^ ^5 0.1 0.1 0.1 0 10 force @a
# kill armorstand
execute as @e[type=minecraft:armor_stand,tag=particles_rotation] at @s run execute if entity @e[type=minecraft:armor_stand,tag=particles_rotation_killer,distance=..3] run kill @e[type=minecraft:armor_stand,distance=..3]