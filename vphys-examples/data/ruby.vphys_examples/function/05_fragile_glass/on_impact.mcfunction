execute unless entity @s[tag=ruby.vphys_examples.fragile] run return 0
execute store result score #imp ruby.vphys_examples run data get storage ruby.vphys:event impact 100
execute if score #imp ruby.vphys_examples matches 400.. run function ruby.vphys_examples:05_fragile_glass/shatter
