execute if block ~ ~ ~ #ruby.vphys:shape/f19[thickness=tip,vertical_direction=down] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.3125f,b:0.3125f,c:0.3125f,d:0.6875f,e:1.0f,f:0.6875f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f19[thickness=tip,vertical_direction=up] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.3125f,b:0.0f,c:0.3125f,d:0.6875f,e:0.6875f,f:0.6875f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
function ruby.vphys:internal/terrain_scan/unknown
