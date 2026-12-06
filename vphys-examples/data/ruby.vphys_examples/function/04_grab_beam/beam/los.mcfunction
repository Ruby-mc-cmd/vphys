scoreboard players set #glc ruby.vphys 0
scoreboard players set #grd ruby.vphys 0
execute on vehicle run scoreboard players set #grd ruby.vphys 1
execute if score #grd ruby.vphys matches 1 run return run function ruby.vphys_examples:04_grab_beam/beam/los_one
execute if data storage ruby.vphys_examples:config {grab_los:0} run return run function ruby.vphys_examples:04_grab_beam/beam/los_one
execute if score @s ruby.vphys.gl > #gnow ruby.vphys run return 0
function ruby.vphys_examples:04_grab_beam/beam/los_rr
execute if score #glc ruby.vphys matches 1 run return 0
scoreboard players operation @s ruby.vphys.gl = #gnow ruby.vphys
scoreboard players add @s ruby.vphys.gl 4
