# add scoreboard
execute if entity @a[tag=recorder_transition_cutscene] run scoreboard objectives add transition_cutscene_26_27_timer dummy
# add score
execute if entity @a[tag=recorder_transition_cutscene] run scoreboard players add world transition_cutscene_26_27_timer 1
# remove if no recorder
execute unless entity @a[tag=recorder_transition_cutscene] run scoreboard objectives remove transition_cutscene_26_27_timer