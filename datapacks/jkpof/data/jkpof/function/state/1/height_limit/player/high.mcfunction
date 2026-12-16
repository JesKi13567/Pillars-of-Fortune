damage @s 2 outside_border
title @s actionbar {storage: "jk:pof", interpret: true, nbt: "txt.event.border.so_high", color: "red"}

# 非常高
execute positioned ~ ~100 ~ unless entity @s[dx=2000, dy=1000, dz=2000] run return 0
execute if score #test_mode jkpof.int matches 1 run return run tp @s @e[type=item_display, tag=jkpof_height_barrier, tag=min, limit=1]
damage @s 100 out_of_world
