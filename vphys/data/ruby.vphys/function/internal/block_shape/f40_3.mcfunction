execute if block ~ ~ ~ #ruby.vphys:shape/f40[facing=south,part=foot] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0f,b:0.0f,c:0.0f,d:1.0f,e:0.25f,f:1.0f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f40[facing=south,part=head] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0f,b:0.0f,c:0.0f,d:1.0f,e:0.25f,f:1.0f},{a:0.0f,b:0.25f,c:0.5f,d:1.0f,e:0.3125f,f:1.0f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
function ruby.vphys:internal/terrain_scan/unknown
