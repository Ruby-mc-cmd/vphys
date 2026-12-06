execute store result score #kst ruby.vphys run data get storage ruby.vphys:w ob.ks
execute if score #kst ruby.vphys matches 1.. run scoreboard players operation #ks ruby.vphys = #kst ruby.vphys
