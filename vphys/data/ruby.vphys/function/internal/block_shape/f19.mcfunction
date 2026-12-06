execute if block ~ ~ ~ #ruby.vphys:shape/f19[thickness=base] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.125f,b:0.0f,c:0.125f,d:0.875f,e:1.0f,f:0.875f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f19[thickness=frustum] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.25f,b:0.0f,c:0.25f,d:0.75f,e:1.0f,f:0.75f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f19[thickness=middle] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.1875f,b:0.0f,c:0.1875f,d:0.8125f,e:1.0f,f:0.8125f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f19[thickness=tip] run return run function ruby.vphys:internal/block_shape/f19_4
execute if block ~ ~ ~ #ruby.vphys:shape/f19[thickness=tip_merge] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.3125f,b:0.0f,c:0.3125f,d:0.6875f,e:1.0f,f:0.6875f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
function ruby.vphys:internal/terrain_scan/unknown
