scoreboard players set #fs ruby.vphys 1
$data modify storage ruby.vphys:w fl.ys set from storage ruby.vphys:w fl.$(y)
execute if block ~ ~1 ~ #ruby.vphys:liquid run scoreboard players set #fa ruby.vphys 1
function ruby.vphys:internal/fluid/height
scoreboard players operation #fsh ruby.vphys = #fh ruby.vphys
execute if score #fsh ruby.vphys matches ..-1 run scoreboard players set #fsh ruby.vphys 8
execute if score #fa ruby.vphys matches 1 run scoreboard players set #fsh ruby.vphys 9
