execute store result storage ruby.vphys:w id.id int 1 run scoreboard players get @s ruby.vphys.id
data remove storage ruby.vphys:w o
function ruby.vphys:internal/object/storage_io/load with storage ruby.vphys:w id
execute unless data storage ruby.vphys:w o.R run return 0
function ruby.vphys:internal/explosion/gen/near
execute if score #xd ruby.vphys > #xro ruby.vphys run return 0
execute if score #xlos ruby.vphys matches 1 run function ruby.vphys:internal/explosion/los_obj
execute if score #xlos ruby.vphys matches 1 if score #xlc ruby.vphys matches 0 run return 0
data modify storage ruby.vphys:w xq.s set value 0.0f
execute if score #xd ruby.vphys matches ..500 run data modify storage ruby.vphys:w xq.s set value 1.0f
function ruby.vphys:internal/terrain_collision/gen/inertia
function ruby.vphys:internal/explosion/gen/obj
data modify storage ruby.vphys:w o.st set value 0
scoreboard players set #dead ruby.vphys 0
execute if score #imp ruby.vphys matches 1.. at @s run function ruby.vphys:internal/terrain_collision/impact
function ruby.vphys:internal/object/storage_io/save with storage ruby.vphys:w id
function ruby.vphys:internal/object/wake
execute if score #dead ruby.vphys matches 1 at @s run function ruby.vphys:internal/object/die
scoreboard players set #dead ruby.vphys 0
