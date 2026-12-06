execute if block ~ ~ ~ #ruby.vphys:shape/f25[age=0,facing=east] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.6875f,b:0.4375f,c:0.375f,d:0.9375f,e:0.75f,f:0.625f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f25[age=0,facing=north] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.375f,b:0.4375f,c:0.0625f,d:0.625f,e:0.75f,f:0.3125f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f25[age=0,facing=south] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.375f,b:0.4375f,c:0.6875f,d:0.625f,e:0.75f,f:0.9375f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f25[age=0,facing=west] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0625f,b:0.4375f,c:0.375f,d:0.3125f,e:0.75f,f:0.625f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
function ruby.vphys:internal/terrain_scan/unknown
