tag @s add ruby.vphys.self
execute store result score #t ruby.vphys run compute default float {type:"storage",storage:"ruby.vphys:w",path:"o.rad"} 1000
scoreboard players operation #t ruby.vphys += #rmax ruby.vphys
scoreboard players add #t ruby.vphys 50
execute store result storage ruby.vphys:w pr.d float 0.001 run scoreboard players get #t ruby.vphys
function ruby.vphys:internal/object_collision/scan_m with storage ruby.vphys:w pr
tag @s remove ruby.vphys.self
