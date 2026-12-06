execute store result score #bf ruby.vphys run compute default float {type:"storage",storage:"ruby.vphys:w",path:"b.d"} 10000
execute unless score #bf ruby.vphys matches 9999.. run return fail
data modify storage ruby.vphys:w k2 set from storage ruby.vphys:w k
execute store result score #t ruby.vphys run data get storage ruby.vphys:w k.x
execute store result storage ruby.vphys:w k2.x int 1 run scoreboard players add #t ruby.vphys 1
data modify storage ruby.vphys:w f2.x set value 0.002f
data modify storage ruby.vphys:w f2.y set from storage ruby.vphys:w f.y
data modify storage ruby.vphys:w f2.z set from storage ruby.vphys:w f.z
return 1
