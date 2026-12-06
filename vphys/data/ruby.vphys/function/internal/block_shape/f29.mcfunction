execute if block ~ ~ ~ #ruby.vphys:shape/f29[facing=east] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0f,b:0.0f,c:0.0f,d:0.1875f,e:1.0f,f:1.0f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f29[facing=north] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0f,b:0.0f,c:0.8125f,d:1.0f,e:1.0f,f:1.0f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f29[facing=south] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0f,b:0.0f,c:0.0f,d:1.0f,e:1.0f,f:0.1875f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f29[facing=west] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.8125f,b:0.0f,c:0.0f,d:1.0f,e:1.0f,f:1.0f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
function ruby.vphys:internal/terrain_scan/unknown
