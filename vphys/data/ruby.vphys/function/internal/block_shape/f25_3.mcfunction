execute if block ~ ~ ~ #ruby.vphys:shape/f25[age=2,facing=east] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.4375f,b:0.1875f,c:0.25f,d:0.9375f,e:0.75f,f:0.75f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f25[age=2,facing=north] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.25f,b:0.1875f,c:0.0625f,d:0.75f,e:0.75f,f:0.5625f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f25[age=2,facing=south] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.25f,b:0.1875f,c:0.4375f,d:0.75f,e:0.75f,f:0.9375f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f25[age=2,facing=west] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0625f,b:0.1875f,c:0.25f,d:0.5625f,e:0.75f,f:0.75f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
function ruby.vphys:internal/terrain_scan/unknown
