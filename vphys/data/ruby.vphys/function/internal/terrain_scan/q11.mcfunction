execute if block ~ ~ ~ #ruby.vphys:shape/full if block ~-1 ~ ~ #ruby.vphys:shape/full if block ~1 ~ ~ #ruby.vphys:shape/full if block ~ ~-1 ~ #ruby.vphys:shape/full if block ~ ~1 ~ #ruby.vphys:shape/full if block ~ ~ ~-1 #ruby.vphys:shape/full if block ~ ~ ~1 #ruby.vphys:shape/full run return run data modify storage ruby.vphys:w row[11] merge value {s:[{a:0.0f,b:0.0f,c:0.0f,d:1.0f,e:1.0f,f:1.0f}],full:1b,o:{xn:0b,xp:0b,yn:0b,yp:0b,zn:0b,zp:0b}}
execute if block ~ ~ ~ #ruby.vphys:shape/full if block ~-1 ~ ~ #ruby.vphys:shape/full if block ~1 ~ ~ #ruby.vphys:shape/full if block ~ ~-1 ~ #ruby.vphys:shape/full if block ~ ~ ~-1 #ruby.vphys:shape/full if block ~ ~ ~1 #ruby.vphys:shape/full run return run data modify storage ruby.vphys:w row[11] merge value {s:[{a:0.0f,b:0.0f,c:0.0f,d:1.0f,e:1.0f,f:1.0f}],full:1b,o:{xn:0b,xp:0b,yn:0b,yp:1b,zn:0b,zp:0b}}
execute if block ~ ~ ~ #ruby.vphys:shape/full run return run function ruby.vphys:internal/terrain_scan/e11
scoreboard players remove #budget ruby.vphys 111
data remove storage ruby.vphys:w sc.cell
function ruby.vphys:internal/block_shape/get
execute unless data storage ruby.vphys:w sc.cell run return 0
execute if data storage ruby.vphys:w sc.cell.up run function ruby.vphys:internal/terrain_scan/u11
data modify storage ruby.vphys:w row[11] merge from storage ruby.vphys:w sc.cell
