data modify storage ruby.vphys:event id set from storage ruby.vphys:w o.id
function #ruby.vphys:on_break
function ruby.vphys:internal/object/storage_io/erase with storage ruby.vphys:w id
execute on passengers run kill @s
kill @s
execute at @s as @e[type=#ruby.vphys:body,tag=ruby.vphys.obj,tag=ruby.vphys.sleep,distance=..7] run function ruby.vphys:internal/object/wake
