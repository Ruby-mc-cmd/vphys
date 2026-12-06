execute if block ~ ~ ~ #ruby.vphys:shape/f22[tilt=full] run return 0
execute if block ~ ~ ~ #ruby.vphys:shape/f22[tilt=none] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0f,b:0.6875f,c:0.0f,d:1.0f,e:0.9375f,f:1.0f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f22[tilt=partial] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0f,b:0.6875f,c:0.0f,d:1.0f,e:0.8125f,f:1.0f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f22[tilt=unstable] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0f,b:0.6875f,c:0.0f,d:1.0f,e:0.9375f,f:1.0f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
function ruby.vphys:internal/terrain_scan/unknown
