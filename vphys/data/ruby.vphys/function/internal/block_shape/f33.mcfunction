execute if block ~ ~ ~ #ruby.vphys:shape/f33[facing=east] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0f,b:0.25f,c:0.1875f,d:0.5f,e:0.75f,f:0.8125f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f33[facing=north] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.1875f,b:0.25f,c:0.5f,d:0.8125f,e:0.75f,f:1.0f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f33[facing=south] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.1875f,b:0.25f,c:0.0f,d:0.8125f,e:0.75f,f:0.5f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f33[facing=west] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.5f,b:0.25f,c:0.1875f,d:1.0f,e:0.75f,f:0.8125f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
function ruby.vphys:internal/terrain_scan/unknown
