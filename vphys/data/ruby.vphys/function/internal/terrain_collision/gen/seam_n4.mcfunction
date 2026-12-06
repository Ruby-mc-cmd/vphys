execute store result score #bf ruby.vphys run compute default float {type:"storage",storage:"ruby.vphys:w",path:"b.c"} 10000
execute unless score #bf ruby.vphys matches ..1 run return fail
data modify storage ruby.vphys:w k2 set from storage ruby.vphys:w k
execute store result score #t ruby.vphys run data get storage ruby.vphys:w k.z
execute store result storage ruby.vphys:w k2.z int 1 run scoreboard players remove #t ruby.vphys 1
scoreboard players operation #t2 ruby.vphys = #t ruby.vphys
execute store result storage ruby.vphys:w k2.c int 1 run scoreboard players operation #t ruby.vphys /= #16 ruby.vphys
execute store result storage ruby.vphys:w k2.o int 1 run scoreboard players operation #t2 ruby.vphys %= #16 ruby.vphys
data modify storage ruby.vphys:w f2.x set from storage ruby.vphys:w f.x
data modify storage ruby.vphys:w f2.y set from storage ruby.vphys:w f.y
data modify storage ruby.vphys:w f2.z set value 0.998f
return 1
