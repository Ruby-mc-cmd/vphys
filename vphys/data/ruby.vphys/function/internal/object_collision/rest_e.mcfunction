data modify storage ruby.vphys:w rest set value 0.0f
execute if data storage ruby.vphys:w o.e run data modify storage ruby.vphys:w rest set from storage ruby.vphys:w o.e
execute unless data storage ruby.vphys:w ob.e run return 0
execute store result score #ea ruby.vphys run data get storage ruby.vphys:w rest 1000
execute store result score #eb ruby.vphys run data get storage ruby.vphys:w ob.e 1000
execute if score #eb ruby.vphys > #ea ruby.vphys run data modify storage ruby.vphys:w rest set from storage ruby.vphys:w ob.e
