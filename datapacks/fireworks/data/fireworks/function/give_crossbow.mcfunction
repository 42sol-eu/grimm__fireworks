# gives whoever runs it a multishot crossbow and three kinds of rockets
give @s crossbow[enchantments={multishot:1,quick_charge:3,unbreaking:3},custom_name={text:"Feuerwerk-Armbrust",color:"gold",italic:false}]
give @s firework_rocket[fireworks={flight_duration:1,explosions:[{shape:"large_ball",colors:[I;16711680],fade_colors:[I;16766720],has_trail:true}]}] 64
give @s firework_rocket[fireworks={flight_duration:2,explosions:[{shape:"star",colors:[I;16766720],fade_colors:[I;16777215],has_twinkle:true}]}] 64
give @s firework_rocket[fireworks={flight_duration:2,explosions:[{shape:"burst",colors:[I;3355647],fade_colors:[I;10040319],has_trail:true,has_twinkle:true}]}] 64
tellraw @s {text:"Put a rocket stack in your off hand (F), then load the crossbow.",color:"yellow"}
