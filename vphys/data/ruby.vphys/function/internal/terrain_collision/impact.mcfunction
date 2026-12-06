execute store result score #t ruby.vphys run data get storage ruby.vphys:w o.prot
execute if score #t ruby.vphys matches 1.. run return 0
scoreboard players operation #isc ruby.vphys = #imp ruby.vphys
scoreboard players operation #isc ruby.vphys /= #50 ruby.vphys
function ruby.vphys:internal/impact/set
data modify storage ruby.vphys:event id set from storage ruby.vphys:w o.id
execute store result storage ruby.vphys:event impact float 0.0002 run scoreboard players get #imp ruby.vphys
function #ruby.vphys:on_impact
