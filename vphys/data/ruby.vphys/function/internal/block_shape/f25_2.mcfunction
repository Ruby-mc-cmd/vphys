execute if block ~ ~ ~ #ruby.vphys:shape/f25[age=1,facing=east] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.5625f,b:0.3125f,c:0.3125f,d:0.9375f,e:0.75f,f:0.6875f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f25[age=1,facing=north] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.3125f,b:0.3125f,c:0.0625f,d:0.6875f,e:0.75f,f:0.4375f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f25[age=1,facing=south] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.3125f,b:0.3125f,c:0.5625f,d:0.6875f,e:0.75f,f:0.9375f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f25[age=1,facing=west] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0625f,b:0.3125f,c:0.3125f,d:0.4375f,e:0.75f,f:0.6875f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
function ruby.vphys:internal/terrain_scan/unknown
