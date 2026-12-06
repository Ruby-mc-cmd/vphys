execute if block ~ ~ ~ #ruby.vphys:shape/f14[axis=x] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0f,b:0.40625f,c:0.40625f,d:1.0f,e:0.59375f,f:0.59375f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f14[axis=y] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.40625f,b:0.0f,c:0.40625f,d:0.59375f,e:1.0f,f:0.59375f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f14[axis=z] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.40625f,b:0.40625f,c:0.0f,d:0.59375f,e:0.59375f,f:1.0f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
function ruby.vphys:internal/terrain_scan/unknown
