execute as @e[type=#ruby.vphys:body,tag=ruby.vphys.obj] run function ruby.vphys:api/remove
kill @e[tag=ruby.vphys.part]
data modify storage ruby.vphys:db o set value {}
data modify storage ruby.vphys:db s set value {}
