execute store result score @s ruby.vphys.q1x run data get storage ruby.vphys:w pl.q1.x 10000
execute store result score @s ruby.vphys.q1y run data get storage ruby.vphys:w pl.q1.y 10000
execute store result score @s ruby.vphys.q1z run data get storage ruby.vphys:w pl.q1.z 10000
scoreboard players set @s ruby.vphys.qn 4
function ruby.vphys:internal/util/call with storage ruby.vphys:w pmc
