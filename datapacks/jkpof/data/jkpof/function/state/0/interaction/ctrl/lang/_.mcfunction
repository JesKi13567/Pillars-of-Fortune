data modify storage jk:pof data.stats set from storage jk:pof txt.lobby.const.stats
data modify storage jk:pof txt.map.title.15 set from storage jk:pof txt.map.global.mix
data modify storage jk:pof txt.map.title.16 set from storage jk:pof txt.map.global.combine
data modify storage jk:pof txt.map.title.17 set from storage jk:pof txt.map.global.3f

data modify entity @e[type=text_display, tag=jkpof_lobby_const_top_lore, limit=1] text set value ["", {storage: "jk:pof", interpret: true, nbt: "txt.POF.expand", color: "yellow"}, "\n", {text: "\
v1.4.2 - MC26.3-26.4.x\
", color: "gold"}, "\n", {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.top.description.p1", color: "green"}, "\n", {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.top.description.p2", color: "green"}, "\n", {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.top.description.p3", color: "green"}, "\n", {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.top.lore.map_author", color: "aqua"}, {text: "JK137", color: "aqua"}, "\n", {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.top.lore.who", color: "white"}]

function jkpof:state/0/interaction/ctrl/preset/show_ctrl
function jkpof:state/0/interaction/lobby/event/show/global
function jkpof:state/0/interaction/lobby/item/global

data modify entity @e[type=text_display, tag=jkpof_lobby_const_top_play, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.top.play", color: "green", bold: true}]
data modify entity @e[type=text_display, tag=jkpof_lobby_const_top_events, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.top.events", color: "aqua", bold: true}]
data modify entity @e[type=text_display, tag=jkpof_lobby_const_top_settings, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.top.settings", color: "gold", bold: true}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_game_mode, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.game_mode.name", color: "green"}]

data modify entity @e[type=text_display, tag=jkpof_display_event_num, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.global.change", color: "white", underlined: true}]
data modify entity @e[type=text_display, tag=jkpof_display_stats, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.stats.name", color: "white", bold: true}]

data modify entity @e[type=text_display, tag=jkpof_display_ctrl_item_show, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.random_item_give.name", color: "gold"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_item_mode, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.random_item_give.distribution_mode", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_item_count, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.global.count", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_item_time, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.random_item_give.interval_seconds", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_item_prop_chance, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.random_item_give.prop_chance", color: "green"}]

data modify entity @e[type=text_display, tag=jkpof_display_ctrl_pillar_show, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.pillar.name", color: "gold"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_pillar_type, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.global.type", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_pillar_count, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.pillar.count", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_pillar_height, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.pillar.height", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_pillar_distance, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.pillar.distance", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_pillar_center, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.pillar.center", color: "green"}]

data modify entity @e[type=text_display, tag=jkpof_display_ctrl_ground_show, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.ground.name", color: "gold"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_ground_type, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.global.type", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_ground_radius, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.ground.radius", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_ground_floor, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.ground.floor_count", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_ground_shape, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.ground.shape", color: "green"}]

data modify entity @e[type=text_display, tag=jkpof_display_ctrl_others_show, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.others.name", color: "gold"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_natural_regen, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.others.natural_regen", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_time, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.others.time", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_advancement, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.others.advancement", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_player_list, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.others.player_list", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_locator_bar, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.others.locator_bar", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_actionbar, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.others.actionbar", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_bossbar, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.others.bossbar", color: "green"}]

data modify entity @e[type=text_display, tag=jkpof_display_ctrl_special_rules_show, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.name", color: "gold"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_upside_down, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.upside_down.name", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_double_health, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.double_health.name", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_init_tool, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.init_tool.name", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_zero_friction, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.zero_friction.name", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_spawn_protect, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.special_rules.spawn_protect.name", color: "green"}]

data modify entity @e[type=text_display, tag=jkpof_display_ctrl_ban_spawn_egg, tag=global, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.ban_spawn_egg", color: "gold"}]
function jkpof:state/0/interaction/lobby/item/ban/prop_show {name: 'death_note', color: 'dark_red'}
function jkpof:state/0/interaction/lobby/item/ban/prop_show {name: 'creative', color: 'gold'}

data modify entity @e[type=text_display, tag=jkpof_display_ctrl_preset, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.presets", color: "green"}]
data modify entity @e[type=text_display, tag=jkpof_display_ctrl_event_preset, limit=1] text set value [{storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.top.events", color: "aqua"}, " ", {storage: "jk:pof", interpret: true, nbt: "txt.lobby.const.settings.presets"}]

data modify entity @e[type=text_display, tag=jkpof_lobby_const_short_text_explain, limit=1] view_range set value 0
data modify entity @e[type=text_display, tag=jkpof_lobby_const_set_lang_1st, limit=1] view_range set value 0
