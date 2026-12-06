data modify storage ruby.vphys:w hbb set from storage ruby.vphys:w hbq[0]
function ruby.vphys:debug/hb_box
data remove storage ruby.vphys:w hbq[0]
execute if data storage ruby.vphys:w hbq[0] run function ruby.vphys:debug/hb_cb_loop
