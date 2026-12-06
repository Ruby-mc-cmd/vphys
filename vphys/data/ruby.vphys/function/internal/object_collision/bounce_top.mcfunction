function ruby.vphys:internal/object_collision/rest_e
execute store result score #t ruby.vphys run data get storage ruby.vphys:w rest 1000
execute if score #t ruby.vphys matches ..0 run return 0
scoreboard players set #pbnc ruby.vphys 1
execute if score #bdyn ruby.vphys matches 1 if function ruby.vphys:internal/object_collision/gen/b_moving run return run function ruby.vphys:internal/object_collision/gen/bounce_dyn
function ruby.vphys:internal/object_collision/gen/bounce_imp
