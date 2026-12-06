execute store result storage ruby.vphys:w id.id int 1 run scoreboard players get @s ruby.vphys.id
data remove storage ruby.vphys:w o
function ruby.vphys:internal/object/storage_io/load with storage ruby.vphys:w id
execute unless data storage ruby.vphys:w o.R run return 0
function ruby.vphys_examples:04_grab_beam/beam/gen/ray
execute if score #gd0 ruby.vphys matches -99..99 run data modify storage ruby.vphys:w gr.d.x set value 0.0001f
execute if score #gd1 ruby.vphys matches -99..99 run data modify storage ruby.vphys:w gr.d.y set value 0.0001f
execute if score #gd2 ruby.vphys matches -99..99 run data modify storage ruby.vphys:w gr.d.z set value 0.0001f
execute if data storage ruby.vphys:w o.cb run return run function ruby.vphys_examples:04_grab_beam/beam/ray_cb
function ruby.vphys_examples:04_grab_beam/beam/gen/slab
execute if score #gt1 ruby.vphys matches ..0 run return 0
execute if score #gt0 ruby.vphys > #gt1 ruby.vphys run return 0
execute if score #gt0 ruby.vphys matches ..-1 run scoreboard players set #gt0 ruby.vphys 0
execute unless score #gt0 ruby.vphys < #gbt ruby.vphys run return 0
scoreboard players operation #gbt ruby.vphys = #gt0 ruby.vphys
scoreboard players operation #gbi ruby.vphys = @s ruby.vphys.id
execute store result storage ruby.vphys:w gr.t float 0.0001 run scoreboard players get #gt0 ruby.vphys
function ruby.vphys_examples:04_grab_beam/beam/gen/hit
