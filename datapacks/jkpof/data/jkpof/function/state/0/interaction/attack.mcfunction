function jkpof:state/0/interaction/same
execute as @s[tag=!jkpof_silent] on attacker run effect give @s glowing 1 0 true

execute as @s[tag=jkpof_ctrl_pillar_count] run function jkpof:state/0/interaction/ctrl/change {id: 'pillar_count_order', op: 'remove', step: 1, limit: '..0', reset: 12, show: 'pillar'}

execute as @s[tag=jkpof_ctrl_item_time] run function jkpof:state/0/interaction/ctrl/change {id: 'item_time', op: 'remove', step: 1, limit: '..0', reset: 10, show: 'item'}
execute as @s[tag=jkpof_ctrl_item_prop_chance] run function jkpof:state/0/interaction/ctrl/change {id: 'item_prop_chance', op: 'remove', step: 1, limit: '..-1', reset: 5, show: 'item'}

execute as @s[tag=jkpof_ctrl_pillar_height] run function jkpof:state/0/interaction/ctrl/change {id: 'pillar_height', op: 'remove', step: 10, limit: '..0', reset: 100, show: 'pillar'}

execute as @s[tag=jkpof_ctrl_ground_radius] run function jkpof:state/0/interaction/ctrl/change {id: 'ground_radius', op: 'remove', step: 2, limit: '..11', reset: 22, show: 'ground'}
execute as @s[tag=jkpof_ctrl_ground_floor] run function jkpof:state/0/interaction/ctrl/change {id: 'ground_floor', op: 'remove', step: 1, limit: '..0', reset: 5, show: 'ground'}

execute as @s[tag=jkpof_ctrl_time] run function jkpof:state/0/interaction/ctrl/time/freeze

execute as @s[tag=jkpof_stats] on attacker run function jkpof:state/0/interaction/stats/0
execute as @s[tag=jkpof_egg] on attacker run loot give @s loot jkpof:set/player_head

data remove entity @s attack
