execute at @s run function ruby.vphys:api/scan {from:"~-40 ~-10 ~-40",to:"~40 ~20 ~40"}
tellraw @s {text:"Scanning the area. Objects pause until it finishes",color:"gray"}
