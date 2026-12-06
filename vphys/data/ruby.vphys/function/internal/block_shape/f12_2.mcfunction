execute if block ~ ~ ~ #ruby.vphys:shape/f12[facing=north,type=left] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0625f,b:0.0f,c:0.0625f,d:1.0f,e:0.875f,f:0.9375f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f12[facing=north,type=right] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0f,b:0.0f,c:0.0625f,d:0.9375f,e:0.875f,f:0.9375f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f12[facing=north,type=single] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0625f,b:0.0f,c:0.0625f,d:0.9375f,e:0.875f,f:0.9375f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
function ruby.vphys:internal/terrain_scan/unknown
