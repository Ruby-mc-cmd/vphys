data remove storage ruby:raycast distance
execute if score #gls ruby.vphys matches ..39600 run function #ruby.raycast:4m
execute if score #gls ruby.vphys matches 39601..79600 run function #ruby.raycast:8m
execute if score #gls ruby.vphys matches 79601..159600 run function #ruby.raycast:16m
execute if score #gls ruby.vphys matches 159601.. run function #ruby.raycast:32m
execute unless data storage ruby:raycast distance run return run function ruby.vphys_examples:04_grab_beam/beam/los_one
execute store result score #glr ruby.vphys run data get storage ruby:raycast distance 10000
execute if score #glr ruby.vphys >= #gls ruby.vphys run scoreboard players set #glc ruby.vphys 1
