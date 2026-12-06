execute if block ~ ~ ~ #ruby.vphys:shape/f9[facing=north,open=false] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.0f,b:0.0f,c:0.375f,d:1.0f,e:1.5f,f:0.625f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b},up:[{a:0.0f,b:0.0f,c:0.375f,d:1.0f,e:0.5f,f:0.625f,g:1b}]}
execute if block ~ ~ ~ #ruby.vphys:shape/f9[facing=north,open=true] run return 0
function ruby.vphys:internal/terrain_scan/unknown
