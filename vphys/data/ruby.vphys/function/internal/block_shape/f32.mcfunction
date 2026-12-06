execute if block ~ ~ ~ #ruby.vphys:shape/f32[bottom=false] run return 0
execute if block ~ ~ ~ #ruby.vphys:shape/f32[bottom=true] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0f,b:0.0f,c:0.0f,d:1.0f,e:0.0625f,f:1.0f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
function ruby.vphys:internal/terrain_scan/unknown
