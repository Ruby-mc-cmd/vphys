execute if block ~ ~ ~ #ruby.vphys:shape/f21[attachment=ceiling] run return run data modify storage ruby.vphys:w sc.cell set value {s:[{a:0.25f,b:0.25f,c:0.25f,d:0.75f,e:0.375f,f:0.75f},{a:0.3125f,b:0.375f,c:0.3125f,d:0.6875f,e:0.8125f,f:0.6875f},{a:0.4375f,b:0.8125f,c:0.4375f,d:0.5625f,e:1.0f,f:0.5625f}],o:{xn:1b,xp:1b,yn:1b,yp:1b,zn:1b,zp:1b}}
execute if block ~ ~ ~ #ruby.vphys:shape/f21[attachment=double_wall] run return run function ruby.vphys:internal/block_shape/f21_2
execute if block ~ ~ ~ #ruby.vphys:shape/f21[attachment=floor] run return run function ruby.vphys:internal/block_shape/f21_3
execute if block ~ ~ ~ #ruby.vphys:shape/f21[attachment=single_wall] run return run function ruby.vphys:internal/block_shape/f21_4
function ruby.vphys:internal/terrain_scan/unknown
