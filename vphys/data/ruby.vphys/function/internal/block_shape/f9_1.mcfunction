execute if block ~ ~ ~ #ruby.vphys:shape/f9[facing=east,open=false] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.375f,b:0.0f,c:0.0f,d:0.625f,e:1.5f,f:1.0f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b},up:[{a:0.375f,b:0.0f,c:0.0f,d:0.625f,e:0.5f,f:1.0f,g:1b}]}
execute if block ~ ~ ~ #ruby.vphys:shape/f9[facing=east,open=true] run return 0
function ruby.vphys:internal/terrain_scan/unknown
