execute store result storage ruby.vphys:w id.id int 1 run scoreboard players get @s ruby.vphys.id
function ruby.vphys:internal/object/storage_io/load with storage ruby.vphys:w id
function ruby.vphys:internal/terrain_collision/gen/inertia
function ruby.vphys:internal/api/gen/impulse
data modify storage ruby.vphys:w o.st set value 0
function ruby.vphys:internal/object/storage_io/save with storage ruby.vphys:w id
function ruby.vphys:internal/object/wake
