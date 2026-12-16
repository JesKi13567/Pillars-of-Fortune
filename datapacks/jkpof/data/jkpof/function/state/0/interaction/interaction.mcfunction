function jkpof:state/0/interaction/same
execute as @s[tag=!jkpof_silent] on target run effect give @s glowing 1 0 true

execute as @s[tag=jkpof_ctrl_pillar_count] run function jkpof:state/0/interaction/ctrl/change {id: 'pillar_count_order', op: 'add', step: 1, limit: '13..', reset: 1, show: 'pillar'}

execute as @s[tag=jkpof_ctrl_item_time] run function jkpof:state/0/interaction/ctrl/change {id: 'item_time', op: 'add', step: 1, limit: '11..', reset: 1, show: 'item'}
execute as @s[tag=jkpof_ctrl_item_prop_chance] run function jkpof:state/0/interaction/ctrl/change {id: 'item_prop_chance', op: 'add', step: 1, limit: '6..', reset: 0, show: 'item'}

execute as @s[tag=jkpof_ctrl_pillar_height] run function jkpof:state/0/interaction/ctrl/change {id: 'pillar_height', op: 'add', step: 10, limit: '110..', reset: 10, show: 'pillar'}

execute as @s[tag=jkpof_ctrl_ground_radius] run function jkpof:state/0/interaction/ctrl/change {id: 'ground_radius', op: 'add', step: 2, limit: '24..', reset: 12, show: 'ground'}
execute as @s[tag=jkpof_ctrl_ground_floor] run function jkpof:state/0/interaction/ctrl/change {id: 'ground_floor', op: 'add', step: 1, limit: '6..', reset: 1, show: 'ground'}

execute as @s[tag=jkpof_ctrl_time] run function jkpof:state/0/interaction/ctrl/change {id: 'time', op: 'add', step: 1, limit: '4..', reset: 0, show: 'time'}

execute if score #ctrl_map jkpof.int matches 15..17 as @s[tag=jkpof_ctrl_map_custom] run function jkpof:state/0/interaction/ctrl/ground/map/custom/item

execute as @s[tag=jkpof_stats] on target run function jkpof:state/0/interaction/stats/0
execute as @s[tag=jkpof_egg] on target run loot give @s loot jkpof:set/player_head

data remove entity @s interaction
