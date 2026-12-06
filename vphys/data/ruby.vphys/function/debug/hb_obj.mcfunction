execute store result storage ruby.vphys:w id.id int 1 run scoreboard players get @s ruby.vphys.id
data remove storage ruby.vphys:w o
function ruby.vphys:internal/object/storage_io/load with storage ruby.vphys:w id
execute unless data storage ruby.vphys:w o.s run return 0
execute unless entity @e[type=minecraft:marker,tag=ruby.vphys.hbp,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["ruby.vphys.hbp"]}
execute if data storage ruby.vphys:w o.cb run return run function ruby.vphys:debug/hb_cb
data modify storage ruby.vphys:w hbb set value {c:{x:0.0f,y:0.0f,z:0.0f}}
data modify storage ruby.vphys:w hbb.h set from storage ruby.vphys:w o.h
function ruby.vphys:debug/hb_box
