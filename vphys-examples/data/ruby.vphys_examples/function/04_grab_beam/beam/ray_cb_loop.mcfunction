data modify storage ruby.vphys:w gcbx set from storage ruby.vphys:w gcq[0]
function ruby.vphys_examples:04_grab_beam/beam/gen/slab_cb
execute if score #gt1 ruby.vphys matches 1.. if score #gt0 ruby.vphys <= #gt1 ruby.vphys run function ruby.vphys_examples:04_grab_beam/beam/ray_cb_take
data remove storage ruby.vphys:w gcq[0]
execute if data storage ruby.vphys:w gcq[0] run function ruby.vphys_examples:04_grab_beam/beam/ray_cb_loop
