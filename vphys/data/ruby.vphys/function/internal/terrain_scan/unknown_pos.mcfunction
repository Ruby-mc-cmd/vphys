data modify storage ruby.vphys:w up set value {}
execute summon minecraft:marker run function ruby.vphys:internal/terrain_scan/unknown_mk
data modify storage ruby.vphys:map unknown append from storage ruby.vphys:w up
