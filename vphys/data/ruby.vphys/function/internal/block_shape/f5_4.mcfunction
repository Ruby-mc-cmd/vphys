execute if block ~ ~ ~ #ruby.vphys:shape/f5[facing=west,half=bottom,open=false] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0f,b:0.0f,c:0.0f,d:1.0f,e:0.1875f,f:1.0f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f5[facing=west,half=bottom,open=true] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.8125f,b:0.0f,c:0.0f,d:1.0f,e:1.0f,f:1.0f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f5[facing=west,half=top,open=false] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0f,b:0.8125f,c:0.0f,d:1.0f,e:1.0f,f:1.0f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f5[facing=west,half=top,open=true] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.8125f,b:0.0f,c:0.0f,d:1.0f,e:1.0f,f:1.0f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
function ruby.vphys:internal/terrain_scan/unknown
