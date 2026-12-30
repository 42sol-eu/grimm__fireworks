# particles for player
execute if score world transition_cutscene_26_27_timer matches 1..400 run execute at @a[tag=recorder_transition_cutscene] run particle end_rod ~ ~-0.5 ~ 0.25 0.25 0.25 0 10 force @a
execute if score world transition_cutscene_26_27_timer matches 1..400 run execute at @a[tag=recorder_transition_cutscene] run particle glow ~ ~-0.5 ~ 0.25 0.25 0.25 0 5 force @a
execute if score world transition_cutscene_26_27_timer matches 360 run execute at @a[tag=recorder_transition_cutscene] run particle firefly ~ ~-0.5 ~ 20 20 20 0 1000 force @a
execute if score world transition_cutscene_26_27_timer matches 1..400 run execute at @a[tag=recorder_transition_cutscene] run particle glow ~2 ~ ~ 0.25 0.25 0.25 0 1 force @a
execute if score world transition_cutscene_26_27_timer matches 1..400 run execute at @a[tag=recorder_transition_cutscene] run particle end_rod ~2 ~ ~ 0.25 0.25 0.25 0 1 force @a
execute if score world transition_cutscene_26_27_timer matches 1..400 run execute at @a[tag=recorder_transition_cutscene] run particle glow ~ ~ ~2 0.25 0.25 0.25 0 1 force @a
execute if score world transition_cutscene_26_27_timer matches 1..400 run execute at @a[tag=recorder_transition_cutscene] run particle end_rod ~ ~ ~2 0.25 0.25 0.25 0 1 force @a
execute if score world transition_cutscene_26_27_timer matches 1..400 run execute at @a[tag=recorder_transition_cutscene] run particle glow ~-2 ~ ~ 0.25 0.25 0.25 0 1 force @a
execute if score world transition_cutscene_26_27_timer matches 1..400 run execute at @a[tag=recorder_transition_cutscene] run particle end_rod ~-2 ~ ~ 0.25 0.25 0.25 0 1 force @a
execute if score world transition_cutscene_26_27_timer matches 1..400 run execute at @a[tag=recorder_transition_cutscene] run particle glow ~ ~ ~-2 0.25 0.25 0.25 0 1 force @a
execute if score world transition_cutscene_26_27_timer matches 1..400 run execute at @a[tag=recorder_transition_cutscene] run particle end_rod ~ ~ ~-2 0.25 0.25 0.25 0 1 force @a
execute if score world transition_cutscene_26_27_timer matches 1..400 run execute at @a[tag=recorder_transition_cutscene] run particle glow ~-2 ~ ~-2 0.25 0.25 0.25 0 1 force @a
execute if score world transition_cutscene_26_27_timer matches 1..400 run execute at @a[tag=recorder_transition_cutscene] run particle end_rod ~-2 ~ ~-2 0.25 0.25 0.25 0 1 force @a
execute if score world transition_cutscene_26_27_timer matches 1..400 run execute at @a[tag=recorder_transition_cutscene] run particle glow ~2 ~ ~-2 0.25 0.25 0.25 0 1 force @a
execute if score world transition_cutscene_26_27_timer matches 1..400 run execute at @a[tag=recorder_transition_cutscene] run particle end_rod ~2 ~ ~-2 0.25 0.25 0.25 0 1 force @a
execute if score world transition_cutscene_26_27_timer matches 1..400 run execute at @a[tag=recorder_transition_cutscene] run particle glow ~2 ~ ~2 0.25 0.25 0.25 0 1 force @a
execute if score world transition_cutscene_26_27_timer matches 1..400 run execute at @a[tag=recorder_transition_cutscene] run particle end_rod ~2 ~ ~2 0.25 0.25 0.25 0 1 force @a
execute if score world transition_cutscene_26_27_timer matches 1..400 run execute at @a[tag=recorder_transition_cutscene] run particle glow ~-2 ~ ~2 0.25 0.25 0.25 0 1 force @a
execute if score world transition_cutscene_26_27_timer matches 1..400 run execute at @a[tag=recorder_transition_cutscene] run particle end_rod ~-2 ~ ~2 0.25 0.25 0.25 0 1 force @a
# give levitation
execute if score world transition_cutscene_26_27_timer matches 1 run execute as @a[tag=recorder_transition_cutscene] run effect give @s levitation 20 2 false
# camera distance up_scale
execute if score world transition_cutscene_26_27_timer matches 2 run attribute @p[tag=recorder_transition_cutscene] camera_distance base set 10
# summon armorstand
execute if score world transition_cutscene_26_27_timer matches 3 run execute at @p[tag=recorder_transition_cutscene] run summon armor_stand ~ ~10 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,Tags:["particle_ring"]}
# add spin
execute as @e[type=armor_stand,tag=particle_ring] at @s run tp @s ~ ~ ~ ~20 ~
# add particles
execute if score world transition_cutscene_26_27_timer matches 0..100 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle end_rod ^ ^ ^5 0.1 0.1 0.1 0 10 force @a
execute if score world transition_cutscene_26_27_timer matches 0..100 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle enchant ^ ^ ^5 0.1 0.1 0.1 0 50 force @a
# remove armorstand
execute if score world transition_cutscene_26_27_timer matches 100 run execute as @e[type=armor_stand,tag=particle_ring] run kill @s

# summon armorstand 2
execute if score world transition_cutscene_26_27_timer matches 101 run execute at @p[tag=recorder_transition_cutscene] run summon armor_stand ~ ~4 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,Tags:["particle_ring"]}
# add particles
execute if score world transition_cutscene_26_27_timer matches 101..120 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle end_rod ^ ^ ^3 0.1 0.1 0.1 0 10 force @a
execute if score world transition_cutscene_26_27_timer matches 101..120 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle cloud ^ ^ ^3 0.1 0.1 0.1 0 50 force @a
# remove armorstand
execute if score world transition_cutscene_26_27_timer matches 120 run execute as @e[type=armor_stand,tag=particle_ring] run kill @s

# summon armorstand 3
execute if score world transition_cutscene_26_27_timer matches 121 run execute at @p[tag=recorder_transition_cutscene] run summon armor_stand ~ ~4 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,Tags:["particle_ring"]}
# add particles
execute if score world transition_cutscene_26_27_timer matches 121..150 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle end_rod ^ ^ ^2 0.1 0.1 0.1 0 10 force @a
execute if score world transition_cutscene_26_27_timer matches 121..150 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle item_cobweb ^ ^ ^2 0.1 0.1 0.1 0 50 force @a
# remove armorstand
execute if score world transition_cutscene_26_27_timer matches 150 run execute as @e[type=armor_stand,tag=particle_ring] run kill @s

# summon armorstand 4
execute if score world transition_cutscene_26_27_timer matches 151 run execute at @p[tag=recorder_transition_cutscene] run summon armor_stand ~ ~4 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,Tags:["particle_ring"]}
# add particles
execute if score world transition_cutscene_26_27_timer matches 151..180 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle end_rod ^ ^ ^3 0.1 0.1 0.1 0 10 force @a
execute if score world transition_cutscene_26_27_timer matches 151..180 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle firefly ^ ^ ^3 0.1 0.1 0.1 0 50 force @a
# remove armorstand
execute if score world transition_cutscene_26_27_timer matches 180 run execute as @e[type=armor_stand,tag=particle_ring] run kill @s

# summon armorstand 5
execute if score world transition_cutscene_26_27_timer matches 181 run execute at @p[tag=recorder_transition_cutscene] run summon armor_stand ~ ~4 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,Tags:["particle_ring"]}
# add particles
execute if score world transition_cutscene_26_27_timer matches 181..200 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle end_rod ^ ^ ^3 0.1 0.1 0.1 0 20 force @a
execute if score world transition_cutscene_26_27_timer matches 181..200 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle firefly ^ ^ ^3 0.1 0.1 0.1 0 100 force @a
# remove armorstand
execute if score world transition_cutscene_26_27_timer matches 200 run execute as @e[type=armor_stand,tag=particle_ring] run kill @s

# summon armorstand 6
execute if score world transition_cutscene_26_27_timer matches 201 run execute at @p[tag=recorder_transition_cutscene] run summon armor_stand ~ ~4 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,Tags:["particle_ring"]}
# add particles
execute if score world transition_cutscene_26_27_timer matches 201..220 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle end_rod ^ ^ ^3 0.1 0.1 0.1 0 20 force @a
execute if score world transition_cutscene_26_27_timer matches 201..220 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle firefly ^ ^ ^3 0.1 0.1 0.1 0 100 force @a
# remove armorstand
execute if score world transition_cutscene_26_27_timer matches 220 run execute as @e[type=armor_stand,tag=particle_ring] run kill @s

# summon armorstand 7
execute if score world transition_cutscene_26_27_timer matches 221 run execute at @p[tag=recorder_transition_cutscene] run summon armor_stand ~ ~4 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,Tags:["particle_ring"]}
# add particles
execute if score world transition_cutscene_26_27_timer matches 221..240 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle end_rod ^ ^ ^3 0.1 0.1 0.1 0 20 force @a
execute if score world transition_cutscene_26_27_timer matches 221..240 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle firefly ^ ^ ^3 0.1 0.1 0.1 0 100 force @a
# remove armorstand
execute if score world transition_cutscene_26_27_timer matches 240 run execute as @e[type=armor_stand,tag=particle_ring] run kill @s

# summon armorstand 8
execute if score world transition_cutscene_26_27_timer matches 241 run execute at @p[tag=recorder_transition_cutscene] run summon armor_stand ~ ~4 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,Tags:["particle_ring"]}
# add particles
execute if score world transition_cutscene_26_27_timer matches 241..260 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle end_rod ^ ^ ^3 0.1 0.1 0.1 0 20 force @a
execute if score world transition_cutscene_26_27_timer matches 241..260 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle firefly ^ ^ ^3 0.1 0.1 0.1 0 100 force @a
# remove armorstand
execute if score world transition_cutscene_26_27_timer matches 260 run execute as @e[type=armor_stand,tag=particle_ring] run kill @s

# summon armorstand 9
execute if score world transition_cutscene_26_27_timer matches 261 run execute at @p[tag=recorder_transition_cutscene] run summon armor_stand ~ ~4 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,Tags:["particle_ring"]}
# add particles
execute if score world transition_cutscene_26_27_timer matches 261..280 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle item_cobweb ^ ^ ^3 0.1 0.1 0.1 0 20 force @a
execute if score world transition_cutscene_26_27_timer matches 261..280 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle firefly ^ ^ ^3 0.1 0.1 0.1 0 100 force @a
# remove armorstand
execute if score world transition_cutscene_26_27_timer matches 280 run execute as @e[type=armor_stand,tag=particle_ring] run kill @s

# summon armorstand 9
execute if score world transition_cutscene_26_27_timer matches 281 run execute at @p[tag=recorder_transition_cutscene] run summon armor_stand ~ ~4 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,Tags:["particle_ring"]}
# add particles
execute if score world transition_cutscene_26_27_timer matches 281..300 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle item_snowball ^ ^ ^3 0.1 0.1 0.1 0 20 force @a
execute if score world transition_cutscene_26_27_timer matches 281..300 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle firefly ^ ^ ^3 0.1 0.1 0.1 0 100 force @a
# remove armorstand
execute if score world transition_cutscene_26_27_timer matches 300 run execute as @e[type=armor_stand,tag=particle_ring] run kill @s

# summon armorstand 10
execute if score world transition_cutscene_26_27_timer matches 301 run execute at @p[tag=recorder_transition_cutscene] run summon armor_stand ~ ~4 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,Tags:["particle_ring"]}
# add particles
execute if score world transition_cutscene_26_27_timer matches 301..320 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle end_rod ^ ^ ^4 0.1 0.1 0.1 0 20 force @a
execute if score world transition_cutscene_26_27_timer matches 301..320 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle firefly ^ ^ ^4 0.1 0.1 0.1 0 100 force @a
# remove armorstand
execute if score world transition_cutscene_26_27_timer matches 320 run execute as @e[type=armor_stand,tag=particle_ring] run kill @s

# summon armorstand 11
execute if score world transition_cutscene_26_27_timer matches 321 run execute at @p[tag=recorder_transition_cutscene] run summon armor_stand ~ ~4 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,Tags:["particle_ring"]}
# add particles
execute if score world transition_cutscene_26_27_timer matches 321..340 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle item_cobweb ^ ^ ^3 0.1 0.1 0.1 0 20 force @a
execute if score world transition_cutscene_26_27_timer matches 321..340 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle firefly ^ ^ ^3 0.1 0.1 0.1 0 100 force @a
# remove armorstand
execute if score world transition_cutscene_26_27_timer matches 340 run execute as @e[type=armor_stand,tag=particle_ring] run kill @s

# summon armorstand 12
execute if score world transition_cutscene_26_27_timer matches 341 run execute at @p[tag=recorder_transition_cutscene] run summon armor_stand ~ ~4 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,Tags:["particle_ring"]}
# add particles
execute if score world transition_cutscene_26_27_timer matches 341..360 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle item_cobweb ^ ^ ^2 0.1 0.1 0.1 0 20 force @a
execute if score world transition_cutscene_26_27_timer matches 341..360 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle end_rod ^ ^ ^2 0.1 0.1 0.1 0 100 force @a
# remove armorstand
execute if score world transition_cutscene_26_27_timer matches 360 run execute as @e[type=armor_stand,tag=particle_ring] run kill @s

# summon armorstand 13
execute if score world transition_cutscene_26_27_timer matches 361 run execute at @p[tag=recorder_transition_cutscene] run summon armor_stand ~ ~4 ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,Tags:["particle_ring"]}
# add particles
execute if score world transition_cutscene_26_27_timer matches 361..380 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle item_snowball ^ ^ ^2 0.1 0.1 0.1 0 20 force @a
execute if score world transition_cutscene_26_27_timer matches 361..380 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle end_rod ^ ^ ^2 0.1 0.1 0.1 0 100 force @a
# remove armorstand
execute if score world transition_cutscene_26_27_timer matches 380 run execute as @e[type=armor_stand,tag=particle_ring] run kill @s

execute if score world transition_cutscene_26_27_timer matches 121..150 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle end_rod ^ ^ ^8 0.1 0.1 0.1 0 10 force @a
execute if score world transition_cutscene_26_27_timer matches 121..150 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle item_cobweb ^ ^ ^8 0.1 0.1 0.1 0 50 force @a

execute if score world transition_cutscene_26_27_timer matches 181..200 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle end_rod ^ ^ ^8 0.1 0.1 0.1 0 20 force @a
execute if score world transition_cutscene_26_27_timer matches 181..200 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle firefly ^ ^ ^8 0.1 0.1 0.1 0 100 force @a

execute if score world transition_cutscene_26_27_timer matches 221..240 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle end_rod ^ ^ ^8 0.1 0.1 0.1 0 20 force @a
execute if score world transition_cutscene_26_27_timer matches 221..240 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle firefly ^ ^ ^8 0.1 0.1 0.1 0 100 force @a

execute if score world transition_cutscene_26_27_timer matches 281..300 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle item_snowball ^ ^ ^8 0.1 0.1 0.1 0 20 force @a
execute if score world transition_cutscene_26_27_timer matches 281..300 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle firefly ^ ^ ^8 0.1 0.1 0.1 0 100 force @a

execute if score world transition_cutscene_26_27_timer matches 321..340 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle item_cobweb ^ ^ ^6 0.1 0.1 0.1 0 20 force @a
execute if score world transition_cutscene_26_27_timer matches 321..340 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle firefly ^ ^ ^6 0.1 0.1 0.1 0 100 force @a

execute if score world transition_cutscene_26_27_timer matches 361..380 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle item_snowball ^ ^ ^6 0.1 0.1 0.1 0 20 force @a
execute if score world transition_cutscene_26_27_timer matches 361..380 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle end_rod ^ ^ ^6 0.1 0.1 0.1 0 100 force @a
# add levitation again
execute if score world transition_cutscene_26_27_timer matches 400 run execute at @a[tag=recorder_transition_cutscene,limit=1] run setblock ~ ~-1 ~ barrier destroy
# add coll effects
execute if score world transition_cutscene_26_27_timer matches 400 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~ ~ ~ 4 4 4 0 525 force @a
execute if score world transition_cutscene_26_27_timer matches 405 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle firefly ~ ~ ~ 4 4 4 0 225 force @a
execute if score world transition_cutscene_26_27_timer matches 410 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~ ~ ~ 4 4 4 0 425 force @a

# summon armorstand 13
execute if score world transition_cutscene_26_27_timer matches 401 run execute at @p[tag=recorder_transition_cutscene] run summon armor_stand ~ ~ ~ {NoGravity:1b,Silent:1b,Invulnerable:1b,Invisible:1b,Tags:["particle_ring"]}
# add particles
execute if score world transition_cutscene_26_27_timer matches 401..440 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle firefly ^ ^ ^6 0.1 0.1 0.1 0 20 force @a
execute if score world transition_cutscene_26_27_timer matches 401..440 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle end_rod ^ ^ ^6 0.1 0.1 0.1 0 100 force @a
# remove armorstand
execute if score world transition_cutscene_26_27_timer matches 440 run execute as @e[type=armor_stand,tag=particle_ring] run kill @s

execute if score world transition_cutscene_26_27_timer matches 401..440 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle firefly ^ ^ ^8 0.1 0.1 0.1 0 20 force @a
execute if score world transition_cutscene_26_27_timer matches 401..440 run execute as @e[type=armor_stand,tag=particle_ring] at @s run particle end_rod ^ ^ ^8 0.1 0.1 0.1 0 100 force @a

# part two start
# particle blinding
execute if score world transition_cutscene_26_27_timer matches 475..500 run execute at @p[tag=recorder_transition_cutscene] run particle flash{color:[1.000,1.000,1.000,1.00]} ~ ~ ~ 1 1 1 0 10 force @a
execute if score world transition_cutscene_26_27_timer matches 475..500 run execute at @p[tag=recorder_transition_cutscene] run particle end_rod ~ ~ ~ 1 1 1 0 250 force @a
execute if score world transition_cutscene_26_27_timer matches 475..500 run execute at @p[tag=recorder_transition_cutscene] run particle firefly ~ ~ ~ 1 1 1 0 250 force @a
execute if score world transition_cutscene_26_27_timer matches 475..500 run execute at @p[tag=recorder_transition_cutscene] run particle item_cobweb ~ ~ ~ 1 1 1 0 250 force @a
# setblock commands 
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1797 144 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1796 145 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1795 145 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1794 145 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1793 144 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1793 143 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1795 142 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1794 142 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1796 141 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1797 140 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1797 139 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1796 139 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1795 139 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1794 139 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1793 139 757 minecraft:ochre_froglight

execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1788 139 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1789 139 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1790 139 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1787 140 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1787 141 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1787 142 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1787 143 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1791 140 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1791 141 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1791 142 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1791 143 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1791 144 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1787 144 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1788 145 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1789 145 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1790 145 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1790 141 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1789 142 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1788 143 757 minecraft:ochre_froglight

execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1781 139 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1782 139 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1783 139 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1784 139 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1785 139 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1785 140 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1784 141 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1783 142 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1782 142 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1781 143 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1781 144 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1782 145 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1783 145 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1784 145 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1785 144 757 minecraft:ochre_froglight

execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1776 139 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1777 139 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1778 139 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1776 142 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1777 142 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1778 142 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1775 140 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1775 141 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1776 139 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1779 140 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1779 141 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1779 142 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1779 143 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1778 144 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1777 145 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 495 run setblock 1776 145 757 minecraft:ochre_froglight

# particles
execute if score world transition_cutscene_26_27_timer matches 615 run execute at @p[tag=recorder_transition_cutscene] run particle firefly ~ ~ ~1 10 10 10 0 1000 force @a
execute if score world transition_cutscene_26_27_timer matches 615..617 run execute at @p[tag=recorder_transition_cutscene] run particle end_rod ~ ~ ~1 3 3 3 0 100 force @a
execute if score world transition_cutscene_26_27_timer matches 615..620 run execute at @p[tag=recorder_transition_cutscene] run particle item_snowball ~ ~ ~1 4 4 4 0 100 force @a
execute if score world transition_cutscene_26_27_timer matches 615..620 run execute at @p[tag=recorder_transition_cutscene] run particle item_cobweb ~ ~ ~1 10 10 10 0 1000 force @a
execute if score world transition_cutscene_26_27_timer matches 615..625 run execute at @p[tag=recorder_transition_cutscene] run particle flash{color:[1.000,1.000,1.000,1.00]} ~ ~ ~1 1 1 1 0 10 force @a
# transform 6 into 7
execute if score world transition_cutscene_26_27_timer matches 625 run setblock 1776 139 757 minecraft:air
execute if score world transition_cutscene_26_27_timer matches 625 run setblock 1777 139 757 minecraft:air
execute if score world transition_cutscene_26_27_timer matches 625 run setblock 1778 139 757 minecraft:air
execute if score world transition_cutscene_26_27_timer matches 625 run setblock 1776 142 757 minecraft:air
execute if score world transition_cutscene_26_27_timer matches 625 run setblock 1777 142 757 minecraft:air
execute if score world transition_cutscene_26_27_timer matches 625 run setblock 1778 142 757 minecraft:air
execute if score world transition_cutscene_26_27_timer matches 625 run setblock 1775 140 757 minecraft:air
execute if score world transition_cutscene_26_27_timer matches 625 run setblock 1775 141 757 minecraft:air
execute if score world transition_cutscene_26_27_timer matches 625 run setblock 1776 139 757 minecraft:air
execute if score world transition_cutscene_26_27_timer matches 625 run setblock 1779 140 757 minecraft:air
execute if score world transition_cutscene_26_27_timer matches 625 run setblock 1779 141 757 minecraft:air
execute if score world transition_cutscene_26_27_timer matches 625 run setblock 1779 142 757 minecraft:air
execute if score world transition_cutscene_26_27_timer matches 625 run setblock 1779 143 757 minecraft:air
execute if score world transition_cutscene_26_27_timer matches 625 run setblock 1778 144 757 minecraft:air
execute if score world transition_cutscene_26_27_timer matches 625 run setblock 1777 145 757 minecraft:air
execute if score world transition_cutscene_26_27_timer matches 625 run setblock 1776 145 757 minecraft:air

execute if score world transition_cutscene_26_27_timer matches 626 run setblock 1777 141 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 626 run setblock 1777 140 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 626 run setblock 1777 139 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 626 run setblock 1776 142 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 626 run setblock 1775 144 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 626 run setblock 1775 143 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 626 run setblock 1775 145 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 626 run setblock 1776 145 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 626 run setblock 1777 145 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 626 run setblock 1778 145 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 626 run setblock 1779 145 757 minecraft:ochre_froglight
execute if score world transition_cutscene_26_27_timer matches 626 run setblock 1779 144 757 minecraft:ochre_froglight

# particles
execute if score world transition_cutscene_26_27_timer matches 626 run particle end_rod 1777 142 757 5 5 5 0 500 force @a
execute if score world transition_cutscene_26_27_timer matches 626..628 run particle glow 1777 142 757 5 5 5 0 500 force @a
execute if score world transition_cutscene_26_27_timer matches 626..630 run particle cloud 1777 142 757 5 5 5 1 250 force @a
execute if score world transition_cutscene_26_27_timer matches 629 run particle item_cobweb 1777 142 757 5 5 5 0 500 force @a
execute if score world transition_cutscene_26_27_timer matches 630 run particle item_snowball 1777 142 757 5 5 5 0 500 force @a
# more particles
execute if score world transition_cutscene_26_27_timer matches 100 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~4 ~1 ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 102 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-4 ~ ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 104 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~4 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 106 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-4 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 100 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~4 ~2 ~6 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 102 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-7 ~ ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 104 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~4 ~ ~-7 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 106 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-6 ~3 ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 140 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~4 ~ ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 142 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-4 ~3 ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 144 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~4 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 146 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-4 ~2 ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 140 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~4 ~1 ~6 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 142 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-7 ~ ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 144 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~4 ~ ~-7 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 146 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-6 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 180 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~4 ~2 ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 182 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-4 ~ ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 184 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~4 ~2 ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 186 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-4 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 180 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~4 ~ ~6 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 182 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-7 ~3 ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 184 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~4 ~ ~-7 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 186 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-6 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 220 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~4 ~1 ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 222 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-4 ~ ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 224 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~4 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 226 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-4 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 220 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~4 ~1 ~6 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 222 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-7 ~ ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 224 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~4 ~ ~-7 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 226 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-6 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 260 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~4 ~2 ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 262 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-4 ~ ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 264 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~4 ~3 ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 266 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-4 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 260 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~4 ~ ~6 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 262 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-7 ~ ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 264 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~4 ~2 ~-7 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 266 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-6 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 300 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~4 ~ ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 302 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-4 ~1 ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 304 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~4 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 306 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-4 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 300 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~4 ~1 ~6 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 302 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-7 ~ ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 304 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~4 ~ ~-7 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 306 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-6 ~3 ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 340 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~4 ~ ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 342 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-4 ~ ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 344 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~4 ~2 ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 346 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-4 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 340 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~4 ~ ~6 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 342 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-7 ~2 ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 344 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~4 ~ ~-7 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 346 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-6 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 380 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~4 ~ ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 382 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-4 ~3 ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 384 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~4 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 386 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-4 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 380 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~4 ~3 ~6 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 382 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-7 ~ ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 384 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~4 ~ ~-7 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 386 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-6 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 420 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~4 ~1 ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 422 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-4 ~ ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 424 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~4 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 426 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-4 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 420 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~4 ~1 ~6 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 422 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-7 ~ ~5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 424 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~4 ~ ~-7 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 426 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-6 ~ ~-5 0.5 0.5 0.5 0 25 force @a
execute if score world transition_cutscene_26_27_timer matches 80 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~9 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 82 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-7 ~2 ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 84 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~8 ~ ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 86 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-8 ~ ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 80 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~7 ~2 ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 82 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-9 ~ ~7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 84 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~9 ~ ~-8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 86 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-9 ~2 ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 120 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~9 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 122 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-7 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 124 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~8 ~ ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 126 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-8 ~3 ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 120 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~7 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 122 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-9 ~ ~7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 124 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~9 ~ ~-8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 126 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-9 ~3 ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 160 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~9 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 162 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-7 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 164 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~8 ~ ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 166 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-8 ~1 ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 160 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~7 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 162 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-9 ~ ~7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 164 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~9 ~ ~-8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 166 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-9 ~2 ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 200 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~9 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 202 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-7 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 204 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~8 ~ ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 206 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-8 ~2 ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 200 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~7 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 202 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-9 ~ ~7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 204 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~9 ~1 ~-8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 206 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-9 ~ ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 240 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~9 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 242 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-7 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 244 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~8 ~3 ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 246 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-8 ~ ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 240 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~7 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 242 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-9 ~ ~7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 244 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~9 ~3 ~-8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 246 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-9 ~ ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 280 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~9 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 282 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-7 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 284 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~8 ~2 ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 286 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-8 ~ ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 280 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~7 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 282 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-9 ~3 ~7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 284 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~9 ~ ~-8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 286 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-9 ~ ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 320 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~9 ~1 ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 322 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-7 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 324 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~8 ~ ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 326 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-8 ~ ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 320 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~7 ~1 ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 322 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-9 ~ ~7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 324 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~9 ~ ~-8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 326 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-9 ~ ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 360 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~9 ~2 ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 362 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-7 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 364 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~8 ~ ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 366 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-8 ~3 ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 360 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~7 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 362 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-9 ~3 ~7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 364 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~9 ~ ~-8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 366 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-9 ~2 ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 400 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~9 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 402 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-7 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 404 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~8 ~1 ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 406 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle end_rod ~-8 ~ ~-7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 400 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~7 ~ ~8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 402 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-9 ~ ~7 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 404 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~9 ~1 ~-8 0.25 0.25 0.25 0 125 force @a
execute if score world transition_cutscene_26_27_timer matches 406 run execute at @a[tag=recorder_transition_cutscene,limit=1] run particle glow ~-9 ~ ~-7 0.25 0.25 0.25 0 125 force @a

# add fireworks
execute if score world transition_cutscene_26_27_timer matches 80 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-8 ~1 ~7 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 82 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~8 ~3 ~9 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 84 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~7 ~2 ~-8 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 86 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~9 ~3 ~-7 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 80 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~8 ~1 ~-9 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 82 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-7 ~2 ~8 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 84 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-8 ~1 ~-9 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 86 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~3 ~2 ~-4 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 120 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-3 ~3 ~4 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 122 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~3 ~2 ~-4 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 124 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~4 ~3 ~4 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 126 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~3 ~2 ~3 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 120 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-4 ~1 ~-4 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 122 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~5 ~1 ~-4 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 124 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-4 ~2 ~4 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 126 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~5 ~3 ~5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 160 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-5 ~1 ~-5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 162 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~5 ~1 ~-4 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 164 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-4 ~2 ~-4 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 166 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~5 ~3 ~4 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 160 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~3 ~2 ~2 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 162 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~3 ~3 ~3 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 164 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~3 ~1 ~2 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 166 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-2 ~1 ~3 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 200 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~3 ~3 ~-2 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 202 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-3 ~2 ~-3 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 204 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-2 ~1 ~-3 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 206 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-3 ~3 ~-2 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 200 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~6 ~2 ~5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 202 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-5 ~1 ~-5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 204 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~5 ~2 ~6 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 206 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-5 ~3 ~6 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 240 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~6 ~2 ~-5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 242 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-6 ~1 ~5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 244 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-5 ~2 ~-5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 246 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-6 ~3 ~-6 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 240 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-7 ~3 ~8 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 242 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~8 ~2 ~7 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 244 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~7 ~1 ~7 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 246 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~7 ~2 ~8 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 280 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-8 ~3 ~7 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 282 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-7 ~2 ~-8 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 284 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-8 ~1 ~-7 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 286 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-7 ~3 ~-7 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 280 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~8 ~2 ~8 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 282 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-5 ~3 ~5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 284 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~5 ~1 ~5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 286 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~5 ~2 ~-5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 320 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-5 ~3 ~-5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 322 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~4 ~2 ~4 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 324 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-4 ~1 ~-4 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 326 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-4 ~3 ~4 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 320 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~4 ~3 ~-4 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 322 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~5 ~1 ~-4 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 324 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-4 ~2 ~5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 326 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~4 ~3 ~5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 360 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~4 ~1 ~5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 362 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~3 ~2 ~2 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 364 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~3 ~3 ~2 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 366 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~3 ~2 ~3 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 360 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~2 ~1 ~2 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 362 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-3 ~3 ~-3 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 364 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-2 ~2 ~-2 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 366 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~2 ~1 ~-3 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 400 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-2 ~2 ~3 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 402 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~5 ~2 ~6 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 404 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~6 ~3 ~5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 406 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-5 ~2 ~-6 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 400 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-6 ~3 ~-5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 402 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~5 ~2 ~-6 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 404 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~-5 ~1 ~6 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}
execute if score world transition_cutscene_26_27_timer matches 406 run execute at @a[tag=recorder_transition_cutscene,limit=1] run summon firework_rocket ~4 ~1 ~5 {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_twinkle:true,has_trail:true,colors:[I;16777215],fade_colors:[I;16777215]}]}}}}