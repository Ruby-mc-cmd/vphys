execute if entity @s[type=minecraft:text_display] run return run function ruby.vphys:internal/object/gen/render_text
data modify storage ruby.vphys:w pt set from entity @s item.components."minecraft:custom_data"
function ruby.vphys:internal/object/gen/render_part
