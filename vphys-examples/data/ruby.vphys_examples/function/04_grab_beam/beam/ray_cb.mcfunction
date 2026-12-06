scoreboard players set #gcf ruby.vphys 0
function ruby.vphys_examples:04_grab_beam/beam/gen/ray_inv
data modify storage ruby.vphys:w gcq set from storage ruby.vphys:w o.cb
function ruby.vphys_examples:04_grab_beam/beam/ray_cb_loop
execute if score #gcf ruby.vphys matches 0 run return 0
scoreboard players operation #gt0 ruby.vphys = #gcb0 ruby.vphys
execute unless score #gt0 ruby.vphys < #gbt ruby.vphys run return 0
scoreboard players operation #gbt ruby.vphys = #gt0 ruby.vphys
scoreboard players operation #gbi ruby.vphys = @s ruby.vphys.id
execute store result storage ruby.vphys:w gr.t float 0.0001 run scoreboard players get #gt0 ruby.vphys
function ruby.vphys_examples:04_grab_beam/beam/gen/hit_cb
