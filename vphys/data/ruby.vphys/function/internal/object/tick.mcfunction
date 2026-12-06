execute store result storage ruby.vphys:w id.id int 1 run scoreboard players get @s ruby.vphys.id
data remove storage ruby.vphys:w o
function ruby.vphys:internal/object/storage_io/load with storage ruby.vphys:w id
execute unless data storage ruby.vphys:w o.pts run return run function ruby.vphys:internal/object/kill
scoreboard players set #dead ruby.vphys 0
scoreboard players operation #aid ruby.vphys = @s ruby.vphys.id
function ruby.vphys:internal/terrain_collision/step
execute if score #dead ruby.vphys matches 1 run return run function ruby.vphys:internal/object/die
function ruby.vphys:internal/object/render
function ruby.vphys:internal/object/storage_io/save with storage ruby.vphys:w id
