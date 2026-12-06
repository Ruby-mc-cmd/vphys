execute store result storage ruby.vphys:w id.id int 1 run scoreboard players get @s ruby.vphys.id
data remove storage ruby.vphys:w o
function ruby.vphys:internal/object/storage_io/load with storage ruby.vphys:w id
execute unless data storage ruby.vphys:w o.R run return 0
data modify storage ruby.vphys:w gr.g set value {x:0.0f,y:0.0f,z:0.0f}
data modify storage ruby.vphys:w gr.g merge from storage ruby.vphys:w gfo.g
function ruby.vphys_examples:04_grab_beam/beam/gen/rr
scoreboard players set #gfok ruby.vphys 1
