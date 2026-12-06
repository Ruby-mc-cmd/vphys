scoreboard players set #bdyn ruby.vphys 1
execute if entity @s[tag=ruby.vphys.sleep] run scoreboard players set #bdyn ruby.vphys 0
execute store result storage ruby.vphys:w idb.id int 1 run scoreboard players get @s ruby.vphys.id
data remove storage ruby.vphys:w ob
function ruby.vphys:internal/object/storage_io/load_b with storage ruby.vphys:w idb
execute unless data storage ruby.vphys:w ob.pts run return 0
function ruby.vphys:internal/object_collision/gen/sphere
execute if score #sd ruby.vphys matches 0.. run return 0
scoreboard players set #pcar ruby.vphys 0
scoreboard players set #pkc ruby.vphys 0
execute if data storage ruby.vphys:w o.cb run return run function ruby.vphys:internal/object_collision/compound
execute if data storage ruby.vphys:w ob.cb run return run function ruby.vphys:internal/object_collision/compound
function ruby.vphys:internal/object_collision/simple
