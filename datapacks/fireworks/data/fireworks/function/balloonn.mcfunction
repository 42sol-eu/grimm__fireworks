# make armorstand spin around
execute as @e[type=armor_stand,tag=balloons_stand] at @s run tp @s ~ ~ ~ ~15 ~
# Make it tp up
execute as @e[type=armor_stand,tag=balloons_stand] at @s run tp @s ~ ~0.1 ~
# add particles 
execute as @e[type=armor_stand,tag=balloons_stand] at @s run particle flame ^ ^ ^1 0.1 0.1 0.1 0 2 force @a
# tp block_display to armorstand
execute as @e[tag=balloon] run tp @s @n[tag=balloons_stand]
# kill all entities
execute as @e[type=minecraft:armor_stand,tag=balloon_killer] at @s run execute if entity @e[type=minecraft:armor_stand,tag=balloon_stand,distance=..3] run kill @e[type=minecraft:armor_stand,distance=..3]