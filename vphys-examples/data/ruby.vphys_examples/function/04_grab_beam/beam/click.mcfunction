execute unless items entity @s weapon.mainhand *[minecraft:custom_data~{ruby_vphys_grab:true}] run return 0
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{near:1b}] run return run function ruby.vphys_examples:04_grab_beam/beam/set_far
function ruby.vphys_examples:04_grab_beam/beam/set_near
