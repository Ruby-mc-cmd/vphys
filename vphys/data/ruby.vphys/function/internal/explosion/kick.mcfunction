execute if score #xup ruby.vphys matches 1.. if score @s ruby.vphys.md matches 1.. run function ruby.vphys:internal/player_contact/mode_off
execute if score #xup ruby.vphys matches 1.. run scoreboard players set @s ruby.vphys.jg 6
execute if score #xup ruby.vphys matches 1.. if predicate ruby.vphys:on_ground run data modify storage ruby.vphys:w xq.m.y set compute default float {type:"add",inputs:[{type:"storage",storage:"ruby.vphys:w",path:"xq.m.y"},0.0784f]}
execute store result score $x hb.Motion run data get storage ruby.vphys:w xq.m.x 10000
execute store result score $y hb.Motion run data get storage ruby.vphys:w xq.m.y 10000
execute store result score $z hb.Motion run data get storage ruby.vphys:w xq.m.z 10000
function ruby.vphys:internal/util/call with storage ruby.vphys:w pmc
