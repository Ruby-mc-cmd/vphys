execute if block ~ ~ ~ #ruby.vphys:shape/f35[age=4,half=lower] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.1875f,b:0.0f,c:0.1875f,d:0.8125f,e:0.3125f,f:0.8125f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f35[age=4,half=upper] run return 0
function ruby.vphys:internal/terrain_scan/unknown
