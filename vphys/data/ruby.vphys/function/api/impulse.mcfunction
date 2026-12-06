$data modify storage ruby.vphys:w ap set value {j:[$(jx),$(jy),$(jz)],r:[$(rx),$(ry),$(rz)]}
execute store result storage ruby.vphys:w ap.jx float 0.0001 run data get storage ruby.vphys:w ap.j[0] 10000
execute store result storage ruby.vphys:w ap.jy float 0.0001 run data get storage ruby.vphys:w ap.j[1] 10000
execute store result storage ruby.vphys:w ap.jz float 0.0001 run data get storage ruby.vphys:w ap.j[2] 10000
execute store result storage ruby.vphys:w ap.rx float 0.0001 run data get storage ruby.vphys:w ap.r[0] 10000
execute store result storage ruby.vphys:w ap.ry float 0.0001 run data get storage ruby.vphys:w ap.r[1] 10000
execute store result storage ruby.vphys:w ap.rz float 0.0001 run data get storage ruby.vphys:w ap.r[2] 10000
function ruby.vphys:internal/api/impulse_apply
