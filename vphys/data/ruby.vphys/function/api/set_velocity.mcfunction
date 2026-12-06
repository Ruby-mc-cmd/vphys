$data modify storage ruby.vphys:w ap set value [$(x),$(y),$(z)]
execute store result storage ruby.vphys:w id.id int 1 run scoreboard players get @s ruby.vphys.id
function ruby.vphys:internal/object/storage_io/load with storage ruby.vphys:w id
execute store result storage ruby.vphys:w o.v.x float 0.000005 run data get storage ruby.vphys:w ap[0] 10000
execute store result storage ruby.vphys:w o.v.y float 0.000005 run data get storage ruby.vphys:w ap[1] 10000
execute store result storage ruby.vphys:w o.v.z float 0.000005 run data get storage ruby.vphys:w ap[2] 10000
data modify storage ruby.vphys:w o.st set value 0
function ruby.vphys:internal/object/storage_io/save with storage ruby.vphys:w id
function ruby.vphys:internal/object/wake
