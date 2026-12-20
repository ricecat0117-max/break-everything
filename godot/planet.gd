extends Node3D
## v0.138 planet living water: the sea/lake shell rides radial
## waves that grow with the same wind that sways the canopies,
## flatten and break into moving foam over the shallows (depth
## baked per vertex from the original terrain), and the shore
## edge pulses in and out. Water still exists only in the
## original sea/lake mask.
## v0.136 planet tree canopies sway in the same living wind as
## the island (gust wave travelling over the trees, root-fixed
## bend in the shader); shadows move with the leaves.
## v0.134 sheep wool rebuilt on the planet too (user report
## 2026-12-20: round balls stuck on, not fluffy): layered curl
## tufts with dark roots and cream tips, irregular silhouette,
## shader sway with spring lag behind walking/fleeing, wind
## gusts and player contact. Face, ears, legs, hooves stay clear.
## v0.133 planet centre core body: the solid inner-core sphere can
## now be dug, but only with a drill or better (hydraulic breaker
## cannot scratch it). Five taps shrink and crack it, knocking hot
## iron fragments into the bag each time, until it splits open and
## reveals the centre-core crystal inside (walk up, \u00a530,000 once).
## Simplified: the crystal is the deepest point so far - digging
## through to the antipode with the planet drill is still to come.
## v0.131 planet inner core: the outer core's far wall is super-hard
## inner-core rock - dynamite cannot crack it, a hydraulic breaker or
## better breaks it in 4 taps. Behind it a slope 3 m deeper reaches
## the solid inner core: a white-hot iron sphere (heat max, never
## water), a 「超硬い内核」 sign, and an inner-core shard ¥15,000.
## v0.130 planet outer core: the bedrock wall past the core crystal
## needs dynamite or better (3 taps; hammer cannot crack it). Behind
## it the road slopes 3 m deeper to the molten-metal outer core: a
## glowing metal pool (burns on contact, never water - no swim or
## oxygen), heat at maximum, and a core-metal lump worth ¥8,000.
## v0.129 planet core road: the empire pass opens the 「中心核への道」
## gate in the hall's left wall. Without the pass it stays shut and
## blocks walking; with it, approaching slides it open onto a sloping
## corridor 6 m deeper (heat rises, still dry) ending in a small
## chamber with a core crystal (walk up, ¥5,000 once) and the hard
## bedrock wall beyond, toward the centre. Floor is real both ways.
## v0.128 planet empire audience: the emperor sits the throne
## flanked by two living spear guards. Entering the hall starts an
## audience: pay ¥1,000 tribute for the empire pass (guards salute)
## or tap the guards to fight (hammer, 3 hits each; hostile guards
## poke back) - defeating both makes the emperor surrender the pass
## plus ¥2,500. The tribute button shows only near the emperor.
## v0.127 planet underground empire gate: past the gold bank, a
## stone gate with braziers, guard statues and a 「地下帝国」 sign
## seals an iron door (hammer or better, 5 taps; it blocks walking
## until broken). Behind it a short hall with a treasure chest
## (walk up, ¥3,000) and a throne silhouette. Hall floor is real,
## heat eases inside, and no water appears there.
## v0.126 planet obsidian bridge + gold into the bag: dark obsidian
## slabs cross the magma river (standing on them is real floor and
## does not burn; stepping off into the river still does). Gold ore
## is no longer walk-into cash: tap it with a hammer or better, 3
## hits, each hit knocks gold fragments loose that land on the
## chamber floor and are absorbed into the bag to sell at the shop.
## v0.125 planet magma descent: a cooled-basalt plug beside the
## magma fissure (hammer or better, 4 taps) opens a sloping descent
## 14 m deeper to a magma-layer chamber: a glowing magma river
## (contact burns, not water), gold ore worth \u00a52,000, real point
## light. The corridor floor is walkable both ways - no trap.
## v0.123 planet magma fissure: opposite the underground lake in
## the deep cave, a cracked basalt floor opens onto glowing magma
## (the entrance toward the magma layer). Real contact damage and
## heat warning, rising embers, obsidian shards worth ¥800. It is
## not water - no swimming/oxygen there, and it never seeps.
## v0.121 planet underground lake: the deep cave holds a real
## bounded lake (glowing fish, swim/oxygen/fog shared with the
## surface lake). It is the only underground water - the tunnel,
## shallow cave and dug holes stay dry.
## v0.120 planet cave tunnel: the shallow cave connects underground
## to the deep cave through a sloping rock tunnel. A hard rockfall
## plug midway needs an iron shovel or better (tap it to break it);
## reaching the far end discovers the deep cave from inside. The
## tunnel stays dry - water only in the original sea/lake mask.
## v0.119 planet caves: no pre-opened entrance, stairs or sign.
## Digging the surface down to a cave ceiling breaks through into a
## chamber (crystals, torch, rope ladder back up); the only surface
## clue is cracked soft soil with ore pebbles. Cave / dug holes stay
## dry - water exists only in the original sea/lake mask.
## v0.113 planet water: sea + a lake near the village, only where the
## original (pre-dig) terrain holds water - digging a hole inland or
## toward the centre never makes water appear. Swimming with buoyancy
## and drag, oxygen that drains underwater (teal fog thickens with
## depth), fish and reeds in the lake.
## v0.109 planet mobs: sheep wander/graze/flee and villagers walk
## plaza<->shop<->plot routes, all standing on the local sphere "up"
## v0.108 planet village foundation (rubble shop + bag loop)
## v0.107 planet prototype (user direction 2026-12-19: bring the
## spherical planet forward; radius 128 m first candidate, compare
## 96 / 160 / 320 m). Real spherical gravity: "up" is the direction
## from the planet centre, so you can walk around the planet and dig
## toward the centre. Layers get harder with depth and need stronger
## tools. This is a prototype scene beside the island game; the
## village / water / mobs migration order is in docs/PLANET.md.
## Simplified here: terrain is one displaced sphere mesh (no chunk
## streaming yet), fragments are manual-physics shards.

const RADII := [96.0, 128.0, 160.0, 320.0]
const TOOLS := [
	{"name": "スプーン", "radius": 0.36, "depth": 0.10},
	{"name": "子供用スコップ", "radius": 0.55, "depth": 0.35},
	{"name": "鉄のシャベル", "radius": 0.85, "depth": 0.8},
	{"name": "ハンマー", "radius": 1.2, "depth": 1.6},
	{"name": "ダイナマイト", "radius": 2.2, "depth": 3.5},
	{"name": "油圧ブレーカー", "radius": 3.0, "depth": 6.0},
	{"name": "ドリル", "radius": 4.5, "depth": 12.0},
	{"name": "惑星破壊ドリル", "radius": 8.0, "depth": 30.0},
]
# depth (m at R=128) where each layer starts; tool index = layer index
const LAYERS := [
	{"name": "表土", "from": 0.0},
	{"name": "粘土・砂岩", "from": 1.5},
	{"name": "花崗岩", "from": 6.0},
	{"name": "玄武岩・鉄鉱層", "from": 18.0},
	{"name": "マグマ層", "from": 45.0},
	{"name": "金属の外核", "from": 80.0},
	{"name": "超硬い内核", "from": 105.0},
	{"name": "中心核", "from": 122.0},
]

var radius := 128.0
var dents: Array = []        # {dir, depth, ang}
var fragments: Array = []    # {node, vel, t}
var destroyed := 0
var tool_level := 0
var player_pos := Vector3.ZERO
var player_vel := Vector3.ZERO
var heading := Vector3.UP    # tangent forward
var pitch := -0.15
var on_ground := true
var swing_t := 0.0
var camera: Camera3D
var hand: Node3D
var terrain_mi: MeshInstance3D
var props_root: Node3D
var hud_label: Label
var notice_label: Label
var debug_label: Label
var tool_btn: Button
var jp_font: Font
var rng := RandomNumberGenerator.new()
var cam_override := false
var touch_move := Vector2.ZERO
var move_touch_id := -1  # v0.123 fixed roles, same as main scene
var look_touch_id := -1
var touches := {}
var mouse_down := {}
var notice_t := 0.0
# v0.108: village economy on the planet (migration step 2)
var money := 0
var bag_kg := 0.0
var bag_value := 0
const BAG_CAP := 40.0
var shop_btn: Button
var shop_dir := Vector3.ZERO
var plot_dir := Vector3.ZERO
var plot_built := false
var plot_root: Node3D
# v0.109: living mobs on the sphere. Each mob keeps its own surface
# dir + tangent heading; "up" is always dir, so sheep/villagers stand
# correctly even on the far side of the planet.
var mobs: Array = []  # {node,kind,dir,heading,speed,timer,state,legs,head,route,route_i}
# v0.113 water: lake basin SE of spawn; sea in the original lowlands.
const LAKE_EAST := 26.0
const LAKE_NORTH := -20.0
const LAKE_R_M := 9.0
const LAKE_LEVEL_H := -0.35
var water_mi: MeshInstance3D
var water_mat: ShaderMaterial  # v0.138 waves + shore foam
var water_vertex_count := 0
var water_shore_vertex_count := 0
var world_env: Environment
var oxygen := 100.0
var hp := 100.0
var eye_underwater := false
var water_depth := 0.0
var swimming := false
var fish: Array = []  # {node,ang,rad_m,speed,phase}
# v0.119 caves under the surface, discovered only by digging through
var caves: Array = []  # {dir,ceiling,floor_depth,r_m,open,root,clue,crystals}
var cave_root: Node3D
var tunnel_root: Node3D
var tunnel_built := false
var plug_hp := 3
var plug_node: Node3D
const PLUG_T := 0.55
# v0.121 underground lake in the deep cave: a real bounded water
# body (not height-based seepage), so swimming/oxygen apply there
# and nowhere else underground.
const UG_LAKE_R_M := 2.9
var ug_lake_root: Node3D
var ug_fish: Array = []  # {node,ang,speed,phase}
# v0.123 magma fissure in the deep cave, opposite the underground lake
const MAGMA_R_M := 2.3
var magma_root: Node3D
var embers: Array = []  # {node,x,z,phase}
var obsidian: Array = []  # {node,collected}
var heat := 0.0
# v0.125 descent past the magma fissure to a deeper chamber
var descent_built := false
var descent_plug_hp := 4
var descent_plug_node: Node3D
var descent_root: Node3D
var gold_ore: Array = []  # {node,collected}
# v0.127 underground empire gate + hall past the magma chamber
var empire_door_hp := 5
var empire_door_node: Node3D
var empire_chest_node: Node3D
var empire_chest_taken := false
# v0.128 emperor audience: tribute or fight the throne guards
var empire_emperor_node: Node3D
var empire_guards: Array = []  # {node,spear,hp,state}
var empire_pass := false
var empire_hostile := false
var empire_audience := false
var tribute_btn: Button
var guard_poke_t := 0.0
# v0.129 core road behind the pass gate (hall left wall)
var core_gate_open := false
var core_gate_node: Node3D
var core_crystal_node: Node3D
var core_crystal_taken := false
var core_notice_t := 0.0
# v0.130 bedrock wall + molten outer core beyond the crystal
var bedrock_hp := 3
var bedrock_node: Node3D
var core_metal_node: Node3D
var core_metal_taken := false
# v0.131 super-hard inner-core wall + solid inner core beyond
var inner_wall_hp := 4
var inner_wall_node: Node3D
var inner_shard_node: Node3D
var inner_shard_taken := false
# v0.133 centre core body inside the inner-core sphere
var centre_core_hp := 5
var centre_core_node: Node3D
var centre_crystal_node: Node3D
var centre_crystal_taken := false
var centre_label: Label3D
const TRIBUTE_YEN := 1000
const DESCENT_DROP := 14.0
const DESCENT_PLUG_T := 0.08

func spawn_dir() -> Vector3:
	return Vector3(0, 0, 1)

func terrain_h(dir: Vector3) -> float:
	# smooth analytic hills; flattened near spawn and antipode village
	var amp := radius * 0.028
	var h := sin(dir.x * 5.1 + 1.7) * cos(dir.y * 4.3 - 0.6) * 0.55 \
		+ sin(dir.z * 7.3 + dir.x * 3.0) * 0.30 \
		+ sin((dir.x + dir.y) * 11.0) * 0.15
	h *= amp
	var flat := 1.0
	for c in [spawn_dir(), -spawn_dir()]:
		var ang := dir.angle_to(c)
		flat = minf(flat, smoothstep(0.02, 0.30, ang))
	h *= flat
	# lake basin: part of the original terrain, so the lake is a real
	# water body; dents dug later never add water anywhere else
	var lake_dist := dir.angle_to(lake_dir()) * radius
	if lake_dist < 12.0:
		var blend := 1.0 - smoothstep(4.0, 12.0, lake_dist)
		h = lerpf(h, -2.3, blend * 0.92)
	return h

func lake_dir() -> Vector3:
	return _dir_at(spawn_dir(), LAKE_EAST, LAKE_NORTH)

func sea_level_h() -> float:
	return -radius * 0.012

func water_level_h(dir: Vector3) -> float:
	# Water exists ONLY in the original sea lowlands and the lake
	# basin. terrain_h is pre-dig, so a dug hole / cave / inland pit
	# below sea level stays dry.
	var h := terrain_h(dir)
	if dir.angle_to(lake_dir()) * radius < LAKE_R_M + 3.0 and h < LAKE_LEVEL_H:
		return LAKE_LEVEL_H
	if h < sea_level_h():
		return sea_level_h()
	return -999.0

func water_surface_r(dir: Vector3) -> float:
	var lvl := water_level_h(dir)
	return radius + lvl if lvl > -900.0 else -1.0

func ug_lake_dir() -> Vector3:
	return _dir_at(caves[1]["dir"], 3.0, 1.2)

func ug_lake_surface_r() -> float:
	return cave_floor_r(caves[1]) + 0.75

func ug_lake_bottom_r() -> float:
	return cave_floor_r(caves[1]) - 1.1

func in_ug_lake(pos: Vector3) -> bool:
	return caves.size() >= 2 \
		and pos.normalized().angle_to(ug_lake_dir()) * radius < UG_LAKE_R_M \
		and pos.length() < cave_ceiling_r(caves[1]) + 0.5

func magma_dir() -> Vector3:
	return _dir_at(caves[1]["dir"], -2.2, 3.8)

func magma_surface_r() -> float:
	return cave_floor_r(caves[1]) + 0.18

func in_magma(pos: Vector3) -> bool:
	return caves.size() >= 2 and magma_root != null \
		and pos.normalized().angle_to(magma_dir()) * radius < MAGMA_R_M \
		and pos.length() < magma_surface_r() + 0.35 \
		and pos.length() > cave_floor_r(caves[1]) - 0.6

func heat_at(pos: Vector3) -> float:
	if in_core_road(pos):
		var prog := clampf((-2.3 - empire_local(pos).x) / 18.0, 0.0, 1.0)
		return 0.55 + 0.45 * prog
	if in_empire_hall(pos):
		return 0.45
	if in_descent_chamber(pos):
		return 1.0 if in_magma_river(pos) else 0.75
	if caves.size() < 2 or magma_root == null:
		return 0.0
	var d := pos.normalized().angle_to(magma_dir()) * radius
	if pos.length() > cave_ceiling_r(caves[1]) + 0.5:
		return 0.0
	return clampf(1.0 - maxf(0.0, d - MAGMA_R_M) / 3.0, 0.0, 1.0)

func descent_start_dir() -> Vector3:
	return _dir_at(magma_dir(), -3.4, 1.8)

func descent_end_dir() -> Vector3:
	return _dir_at(magma_dir(), -13.0, 6.0)

func descent_dir(t: float) -> Vector3:
	return descent_start_dir().slerp(descent_end_dir(), t).normalized()

func descent_floor_r(t: float) -> float:
	return cave_floor_r(caves[1]) - DESCENT_DROP * t

func descent_point(t: float) -> Vector3:
	return descent_dir(t) * descent_floor_r(t)

func descent_t_for(pos: Vector3) -> float:
	if not descent_built:
		return -1.0
	var best := -1.0
	var best_d := 2.3
	for i in 41:
		var t := float(i) / 40.0
		var d := pos.distance_to(descent_point(t))
		if d < best_d:
			best_d = d
			best = t
	return best

func in_descent_chamber(pos: Vector3) -> bool:
	return descent_built and pos.normalized().angle_to(descent_end_dir()) * radius < 7.5 \
		and pos.length() < descent_floor_r(1.0) + 4.5

func in_magma_river(pos: Vector3) -> bool:
	# the river strip crosses the chamber centre; it burns like the
	# fissure pool and is never water (no swim / oxygen)
	if not in_descent_chamber(pos):
		return false
	var local := pos - descent_point(1.0)
	var up := descent_end_dir()
	var side := (descent_end_dir() - descent_start_dir())
	side = (side - up * side.dot(up)).normalized()
	return absf(local.dot(side)) < 1.1 and pos.length() < descent_floor_r(1.0) + 0.4 \
		and not on_obsidian_bridge(pos)

func chamber_axes() -> Array:
	var up := descent_end_dir()
	var fwd := descent_end_dir() - descent_start_dir()
	fwd = (fwd - up * fwd.dot(up)).normalized()
	var right := fwd.cross(up).normalized()
	return [right, up, fwd]

func on_obsidian_bridge(pos: Vector3) -> bool:
	# v0.126: obsidian slabs across the magma river at chamber x=0
	if not descent_built:
		return false
	var axes := chamber_axes()
	var local := pos - descent_point(1.0)
	return absf(local.dot(axes[0])) < 0.9 and absf(local.dot(axes[2])) < 2.1 \
		and pos.length() > descent_floor_r(1.0) - 0.5 \
		and pos.length() < descent_floor_r(1.0) + 1.2

func empire_gate_pos() -> Vector3:
	var axes := chamber_axes()
	return descent_point(1.0) + axes[2] * 5.0

func empire_local(pos: Vector3) -> Vector3:
	# (right, up, fwd) metres from the chamber centre
	var axes := chamber_axes()
	var local := pos - descent_point(1.0)
	return Vector3(local.dot(axes[0]), local.dot(axes[1]),
		local.dot(axes[2]))

func in_empire_hall(pos: Vector3) -> bool:
	if not descent_built:
		return false
	var l := empire_local(pos)
	return l.z > 4.6 and l.z < 10.4 and absf(l.x) < 2.3 \
		and l.y > -0.6 and l.y < 4.2

func core_floor_y(x: float) -> float:
	# corridor floor height (empire-local y) by empire-local x:
	# hall floor 0 at the gate, sloping to -6, then flat chamber
	if x >= -2.3:
		return 0.0
	if x > -11.0:
		return -6.0 * (-2.3 - x) / 8.7
	if x >= -15.5:
		return -6.0
	if x > -19.0:
		return -6.0 - 3.0 * (-15.5 - x) / 3.5
	if x >= -23.6:
		return -9.0
	if x <= -27.1:
		return -12.0
	return -9.0 - 3.0 * (-23.6 - x) / 3.5

func in_core_road(pos: Vector3) -> bool:
	if not descent_built:
		return false
	var l := empire_local(pos)
	return l.x < -1.9 and l.x > -31.6 and absf(l.z - 7.9) < 1.9 \
		and l.y > -12.5 and l.y < 2.5

func core_gate_pos() -> Vector3:
	var axes := chamber_axes()
	return descent_point(1.0) + axes[0] * -2.35 + axes[2] * 7.9

func bedrock_pos() -> Vector3:
	var axes := chamber_axes()
	return descent_point(1.0) + axes[0] * -15.4 + axes[1] * -4.6 \
		+ axes[2] * 7.9

func in_molten_core(pos: Vector3) -> bool:
	# v0.130 molten metal pool: burns, but is not water
	if not descent_built or bedrock_hp > 0:
		return false
	var l := empire_local(pos)
	return l.x < -20.0 and l.x > -22.9 and absf(l.z - 7.9) < 1.55 \
		and l.y < -8.3

func dig_bedrock() -> bool:
	if bedrock_hp <= 0 or not descent_built:
		return false
	swing_t = 0.35
	if tool_level < 4:
		_notice("超硬い岩盤だ！ ダイナマイト以上で爆破できる")
		return false
	bedrock_hp -= 1
	destroyed += 1
	_spawn_loose_fragments(bedrock_pos() + descent_end_dir() * 0.4,
		descent_end_dir(), Color(0.22, 0.20, 0.28), 8, 0.8, 120)
	if bedrock_node:
		bedrock_node.scale = Vector3(1.0,
			0.45 + 0.18 * float(bedrock_hp), 1.0)
	if bedrock_hp <= 0:
		if bedrock_node:
			bedrock_node.visible = false
		_notice("岩盤を爆破した！ 奥は金属の外核だ")
	else:
		_notice("岩盤にひびが入った（あと%d回）" % bedrock_hp)
	return true

func inner_wall_pos() -> Vector3:
	var axes := chamber_axes()
	return descent_point(1.0) + axes[0] * -23.5 + axes[1] * -7.6 \
		+ axes[2] * 7.9

func dig_inner_wall() -> bool:
	# v0.131: dynamite is not enough - hydraulic breaker or better
	if inner_wall_hp <= 0 or not descent_built or bedrock_hp > 0:
		return false
	swing_t = 0.35
	if tool_level < 5:
		_notice("超硬い内核の壁だ！ 油圧ブレーカー以上で砕ける")
		return false
	inner_wall_hp -= 1
	destroyed += 1
	_spawn_loose_fragments(inner_wall_pos() + descent_end_dir() * 0.4,
		descent_end_dir(), Color(0.85, 0.80, 0.72), 8, 0.9, 200)
	if inner_wall_node:
		inner_wall_node.scale = Vector3(1.0,
			0.40 + 0.15 * float(inner_wall_hp), 1.0)
	if inner_wall_hp <= 0:
		if inner_wall_node:
			inner_wall_node.visible = false
		_notice("内核の壁を砕いた！ 奥は超硬い内核だ")
	else:
		_notice("内核の壁にひびが入った（あと%d回）" % inner_wall_hp)
	return true

func centre_core_pos() -> Vector3:
	var axes := chamber_axes()
	return descent_point(1.0) + axes[0] * -30.2 + axes[1] * -10.9 \
		+ axes[2] * 7.9

func dig_centre_core() -> bool:
	# v0.133: only a drill or better can dig the inner-core sphere
	if centre_core_hp <= 0 or not descent_built or inner_wall_hp > 0:
		return false
	swing_t = 0.35
	if tool_level < 6:
		_notice("超硬い内核だ！ ドリル以上で掘れる")
		return false
	centre_core_hp -= 1
	destroyed += 1
	_spawn_loose_fragments(centre_core_pos() + descent_end_dir() * 0.6,
		descent_end_dir(), Color(1.0, 0.82, 0.50), 8, 1.0, 300)
	if centre_core_node:
		var sc := 0.55 + 0.09 * float(centre_core_hp)
		centre_core_node.scale = Vector3(sc, sc, sc)
	if centre_core_hp <= 0:
		if centre_core_node:
			centre_core_node.visible = false
		if centre_crystal_node:
			centre_crystal_node.visible = true
		if centre_label:
			centre_label.text = "中心核"
		_notice("内核が割れた！ 中から中心核の結晶が現れた")
	else:
		_notice("内核を掘った（あと%d回）" % centre_core_hp)
	return true

func try_open_core_gate() -> bool:
	if core_gate_open:
		return true
	if not empire_pass:
		if core_notice_t <= 0.0:
			core_notice_t = 2.5
			_notice("中心核への道の門だ。地下帝国の通行証が要る")
		return false
	core_gate_open = true
	_notice("通行証で門が開いた！ 中心核への道だ")
	return true

func dig_empire_door() -> bool:
	if empire_door_hp <= 0 or not descent_built:
		return false
	swing_t = 0.35
	if tool_level < 3:
		_notice("地下帝国の鉄の扉だ！ ハンマー以上で壊せる")
		return false
	empire_door_hp -= 1
	destroyed += 1
	_spawn_loose_fragments(empire_gate_pos() + descent_end_dir() * 1.2,
		descent_end_dir(), Color(0.35, 0.36, 0.42), 4, 0.5, 60)
	if empire_door_node:
		empire_door_node.scale = Vector3(1.0,
			0.55 + 0.09 * float(empire_door_hp), 1.0)
	if empire_door_hp <= 0:
		if empire_door_node:
			empire_door_node.visible = false
		_notice("鉄の扉を壊した！ 地下帝国へ入れる")
	else:
		_notice("鉄の扉にひび（あと%d回）" % empire_door_hp)
	return true

func pay_tribute() -> bool:
	if empire_pass or empire_hostile or empire_door_hp > 0:
		return false
	if money < TRIBUTE_YEN:
		_notice("貢物が足りない（¥1,000）…金鉱石を売ってこよう")
		return false
	money -= TRIBUTE_YEN
	empire_pass = true
	for g in empire_guards:
		g["state"] = "salute"
	_notice("皇帝「よい。地下帝国の通行証を授けよう」衛兵が敬礼した")
	return true

func hit_guard(g: Dictionary) -> bool:
	if int(g.get("hp", 0)) <= 0 or empire_pass:
		return false
	swing_t = 0.35
	if tool_level < 3:
		_notice("衛兵の鎧は硬い！ ハンマー以上で戦える")
		return false
	if not empire_hostile:
		empire_hostile = true
		_notice("衛兵「皇帝に手向かうか！」槍を構えた")
	for gg in empire_guards:
		if int(gg["hp"]) > 0:
			gg["state"] = "hostile"
	g["hp"] = int(g["hp"]) - 1
	var gn: Node3D = g["node"]
	_spawn_loose_fragments(gn.global_position + descent_end_dir() * 1.2,
		descent_end_dir(), Color(0.55, 0.58, 0.66), 4, 0.4, 40)
	if int(g["hp"]) <= 0:
		g["state"] = "down"
		gn.rotation.x = -PI / 2.0
		gn.position.y = 0.35
		_notice("衛兵を倒した！")
		var alive := 0
		for gg in empire_guards:
			if int(gg["hp"]) > 0:
				alive += 1
		if alive == 0 and not empire_pass:
			empire_pass = true
			empire_hostile = false
			money += 2500
			_notice("皇帝「参った！通行証と金貨¥2,500をやる」")
	else:
		_notice("衛兵に一撃（あと%d回）" % int(g["hp"]))
	return true

func dig_gold_ore(go: Dictionary) -> bool:
	# v0.126: gold is dug, not walked into. Hammer+, 3 hits; each
	# hit knocks gold fragments loose into the bag economy.
	if go.get("collected", false):
		return false
	swing_t = 0.35
	if tool_level < 3:
		_notice("金鉱石だ！ ハンマー以上で掘れる")
		return false
	go["hp"] = int(go.get("hp", 3)) - 1
	destroyed += 1
	var gnode: Node3D = go["node"]
	gnode.scale = Vector3.ONE * (0.45 + 0.18 * float(go["hp"]))
	_spawn_loose_fragments(gnode.global_position, descent_end_dir(),
		Color(1.0, 0.78, 0.2), 5, 0.8, 130)
	if int(go["hp"]) <= 0:
		go["collected"] = true
		gnode.visible = false
		_notice("金鉱石を掘り切った！ 欠片を袋に入れて売ろう")
	else:
		_notice("金鉱石にひび（あと%d回）欠片が袋へ" % int(go["hp"]))
	return true

func _spawn_loose_fragments(at: Vector3, up: Vector3, color: Color,
		n: int, kg: float, yen: int) -> void:
	var north := Vector3.UP - up * Vector3.UP.dot(up)
	if north.length() < 0.01:
		north = Vector3.RIGHT
	north = north.normalized()
	var east := north.cross(up).normalized()
	for i in n:
		var sz := rng.randf_range(0.09, 0.17)
		var node := _box(self, Vector3(sz, sz * 0.7, sz * 1.2),
			at + up * 0.25 + (east * rng.randf_range(-0.4, 0.4)
			+ north * rng.randf_range(-0.4, 0.4)), color)
		node.rotation = Vector3(rng.randf_range(0, TAU),
			rng.randf_range(0, TAU), rng.randf_range(0, TAU))
		var vel := east * rng.randf_range(-1.0, 1.0) \
			+ north * rng.randf_range(-1.0, 1.0) + up * rng.randf_range(1.4, 2.6)
		fragments.append({"node": node, "vel": vel, "t": 0.0,
			"kg": kg, "yen": yen})

func dig_descent_plug() -> bool:
	if descent_plug_hp <= 0 or not descent_built:
		return false
	swing_t = 0.35
	if tool_level < 3:
		_notice("冷えた玄武岩だ！ ハンマー以上で掘れる")
		return false
	descent_plug_hp -= 1
	destroyed += 1
	if descent_plug_node:
		descent_plug_node.scale = Vector3.ONE * (0.45 + 0.14 * float(descent_plug_hp))
	if descent_plug_hp <= 0:
		if descent_plug_node:
			descent_plug_node.queue_free()
			descent_plug_node = null
		_notice("玄武岩を掘り抜けた！ マグマ層へ下る道が開いた")
	else:
		_notice("玄武岩にひびが入った（あと%d回）" % descent_plug_hp)
	return true

func water_surface_r_at(pos: Vector3) -> float:
	# position-based: the underground lake only counts below ground,
	# surface sea/lake only by their original mask
	if in_ug_lake(pos):
		return ug_lake_surface_r()
	if pos.length() < radius - 3.0:
		return -1.0  # deep underground: surface sea/lake mask never applies
	return water_surface_r(pos.normalized())

func eye_under_at(pos: Vector3) -> bool:
	var surf := water_surface_r_at(pos)
	return surf > 0.0 and pos.length() + 1.7 < surf

func cave_surface_r(cave: Dictionary) -> float:
	return radius + terrain_h(cave["dir"])

func cave_ceiling_r(cave: Dictionary) -> float:
	return cave_surface_r(cave) - float(cave["ceiling"])

func cave_floor_r(cave: Dictionary) -> float:
	return cave_surface_r(cave) - float(cave["floor_depth"])

func floor_radius_for(pos: Vector3) -> float:
	# Inside an opened cave (below its ceiling) the floor is the cave
	# floor; everywhere else it is the (possibly dug) surface. This
	# keeps a jump inside the cave from snapping up through the roof.
	var dir := up_at(pos)
	if in_ug_lake(pos) and pos.length() < ug_lake_surface_r() + 0.4:
		return ug_lake_bottom_r()
	if descent_built and pos.length() < radius + terrain_h(dir) - 2.0:
		if in_core_road(pos):
			return descent_floor_r(1.0) + core_floor_y(empire_local(pos).x)
		if in_empire_hall(pos):
			return descent_floor_r(1.0)
		if in_descent_chamber(pos):
			if on_obsidian_bridge(pos):
				return descent_floor_r(1.0) + 0.32
			return descent_floor_r(1.0)
		var dt := descent_t_for(pos)
		if dt >= 0.0:
			return descent_floor_r(dt)
	for cave in caves:
		if cave["open"] and dir.angle_to(cave["dir"]) * radius < float(cave["r_m"]) \
				and pos.length() < cave_ceiling_r(cave):
			return cave_floor_r(cave)
	if tunnel_built and pos.length() < radius + terrain_h(dir) - 2.0:
		var tt := tunnel_t_for(pos)
		if tt >= 0.0:
			return tunnel_floor_r(tt)
	return ground_radius(dir)

func darkness_at(pos: Vector3) -> float:
	# graded darkness by depth below the original surface (0..1)
	var dir := up_at(pos)
	var below := (radius + terrain_h(dir)) - pos.length()
	return clampf((below - 3.0) / 6.0, 0.0, 1.0)

func near_rope(pos: Vector3) -> Dictionary:
	for cave in caves:
		if not cave["open"]:
			continue
		var rope_dir: Vector3 = cave["rope_dir"]
		if pos.normalized().angle_to(rope_dir) * radius < 1.6 \
				and pos.length() > cave_floor_r(cave) - 0.5 \
				and pos.length() < cave_surface_r(cave) + 0.6:
			return cave
	return {}

func tunnel_dir(t: float) -> Vector3:
	return (caves[0]["dir"] as Vector3).slerp(caves[1]["dir"], t).normalized()

func tunnel_floor_r(t: float) -> float:
	return lerpf(cave_floor_r(caves[0]), cave_floor_r(caves[1]), t)

func tunnel_point(t: float) -> Vector3:
	return tunnel_dir(t) * tunnel_floor_r(t)

func tunnel_t_for(pos: Vector3) -> float:
	# nearest tunnel sample within corridor width, else -1
	if caves.size() < 2:
		return -1.0
	var best := -1.0
	var best_d := 2.1
	for i in 41:
		var t := float(i) / 40.0
		var d := pos.distance_to(tunnel_point(t))
		if d < best_d:
			best_d = d
			best = t
	return best

func dig_plug() -> bool:
	if plug_hp <= 0 or not tunnel_built:
		return false
	swing_t = 0.35
	if tool_level < 2:
		_notice("硬い岩盤だ！ 鉄のシャベル以上で掘れる")
		return false
	plug_hp -= 1
	destroyed += 1
	if plug_node:
		plug_node.scale = Vector3.ONE * (0.55 + 0.15 * float(plug_hp))
	if plug_hp <= 0:
		if plug_node:
			plug_node.queue_free()
			plug_node = null
		_notice("岩盤を掘り抜けた！ 通路が深い洞窟へ続いている")
	else:
		_notice("岩盤にひびが入った（あと%d回）" % plug_hp)
	return true

func dent_depth(dir: Vector3) -> float:
	var total := 0.0
	for d in dents:
		var ang := dir.angle_to(d["dir"])
		var ar: float = d["ang"]
		if ang < ar:
			total += float(d["depth"]) * (0.5 + 0.5 * cos(PI * ang / ar))
	return total

func ground_radius(dir: Vector3) -> float:
	return radius + terrain_h(dir) - dent_depth(dir)

func depth_at(dir: Vector3) -> float:
	return dent_depth(dir)

func layer_at(depth: float) -> int:
	var scaled := depth * 128.0 / radius
	var idx := 0
	for i in LAYERS.size():
		if scaled >= float(LAYERS[i]["from"]):
			idx = i
	return idx

func up_at(pos: Vector3) -> Vector3:
	if pos.length() < 0.001:
		return Vector3.UP
	return pos.normalized()

func _ready() -> void:
	rng.seed = 107
	if ResourceLoader.exists("res://fonts/NotoSansJP.ttf"):
		jp_font = load("res://fonts/NotoSansJP.ttf")
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-50, -30, 0)
	sun.light_energy = 1.15
	sun.shadow_enabled = true
	add_child(sun)
	var we := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.35, 0.62, 0.88)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.75, 0.82, 0.95)
	env.ambient_light_energy = 0.55
	we.environment = env
	world_env = env
	add_child(we)
	camera = Camera3D.new()
	camera.fov = 72.0
	camera.near = 0.05
	camera.far = 2000.0
	add_child(camera)
	hand = Node3D.new()
	camera.add_child(hand)
	_build_hand()
	props_root = Node3D.new()
	add_child(props_root)
	terrain_mi = MeshInstance3D.new()
	add_child(terrain_mi)
	water_mi = MeshInstance3D.new()
	add_child(water_mi)
	_build_hud()
	reset_player()
	rebuild_planet()
	_handle_dev_args()

func reset_player() -> void:
	var d := spawn_dir()
	player_pos = d * (ground_radius(d) + 0.05)
	heading = Vector3.UP  # tangent at spawn (up = +Z)
	player_vel = Vector3.ZERO
	pitch = -0.15
	cam_override = false

func rebuild_planet() -> void:
	shop_dir = _dir_at(spawn_dir(), 16.0, 4.0)
	plot_dir = _dir_at(spawn_dir(), -16.0, 10.0)
	dents.clear()
	destroyed = 0
	for f in fragments:
		(f["node"] as Node3D).queue_free()
	fragments.clear()
	_build_terrain_mesh()
	_build_water_mesh()
	_build_props()
	_build_caves()
	reset_player()
	_update_hud()

func _build_terrain_mesh() -> void:
	var sectors := 160
	var rings := 110
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var verts: Array = []
	for ri in rings + 1:
		var phi := PI * float(ri) / float(rings)  # 0..PI from +Y
		var row: Array = []
		for si in sectors + 1:
			var theta := TAU * float(si) / float(sectors)
			var dir := Vector3(sin(phi) * cos(theta), cos(phi), sin(phi) * sin(theta))
			var r := ground_radius(dir)
			row.append(dir * r)
		verts.append(row)
	for ri in rings:
		for si in sectors:
			var a: Vector3 = verts[ri][si]
			var b: Vector3 = verts[ri][si + 1]
			var c: Vector3 = verts[ri + 1][si]
			var d: Vector3 = verts[ri + 1][si + 1]
			for v in [a, c, b, b, c, d]:
				st.set_color(_color_at(v))
				st.add_vertex(v)
	st.generate_normals()
	var mat := StandardMaterial3D.new()
	mat.vertex_color_use_as_albedo = true
	mat.roughness = 0.95
	terrain_mi.mesh = st.commit()
	terrain_mi.material_override = mat

func _build_water_mesh() -> void:
	# surface shell only over the original water mask (sea + lake);
	# the mask ignores dents, so digging never extends the water.
	# v0.138: vertex COLOR.r bakes shallowness from the original
	# terrain so waves flatten and foam at the real shore.
	var sectors := 160
	var rings := 110
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var dirs: Array = []
	for ri in rings + 1:
		var phi := PI * float(ri) / float(rings)
		var row: Array = []
		for si in sectors + 1:
			var theta := TAU * float(si) / float(sectors)
			row.append(Vector3(sin(phi) * cos(theta), cos(phi), sin(phi) * sin(theta)))
		dirs.append(row)
	water_vertex_count = 0
	water_shore_vertex_count = 0
	for ri in rings:
		for si in sectors:
			var quad: Array = [dirs[ri][si], dirs[ri][si + 1],
				dirs[ri + 1][si], dirs[ri + 1][si + 1]]
			var lvl := -999.0
			for d in quad:
				lvl = maxf(lvl, water_level_h(d))
			if lvl < -900.0:
				continue
			for idx in [0, 2, 1, 1, 2, 3]:
				var d: Vector3 = quad[idx]
				var depth := lvl - terrain_h(d)
				var shallow := clampf(1.0 - depth / 1.4, 0.0, 1.0)
				st.set_color(Color(shallow, 0.5, 0.5, 1.0))
				st.set_normal(d)
				st.add_vertex(d * (radius + lvl))
				water_vertex_count += 1
				if shallow > 0.55:
					water_shore_vertex_count += 1
	water_mat = ShaderMaterial.new()
	var sh := Shader.new()
	sh.code = """
shader_type spatial;
render_mode blend_mix, depth_draw_never, cull_disabled,
	diffuse_burley, specular_schlick_ggx;
uniform vec4 albedo : source_color = vec4(0.10, 0.42, 0.72, 0.78);
uniform float strength = 0.7;
varying vec3 wp;
varying float shallow_v;
varying float crest;
void vertex() {
	wp = VERTEX;
	shallow_v = COLOR.r;
	vec3 up = normalize(VERTEX);
	// waves travel over the sphere, grow with the canopy wind,
	// flatten over the shallows; the shore edge pulses radially
	float shoal = 1.0 - 0.78 * smoothstep(0.60, 0.92, shallow_v);
	float amp = 0.085 * (0.45 + 0.65 * strength) * shoal;
	float p1 = dot(wp, vec3(0.52, 0.21, 0.39))
		- TIME * (1.05 + strength * 0.85);
	float p2 = dot(wp, vec3(-0.34, 0.47, 0.71)) - TIME * 1.65;
	float h = (sin(p1) * 0.68 + sin(p2) * 0.32) * amp;
	crest = amp > 0.001 ? h / max(amp, 0.001) : 0.0;
	float lap = smoothstep(0.55, 0.92, shallow_v)
		* (0.5 + 0.5 * sin(TIME * 0.85 + wp.x * 0.075
			+ wp.z * 0.058)) * 0.05;
	VERTEX += up * (h + lap);
	NORMAL = up;
}
void fragment() {
	vec3 deep = albedo.rgb * 0.86;
	vec3 shoal_col = mix(albedo.rgb, vec3(0.20, 0.62, 0.66), 0.38);
	vec3 col = mix(deep, shoal_col,
		smoothstep(0.15, 0.88, shallow_v));
	col += vec3(0.07, 0.09, 0.10) * smoothstep(0.35, 1.0, crest);
	float fres = pow(1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0), 3.0);
	col = mix(col, vec3(0.55, 0.72, 0.88), fres * 0.25);
	float n = sin(wp.x * 2.1 + sin(wp.z * 1.7) * 2.0)
		* sin(wp.z * 2.3 + sin(wp.x * 1.3) * 2.0);
	float band = sin(shallow_v * 14.0 - TIME * 1.9 + n * 2.4);
	float foam = smoothstep(0.68, 0.90, shallow_v)
		* smoothstep(0.45, 0.95, band) * 0.40;
	foam += smoothstep(0.90, 0.985, shallow_v) * 0.45;
	foam += smoothstep(0.82, 1.0, crest) * 0.12
		* clamp(strength, 0.0, 1.5);
	foam = clamp(foam, 0.0, 1.0);
	col = mix(col, vec3(0.96, 0.99, 1.0), foam);
	ALBEDO = col;
	ALPHA = clamp(albedo.a + foam * 0.35, 0.0, 1.0);
	ROUGHNESS = mix(0.28, 0.55, foam);
	SPECULAR = 0.40;
}
"""
	water_mat.shader = sh
	water_mi.mesh = st.commit()
	water_mi.material_override = water_mat

func _color_at(v: Vector3) -> Color:
	var dir := v.normalized()
	var h := terrain_h(dir)
	var dep := dent_depth(dir)
	if dep > 0.4:
		var lay := layer_at(dep)
		var cols := [Color(0.45, 0.32, 0.2), Color(0.6, 0.48, 0.34),
			Color(0.55, 0.55, 0.58), Color(0.32, 0.3, 0.34),
			Color(0.85, 0.3, 0.1), Color(0.75, 0.62, 0.3),
			Color(0.9, 0.85, 0.7), Color(1.0, 0.95, 0.8)]
		return cols[mini(lay, cols.size() - 1)]
	if water_level_h(dir) > -900.0:
		return Color(0.55, 0.5, 0.36)  # lake/sea bed under the water
	if h < -radius * 0.004:
		return Color(0.85, 0.78, 0.55)  # sand
	if h > radius * 0.02:
		return Color(0.92, 0.94, 0.97)  # snow caps
	return Color(0.32, 0.62, 0.3).lerp(Color(0.2, 0.48, 0.24),
		clampf(h / (radius * 0.028) * 0.5 + 0.5, 0.0, 1.0))

func _basis_for(dir: Vector3, yaw: float) -> Basis:
	var up := dir
	var fwd := Vector3.UP.cross(up)
	if fwd.length() < 0.01:
		fwd = Vector3.RIGHT.cross(up)
	fwd = fwd.normalized().rotated(up, yaw)
	var right := fwd.cross(up).normalized()
	return Basis(right, up, -fwd)

func _place(node: Node3D, dir: Vector3, yaw: float, lift: float) -> void:
	node.transform = Transform3D(_basis_for(dir, yaw),
		dir * (ground_radius(dir) + lift))

func _box(parent: Node3D, size: Vector3, pos: Vector3, col: Color) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var bm := BoxMesh.new()
	bm.size = size
	mi.mesh = bm
	var m := StandardMaterial3D.new()
	m.albedo_color = col
	m.roughness = 0.9
	mi.material_override = m
	mi.position = pos
	parent.add_child(mi)
	return mi

func _sphere(parent: Node3D, r: float, pos: Vector3, col: Color) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = r
	sm.height = r * 2.0
	sm.radial_segments = 12
	sm.rings = 8
	mi.mesh = sm
	var m := StandardMaterial3D.new()
	m.albedo_color = col
	m.roughness = 0.95
	mi.material_override = m
	mi.position = pos
	parent.add_child(mi)
	return mi

# v0.136 canopy wind: same shader family as the island plants.
# Local-space bend (canopy origin is the pivot), gust wave by
# world position so a front visibly travels over the trees.
var _canopy_shader: Shader
var canopy_mats: Array = []
var wind_time := 0.0
var wind_strength := 0.7

func _canopy_material(col: Color, r: float) -> ShaderMaterial:
	if not _canopy_shader:
		_canopy_shader = Shader.new()
		_canopy_shader.code = """
shader_type spatial;
render_mode diffuse_lambert_wrap, specular_disabled;
uniform vec4 albedo : source_color = vec4(1.0);
uniform float strength = 0.7;
uniform float half_h = 1.0;
void vertex() {
	float flex = clamp(VERTEX.y / (2.0 * half_h) + 0.5, 0.0, 1.0);
	flex = flex * flex * (3.0 - 2.0 * flex);
	vec3 origin = MODEL_MATRIX[3].xyz;
	float wave = 0.55 + 0.45 * sin(TIME * 1.7
		- (origin.x * 0.8 + origin.z * 0.6) * 0.42);
	float flutter = sin(TIME * 5.1 + origin.x * 7.3
		+ origin.z * 6.1) * 0.16;
	vec3 off = vec3(0.8, 0.0, 0.6) * strength * 0.13
		* (wave + flutter) * flex;
	off.y -= length(off.xz) * 0.35 * flex;
	VERTEX += vec3(
		dot(off, MODEL_MATRIX[0].xyz) / max(dot(MODEL_MATRIX[0].xyz, MODEL_MATRIX[0].xyz), 0.0001),
		dot(off, MODEL_MATRIX[1].xyz) / max(dot(MODEL_MATRIX[1].xyz, MODEL_MATRIX[1].xyz), 0.0001),
		dot(off, MODEL_MATRIX[2].xyz) / max(dot(MODEL_MATRIX[2].xyz, MODEL_MATRIX[2].xyz), 0.0001));
}
void fragment() {
	ALBEDO = albedo.rgb;
	ROUGHNESS = 1.0;
}
"""
	var mat := ShaderMaterial.new()
	mat.shader = _canopy_shader
	mat.set_shader_parameter("albedo", col)
	mat.set_shader_parameter("half_h", r)
	canopy_mats.append(mat)
	return mat

func _update_canopy_wind(delta: float) -> void:
	wind_time += delta
	wind_strength = clampf(0.62 + 0.38 * sin(wind_time * 0.13)
		+ 0.22 * sin(wind_time * 0.041 + 1.3), 0.22, 1.3)
	for mat in canopy_mats:
		(mat as ShaderMaterial).set_shader_parameter(
			"strength", wind_strength)
	if water_mat:
		water_mat.set_shader_parameter("strength", wind_strength)

func _dir_at(base: Vector3, east_m: float, north_m: float) -> Vector3:
	# move east/north in metres along the sphere from base dir
	var up := base
	var north := Vector3.UP - up * Vector3.UP.dot(up)
	if north.length() < 0.01:
		north = Vector3.RIGHT - up * Vector3.RIGHT.dot(up)
	north = north.normalized()
	var east := north.cross(up).normalized()
	var d := (up + east * (east_m / radius) + north * (north_m / radius)).normalized()
	return d

func _build_props() -> void:
	canopy_mats.clear()
	for c in props_root.get_children():
		c.queue_free()
	var base := spawn_dir()
	# sign at spawn
	var sign_root := Node3D.new()
	props_root.add_child(sign_root)
	_place(sign_root, _dir_at(base, -1.3, 6.5), -PI / 2.0, 0.0)
	_box(sign_root, Vector3(0.12, 1.4, 0.12), Vector3(0, 0.7, 0), Color(0.45, 0.32, 0.2))
	_box(sign_root, Vector3(2.4, 0.9, 0.1), Vector3(0, 1.6, 0), Color(0.95, 0.9, 0.75))
	var lab := Label3D.new()
	lab.text = "惑星試作\n半径%dm" % int(radius)
	lab.font_size = 96
	lab.pixel_size = 0.004
	lab.modulate = Color(0.15, 0.1, 0.05)
	lab.position = Vector3(0, 1.6, -0.08)
	lab.rotation.y = PI
	if jp_font:
		lab.font = jp_font
	sign_root.add_child(lab)
	# trees, house, sheep around spawn; antipode village marker
	for i in 26:
		var ang := rng.randf_range(0, TAU)
		var dist := rng.randf_range(10.0, radius * 0.55)
		var d := _dir_at(base, cos(ang) * dist, sin(ang) * dist)
		if terrain_h(d) < -radius * 0.006:
			continue
		if d.angle_to(lake_dir()) * radius < 11.0:
			continue  # keep the lake clear
		if d.angle_to(shop_dir) * radius < 9.0 or d.angle_to(plot_dir) * radius < 9.0:
			continue  # keep shop / plot districts clear
		var tree := Node3D.new()
		props_root.add_child(tree)
		_place(tree, d, rng.randf_range(0, TAU), 0.0)
		_box(tree, Vector3(0.35, 2.2, 0.35), Vector3(0, 1.1, 0), Color(0.4, 0.28, 0.18))
		var cr := rng.randf_range(1.2, 1.9)
		var canopy := _sphere(tree, cr, Vector3(0, 3.1, 0), Color(0.18, 0.5, 0.22))
		canopy.material_override = _canopy_material(Color(0.18, 0.5, 0.22), cr)
		canopy.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
		var canopy2 := _sphere(tree, 0.9, Vector3(0.8, 2.5, 0.3), Color(0.22, 0.56, 0.26))
		canopy2.material_override = _canopy_material(Color(0.22, 0.56, 0.26), 0.9)
		canopy2.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
	var house := Node3D.new()
	props_root.add_child(house)
	_place(house, _dir_at(base, -9.0, 12.0), 0.4, 0.0)
	_box(house, Vector3(5, 3, 4.5), Vector3(0, 1.5, 0), Color(0.95, 0.9, 0.82))
	var roof := _box(house, Vector3(5.6, 0.3, 3.2), Vector3(0, 3.6, -1.1), Color(0.75, 0.25, 0.2))
	roof.rotation.x = 0.6
	var roof2 := _box(house, Vector3(5.6, 0.3, 3.2), Vector3(0, 3.6, 1.1), Color(0.75, 0.25, 0.2))
	roof2.rotation.x = -0.6
	_box(house, Vector3(1.0, 2.0, 0.15), Vector3(0, 1.0, -2.3), Color(0.45, 0.3, 0.18))
	mobs.clear()
	for i in 5:
		_spawn_sheep(_dir_at(base, rng.randf_range(-7, 7), rng.randf_range(6, 16)))
	# villagers walk real routes between the districts (plaza/shop/plot/house)
	_spawn_villager(_dir_at(base, 2.0, 7.0), Color(0.25, 0.5, 0.85),
		[_dir_at(base, 1.0, 5.0), _dir_at(base, 13.0, 5.5), _dir_at(base, 1.0, 5.0),
			_dir_at(base, -13.0, 11.0)])
	_spawn_villager(_dir_at(base, -4.0, 9.0), Color(0.8, 0.45, 0.2),
		[_dir_at(base, -7.0, 11.0), _dir_at(base, 0.0, 6.0), _dir_at(base, 13.0, 5.5),
			_dir_at(base, 0.0, 6.0)])
	_spawn_villager(_dir_at(base, 5.0, 11.0), Color(0.35, 0.65, 0.35),
		[_dir_at(base, 5.0, 11.0), _dir_at(base, -7.0, 11.0), _dir_at(base, -13.0, 11.0),
			_dir_at(base, -7.0, 11.0)])
	if plot_built:
		_spawn_villager(_dir_at(base, -13.0, 13.0), Color(0.65, 0.35, 0.7),
			[_dir_at(base, -13.0, 13.0), _dir_at(base, 0.0, 6.0), _dir_at(base, 13.0, 5.5),
				_dir_at(base, 0.0, 6.0)])
	# lake life: fish circling under the surface, reeds at the shore
	fish.clear()
	for i in 8:
		var fnode := Node3D.new()
		props_root.add_child(fnode)
		var body := _sphere(fnode, 0.16, Vector3.ZERO, Color(0.95, 0.55, 0.2))
		body.scale = Vector3(0.55, 0.8, 1.9)
		_box(fnode, Vector3(0.03, 0.26, 0.2), Vector3(0, 0, 0.36), Color(0.9, 0.45, 0.15))
		fish.append({"node": fnode, "ang": rng.randf_range(0, TAU),
			"rad_m": rng.randf_range(1.5, 5.5), "speed": rng.randf_range(0.25, 0.5),
			"phase": rng.randf_range(0, TAU)})
	_update_fish(0.0)
	for i in 14:
		var a := rng.randf_range(0, TAU)
		var rd := _dir_at(lake_dir(), cos(a) * rng.randf_range(6.5, 8.0),
			sin(a) * rng.randf_range(6.5, 8.0))
		if water_level_h(rd) < -900.0:
			continue
		var reed := Node3D.new()
		props_root.add_child(reed)
		_place(reed, rd, a, 0.0)
		for j in 3:
			_box(reed, Vector3(0.05, rng.randf_range(0.9, 1.5), 0.05),
				Vector3(rng.randf_range(-0.15, 0.15), 0.6, rng.randf_range(-0.15, 0.15)),
				Color(0.2, 0.55, 0.3))
	# antipode: a flag so walking halfway round has a goal
	var flag := Node3D.new()
	props_root.add_child(flag)
	_place(flag, _dir_at(-base, 2.5, 13.0), 0.0, 0.0)
	_box(flag, Vector3(0.15, 5.0, 0.15), Vector3(0, 2.5, 0), Color(0.5, 0.5, 0.55))
	_box(flag, Vector3(2.2, 1.2, 0.08), Vector3(1.15, 4.3, 0), Color(0.9, 0.2, 0.25))
	_build_village()
	# clouds
	for i in 14:
		var d := Vector3(rng.randf_range(-1, 1), rng.randf_range(-1, 1),
			rng.randf_range(-1, 1)).normalized()
		var cloud := Node3D.new()
		props_root.add_child(cloud)
		_place(cloud, d, 0.0, radius * 0.16)
		_sphere(cloud, radius * 0.03, Vector3.ZERO, Color(1, 1, 1, 0.9))
		_sphere(cloud, radius * 0.022, Vector3(radius * 0.03, 0, 0), Color(1, 1, 1, 0.9))


func _leg(parent: Node3D, pos: Vector3, len_: float, col: Color) -> Node3D:
	var pivot := Node3D.new()
	pivot.position = pos
	parent.add_child(pivot)
	_box(pivot, Vector3(0.13, len_, 0.13), Vector3(0, -len_ * 0.5, 0), col)
	return pivot

# ---------- sheep wool (v0.134, user report: balls stuck on) ----------
# One tuft = nine tapered ribbon strands. Each strand rises from
# the root, curls over sideways and twists as it goes, so a tuft
# reads as a lock of curled wool from every angle. Vertex colour
# runs dark warm root -> cream tip; alpha is flexibility for the
# sway shader (0 at the root, 1 at the tip).
var _wool_tuft_mesh: ArrayMesh
var _wool_shader: Shader

func _wool_tuft() -> ArrayMesh:
	if _wool_tuft_mesh:
		return _wool_tuft_mesh
	var verts := PackedVector3Array()
	var normals := PackedVector3Array()
	var colors := PackedColorArray()
	var indices := PackedInt32Array()
	var wrng := RandomNumberGenerator.new()
	wrng.seed = 20261220
	var root_c := Color(0.70, 0.64, 0.55)
	var mid_c := Color(0.88, 0.83, 0.75)
	var tip_c := Color(0.99, 0.96, 0.90)
	for strand in 8:
		var ang := TAU * float(strand) / 8.0 + wrng.randf_range(-0.3, 0.3)
		var out := Vector3(cos(ang), 0, sin(ang))
		var side0 := Vector3(-sin(ang), 0, cos(ang))
		var root := out * wrng.randf_range(0.0, 0.075)
		var length := wrng.randf_range(0.18, 0.25)
		var tilt := wrng.randf_range(0.05, 0.35)  # lean outward
		var curl := wrng.randf_range(0.16, 0.26)  # tip curls over
		var curl_dir := side0 * (1.0 if strand % 2 == 0 else -1.0)
		var twist := wrng.randf_range(3.6, 5.6) * (1.0 if strand % 3 else -1.0)
		var width0 := wrng.randf_range(0.068, 0.090)
		var base := verts.size()
		for ring in 7:
			var t := float(ring) / 6.0
			var centre := root \
				+ Vector3.UP * (length * (1.15 * t - 0.75 * t * t * t)) \
				+ out * (tilt * length * 0.55 * t) \
				+ curl_dir * (curl * 1.15 * t * t)
			# helical wiggle: the strand spirals as it curls
			var helix := ang + twist * t
			centre += Vector3(cos(helix), 0, sin(helix)) * 0.052 * sin(t * PI * 0.85)
			var ribbon := Vector3(cos(helix + PI / 2.0), 0.25 * sin(twist * t),
				sin(helix + PI / 2.0)).normalized()
			var w := width0 * (0.72 + 0.5 * sin(t * PI)) * (1.0 - 0.5 * t) * 0.5
			var col := root_c.lerp(mid_c, clampf(t * 0.95, 0.0, 1.0)) \
				.lerp(tip_c, clampf((t - 0.72) * 3.2, 0.0, 1.0))
			col.a = t * t  # flexibility: root pinned, tip free
			var nrm := (Vector3.UP * 0.75 + Vector3(-ribbon.z, 0.2, ribbon.x) * 0.45).normalized()
			verts.append(centre - ribbon * w)
			verts.append(centre + ribbon * w)
			normals.append(nrm)
			normals.append(nrm)
			colors.append(col)
			colors.append(col)
		for ring in 6:
			var a := base + ring * 2
			indices.append_array([a, a + 1, a + 2, a + 1, a + 3, a + 2])
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = verts
	arrays[Mesh.ARRAY_NORMAL] = normals
	arrays[Mesh.ARRAY_COLOR] = colors
	arrays[Mesh.ARRAY_INDEX] = indices
	_wool_tuft_mesh = ArrayMesh.new()
	_wool_tuft_mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	return _wool_tuft_mesh

func _wool_material(tint: Color, phase: float) -> ShaderMaterial:
	if not _wool_shader:
		_wool_shader = Shader.new()
		_wool_shader.code = """
shader_type spatial;
render_mode cull_disabled, diffuse_lambert_wrap, specular_disabled;
uniform vec4 tint : source_color = vec4(1.0);
uniform vec3 sway = vec3(0.0);
uniform float wind = 0.012;
uniform float phase0 = 0.0;
varying vec3 vcol;
void vertex() {
	vcol = COLOR.rgb;
	float flex = COLOR.a;
	vec3 origin = MODEL_MATRIX[3].xyz;
	float ph = phase0 + origin.x * 2.9 + origin.z * 2.3 + origin.y * 1.7;
	vec3 gust = vec3(sin(TIME * 2.4 + ph), 0.4 * sin(TIME * 3.3 + ph * 1.6),
		cos(TIME * 2.0 + ph * 0.8)) * wind;
	vec3 bend = sway + gust;
	// bend is in sheep space; bring it into this tuft's local space
	vec3 local_bend = vec3(
		dot(bend, normalize(MODEL_MATRIX[0].xyz)),
		dot(bend, normalize(MODEL_MATRIX[1].xyz)),
		dot(bend, normalize(MODEL_MATRIX[2].xyz)));
	VERTEX += local_bend * flex;
}
void fragment() {
	ALBEDO = vcol * tint.rgb;
	EMISSION = vcol * tint.rgb * 0.04;
	ROUGHNESS = 1.0;
	if (!FRONT_FACING) {
		NORMAL = -NORMAL;
	}
}
"""
	var mat := ShaderMaterial.new()
	mat.shader = _wool_shader
	mat.set_shader_parameter("tint", tint)
	mat.set_shader_parameter("phase0", phase)
	mat.set_shader_parameter("sway", Vector3.ZERO)
	mat.set_shader_parameter("wind", 0.012)
	return mat

# Build the coat: two instanced layers of curl tufts over a small
# dark core. Inner layer short and shadowed, outer layer longer
# with irregular lengths (some outlier locks) for a broken,
# fluffy silhouette. Returns the per-sheep materials for sway.
func _wool_coat(mob: Node3D, centre: Vector3, radii: Vector3,
		head_dir: float, phase: float) -> Array:
	# dark warm core: what shows between locks is shadowed roots,
	# never a bright ball surface
	var core := _sphere(mob, 0.5, centre, Color(0.72, 0.68, 0.62))
	core.scale = radii * 2.0 * 0.92
	var wrng := RandomNumberGenerator.new()
	wrng.seed = 7100 + int(phase * 100.0) % 997
	var inner_ts: Array = []
	var outer_ts: Array = []
	var samples := 135
	for i in samples:
		# fibonacci sphere + jitter: even coverage, no rows
		var fy := 1.0 - 2.0 * (float(i) + 0.5) / float(samples)
		var fr := sqrt(maxf(0.0, 1.0 - fy * fy))
		var fth := float(i) * 2.39996 + wrng.randf_range(-0.25, 0.25)
		var dir := Vector3(cos(fth) * fr, fy + wrng.randf_range(-0.08, 0.08),
			sin(fth) * fr).normalized()
		if dir.y < -0.62:
			continue  # belly stays short: legs and hooves read
		var pos := centre + Vector3(dir.x * radii.x, dir.y * radii.y,
			dir.z * radii.z)
		# keep the face clear: no coat where the head sits
		if head_dir * pos.z > radii.z * 0.72 and pos.y < centre.y + radii.y * 0.55:
			continue
		var normal := Vector3(dir.x / radii.x, dir.y / radii.y,
			dir.z / radii.z).normalized()
		var tangent := normal.cross(Vector3.UP)
		if tangent.length() < 0.05:
			tangent = normal.cross(Vector3.RIGHT)
		tangent = tangent.normalized()
		var bitan := normal.cross(tangent).normalized()
		for layer in 2:
			var roll := wrng.randf_range(0, TAU)
			var tx := tangent * cos(roll) + bitan * sin(roll)
			var tz := tangent * -sin(roll) + bitan * cos(roll)
			var jitter := tangent * wrng.randf_range(-0.05, 0.05) \
				+ bitan * wrng.randf_range(-0.05, 0.05)
			if layer == 0:
				var sc := wrng.randf_range(0.62, 0.85)
				var b := Basis(tx, normal, tz).scaled(
					Vector3(sc, sc * wrng.randf_range(0.8, 1.0), sc))
				inner_ts.append(Transform3D(b, pos * 0.97 + centre * 0.03 + jitter))
			else:
				var len_sc := wrng.randf_range(0.85, 1.28)
				if wrng.randf() < 0.09:
					len_sc *= wrng.randf_range(1.2, 1.4)  # outlier locks
				if dir.y < -0.25:
					len_sc *= 0.62  # shorter skirt above the legs
				var wid := wrng.randf_range(1.15, 1.6)
				var b2 := Basis(tx, normal, tz).scaled(
					Vector3(wid, len_sc, wid))
				outer_ts.append(Transform3D(b2, pos + jitter))
	# tail: a cluster of locks pointing back and down
	for i in 14:
		var tdir := Vector3(wrng.randf_range(-0.45, 0.45),
			wrng.randf_range(-0.15, 0.55), -head_dir).normalized()
		var tpos := centre + Vector3(wrng.randf_range(-0.10, 0.10),
			radii.y * wrng.randf_range(0.05, 0.4), -head_dir * radii.z * 0.98)
		var tx2 := tdir.cross(Vector3.UP).normalized()
		var tz2 := tdir.cross(tx2).normalized()
		var sc2 := wrng.randf_range(0.8, 1.25)
		outer_ts.append(Transform3D(
			Basis(tx2, tdir, tz2).scaled(Vector3(sc2, sc2, sc2)), tpos))
	var mats: Array = []
	var layers := [
		[inner_ts, Color(0.84, 0.82, 0.79)],
		[outer_ts, Color(0.97, 0.95, 0.92)],
	]
	for layer in layers:
		var ts: Array = layer[0]
		var mm := MultiMesh.new()
		mm.transform_format = MultiMesh.TRANSFORM_3D
		mm.mesh = _wool_tuft()
		mm.instance_count = ts.size()
		for i in ts.size():
			mm.set_instance_transform(i, ts[i])
		var mmi := MultiMeshInstance3D.new()
		mmi.multimesh = mm
		mmi.custom_aabb = AABB(Vector3(-1.4, -0.3, -1.4), Vector3(2.8, 2.2, 2.8))
		mmi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		var mat := _wool_material(layer[1], phase)
		mmi.material_override = mat
		mats.append(mat)
		mob.add_child(mmi)
	return mats

# Spring-lag sway: the coat trails behind the body's motion and
# settles with a soft overshoot. Called per sheep each frame with
# the body's velocity in sheep-local space; wind and player
# contact are added by the caller through `extra`.
func _wool_sway(m: Dictionary, delta: float, local_vel: Vector3,
		extra: Vector3, wind: float) -> void:
	if not m.has("wool_mats"):
		return
	var sway: Vector3 = m.get("wool_sway", Vector3.ZERO)
	var sway_vel: Vector3 = m.get("wool_sway_vel", Vector3.ZERO)
	# target: wool lags opposite travel, lifts a little with bounce
	var target := Vector3(-local_vel.x, -absf(local_vel.y) * 0.35,
		-local_vel.z) * 0.045 + extra
	target = target.limit_length(0.16)
	var stiff := 42.0
	var damp := 7.5
	sway_vel += ((target - sway) * stiff - sway_vel * damp) * delta
	sway += sway_vel * delta
	m["wool_sway"] = sway
	m["wool_sway_vel"] = sway_vel
	for mat in m["wool_mats"]:
		(mat as ShaderMaterial).set_shader_parameter("sway", sway)
		(mat as ShaderMaterial).set_shader_parameter("wind", wind)


func _spawn_sheep(dir: Vector3) -> void:
	var node := Node3D.new()
	props_root.add_child(node)
	# v0.134 coat: layered curl tufts, not spheres (head faces -z)
	var wool_mats := _wool_coat(node, Vector3(0, 0.78, 0),
		Vector3(0.46, 0.42, 0.55), -1.0, rng.randf_range(0, TAU))
	var head := Node3D.new()
	head.position = Vector3(0, 0.9, -0.62)
	node.add_child(head)
	_sphere(head, 0.28, Vector3(0, 0, -0.10), Color(0.40, 0.34, 0.32))
	# topknot locks clear of the eyes and ears
	var top_ts: Array = []
	var trng := RandomNumberGenerator.new()
	trng.seed = 4242
	for i in 26:
		var tdir := Vector3(trng.randf_range(-0.7, 0.7), 1.0,
			trng.randf_range(-0.25, 0.55)).normalized()
		var tpos := Vector3(trng.randf_range(-0.20, 0.20),
			trng.randf_range(0.24, 0.32), trng.randf_range(-0.16, 0.10))
		var tx := tdir.cross(Vector3.FORWARD).normalized()
		var tz := tdir.cross(tx).normalized()
		var sc := trng.randf_range(0.55, 0.9)
		top_ts.append(Transform3D(
			Basis(tx, tdir, tz).scaled(Vector3(sc, sc, sc)), tpos))
	var top_mm := MultiMesh.new()
	top_mm.transform_format = MultiMesh.TRANSFORM_3D
	top_mm.mesh = _wool_tuft()
	top_mm.instance_count = top_ts.size()
	for i in top_ts.size():
		top_mm.set_instance_transform(i, top_ts[i])
	var top_mmi := MultiMeshInstance3D.new()
	top_mmi.multimesh = top_mm
	top_mmi.custom_aabb = AABB(Vector3(-1.4, -0.3, -1.4), Vector3(2.8, 2.2, 2.8))
	top_mmi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var top_mat := _wool_material(Color(0.98, 0.96, 0.93), rng.randf_range(0, TAU))
	top_mmi.material_override = top_mat
	wool_mats.append(top_mat)
	head.add_child(top_mmi)
	for side in [-1.0, 1.0]:
		# floppy ears clear of the coat
		var ear := _sphere(head, 0.14, Vector3(side * 0.32, 0.10, -0.02),
			Color(0.40, 0.34, 0.32))
		ear.scale = Vector3(1.15, 0.5, 0.75)
		ear.rotation.z = side * -0.85
		# big glossy eyes with highlight, blush cheeks
		var eye := _sphere(head, 0.075, Vector3(side * 0.14, 0.06, -0.34),
			Color(0.06, 0.05, 0.06))
		eye.scale = Vector3(1, 1.25, 0.55)
		_sphere(head, 0.028, Vector3(side * 0.115, 0.11, -0.39),
			Color(1, 1, 1))
		var cheek := _sphere(head, 0.07, Vector3(side * 0.22, -0.06, -0.30),
			Color(0.98, 0.62, 0.62))
		cheek.scale = Vector3(1, 0.7, 0.4)
	var legs: Array = []
	for lx in [-0.26, 0.26]:
		for lz in [-0.36, 0.36]:
			var pivot := Node3D.new()
			pivot.position = Vector3(lx, 0.52, lz)
			node.add_child(pivot)
			var leg_mi := MeshInstance3D.new()
			var leg_mesh := CylinderMesh.new()
			leg_mesh.radial_segments = 10
			leg_mesh.top_radius = 0.075
			leg_mesh.bottom_radius = 0.065
			leg_mesh.height = 0.48
			leg_mi.mesh = leg_mesh
			var leg_mat := StandardMaterial3D.new()
			leg_mat.albedo_color = Color(0.40, 0.34, 0.32)
			leg_mat.roughness = 0.95
			leg_mi.material_override = leg_mat
			leg_mi.position = Vector3(0, -0.24, 0)
			pivot.add_child(leg_mi)
			var hoof := _sphere(pivot, 0.085, Vector3(0, -0.48, -0.02),
				Color(0.3, 0.25, 0.24))
			hoof.scale = Vector3(1, 0.55, 1.15)
			legs.append(pivot)
	var mob := {"node": node, "kind": "sheep", "dir": dir,
		"heading": Vector3.UP.cross(dir).normalized().rotated(dir, rng.randf_range(0, TAU)),
		"speed": 0.0, "timer": rng.randf_range(0.5, 3.0), "state": "graze",
		"legs": legs, "head": head, "route": [], "route_i": 0,
		"phase": rng.randf_range(0, TAU), "wool_mats": wool_mats}
	mobs.append(mob)
	_place_mob(mob)

func _spawn_villager(dir: Vector3, shirt: Color, route: Array) -> void:
	var node := Node3D.new()
	props_root.add_child(node)
	_box(node, Vector3(0.52, 0.72, 0.3), Vector3(0, 1.12, 0), shirt)  # torso
	_sphere(node, 0.27, Vector3(0, 1.72, 0), Color(0.92, 0.72, 0.55))  # head
	_box(node, Vector3(0.56, 0.14, 0.56), Vector3(0, 1.95, 0), Color(0.85, 0.7, 0.35))  # straw hat
	var arms: Array = []
	for ax in [-0.36, 0.36]:
		var pivot := Node3D.new()
		pivot.position = Vector3(ax, 1.42, 0)
		node.add_child(pivot)
		_box(pivot, Vector3(0.14, 0.62, 0.14), Vector3(0, -0.3, 0), shirt.darkened(0.15))
		arms.append(pivot)
	var legs: Array = []
	for lx in [-0.16, 0.16]:
		legs.append(_leg(node, Vector3(lx, 0.78, 0), 0.78, Color(0.3, 0.28, 0.4)))
	var mob := {"node": node, "kind": "villager", "dir": dir,
		"heading": Vector3.UP.cross(dir).normalized(),
		"speed": 1.6, "timer": 0.0, "state": "walk",
		"legs": legs, "head": arms[0], "arms": arms, "route": route,
		"route_i": 0, "phase": rng.randf_range(0, TAU)}
	mobs.append(mob)
	_place_mob(mob)

func _place_mob(mob: Dictionary) -> void:
	var dir: Vector3 = mob["dir"]
	var heading: Vector3 = (mob["heading"] as Vector3)
	heading = (heading - dir * heading.dot(dir))
	if heading.length() < 0.01:
		heading = Vector3.UP.cross(dir)
		if heading.length() < 0.01:
			heading = Vector3.RIGHT.cross(dir)
	heading = heading.normalized()
	mob["heading"] = heading
	var right := heading.cross(dir).normalized()
	var node: Node3D = mob["node"]
	node.transform = Transform3D(Basis(right, dir, -heading),
		dir * ground_radius(dir))

func _update_mobs(delta: float) -> void:
	for mob in mobs:
		var dir: Vector3 = mob["dir"]
		var heading: Vector3 = mob["heading"]
		mob["phase"] = float(mob["phase"]) + delta * (2.2 + float(mob["speed"]) * 2.4)
		var speed := 0.0
		if mob["kind"] == "sheep":
			mob["timer"] = float(mob["timer"]) - delta
			var to_player := player_pos.normalized()
			if dir.angle_to(to_player) * radius < 3.0:
				# flee: heading away from the player, along the surface
				var away := dir - to_player * dir.dot(to_player)
				if away.length() > 0.01:
					heading = away.normalized()
				mob["state"] = "flee"
				mob["timer"] = maxf(float(mob["timer"]), 0.8)
			elif float(mob["timer"]) <= 0.0:
				if mob["state"] == "graze":
					mob["state"] = "walk"
					heading = heading.rotated(dir, rng.randf_range(-1.4, 1.4))
					mob["timer"] = rng.randf_range(2.0, 5.0)
				else:
					mob["state"] = "graze"
					mob["timer"] = rng.randf_range(2.5, 6.0)
			speed = 3.2 if mob["state"] == "flee" else (0.85 if mob["state"] == "walk" else 0.0)
			var head: Node3D = mob["head"]
			var target_rx := 0.85 if mob["state"] == "graze" else 0.0
			head.rotation.x = lerpf(head.rotation.x, target_rx, clampf(delta * 3.0, 0.0, 1.0))
		else:  # villager: walk the district route, pause briefly at stops
			var route: Array = mob["route"]
			if not route.is_empty():
				var target: Vector3 = route[int(mob["route_i"]) % route.size()]
				var dist_m := dir.angle_to(target) * radius
				if dist_m < 1.4:
					mob["timer"] = float(mob["timer"]) + delta
					speed = 0.0
					if float(mob["timer"]) > 1.6:
						mob["timer"] = 0.0
						mob["route_i"] = (int(mob["route_i"]) + 1) % route.size()
				else:
					var toward := target - dir * dir.dot(target)
					if toward.length() > 0.001:
						var want := toward.normalized()
						heading = heading.slerp(want, clampf(delta * 2.5, 0.0, 1.0)).normalized()
					speed = 1.6
			for ai in (mob["arms"] as Array).size():
				var arm: Node3D = mob["arms"][ai]
				arm.rotation.x = sin(float(mob["phase"])) * 0.55 * speed / 1.6 * (1.0 if ai == 0 else -1.0)
		mob["speed"] = speed
		if speed > 0.01:
			# advance along the great circle; heading rotates with dir so
			# both stay tangent and "up" keeps pointing out of the planet
			var axis := dir.cross(heading).normalized()
			var ang := speed * delta / radius
			dir = dir.rotated(axis, ang).normalized()
			heading = heading.rotated(axis, ang).normalized()
		mob["dir"] = dir
		mob["heading"] = heading
		_place_mob(mob)
		var swing := sin(float(mob["phase"])) * clampf(speed, 0.0, 1.6) * 0.38
		var legs: Array = mob["legs"]
		for li in legs.size():
			(legs[li] as Node3D).rotation.x = swing * (1.0 if li % 2 == 0 else -1.0)
		if speed > 0.01:  # walking bob, along local up via node offset
			var node: Node3D = mob["node"]
			node.position += dir * absf(sin(float(mob["phase"]))) * 0.045
		if mob["kind"] == "sheep":
			# coat lags walking/fleeing and player contact (v0.134);
			# sheep local forward is -z
			var snode: Node3D = mob["node"]
			var contact := Vector3.ZERO
			var to_sheep := snode.global_position - player_pos
			var cd := to_sheep.length()
			if cd > 0.01 and cd < 1.5:
				contact = snode.global_transform.basis.inverse() \
					* (to_sheep / cd) * (1.5 - cd) * 0.10
			var bounce := absf(sin(float(mob["phase"]))) * speed
			_wool_sway(mob, delta, Vector3(0, bounce * 0.55, -speed),
				contact, 0.012 + 0.010 * (0.5 + 0.5
					* sin(Time.get_ticks_msec() / 1000.0 * 0.6
						+ snode.global_position.x * 0.05)))

func _sign(parent: Node3D, text: String, pos: Vector3, w: float, h: float) -> void:
	_box(parent, Vector3(w, h, 0.1), pos, Color(0.98, 0.94, 0.8))
	var lab := Label3D.new()
	lab.text = text
	lab.font_size = 96
	lab.pixel_size = 0.0038
	lab.modulate = Color(0.15, 0.1, 0.05)
	lab.position = pos + Vector3(0, 0, -0.09)
	lab.rotation.y = PI
	if jp_font:
		lab.font = jp_font
	parent.add_child(lab)

func _update_fish(delta: float) -> void:
	for f in fish:
		f["ang"] = float(f["ang"]) + float(f["speed"]) * delta
		f["phase"] = float(f["phase"]) + delta * 3.0
		var a: float = f["ang"]
		var rm: float = f["rad_m"]
		var d := _dir_at(lake_dir(), cos(a) * rm, sin(a) * rm)
		var node: Node3D = f["node"]
		var depth := 0.65 + 0.25 * sin(float(f["phase"]))
		node.transform = Transform3D(_basis_for(d, -a),
			d * (radius + LAKE_LEVEL_H - depth))

	for f in ug_fish:
		f["ang"] = float(f["ang"]) + float(f["speed"]) * delta
		f["phase"] = float(f["phase"]) + delta * 2.4
		var a2: float = f["ang"]
		var d2 := _dir_at(ug_lake_dir(), cos(a2) * 1.6, sin(a2) * 1.6)
		var node2: Node3D = f["node"]
		node2.transform = Transform3D(_basis_for(d2, -a2),
			d2 * (ug_lake_surface_r() - 0.55 + 0.18 * sin(float(f["phase"]))))

func _update_underwater(delta: float) -> void:
	# eye below a real water surface: teal fog by depth, oxygen
	# drains (~40 s), then drowning; surfacing refills it
	var surf := water_surface_r_at(player_pos)
	eye_underwater = surf > 0.0 and player_pos.length() + 1.7 < surf
	water_depth = maxf(0.0, surf - (player_pos.length() + 1.7)) if eye_underwater else 0.0
	if eye_underwater:
		oxygen = maxf(0.0, oxygen - delta * 100.0 / 40.0)
		if oxygen <= 0.0:
			hp -= 8.0 * delta
			if hp <= 0.0:
				hp = 100.0
				oxygen = 100.0
				money = int(money * 0.75)
				reset_player()
				_notice("溺れて岸に打ち上げられた…")
	else:
		oxygen = minf(100.0, oxygen + delta * 45.0)
	if world_env:
		if eye_underwater:
			var deep := clampf(water_depth / 5.0, 0.0, 1.0)
			world_env.fog_enabled = true
			world_env.fog_light_color = Color(0.1, 0.38, 0.45).lerp(Color(0.01, 0.08, 0.14), deep)
			world_env.fog_density = 0.03 + water_depth * 0.012
			world_env.background_color = world_env.fog_light_color
			world_env.ambient_light_color = Color(0.35, 0.65, 0.7).lerp(Color(0.05, 0.2, 0.28), deep)
			world_env.ambient_light_energy = lerpf(0.5, 0.16, deep)
		else:
			var dark := darkness_at(player_pos)
			if dark > 0.02:
				# underground: graded darkness, torchlight does the work
				world_env.fog_enabled = true
				world_env.fog_light_color = Color(0.05, 0.045, 0.04)
				world_env.fog_density = 0.012 + dark * 0.03
				world_env.background_color = Color(0.03, 0.03, 0.035)
				world_env.ambient_light_color = Color(0.45, 0.42, 0.4)
				world_env.ambient_light_energy = lerpf(0.55, 0.10, dark)
			else:
				world_env.fog_enabled = false
				world_env.background_color = Color(0.35, 0.62, 0.88)
				world_env.ambient_light_color = Color(0.75, 0.82, 0.95)
				world_env.ambient_light_energy = 0.55

func _build_caves() -> void:
	if cave_root:
		cave_root.queue_free()
	cave_root = Node3D.new()
	add_child(cave_root)
	caves.clear()
	tunnel_built = false
	plug_hp = 3
	plug_node = null
	ug_lake_root = null
	ug_fish.clear()
	magma_root = null
	embers.clear()
	obsidian.clear()
	heat = 0.0
	descent_built = false
	descent_plug_hp = 4
	descent_plug_node = null
	descent_root = null
	gold_ore.clear()
	empire_door_hp = 5
	empire_door_node = null
	empire_chest_node = null
	empire_chest_taken = false
	empire_emperor_node = null
	empire_guards.clear()
	empire_pass = false
	empire_hostile = false
	empire_audience = false
	guard_poke_t = 0.0
	core_gate_open = false
	core_gate_node = null
	core_crystal_node = null
	core_crystal_taken = false
	core_notice_t = 0.0
	bedrock_hp = 3
	bedrock_node = null
	core_metal_node = null
	core_metal_taken = false
	inner_wall_hp = 4
	inner_wall_node = null
	inner_shard_node = null
	inner_shard_taken = false
	centre_core_hp = 5
	centre_core_node = null
	centre_crystal_node = null
	centre_crystal_taken = false
	centre_label = null
	# ceiling/floor depths in metres; deeper cave needs a stronger tool
	for spec in [[-6.0, -14.0, 4.5, 8.5, 6.0], [24.0, 14.0, 13.0, 18.0, 7.0]]:
		var dir := _dir_at(spawn_dir(), spec[0], spec[1])
		var cave := {"dir": dir, "ceiling": spec[2], "floor_depth": spec[3],
			"r_m": spec[4], "open": false, "root": null, "clue": null,
			"crystals": [], "rope_dir": _dir_at(dir, 1.0, 0.0)}
		caves.append(cave)
		# surface clue only: cracked soft soil + exposed ore pebbles.
		# No open entrance, no stairs, no sign, no water.
		var clue := Node3D.new()
		cave_root.add_child(clue)
		_place(clue, dir, 0.7, 0.02)
		var disc := MeshInstance3D.new()
		var cm := CylinderMesh.new()
		cm.top_radius = 1.5
		cm.bottom_radius = 1.5
		cm.height = 0.06
		disc.mesh = cm
		var dm := StandardMaterial3D.new()
		dm.albedo_color = Color(0.42, 0.33, 0.22)
		disc.material_override = dm
		disc.scale = Vector3(1.0, 1.0, 0.72)
		clue.add_child(disc)
		for i in 5:
			var a := float(i) * 1.26
			_box(clue, Vector3(0.9, 0.05, 0.09),
				Vector3(cos(a) * 0.7, 0.05, sin(a) * 0.5), Color(0.16, 0.11, 0.07)).rotation.y = -a
		for i in 4:
			_sphere(clue, 0.09, Vector3(rng.randf_range(-1.0, 1.0), 0.1,
				rng.randf_range(-0.7, 0.7)), Color(0.5, 0.68, 0.78))
		cave["clue"] = clue

func _open_cave(cave: Dictionary, via_tunnel := false) -> void:
	cave["open"] = true
	if cave["clue"]:
		(cave["clue"] as Node3D).queue_free()
		cave["clue"] = null
	var dir: Vector3 = cave["dir"]
	var root := Node3D.new()
	cave_root.add_child(root)
	cave["root"] = root
	var mid_r := (cave_ceiling_r(cave) + cave_floor_r(cave)) * 0.5
	root.transform = Transform3D(_basis_for(dir, 0.0), dir * mid_r)
	# chamber shell seen from inside + a real floor disc
	var shell := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = float(cave["r_m"])
	sm.height = float(cave["r_m"]) * 2.0
	sm.radial_segments = 28
	sm.rings = 16
	shell.mesh = sm
	var shell_m := StandardMaterial3D.new()
	shell_m.albedo_color = Color(0.30, 0.26, 0.24)
	shell_m.roughness = 1.0
	shell_m.cull_mode = BaseMaterial3D.CULL_FRONT
	shell.material_override = shell_m
	shell.scale = Vector3(1.0, 0.42, 1.0)
	root.add_child(shell)
	var half_h := (float(cave["floor_depth"]) - float(cave["ceiling"])) * 0.5
	var floor_mi := MeshInstance3D.new()
	var fm := CylinderMesh.new()
	fm.top_radius = float(cave["r_m"]) * 0.96
	fm.bottom_radius = float(cave["r_m"]) * 0.96
	fm.height = 0.25
	floor_mi.mesh = fm
	var floor_mat := StandardMaterial3D.new()
	floor_mat.albedo_color = Color(0.36, 0.30, 0.25)
	floor_mi.material_override = floor_mat
	floor_mi.position = Vector3(0, -half_h - 0.1, 0)
	root.add_child(floor_mi)
	# stalactites + glowing ore crystals (walk into one to collect it)
	for i in 9:
		var a := rng.randf_range(0, TAU)
		var rr := rng.randf_range(1.5, float(cave["r_m"]) * 0.8)
		var st := _sphere(root, rng.randf_range(0.25, 0.5),
			Vector3(cos(a) * rr, half_h - rng.randf_range(0.4, 1.0), sin(a) * rr),
			Color(0.42, 0.38, 0.34))
		st.scale = Vector3(0.7, 2.4, 0.7)
	var crystals: Array = []
	for i in 6:
		var a := float(i) * TAU / 6.0 + 0.4
		var rr := float(cave["r_m"]) * 0.62
		var cnode := Node3D.new()
		root.add_child(cnode)
		cnode.position = Vector3(cos(a) * rr, -half_h + 0.55, sin(a) * rr)
		for j in 3:
			var shard := MeshInstance3D.new()
			var shm := SphereMesh.new()
			shm.radius = 0.22 - j * 0.05
			shm.height = 0.44 - j * 0.1
			shard.mesh = shm
			var shmat := StandardMaterial3D.new()
			shmat.albedo_color = Color(0.4, 0.85, 1.0)
			shmat.emission_enabled = true
			shmat.emission = Color(0.25, 0.7, 0.95)
			shmat.emission_energy_multiplier = 1.6
			shard.material_override = shmat
			shard.scale = Vector3(0.55, 2.6, 0.55)
			shard.position = Vector3((j - 1) * 0.28, 0.1 * j, (j % 2) * 0.2 - 0.1)
			shard.rotation.z = (j - 1) * 0.35
			cnode.add_child(shard)
		crystals.append({"node": cnode, "collected": false})
	cave["crystals"] = crystals
	# torch: a real point light so walls near it are lit, not pitch black
	var torch := Node3D.new()
	root.add_child(torch)
	torch.position = Vector3(-float(cave["r_m"]) * 0.45, -half_h, 0)
	_box(torch, Vector3(0.09, 1.5, 0.09), Vector3(0, 0.75, 0), Color(0.45, 0.32, 0.2))
	var flame := _sphere(torch, 0.2, Vector3(0, 1.65, 0), Color(1.0, 0.62, 0.2))
	var flame_m := StandardMaterial3D.new()
	flame_m.albedo_color = Color(1.0, 0.62, 0.2)
	flame_m.emission_enabled = true
	flame_m.emission = Color(1.0, 0.55, 0.15)
	flame_m.emission_energy_multiplier = 2.0
	flame.material_override = flame_m
	var omni := OmniLight3D.new()
	omni.position = Vector3(0, 1.8, 0)
	omni.light_color = Color(1.0, 0.72, 0.42)
	omni.light_energy = 2.4
	omni.omni_range = 14.0
	omni.omni_attenuation = 1.05
	torch.add_child(omni)
	# rope ladder from the dug hole down to the cave floor: the way back
	var rope := Node3D.new()
	cave_root.add_child(rope)
	var rope_dir: Vector3 = cave["rope_dir"]
	rope.transform = Transform3D(_basis_for(rope_dir, 0.0),
		rope_dir * cave_floor_r(cave))
	var rope_len := float(cave["floor_depth"]) + 0.6
	for sx in [-0.28, 0.28]:
		_box(rope, Vector3(0.05, rope_len, 0.05),
			Vector3(sx, rope_len * 0.5, 0), Color(0.62, 0.5, 0.34))
	var rung_y := 0.4
	while rung_y < rope_len - 0.2:
		_box(rope, Vector3(0.62, 0.07, 0.07), Vector3(0, rung_y, 0),
			Color(0.55, 0.4, 0.26))
		rung_y += 0.45
	_box(rope, Vector3(0.12, 0.9, 0.12), Vector3(-0.45, rope_len - 0.2, 0),
		Color(0.45, 0.32, 0.2))
	_box(rope, Vector3(0.12, 0.9, 0.12), Vector3(0.45, rope_len - 0.2, 0),
		Color(0.45, 0.32, 0.2))
	if cave == caves[1]:
		_build_ug_lake()
		_build_magma()
		_build_descent()
	if via_tunnel:
		_notice("通路の先で深い洞窟を発見した！奥に地下湖とマグマの裂け目がある")
	else:
		_notice("掘り抜けた！洞窟を発見した（ロープはしごで戻れる）")
	if cave == caves[0]:
		_build_tunnel()

func _build_ug_lake() -> void:
	if ug_lake_root:
		return
	ug_lake_root = Node3D.new()
	cave_root.add_child(ug_lake_root)
	var ldir := ug_lake_dir()
	ug_lake_root.transform = Transform3D(_basis_for(ldir, 0.0),
		ldir * ug_lake_bottom_r())
	# bounded water body from the pool bottom to its surface
	var body := MeshInstance3D.new()
	var bm := CylinderMesh.new()
	bm.top_radius = UG_LAKE_R_M
	bm.bottom_radius = UG_LAKE_R_M * 0.82
	bm.height = ug_lake_surface_r() - ug_lake_bottom_r()
	body.mesh = bm
	var bmat := StandardMaterial3D.new()
	bmat.albedo_color = Color(0.05, 0.32, 0.42, 0.62)
	bmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	bmat.emission_enabled = true
	bmat.emission = Color(0.05, 0.35, 0.45)
	bmat.emission_energy_multiplier = 0.35
	body.material_override = bmat
	body.position = Vector3(0, bm.height * 0.5, 0)
	ug_lake_root.add_child(body)
	# bright surface skin so the water reads from the shore
	var skin := MeshInstance3D.new()
	var sm2 := CylinderMesh.new()
	sm2.top_radius = UG_LAKE_R_M
	sm2.bottom_radius = UG_LAKE_R_M
	sm2.height = 0.06
	skin.mesh = sm2
	var smat := StandardMaterial3D.new()
	smat.albedo_color = Color(0.12, 0.52, 0.62, 0.78)
	smat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	smat.emission_enabled = true
	smat.emission = Color(0.15, 0.55, 0.65)
	smat.emission_energy_multiplier = 0.55
	skin.material_override = smat
	skin.position = Vector3(0, bm.height + 0.02, 0)
	ug_lake_root.add_child(skin)
	# rim stones around the shore
	for i in 14:
		var a := TAU * float(i) / 14.0
		_sphere(ug_lake_root, rng.randf_range(0.28, 0.5),
			Vector3(cos(a) * (UG_LAKE_R_M + 0.25), bm.height - 0.12,
				sin(a) * (UG_LAKE_R_M + 0.25)), Color(0.4, 0.38, 0.36))
	# glowing cave fish circling under the surface
	ug_fish.clear()
	for i in 5:
		var fnode := Node3D.new()
		cave_root.add_child(fnode)
		var fb := _sphere(fnode, 0.16, Vector3.ZERO, Color(0.45, 0.95, 1.0))
		fb.scale = Vector3(0.7, 0.7, 2.0)
		var fmat := StandardMaterial3D.new()
		fmat.albedo_color = Color(0.45, 0.95, 1.0)
		fmat.emission_enabled = true
		fmat.emission = Color(0.3, 0.85, 0.95)
		fmat.emission_energy_multiplier = 2.0
		fb.material_override = fmat
		_box(fnode, Vector3(0.05, 0.3, 0.3), Vector3(0, 0, 0.42),
			Color(0.3, 0.8, 0.9))
		ug_fish.append({"node": fnode, "ang": TAU * float(i) / 5.0,
			"speed": 0.35 + 0.08 * float(i), "phase": float(i) * 1.3})

func _build_magma() -> void:
	if magma_root:
		return
	magma_root = Node3D.new()
	cave_root.add_child(magma_root)
	var mdir := magma_dir()
	magma_root.transform = Transform3D(_basis_for(mdir, 0.0),
		mdir * cave_floor_r(caves[1]))
	# glowing magma pool in a cracked basalt fissure
	var pool := MeshInstance3D.new()
	var pm := CylinderMesh.new()
	pm.top_radius = MAGMA_R_M
	pm.bottom_radius = MAGMA_R_M * 0.8
	pm.height = 0.3
	pool.mesh = pm
	var pmat := StandardMaterial3D.new()
	pmat.albedo_color = Color(0.95, 0.32, 0.05)
	pmat.emission_enabled = true
	pmat.emission = Color(1.0, 0.30, 0.04)
	pmat.emission_energy_multiplier = 1.35
	pool.material_override = pmat
	pool.position = Vector3(0, 0.03, 0)
	magma_root.add_child(pool)
	var core := MeshInstance3D.new()
	var cm2 := CylinderMesh.new()
	cm2.top_radius = MAGMA_R_M * 0.30
	cm2.bottom_radius = MAGMA_R_M * 0.30
	cm2.height = 0.06
	core.mesh = cm2
	var cmat := StandardMaterial3D.new()
	cmat.albedo_color = Color(1.0, 0.72, 0.15)
	cmat.emission_enabled = true
	cmat.emission = Color(1.0, 0.62, 0.10)
	cmat.emission_energy_multiplier = 2.0
	core.material_override = cmat
	core.position = Vector3(0.2, 0.20, -0.15)
	magma_root.add_child(core)
	# dark cooled crust plates floating on the surface
	for i in 7:
		var a := TAU * float(i) / 7.0 + 0.4
		var crust := _sphere(magma_root, rng.randf_range(0.35, 0.6),
			Vector3(cos(a) * MAGMA_R_M * 0.62, 0.16, sin(a) * MAGMA_R_M * 0.62),
			Color(0.16, 0.13, 0.12))
		crust.scale = Vector3(1.0, 0.22, 0.8)
	# basalt rim + glowing cracks radiating from the fissure
	for i in 16:
		var a2 := TAU * float(i) / 16.0
		_sphere(magma_root, rng.randf_range(0.3, 0.55),
			Vector3(cos(a2) * (MAGMA_R_M + 0.3), 0.12,
				sin(a2) * (MAGMA_R_M + 0.3)), Color(0.20, 0.18, 0.19))
	for i in 8:
		var a3 := TAU * float(i) / 8.0 + 0.25
		var crack := _box(magma_root, Vector3(1.5, 0.05, 0.13),
			Vector3(cos(a3) * (MAGMA_R_M + 1.0), 0.06,
				sin(a3) * (MAGMA_R_M + 1.0)), Color(1.0, 0.4, 0.08))
		var kmat := StandardMaterial3D.new()
		kmat.albedo_color = Color(1.0, 0.4, 0.08)
		kmat.emission_enabled = true
		kmat.emission = Color(1.0, 0.35, 0.05)
		kmat.emission_energy_multiplier = 2.2
		crack.material_override = kmat
		crack.rotation.y = -a3
	var omni := OmniLight3D.new()
	omni.position = Vector3(0, 1.4, 0)
	omni.light_color = Color(1.0, 0.45, 0.15)
	omni.light_energy = 3.0
	omni.omni_range = 13.0
	omni.omni_attenuation = 1.0
	magma_root.add_child(omni)
	# rising embers
	embers.clear()
	for i in 18:
		var ex := rng.randf_range(-1.8, 1.8)
		var ez := rng.randf_range(-1.8, 1.8)
		var en := _sphere(magma_root, 0.032, Vector3(ex, 0.4, ez),
			Color(1.0, 0.6, 0.15))
		var emat := StandardMaterial3D.new()
		emat.albedo_color = Color(1.0, 0.6, 0.15)
		emat.emission_enabled = true
		emat.emission = Color(1.0, 0.5, 0.1)
		emat.emission_energy_multiplier = 3.0
		en.material_override = emat
		embers.append({"node": en, "x": ex, "z": ez,
			"phase": rng.randf_range(0.0, 1.0)})
	# obsidian shards at the rim: walk into one to collect (¥800)
	obsidian.clear()
	for i in 4:
		var a4 := TAU * float(i) / 4.0 + 0.7
		var onode := Node3D.new()
		magma_root.add_child(onode)
		onode.position = Vector3(cos(a4) * (MAGMA_R_M + 0.85), 0.35,
			sin(a4) * (MAGMA_R_M + 0.85))
		for j in 3:
			var shard := MeshInstance3D.new()
			var shm := SphereMesh.new()
			shm.radius = 0.20 - j * 0.04
			shm.height = 0.40 - j * 0.08
			shard.mesh = shm
			var shmat := StandardMaterial3D.new()
			shmat.albedo_color = Color(0.10, 0.08, 0.16)
			shmat.emission_enabled = true
			shmat.emission = Color(0.35, 0.15, 0.55)
			shmat.emission_energy_multiplier = 0.9
			shard.material_override = shmat
			shard.scale = Vector3(0.55, 2.4, 0.55)
			shard.position = Vector3((j - 1) * 0.24, 0.08 * j, 0)
			shard.rotation.z = (j - 1) * 0.3
			onode.add_child(shard)
		obsidian.append({"node": onode, "collected": false})

func _update_magma(delta: float) -> void:
	heat = heat_at(player_pos)
	for e in embers:
		e["phase"] = fmod(float(e["phase"]) + delta * 0.22, 1.0)
		var ph: float = e["phase"]
		(e["node"] as Node3D).position = Vector3(
			float(e["x"]) + 0.25 * sin(ph * 9.0), 0.35 + ph * 2.6,
			float(e["z"]) + 0.2 * cos(ph * 7.0))
	if in_magma(player_pos) or in_magma_river(player_pos) \
			or in_molten_core(player_pos):
		hp -= 14.0 * delta
		if notice_t <= 0.0:
			_notice("熱い！溶けた金属だ、離れろ！" if in_molten_core(player_pos)
				else "熱い！マグマだ、離れろ！")
		if hp <= 0.0:
			hp = 100.0
			money = int(money * 0.75)
			reset_player()
			_notice("熱さで倒れて村へ運ばれた…")


func _build_descent() -> void:
	if descent_built:
		return
	descent_built = true
	descent_root = Node3D.new()
	cave_root.add_child(descent_root)
	var rock := Color(0.30, 0.26, 0.26)
	var dark_rock := Color(0.22, 0.19, 0.20)
	for i in 15:  # stop before the chamber so its walls stay open
		var t := float(i) / 17.0
		var dir := descent_dir(t)
		var ahead := descent_point(minf(t + 0.05, 1.0)) - descent_point(t)
		var fwd := ahead - dir * ahead.dot(dir)
		if fwd.length() < 0.01:
			fwd = Vector3.UP.cross(dir)
		fwd = fwd.normalized()
		var right := fwd.cross(dir).normalized()
		var seg := Node3D.new()
		descent_root.add_child(seg)
		seg.transform = Transform3D(Basis(right, dir, -fwd), descent_point(t))
		_box(seg, Vector3(3.6, 0.3, 2.6), Vector3(0, -0.15, 0), Color(0.38, 0.30, 0.26))
		_box(seg, Vector3(0.5, 3.6, 2.6), Vector3(-1.9, 1.8, 0), rock)
		_box(seg, Vector3(0.5, 3.6, 2.6), Vector3(1.9, 1.8, 0), dark_rock)
		_box(seg, Vector3(4.3, 0.5, 2.6), Vector3(0, 3.8, 0), dark_rock)
		if i % 6 == 3:
			# glowing crack in the wall lights the way down
			var crack := _box(seg, Vector3(0.08, 1.6, 0.18), Vector3(-1.62, 1.6, 0), Color(1.0, 0.4, 0.08))
			var cmat := StandardMaterial3D.new()
			cmat.albedo_color = Color(1.0, 0.4, 0.08)
			cmat.emission_enabled = true
			cmat.emission = Color(1.0, 0.35, 0.05)
			cmat.emission_energy_multiplier = 1.3
			crack.material_override = cmat
			var omni := OmniLight3D.new()
			omni.position = Vector3(-1.2, 1.8, 0)
			omni.light_color = Color(1.0, 0.5, 0.2)
			omni.light_energy = 2.0
			omni.omni_range = 10.0
			omni.omni_attenuation = 1.05
			seg.add_child(omni)
	# cooled-basalt plug at the entrance: hammer or better, 4 taps
	descent_plug_node = Node3D.new()
	descent_root.add_child(descent_plug_node)
	var pdir := descent_dir(DESCENT_PLUG_T)
	var pahead := descent_point(DESCENT_PLUG_T + 0.05) - descent_point(DESCENT_PLUG_T)
	var pfwd := (pahead - pdir * pahead.dot(pdir)).normalized()
	var pright := pfwd.cross(pdir).normalized()
	descent_plug_node.transform = Transform3D(Basis(pright, pdir, -pfwd), descent_point(DESCENT_PLUG_T))
	for spec in [[0.0, 1.5, 1.5], [-1.1, 0.8, 1.0], [1.1, 0.9, 1.1], [-0.7, 2.5, 0.9], [0.8, 2.6, 1.0], [0.0, 3.2, 0.8]]:
		_sphere(descent_plug_node, float(spec[2]), Vector3(float(spec[0]), float(spec[1]), 0), Color(0.24, 0.22, 0.25))
	for spec in [[-0.6, 1.9], [0.5, 1.2], [0.1, 2.7]]:
		var crack2 := _box(descent_plug_node, Vector3(0.9, 0.07, 0.07), Vector3(float(spec[0]), float(spec[1]), 1.3), Color(1.0, 0.4, 0.08))
		var kmat := StandardMaterial3D.new()
		kmat.albedo_color = Color(1.0, 0.4, 0.08)
		kmat.emission_enabled = true
		kmat.emission = Color(1.0, 0.35, 0.05)
		kmat.emission_energy_multiplier = 2.2
		crack2.material_override = kmat
	# chamber at the bottom: shell, floor, magma river, gold ore
	var edir := descent_end_dir()
	var chamber := Node3D.new()
	descent_root.add_child(chamber)
	var efwd := (edir - descent_start_dir())
	efwd = (efwd - edir * efwd.dot(edir)).normalized()
	var eright := efwd.cross(edir).normalized()
	chamber.transform = Transform3D(Basis(eright, edir, -efwd), descent_point(1.0))
	var shell := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 7.0
	sm.height = 14.0
	sm.radial_segments = 28
	sm.rings = 16
	shell.mesh = sm
	var shell_m := StandardMaterial3D.new()
	shell_m.albedo_color = Color(0.26, 0.20, 0.19)
	shell_m.roughness = 1.0
	shell_m.cull_mode = BaseMaterial3D.CULL_FRONT
	shell.material_override = shell_m
	shell.scale = Vector3(1.0, 0.45, 1.0)
	shell.position = Vector3(0, 2.6, 0)
	# v0.128: the closed shell ellipsoid occluded the empire hall
	# behind the gate (solid brown wall from inside the hall), so
	# the chamber reads from its floor, river, gate and fog instead.
	shell.visible = false
	chamber.add_child(shell)
	# chamber walls/ceiling in place of the shell (gap at local +z
	# centre where the descent corridor enters)
	for wx in [-6.8, 6.8]:
		_box(chamber, Vector3(0.5, 7.0, 14.0), Vector3(wx, 3.0, 0),
			Color(0.26, 0.20, 0.19))
	for wx in [-4.7, 4.7]:
		_box(chamber, Vector3(5.4, 7.0, 0.5), Vector3(wx, 3.0, 6.8),
			Color(0.26, 0.20, 0.19))
	_box(chamber, Vector3(14.0, 0.5, 14.0), Vector3(0, 6.2, 0),
		Color(0.24, 0.19, 0.18))
	for wx in [-4.1, 4.1]:  # wall face either side of the empire gate
		_box(chamber, Vector3(3.8, 7.0, 0.5), Vector3(wx, 3.0, -5.4),
			Color(0.26, 0.20, 0.19))
	var floor_mi := MeshInstance3D.new()
	var fm := CylinderMesh.new()
	fm.top_radius = 6.4
	fm.bottom_radius = 6.4
	fm.height = 0.25
	floor_mi.mesh = fm
	var floor_mat := StandardMaterial3D.new()
	floor_mat.albedo_color = Color(0.30, 0.24, 0.21)
	floor_mi.material_override = floor_mat
	floor_mi.position = Vector3(0, -0.12, 0)
	chamber.add_child(floor_mi)
	# magma river strip across the chamber (local z is -fwd, so the
	# strip runs along local x; in_magma_river checks the fwd offset)
	var river := _box(chamber, Vector3(11.0, 0.14, 2.2), Vector3(0, 0.05, 0), Color(0.95, 0.32, 0.05))
	var rmat := StandardMaterial3D.new()
	rmat.albedo_color = Color(0.95, 0.32, 0.05)
	rmat.emission_enabled = true
	rmat.emission = Color(1.0, 0.30, 0.04)
	rmat.emission_energy_multiplier = 1.5
	river.material_override = rmat
	var rcore := _box(chamber, Vector3(11.0, 0.06, 0.7), Vector3(0, 0.14, 0), Color(1.0, 0.72, 0.15))
	var rcore_m := StandardMaterial3D.new()
	rcore_m.albedo_color = Color(1.0, 0.72, 0.15)
	rcore_m.emission_enabled = true
	rcore_m.emission = Color(1.0, 0.62, 0.10)
	rcore_m.emission_energy_multiplier = 2.0
	rcore.material_override = rcore_m
	for i in 9:
		var crust := _sphere(chamber, rng.randf_range(0.3, 0.55),
			Vector3(-4.8 + float(i) * 1.2, 0.14, rng.randf_range(-0.7, 0.7)), Color(0.16, 0.13, 0.12))
		crust.scale = Vector3(1.0, 0.22, 0.8)
	var omni2 := OmniLight3D.new()
	omni2.position = Vector3(0, 2.2, 0)
	omni2.light_color = Color(1.0, 0.45, 0.15)
	omni2.light_energy = 3.2
	omni2.omni_range = 15.0
	omni2.omni_attenuation = 1.0
	chamber.add_child(omni2)
	# v0.126 obsidian bridge: dark slabs with pale edges crossing
	# the river at x=0, raised clear of the magma surface
	for i in 5:
		var bz := -1.8 + float(i) * 0.9
		_box(chamber, Vector3(1.7, 0.22, 0.82), Vector3(0, 0.24, bz),
			Color(0.13, 0.11, 0.18))
		_box(chamber, Vector3(0.1, 0.26, 0.82), Vector3(-0.82, 0.26, bz),
			Color(0.45, 0.38, 0.62))
		_box(chamber, Vector3(0.1, 0.26, 0.82), Vector3(0.82, 0.26, bz),
			Color(0.45, 0.38, 0.62))
	# gold ore on the far bank: dig it with a hammer+, fragments
	# go into the bag (v0.126, no longer walk-into cash)
	gold_ore.clear()
	for i in 4:
		var gnode := Node3D.new()
		chamber.add_child(gnode)
		gnode.position = Vector3(-3.6 + float(i) * 2.4, 0.4, -3.4)
		for j in 3:
			var shard := MeshInstance3D.new()
			var shm := SphereMesh.new()
			shm.radius = 0.24 - j * 0.05
			shm.height = 0.48 - j * 0.1
			shard.mesh = shm
			var shmat := StandardMaterial3D.new()
			shmat.albedo_color = Color(1.0, 0.78, 0.2)
			shmat.emission_enabled = true
			shmat.emission = Color(0.95, 0.65, 0.1)
			shmat.emission_energy_multiplier = 1.4
			shard.material_override = shmat
			shard.scale = Vector3(0.55, 2.4, 0.55)
			shard.position = Vector3((j - 1) * 0.28, 0.08 * j, 0)
			shard.rotation.z = (j - 1) * 0.3
			gnode.add_child(shard)
		gold_ore.append({"node": gnode, "collected": false, "hp": 3})
	# v0.127 underground empire gate on the far bank (local -z is
	# forward past the river): stone pillars, lintel, braziers with
	# real light, guard statues, sign, and a sealed iron door.
	# Behind it a short hall (floor/walls/ceiling), treasure chest
	# and a throne silhouette. The door blocks walking until broken.
	var stone := Color(0.42, 0.40, 0.44)
	var dark_stone := Color(0.30, 0.29, 0.34)
	for sx in [-1.9, 1.9]:
		_box(chamber, Vector3(0.9, 4.2, 0.9), Vector3(sx, 2.1, -5.0), stone)
		_box(chamber, Vector3(1.2, 0.5, 1.2), Vector3(sx, 4.35, -5.0), dark_stone)
		_box(chamber, Vector3(1.2, 0.4, 1.2), Vector3(sx, 0.2, -5.0), dark_stone)
		# guard statue beside each pillar: body, head, spear
		var gx: float = sx * 1.55
		_box(chamber, Vector3(0.7, 0.35, 0.7), Vector3(gx, 0.18, -4.6), dark_stone)
		_box(chamber, Vector3(0.55, 1.5, 0.45), Vector3(gx, 1.1, -4.6), stone)
		_sphere(chamber, 0.32, Vector3(gx, 2.15, -4.6), stone)
		_box(chamber, Vector3(0.07, 2.6, 0.07),
			Vector3(gx + signf(sx) * 0.45, 1.5, -4.6), Color(0.55, 0.57, 0.62))
		# brazier with flame + real point light
		_box(chamber, Vector3(0.16, 0.9, 0.16),
			Vector3(sx * 0.72, 0.45, -4.2), Color(0.25, 0.22, 0.2))
		var flame := _sphere(chamber, 0.30, Vector3(sx * 0.72, 1.15, -4.2),
			Color(1.0, 0.6, 0.18))
		var fmat := StandardMaterial3D.new()
		fmat.albedo_color = Color(1.0, 0.6, 0.18)
		fmat.emission_enabled = true
		fmat.emission = Color(1.0, 0.5, 0.12)
		fmat.emission_energy_multiplier = 2.4
		flame.material_override = fmat
		flame.scale = Vector3(1.0, 1.35, 1.0)
		var bl := OmniLight3D.new()
		bl.position = Vector3(sx * 0.72, 1.5, -4.0)
		bl.light_color = Color(1.0, 0.62, 0.3)
		bl.light_energy = 2.0
		bl.omni_range = 9.0
		bl.omni_attenuation = 1.05
		chamber.add_child(bl)
	_box(chamber, Vector3(4.8, 0.8, 1.0), Vector3(0, 4.5, -5.0), dark_stone)
	# sign board facing the player approaching over the bridge (+z)
	_box(chamber, Vector3(2.6, 0.85, 0.12), Vector3(0, 3.55, -4.95),
		Color(0.16, 0.13, 0.12))
	var glab := Label3D.new()
	glab.text = "地下帝国"
	glab.font_size = 128
	glab.pixel_size = 0.0042
	glab.modulate = Color(1.0, 0.85, 0.45)
	glab.position = Vector3(0, 3.55, -4.86)
	if jp_font:
		glab.font = jp_font
	chamber.add_child(glab)
	# sealed iron door (tap with hammer+; blocks until broken)
	empire_door_node = Node3D.new()
	chamber.add_child(empire_door_node)
	empire_door_node.position = Vector3(0, 0, -5.0)
	for dx in [-0.72, 0.72]:
		_box(empire_door_node, Vector3(1.4, 3.1, 0.22),
			Vector3(dx, 1.55, 0), Color(0.20, 0.23, 0.32))
		for ry in [0.55, 1.55, 2.55]:
			_box(empire_door_node, Vector3(1.4, 0.16, 0.08),
				Vector3(dx, ry, 0.15), Color(0.5, 0.52, 0.58))
	_sphere(empire_door_node, 0.16, Vector3(-0.25, 1.55, 0.22),
		Color(0.85, 0.68, 0.25))
	_sphere(empire_door_node, 0.16, Vector3(0.25, 1.55, 0.22),
		Color(0.85, 0.68, 0.25))
	# hall behind the door: real floor, walls, ceiling, end wall
	_box(chamber, Vector3(4.6, 0.25, 5.8), Vector3(0, -0.12, -7.9),
		Color(0.36, 0.32, 0.34))
	# left wall split: gap at z -8.7..-7.1 for the core-road gate
	_box(chamber, Vector3(0.5, 4.0, 2.1), Vector3(-2.35, 2.0, -6.05), dark_stone)
	_box(chamber, Vector3(0.5, 4.0, 2.1), Vector3(-2.35, 2.0, -9.75), dark_stone)
	_box(chamber, Vector3(0.5, 0.9, 1.6), Vector3(-2.35, 3.55, -7.9), dark_stone)
	_box(chamber, Vector3(0.5, 4.0, 5.8), Vector3(2.35, 2.0, -7.9), dark_stone)
	_box(chamber, Vector3(5.2, 0.5, 5.8), Vector3(0, 4.1, -7.9), dark_stone)
	_box(chamber, Vector3(5.2, 4.4, 0.5), Vector3(0, 2.0, -10.7), stone)
	for wz in [-6.4, -8.6]:
		var wl := OmniLight3D.new()
		wl.position = Vector3(0, 3.2, wz)
		wl.light_color = Color(1.0, 0.75, 0.45)
		wl.light_energy = 1.8
		wl.omni_range = 8.0
		wl.omni_attenuation = 1.05
		chamber.add_child(wl)
	# throne silhouette at the end of the hall
	_box(chamber, Vector3(1.5, 0.5, 1.1), Vector3(0, 0.55, -9.9),
		Color(0.45, 0.12, 0.16))
	_box(chamber, Vector3(1.5, 2.6, 0.35), Vector3(0, 1.9, -10.35),
		Color(0.38, 0.10, 0.14))
	_box(chamber, Vector3(1.7, 0.3, 0.4), Vector3(0, 3.3, -10.35),
		Color(0.85, 0.68, 0.25))
	# treasure chest beside the throne: walk up to take ¥3,000
	empire_chest_node = Node3D.new()
	chamber.add_child(empire_chest_node)
	empire_chest_node.position = Vector3(1.45, 0, -9.6)
	_box(empire_chest_node, Vector3(0.95, 0.55, 0.65), Vector3(0, 0.28, 0),
		Color(0.42, 0.26, 0.14))
	_box(empire_chest_node, Vector3(1.0, 0.22, 0.7), Vector3(0, 0.66, 0),
		Color(0.5, 0.32, 0.18))
	_box(empire_chest_node, Vector3(0.18, 0.3, 0.08), Vector3(0, 0.5, 0.36),
		Color(0.85, 0.68, 0.25))
	# v0.128 the emperor on the throne: robe, torso, head, crown,
	# raised arm. Living guards flank him (armour, plume, shield,
	# spear on a pivot so they can raise / lower it).
	empire_emperor_node = Node3D.new()
	chamber.add_child(empire_emperor_node)
	empire_emperor_node.position = Vector3(0, 0, -9.85)
	_box(empire_emperor_node, Vector3(0.95, 0.85, 0.8),
		Vector3(0, 0.72, 0), Color(0.55, 0.10, 0.35))
	_box(empire_emperor_node, Vector3(0.62, 0.75, 0.5),
		Vector3(0, 1.45, -0.05), Color(0.65, 0.14, 0.42))
	_sphere(empire_emperor_node, 0.30, Vector3(0, 2.12, -0.05),
		Color(0.96, 0.80, 0.64))
	_box(empire_emperor_node, Vector3(0.56, 0.18, 0.56),
		Vector3(0, 2.42, -0.05), Color(0.95, 0.75, 0.20))
	for cx in [-0.22, 0.0, 0.22]:
		_box(empire_emperor_node, Vector3(0.13, 0.34, 0.13),
			Vector3(cx, 2.66, -0.05), Color(0.95, 0.75, 0.20))
	var arm := _box(empire_emperor_node, Vector3(0.20, 0.85, 0.20),
		Vector3(0.52, 1.75, 0.10), Color(0.65, 0.14, 0.42))
	arm.rotation.z = -0.7
	_box(empire_emperor_node, Vector3(0.20, 0.85, 0.20),
		Vector3(-0.48, 1.30, 0.10), Color(0.65, 0.14, 0.42))
	empire_guards.clear()
	for sx in [-1.45, 1.45]:
		var gn := Node3D.new()
		chamber.add_child(gn)
		gn.position = Vector3(sx, 0, -9.15)
		for lx in [-0.16, 0.16]:
			_box(gn, Vector3(0.24, 0.75, 0.28), Vector3(lx, 0.38, 0),
				Color(0.30, 0.32, 0.40))
		_box(gn, Vector3(0.66, 0.85, 0.48), Vector3(0, 1.18, 0),
			Color(0.45, 0.50, 0.62))
		_box(gn, Vector3(0.70, 0.22, 0.52), Vector3(0, 1.55, 0),
			Color(0.85, 0.68, 0.25))
		_sphere(gn, 0.29, Vector3(0, 1.95, 0), Color(0.96, 0.80, 0.64))
		_box(gn, Vector3(0.62, 0.30, 0.62), Vector3(0, 2.18, 0),
			Color(0.55, 0.58, 0.66))
		_box(gn, Vector3(0.16, 0.42, 0.55), Vector3(0, 2.48, -0.05),
			Color(0.80, 0.16, 0.20))
		# shield on the outer arm
		_box(gn, Vector3(0.14, 0.95, 0.70),
			Vector3(signf(sx) * 0.48, 1.10, 0.12), Color(0.60, 0.18, 0.22))
		# spear on a pivot at the inner hand: raised = challenge
		var spear := Node3D.new()
		gn.add_child(spear)
		spear.position = Vector3(-signf(sx) * 0.45, 1.25, 0.15)
		_box(spear, Vector3(0.07, 2.7, 0.07), Vector3(0, 0.75, 0),
			Color(0.45, 0.32, 0.20))
		var tip := _box(spear, Vector3(0.16, 0.45, 0.05),
			Vector3(0, 2.30, 0), Color(0.80, 0.83, 0.88))
		tip.rotation.z = 0.0
		spear.rotation.x = 0.85
		empire_guards.append({"node": gn, "spear": spear, "hp": 3,
			"state": "challenge"})

	_build_core_road(chamber, stone, dark_stone)

func _build_core_road(chamber: Node3D, stone: Color,
		dark_stone: Color) -> void:
	# v0.129 gate in the hall left wall + sloping corridor to a
	# small chamber 6 m deeper; crystal ¥5,000, bedrock beyond.
	core_gate_node = Node3D.new()
	chamber.add_child(core_gate_node)
	core_gate_node.position = Vector3(-2.35, 0, -7.9)
	for dz in [-0.42, 0.42]:
		_box(core_gate_node, Vector3(0.22, 3.1, 0.82),
			Vector3(0, 1.55, dz), Color(0.24, 0.20, 0.30))
	for ry in [0.6, 1.55, 2.5]:
		_box(core_gate_node, Vector3(0.08, 0.16, 1.6),
			Vector3(0.15, ry, 0), Color(0.85, 0.68, 0.25))
	var emblem := _sphere(core_gate_node, 0.30, Vector3(0.18, 1.85, 0),
		Color(0.45, 0.85, 1.0))
	var emat := StandardMaterial3D.new()
	emat.albedo_color = Color(0.45, 0.85, 1.0)
	emat.emission_enabled = true
	emat.emission = Color(0.3, 0.7, 1.0)
	emat.emission_energy_multiplier = 1.6
	emblem.material_override = emat
	_box(chamber, Vector3(0.12, 0.7, 2.3), Vector3(-2.18, 3.45, -7.9),
		Color(0.16, 0.13, 0.12))
	var clab := Label3D.new()
	clab.text = "中心核への道"
	clab.font_size = 128
	clab.pixel_size = 0.0020
	clab.modulate = Color(0.65, 0.9, 1.0)
	clab.position = Vector3(-2.08, 3.45, -7.9)
	clab.rotation.y = PI / 2.0
	if jp_font:
		clab.font = jp_font
	chamber.add_child(clab)
	# sloping corridor segments (floor/walls/ceiling follow slope)
	var slope := atan2(6.0, 8.7)
	for i in 8:
		var cx := -3.0 - float(i) * 1.25
		var cy := core_floor_y(cx)
		var seg := Node3D.new()
		chamber.add_child(seg)
		seg.position = Vector3(cx, cy, -7.9)
		seg.rotation.z = slope
		_box(seg, Vector3(1.45, 0.25, 3.4), Vector3(0, -0.12, 0),
			Color(0.34, 0.28, 0.30))
		_box(seg, Vector3(1.45, 3.6, 0.4), Vector3(0, 1.8, -1.7), stone)
		_box(seg, Vector3(1.45, 3.6, 0.4), Vector3(0, 1.8, 1.7),
			dark_stone)
		_box(seg, Vector3(1.45, 0.4, 3.8), Vector3(0, 3.7, 0),
			dark_stone)
		if i % 3 == 1:  # glowing crack + real light down the slope
			var crack := _box(seg, Vector3(0.7, 0.08, 0.08),
				Vector3(0, 1.5, -1.48), Color(1.0, 0.45, 0.1))
			var kmat := StandardMaterial3D.new()
			kmat.albedo_color = Color(1.0, 0.45, 0.1)
			kmat.emission_enabled = true
			kmat.emission = Color(1.0, 0.38, 0.06)
			kmat.emission_energy_multiplier = 2.2
			crack.material_override = kmat
			var ol := OmniLight3D.new()
			ol.position = Vector3(0, 2.0, 0)
			ol.light_color = Color(1.0, 0.55, 0.25)
			ol.light_energy = 1.8
			ol.omni_range = 8.0
			ol.omni_attenuation = 1.05
			seg.add_child(ol)
	# end chamber: flat floor at y=-6, crystal, bedrock wall beyond
	_box(chamber, Vector3(4.6, 0.25, 4.2), Vector3(-13.2, -6.12, -7.9),
		Color(0.36, 0.30, 0.32))
	_box(chamber, Vector3(4.6, 4.0, 0.4), Vector3(-13.2, -4.0, -9.9),
		dark_stone)
	_box(chamber, Vector3(4.6, 4.0, 0.4), Vector3(-13.2, -4.0, -5.9),
		stone)
	_box(chamber, Vector3(4.6, 0.4, 4.2), Vector3(-13.2, -2.0, -7.9),
		dark_stone)
	bedrock_node = Node3D.new()
	chamber.add_child(bedrock_node)
	bedrock_node.position = Vector3(-15.5, -6.0, -7.9)
	_box(bedrock_node, Vector3(0.5, 4.4, 4.2), Vector3(0, 2.1, 0),
		Color(0.18, 0.16, 0.22))
	for j in 5:  # bedrock teeth in the end wall
		var tooth := _sphere(bedrock_node, 0.42,
			Vector3(0.3, 0.6 + float(j % 3) * 1.1,
			-1.3 + float(j) * 0.65), Color(0.22, 0.20, 0.28))
		tooth.scale = Vector3(0.7, 1.6, 0.7)
	for j in 4:  # glowing cracks hint dynamite is the way through
		var bc := _box(bedrock_node, Vector3(0.06, 0.9, 0.07),
			Vector3(0.28, 0.9 + float(j) * 0.75, -1.1 + float(j) * 0.7),
			Color(1.0, 0.5, 0.12))
		bc.rotation.x = 0.5 - float(j) * 0.3
		var bmat := StandardMaterial3D.new()
		bmat.albedo_color = Color(1.0, 0.5, 0.12)
		bmat.emission_enabled = true
		bmat.emission = Color(1.0, 0.4, 0.05)
		bmat.emission_energy_multiplier = 2.0
		bc.material_override = bmat
	_build_outer_core(chamber, stone, dark_stone)
	core_crystal_node = Node3D.new()
	chamber.add_child(core_crystal_node)
	core_crystal_node.position = Vector3(-14.1, -6.0, -7.9)
	for j in 3:
		var shard := _sphere(core_crystal_node, 0.34 - j * 0.06,
			Vector3((j - 1) * 0.38, 0.75, 0), Color(0.45, 0.85, 1.0))
		var smat := StandardMaterial3D.new()
		smat.albedo_color = Color(0.45, 0.85, 1.0)
		smat.emission_enabled = true
		smat.emission = Color(0.3, 0.7, 1.0)
		smat.emission_energy_multiplier = 1.8
		shard.material_override = smat
		shard.scale = Vector3(0.55, 2.6, 0.55)
		shard.rotation.z = (j - 1) * 0.28
	var cl := OmniLight3D.new()
	cl.position = Vector3(0, 1.6, 0)
	cl.light_color = Color(0.5, 0.8, 1.0)
	cl.light_energy = 2.4
	cl.omni_range = 10.0
	cl.omni_attenuation = 1.0
	core_crystal_node.add_child(cl)
	var dlab := Label3D.new()
	dlab.text = "中心核の結晶"
	dlab.font_size = 128
	dlab.pixel_size = 0.0025
	dlab.modulate = Color(0.65, 0.9, 1.0)
	dlab.position = Vector3(-15.1, -3.1, -7.9)
	dlab.rotation.y = PI / 2.0
	if jp_font:
		dlab.font = jp_font
	chamber.add_child(dlab)

func _build_outer_core(chamber: Node3D, stone: Color,
		dark_stone: Color) -> void:
	# v0.130 behind the bedrock: slope 3 m deeper to the molten
	# metal outer core. Pool burns, is not water, heat max.
	var slope2 := atan2(3.0, 3.5)
	for i in 3:
		var cx := -16.2 - float(i) * 1.25
		var seg := Node3D.new()
		chamber.add_child(seg)
		seg.position = Vector3(cx, core_floor_y(cx), -7.9)
		seg.rotation.z = slope2
		_box(seg, Vector3(1.5, 0.25, 3.6), Vector3(0, -0.12, 0),
			Color(0.30, 0.24, 0.24))
		_box(seg, Vector3(1.5, 3.8, 0.4), Vector3(0, 1.9, -1.8), stone)
		_box(seg, Vector3(1.5, 3.8, 0.4), Vector3(0, 1.9, 1.8),
			dark_stone)
		_box(seg, Vector3(1.5, 0.4, 4.0), Vector3(0, 3.9, 0), dark_stone)
	_box(chamber, Vector3(4.8, 0.25, 4.4), Vector3(-21.2, -9.12, -7.9),
		Color(0.28, 0.22, 0.22))
	_box(chamber, Vector3(4.8, 4.2, 0.4), Vector3(-21.2, -7.0, -10.0),
		dark_stone)
	_box(chamber, Vector3(4.8, 4.2, 0.4), Vector3(-21.2, -7.0, -5.8),
		stone)
	_box(chamber, Vector3(4.8, 0.4, 4.4), Vector3(-21.2, -4.9, -7.9),
		dark_stone)
	inner_wall_node = Node3D.new()
	chamber.add_child(inner_wall_node)
	inner_wall_node.position = Vector3(-23.6, -9.0, -7.9)
	_box(inner_wall_node, Vector3(0.5, 4.6, 4.4), Vector3(0, 2.2, 0),
		Color(0.55, 0.50, 0.44))
	for j in 5:  # pale metal teeth: visibly harder than bedrock
		var itooth := _sphere(inner_wall_node, 0.40,
			Vector3(0.3, 0.6 + float(j % 3) * 1.2,
			-1.3 + float(j) * 0.65), Color(0.72, 0.66, 0.55))
		itooth.scale = Vector3(0.7, 1.6, 0.7)
	for j in 4:  # white-hot cracks hint a breaker is needed
		var ic := _box(inner_wall_node, Vector3(0.06, 0.9, 0.07),
			Vector3(0.28, 0.9 + float(j) * 0.8, -1.1 + float(j) * 0.7),
			Color(1.0, 0.85, 0.55))
		ic.rotation.x = 0.5 - float(j) * 0.3
		var imat := StandardMaterial3D.new()
		imat.albedo_color = Color(1.0, 0.85, 0.55)
		imat.emission_enabled = true
		imat.emission = Color(1.0, 0.72, 0.30)
		imat.emission_energy_multiplier = 2.2
		ic.material_override = imat
	_build_inner_core(chamber, stone, dark_stone)
	# molten metal pool: bright silver-orange disc with crust plates
	var pool := MeshInstance3D.new()
	var pm := CylinderMesh.new()
	pm.top_radius = 1.55
	pm.bottom_radius = 1.55
	pm.height = 0.16
	pool.mesh = pm
	var pmat := StandardMaterial3D.new()
	pmat.albedo_color = Color(1.0, 0.62, 0.18)
	pmat.emission_enabled = true
	pmat.emission = Color(1.0, 0.48, 0.08)
	pmat.emission_energy_multiplier = 1.7
	pool.material_override = pmat
	pool.position = Vector3(-21.5, -8.92, -7.9)
	chamber.add_child(pool)
	for j in 5:
		var a := float(j) * 1.35
		_box(chamber, Vector3(0.55, 0.07, 0.42),
			Vector3(-21.5 + cos(a) * 0.95, -8.82, -7.9 + sin(a) * 0.95),
			Color(0.32, 0.28, 0.30))
	var ml := OmniLight3D.new()
	ml.position = Vector3(-21.5, -7.2, -7.9)
	ml.light_color = Color(1.0, 0.55, 0.18)
	ml.light_energy = 3.2
	ml.omni_range = 12.0
	ml.omni_attenuation = 1.0
	chamber.add_child(ml)
	var olab := Label3D.new()
	olab.text = "金属の外核"
	olab.font_size = 128
	olab.pixel_size = 0.0026
	olab.modulate = Color(1.0, 0.75, 0.4)
	olab.position = Vector3(-19.6, -5.55, -7.9)
	olab.rotation.y = PI / 2.0
	olab.double_sided = true
	olab.no_depth_test = false
	if jp_font:
		olab.font = jp_font
	_box(chamber, Vector3(0.12, 0.65, 2.0), Vector3(-19.75, -5.55, -7.9),
		Color(0.16, 0.13, 0.12))
	chamber.add_child(olab)
	# core-metal lump on the near rim: walk up, ¥8,000 once
	core_metal_node = Node3D.new()
	chamber.add_child(core_metal_node)
	core_metal_node.position = Vector3(-19.9, -9.0, -6.6)
	for j in 3:
		var lump := _sphere(core_metal_node, 0.30 - j * 0.05,
			Vector3((j - 1) * 0.34, 0.28, 0), Color(0.95, 0.72, 0.30))
		var lmat := StandardMaterial3D.new()
		lmat.albedo_color = Color(0.95, 0.72, 0.30)
		lmat.emission_enabled = true
		lmat.emission = Color(0.9, 0.55, 0.12)
		lmat.emission_energy_multiplier = 1.4
		lump.material_override = lmat
		lump.scale = Vector3(1.0, 0.75, 1.0)

func _build_inner_core(chamber: Node3D, stone: Color,
		dark_stone: Color) -> void:
	# v0.131 behind the inner wall: slope 3 m deeper to the solid
	# inner core. White-hot iron sphere, heat max, never water.
	var slope3 := atan2(3.0, 3.5)
	for i in 3:
		var cx := -24.4 - float(i) * 1.25
		var seg := Node3D.new()
		chamber.add_child(seg)
		seg.position = Vector3(cx, core_floor_y(cx), -7.9)
		seg.rotation.z = slope3
		_box(seg, Vector3(1.5, 0.25, 3.6), Vector3(0, -0.12, 0),
			Color(0.32, 0.28, 0.26))
		_box(seg, Vector3(1.5, 3.8, 0.4), Vector3(0, 1.9, -1.8), stone)
		_box(seg, Vector3(1.5, 3.8, 0.4), Vector3(0, 1.9, 1.8),
			dark_stone)
		_box(seg, Vector3(1.5, 0.4, 4.0), Vector3(0, 3.9, 0), dark_stone)
	_box(chamber, Vector3(4.8, 0.25, 4.4), Vector3(-29.4, -12.12, -7.9),
		Color(0.30, 0.26, 0.24))
	_box(chamber, Vector3(4.8, 4.2, 0.4), Vector3(-29.4, -10.0, -10.0),
		dark_stone)
	_box(chamber, Vector3(4.8, 4.2, 0.4), Vector3(-29.4, -10.0, -5.8),
		stone)
	_box(chamber, Vector3(4.8, 0.4, 4.4), Vector3(-29.4, -7.9, -7.9),
		dark_stone)
	_box(chamber, Vector3(0.5, 4.6, 4.4), Vector3(-31.8, -9.9, -7.9),
		Color(0.20, 0.18, 0.22))
	# the solid inner core itself: a white-hot iron sphere
	var core_ball := _sphere(chamber, 1.35, Vector3(-30.2, -10.9, -7.9),
		Color(1.0, 0.88, 0.62))
	centre_core_node = core_ball
	var cbmat := StandardMaterial3D.new()
	cbmat.albedo_color = Color(1.0, 0.88, 0.62)
	cbmat.emission_enabled = true
	cbmat.emission = Color(1.0, 0.74, 0.34)
	cbmat.emission_energy_multiplier = 2.0
	core_ball.material_override = cbmat
	for j in 5:  # cooled crust patches on the sphere
		var a := float(j) * 1.26
		_box(core_ball, Vector3(0.5, 0.08, 0.4),
			Vector3(cos(a) * 1.05, 0.7 + sin(a) * 0.5,
			sin(a) * 1.05), Color(0.40, 0.34, 0.30))
	# v0.133 centre-core crystal hidden inside the sphere
	centre_crystal_node = Node3D.new()
	chamber.add_child(centre_crystal_node)
	centre_crystal_node.position = Vector3(-30.2, -10.9, -7.9)
	centre_crystal_node.visible = false
	for j in 5:
		var ca := float(j) * 1.257
		var spike := _sphere(centre_crystal_node, 0.22,
			Vector3(cos(ca) * 0.38, 0.35, sin(ca) * 0.38),
			Color(0.65, 0.95, 1.0))
		var cmat := StandardMaterial3D.new()
		cmat.albedo_color = Color(0.65, 0.95, 1.0)
		cmat.emission_enabled = true
		cmat.emission = Color(0.35, 0.80, 1.0)
		cmat.emission_energy_multiplier = 1.3
		spike.material_override = cmat
		spike.scale = Vector3(0.55, 1.7, 0.55)
		spike.rotation.z = cos(ca) * 0.45
		spike.rotation.x = -sin(ca) * 0.45
	var il := OmniLight3D.new()
	il.position = Vector3(-29.6, -9.6, -7.9)
	il.light_color = Color(1.0, 0.78, 0.42)
	il.light_energy = 3.4
	il.omni_range = 12.0
	il.omni_attenuation = 1.0
	chamber.add_child(il)
	var ilab := Label3D.new()
	ilab.text = "超硬い内核"
	ilab.font_size = 128
	ilab.pixel_size = 0.0026
	ilab.modulate = Color(1.0, 0.88, 0.6)
	ilab.position = Vector3(-27.8, -8.55, -7.9)
	ilab.rotation.y = PI / 2.0
	ilab.double_sided = true
	centre_label = ilab
	if jp_font:
		ilab.font = jp_font
	_box(chamber, Vector3(0.12, 0.65, 2.0), Vector3(-27.95, -8.55, -7.9),
		Color(0.16, 0.13, 0.12))
	chamber.add_child(ilab)
	# inner-core shard on the near rim: walk up, ¥15,000 once
	inner_shard_node = Node3D.new()
	chamber.add_child(inner_shard_node)
	inner_shard_node.position = Vector3(-28.1, -12.0, -6.7)
	for j in 3:
		var shard2 := _sphere(inner_shard_node, 0.28 - j * 0.04,
			Vector3((j - 1) * 0.32, 0.30, 0), Color(1.0, 0.90, 0.66))
		var smat2 := StandardMaterial3D.new()
		smat2.albedo_color = Color(1.0, 0.90, 0.66)
		smat2.emission_enabled = true
		smat2.emission = Color(1.0, 0.76, 0.36)
		smat2.emission_energy_multiplier = 1.8
		shard2.material_override = smat2
		shard2.scale = Vector3(0.6, 1.8, 0.6)
		shard2.rotation.z = (j - 1) * 0.3

func _build_tunnel() -> void:
	if tunnel_built or caves.size() < 2:
		return
	tunnel_built = true
	tunnel_root = Node3D.new()
	cave_root.add_child(tunnel_root)
	var rock := Color(0.48, 0.42, 0.36)
	var dark_rock := Color(0.38, 0.34, 0.30)
	for i in 22:
		var t := float(i) / 21.0
		var dir := tunnel_dir(t)
		var ahead := tunnel_point(minf(t + 0.04, 1.0)) - tunnel_point(t)
		var fwd := (ahead - dir * ahead.dot(dir))
		if fwd.length() < 0.01:
			fwd = Vector3.UP.cross(dir)
		fwd = fwd.normalized()
		var right := fwd.cross(dir).normalized()
		var seg := Node3D.new()
		tunnel_root.add_child(seg)
		seg.transform = Transform3D(Basis(right, dir, -fwd), tunnel_point(t))
		_box(seg, Vector3(3.6, 0.3, 2.4), Vector3(0, -0.15, 0), Color(0.55, 0.46, 0.35))
		_box(seg, Vector3(0.5, 3.4, 2.4), Vector3(-1.9, 1.7, 0), rock)
		_box(seg, Vector3(0.5, 3.4, 2.4), Vector3(1.9, 1.7, 0), dark_rock)
		_box(seg, Vector3(4.3, 0.5, 2.4), Vector3(0, 3.6, 0), dark_rock)
		if i % 5 == 2:
			var torch := Node3D.new()
			seg.add_child(torch)
			torch.position = Vector3(-1.55, 0, 0)
			_box(torch, Vector3(0.09, 1.4, 0.09), Vector3(0, 0.7, 0), Color(0.45, 0.32, 0.2))
			var flame := _sphere(torch, 0.18, Vector3(0, 1.55, 0), Color(1.0, 0.62, 0.2))
			var fm := StandardMaterial3D.new()
			fm.albedo_color = Color(1.0, 0.62, 0.2)
			fm.emission_enabled = true
			fm.emission = Color(1.0, 0.55, 0.15)
			fm.emission_energy_multiplier = 2.0
			flame.material_override = fm
			var omni := OmniLight3D.new()
			omni.position = Vector3(0.3, 1.7, 0)
			omni.light_color = Color(1.0, 0.72, 0.42)
			omni.light_energy = 2.2
			omni.omni_range = 11.0
			omni.omni_attenuation = 1.05
			torch.add_child(omni)
	# hard rockfall plug midway: tap with iron shovel or better
	plug_node = Node3D.new()
	tunnel_root.add_child(plug_node)
	var pdir := tunnel_dir(PLUG_T)
	var pahead := tunnel_point(PLUG_T + 0.04) - tunnel_point(PLUG_T)
	var pfwd := (pahead - pdir * pahead.dot(pdir)).normalized()
	var pright := pfwd.cross(pdir).normalized()
	plug_node.transform = Transform3D(Basis(pright, pdir, -pfwd), tunnel_point(PLUG_T))
	for spec in [[0.0, 1.5, 1.5], [-1.1, 0.8, 1.0], [1.1, 0.9, 1.1], [-0.7, 2.4, 0.9], [0.8, 2.5, 1.0], [0.0, 3.1, 0.8]]:
		_sphere(plug_node, float(spec[2]), Vector3(float(spec[0]), float(spec[1]), 0), Color(0.45, 0.43, 0.47))
	for spec in [[-0.6, 1.8], [0.5, 1.2], [0.1, 2.6]]:
		var ore := _sphere(plug_node, 0.16, Vector3(float(spec[0]), float(spec[1]), 1.25), Color(0.4, 0.85, 1.0))
		var om := StandardMaterial3D.new()
		om.albedo_color = Color(0.4, 0.85, 1.0)
		om.emission_enabled = true
		om.emission = Color(0.25, 0.7, 0.95)
		om.emission_energy_multiplier = 1.8
		ore.material_override = om
	_notice("洞窟の奥に通路がある！")

func _build_village() -> void:
	# dirt path discs from spawn plaza east to the shop, west to plot
	for spec in [[16.0, 4.0], [-16.0, 10.0]]:
		for i in range(2, 9):
			var t := float(i) / 9.0
			var d := _dir_at(spawn_dir(), spec[0] * t, spec[1] * t + 2.0)
			var disc := Node3D.new()
			props_root.add_child(disc)
			_place(disc, d, 0.0, 0.03)
			var mi := MeshInstance3D.new()
			var cm := CylinderMesh.new()
			cm.top_radius = 0.65
			cm.bottom_radius = 0.65
			cm.height = 0.05
			mi.mesh = cm
			var m := StandardMaterial3D.new()
			m.albedo_color = Color(0.55, 0.43, 0.3)
			mi.material_override = m
			disc.add_child(mi)
	# rubble buy-back shop (east district, 16 m from spawn plaza):
	# container + rubble pile + scale + bag row, readable at a glance
	var shop := Node3D.new()
	props_root.add_child(shop)
	_place(shop, shop_dir, PI, 0.0)  # front faces west, toward spawn plaza
	_box(shop, Vector3(6.0, 2.6, 2.4), Vector3(0, 1.3, 1.6), Color(0.2, 0.45, 0.6))
	for i in 7:
		_box(shop, Vector3(0.18, 2.6, 0.1), Vector3(-2.7 + i * 0.9, 1.3, 0.35), Color(0.15, 0.35, 0.48))
	_sign(shop, "瓦礫買取・袋", Vector3(0, 3.3, 0.4), 4.6, 1.0)
	_box(shop, Vector3(0.14, 1.2, 0.14), Vector3(-2.0, 2.2, 0.4), Color(0.4, 0.3, 0.2))
	_box(shop, Vector3(0.14, 1.2, 0.14), Vector3(2.0, 2.2, 0.4), Color(0.4, 0.3, 0.2))
	# scale: platform + pillar + dial
	_box(shop, Vector3(1.6, 0.18, 1.6), Vector3(-2.2, 0.09, -1.2), Color(0.55, 0.57, 0.6))
	_box(shop, Vector3(0.16, 1.5, 0.16), Vector3(-2.2, 0.85, -0.55), Color(0.4, 0.42, 0.45))
	_sphere(shop, 0.42, Vector3(-2.2, 1.85, -0.55), Color(0.95, 0.93, 0.85))
	# rubble pile + bag row
	for i in 10:
		_sphere(shop, rng.randf_range(0.28, 0.55),
			Vector3(1.6 + rng.randf_range(-0.9, 0.9), 0.3, -1.3 + rng.randf_range(-0.6, 0.6)),
			Color(0.5, 0.42, 0.34))
	for i in 4:
		_sphere(shop, 0.3, Vector3(-0.6 + i * 0.7, 0.34, -2.2), Color(0.85, 0.78, 0.62))
	# building plot (west): scaffold outline + price/role sign
	plot_root = Node3D.new()
	props_root.add_child(plot_root)
	_place(plot_root, plot_dir, 0.0, 0.0)  # front faces east, toward spawn plaza
	if not plot_built:
		for sx in [-2.5, 2.5]:
			for sz in [-2.0, 2.0]:
				_box(plot_root, Vector3(0.16, 3.2, 0.16), Vector3(sx, 1.6, sz), Color(0.65, 0.5, 0.32))
		_box(plot_root, Vector3(5.2, 0.16, 0.16), Vector3(0, 3.2, -2.0), Color(0.65, 0.5, 0.32))
		_box(plot_root, Vector3(5.2, 0.16, 0.16), Vector3(0, 3.2, 2.0), Color(0.65, 0.5, 0.32))
		_box(plot_root, Vector3(5.4, 0.15, 4.4), Vector3(0, 0.08, 0), Color(0.7, 0.66, 0.6))
		_sign(plot_root, "建築予定地\n家 ¥8,000", Vector3(0, 1.7, -2.6), 3.2, 1.3)
	else:
		_box(plot_root, Vector3(5, 3, 4), Vector3(0, 1.5, 0), Color(0.96, 0.9, 0.8))
		var r1 := _box(plot_root, Vector3(5.6, 0.3, 2.8), Vector3(0, 3.6, -1.0), Color(0.3, 0.5, 0.75))
		r1.rotation.x = 0.6
		var r2 := _box(plot_root, Vector3(5.6, 0.3, 2.8), Vector3(0, 3.6, 1.0), Color(0.3, 0.5, 0.75))
		r2.rotation.x = -0.6

func near_shop() -> bool:
	return shop_dir != Vector3.ZERO and player_pos.normalized().angle_to(shop_dir) * radius < 5.5

func near_plot() -> bool:
	return plot_dir != Vector3.ZERO and player_pos.normalized().angle_to(plot_dir) * radius < 5.5

func sell_bag() -> int:
	if bag_kg <= 0.01:
		return 0
	var yen := bag_value
	money += yen
	bag_kg = 0.0
	bag_value = 0
	_notice("瓦礫を売って ¥%d" % yen)
	_update_hud()
	return yen

func order_house() -> bool:
	if plot_built or money < 8000:
		return false
	money -= 8000
	plot_built = true
	_build_props()
	_notice("家が建った！住人が増えた")
	_update_hud()
	return true

func _build_hand() -> void:
	for c in hand.get_children():
		c.queue_free()
	hand.position = Vector3(0.21, -0.33, -0.70)
	hand.rotation_degrees = Vector3(-18, -12, 0)
	var handle := MeshInstance3D.new()
	var cm := CylinderMesh.new()
	cm.top_radius = 0.011
	cm.bottom_radius = 0.011
	cm.height = 0.34
	handle.mesh = cm
	var metal := StandardMaterial3D.new()
	metal.albedo_color = Color(0.88, 0.9, 0.94)
	metal.metallic = 0.8
	metal.roughness = 0.35
	handle.material_override = metal
	handle.rotation_degrees = Vector3(72, 0, 0)
	hand.add_child(handle)
	var bowl := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.055
	sm.height = 0.11
	sm.radial_segments = 14
	sm.rings = 8
	bowl.mesh = sm
	bowl.material_override = metal
	bowl.scale = Vector3(1.0, 0.38, 1.45)
	bowl.position = Vector3(0, 0.055, -0.155)
	hand.add_child(bowl)

func _mk_label(parent: Node, size: int, col: Color) -> Label:
	var l := Label.new()
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", col)
	l.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.8))
	l.add_theme_constant_override("shadow_offset_x", 2)
	l.add_theme_constant_override("shadow_offset_y", 2)
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	if jp_font:
		l.add_theme_font_override("font", jp_font)
	parent.add_child(l)
	return l

func _mk_btn(parent: Node, text: String, pos: Vector2, cb: Callable) -> Button:
	var b := Button.new()
	b.text = text
	b.custom_minimum_size = Vector2(118, 58)
	b.position = pos
	b.add_theme_font_size_override("font_size", 20)
	if jp_font:
		b.add_theme_font_override("font", jp_font)
	b.pressed.connect(cb)
	parent.add_child(b)
	return b

func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	hud_label = _mk_label(layer, 24, Color.WHITE)
	hud_label.set_anchors_preset(Control.PRESET_TOP_WIDE)
	hud_label.offset_left = 14
	hud_label.offset_right = -14
	hud_label.offset_top = 10
	var help := _mk_label(layer, 17, Color(1, 1, 1, 0.92))
	help.set_anchors_preset(Control.PRESET_TOP_WIDE)
	help.offset_left = 14
	help.offset_right = -14
	help.offset_top = 152
	help.text = "ボタン以外をタップ／クリック：その場所を掘る\n左ドラッグ移動・右ドラッグ視点／WASD移動・Spaceジャンプ・泳ぐ／C潜る\n星を歩いて回れる。中心へ掘るほど硬くなり強い道具が要る"
	notice_label = _mk_label(layer, 24, Color(1, 0.95, 0.6))
	notice_label.set_anchors_preset(Control.PRESET_CENTER_TOP)
	notice_label.offset_left = -340
	notice_label.offset_right = 340
	notice_label.offset_top = 248
	notice_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	debug_label = _mk_label(layer, 15, Color(1, 0.95, 0.6))
	debug_label.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	debug_label.offset_left = 12
	debug_label.offset_right = -12
	debug_label.offset_top = -196
	debug_label.offset_bottom = -196
	var bg := StyleBoxFlat.new()
	bg.bg_color = Color(0, 0, 0, 0.45)
	debug_label.add_theme_stylebox_override("normal", bg)
	var cross := _mk_label(layer, 30, Color(1, 1, 1, 0.5))
	cross.text = "+"
	cross.set_anchors_preset(Control.PRESET_CENTER)
	cross.position = Vector2(-11, -26)
	# radius comparison buttons (96 / 128 / 160 / 320), bottom row
	for i in RADII.size():
		var r: float = RADII[i]
		var b := _mk_btn(layer, "半径%dm" % int(r), Vector2.ZERO,
			func() -> void:
				radius = r
				rebuild_planet()
				_notice("半径%dmの星にした（円周約%dm）" % [int(r), int(TAU * r)]))
		b.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
		b.offset_left = 10 + i * 96
		b.offset_right = 10 + i * 96 + 90
		b.offset_top = -66
		b.offset_bottom = -10
		b.custom_minimum_size = Vector2(90, 56)
		b.add_theme_font_size_override("font_size", 17)
	tool_btn = _mk_btn(layer, "道具", Vector2.ZERO, func() -> void:
		tool_level = (tool_level + 1) % TOOLS.size()
		_notice("道具：%s" % TOOLS[tool_level]["name"])
		_update_hud())
	tool_btn.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	tool_btn.offset_left = -266
	tool_btn.offset_right = -10
	tool_btn.offset_top = -130
	tool_btn.offset_bottom = -74
	tool_btn.custom_minimum_size = Vector2(256, 56)
	shop_btn = _mk_btn(layer, "", Vector2.ZERO, func() -> void:
		if near_shop():
			sell_bag()
		elif near_plot():
			if not order_house():
				_notice("お金が足りない（家 ¥8,000）"))
	shop_btn.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	shop_btn.offset_left = -266
	shop_btn.offset_right = -10
	shop_btn.offset_top = -200
	shop_btn.offset_bottom = -138
	shop_btn.custom_minimum_size = Vector2(256, 62)
	shop_btn.add_theme_font_size_override("font_size", 22)
	shop_btn.visible = false
	tribute_btn = _mk_btn(layer, "貢物を納める ¥1,000", Vector2.ZERO,
		func() -> void:
			pay_tribute()
			_update_hud())
	tribute_btn.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	tribute_btn.offset_left = -266
	tribute_btn.offset_right = -10
	tribute_btn.offset_top = -276
	tribute_btn.offset_bottom = -214
	tribute_btn.custom_minimum_size = Vector2(256, 62)
	tribute_btn.add_theme_font_size_override("font_size", 22)
	tribute_btn.visible = false
	var back := _mk_btn(layer, "島へ戻る", Vector2.ZERO, func() -> void:
		get_tree().change_scene_to_file("res://main.tscn"))
	back.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	back.offset_left = -138
	back.offset_right = -10
	back.offset_top = 10
	back.offset_bottom = 68
	back.custom_minimum_size = Vector2(128, 58)

func _notice(msg: String) -> void:
	notice_label.text = msg
	notice_t = 3.0

func _update_hud() -> void:
	if hud_label == null:
		return
	var dir := up_at(player_pos)
	var dep := depth_at(dir)
	if player_pos.length() < radius - 3.0:
		dep = maxf(dep, radius + terrain_h(dir) - player_pos.length())
	var lay := layer_at(dep)
	hud_label.text = "惑星試作 半径%dm（円周約%dm） 道具：%s\n掘った回数 %d　いまの層：%s（深さ%.1fm）\nお金 ¥%d　袋 %.1f/%.0fkg（¥%d）" % [
		int(radius), int(TAU * radius), TOOLS[tool_level]["name"],
		destroyed, LAYERS[lay]["name"], dep, money, bag_kg, BAG_CAP, bag_value]
	if eye_underwater or oxygen < 99.5 or swimming:
		var bubbles := ""
		for i in 10:
			bubbles += "○" if i < int(round(oxygen / 10.0)) else "・"
		hud_label.text += "\n酸素 %s %d%%　HP %d%s" % [bubbles, int(oxygen), int(hp),
			"　溺れてる！水面へ" if oxygen <= 0.0 else ""]
	if heat > 0.25:
		hud_label.text += "\n熱さ %s HP %d%s" % [
			"■■■■■".substr(0, int(round(heat * 5.0))), int(hp),
			"　マグマに触れてる！" if in_magma(player_pos) else ""]
	tool_btn.text = "道具：%s ▸" % TOOLS[tool_level]["name"]
	if shop_btn:
		if near_shop() and bag_kg > 0.01:
			shop_btn.visible = true
			shop_btn.text = "売る ¥%d（%.1fkg）" % [bag_value, bag_kg]
		elif near_shop():
			shop_btn.visible = true
			shop_btn.text = "瓦礫買取・袋（袋は空）"
		elif near_plot() and not plot_built:
			shop_btn.visible = true
			shop_btn.text = "建築を頼む 家 ¥8,000"
		else:
			shop_btn.visible = false
	debug_label.text = "DEBUG v0.138 planet R=%d 中心から%.1fm 上=(%.2f,%.2f,%.2f) 層=%s" % [
		int(radius), player_pos.length(), dir.x, dir.y, dir.z, LAYERS[lay]["name"]]
	var open_n := 0
	for cave in caves:
		if cave["open"]:
			open_n += 1
	debug_label.text += " 洞窟%d/%d発見 暗さ%.2f" % [open_n, caves.size(),
		darkness_at(player_pos)]

func dig_at(dir: Vector3) -> bool:
	var tool: Dictionary = TOOLS[tool_level]
	var cur := depth_at(dir)
	var need := layer_at(cur + float(tool["depth"]) * 0.5)
	if tool_level < need:
		_notice("硬すぎる！ %sには%s以上が要る" % [
			LAYERS[need]["name"], TOOLS[need]["name"]])
		swing_t = 0.35
		return false
	dents.append({"dir": dir, "depth": float(tool["depth"]),
		"ang": float(tool["radius"]) / radius})
	destroyed += 1
	for cave in caves:
		if not cave["open"] \
				and dir.angle_to(cave["dir"]) * radius < 3.2 \
				and maxf(dent_depth(dir), dent_depth(cave["dir"])) >= float(cave["ceiling"]):
			_open_cave(cave)
	swing_t = 0.35
	_build_terrain_mesh()
	_spawn_crater(dir, float(tool["radius"]) * 0.85, float(tool["depth"]))
	_spawn_fragments(dir, tool)
	_update_hud()
	return true

func _spawn_crater(dir: Vector3, r_m: float, depth_m: float) -> void:
	# local crater disc so a spoon-sized hollow is real visible
	# geometry even though the planet mesh cells are metres wide
	var root := Node3D.new()
	add_child(root)
	root.transform = Transform3D(_basis_for(dir, rng.randf_range(0, TAU)),
		dir * (radius + terrain_h(dir) + 0.02))
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var rings := 4
	var sectors := 20
	for ri in rings:
		var r0 := r_m * float(ri) / float(rings)
		var r1 := r_m * float(ri + 1) / float(rings)
		for si in sectors:
			var a0 := TAU * float(si) / float(sectors)
			var a1 := TAU * float(si + 1) / float(sectors)
			var pts := []
			for spec in [[r0, a0], [r1, a0], [r0, a1], [r0, a1], [r1, a0], [r1, a1]]:
				var rr: float = spec[0]
				var aa: float = spec[1]
				var y := -depth_m * 0.25 * (0.5 + 0.5 * cos(PI * rr / r_m)) + 0.01
				pts.append(Vector3(cos(aa) * rr * 0.62, y, sin(aa) * rr))
			for p in pts:
				var ct := clampf(Vector2(p.x / 0.62, p.z).length() / r_m, 0.0, 1.0)
				var cc := Color(0.28, 0.18, 0.10).lerp(Color(0.50, 0.36, 0.22), ct)
				cc.a = lerpf(1.0, 0.25, ct * ct)
				st.set_color(cc)
				st.add_vertex(p)
	st.generate_normals()
	var mi := MeshInstance3D.new()
	mi.mesh = st.commit()
	var mat := StandardMaterial3D.new()
	mat.vertex_color_use_as_albedo = true
	mat.roughness = 1.0
	mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mi.material_override = mat
	root.add_child(mi)

func _spawn_fragments(dir: Vector3, tool: Dictionary) -> void:
	var up := dir
	var north := Vector3.UP - up * Vector3.UP.dot(up)
	if north.length() < 0.01:
		north = Vector3.RIGHT
	north = north.normalized()
	var east := north.cross(up).normalized()
	var n := clampi(int(float(tool["radius"]) * 14.0), 6, 40)
	for i in n:
		var s := rng.randf_range(0.04, 0.10) * (1.0 + float(tool["radius"]))
		var spread := (east * rng.randf_range(-1.0, 1.0)
			+ north * rng.randf_range(-1.0, 1.0)) * float(tool["radius"]) * 0.8
		var node := _box(self, Vector3(s, s * rng.randf_range(0.5, 1.0),
			s * rng.randf_range(0.6, 1.3)),
			dir * (ground_radius(dir) + 0.15) + spread, Color(0.45, 0.33, 0.22))
		node.rotation = Vector3(rng.randf_range(0, TAU),
			rng.randf_range(0, TAU), rng.randf_range(0, TAU))
		var vel := (east * rng.randf_range(-1.4, 1.4)
			+ north * rng.randf_range(-1.4, 1.4) + up * rng.randf_range(1.6, 3.2))
		var lay := layer_at(depth_at(dir))
		fragments.append({"node": node, "vel": vel, "t": 0.0, "kg": 0.2, "yen": 2 + lay * 6})

func _physics_process(delta: float) -> void:
	_update_canopy_wind(delta)
	var up := up_at(player_pos)
	heading = (heading - up * heading.dot(up))
	if heading.length() < 0.01:
		heading = Vector3.UP.cross(up)
		if heading.length() < 0.01:
			heading = Vector3.RIGHT.cross(up)
	heading = heading.normalized()
	var right := heading.cross(up).normalized()
	var input := Vector2.ZERO
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		input.y += 1.0
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		input.y -= 1.0
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		input.x -= 1.0
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		input.x += 1.0
	input += touch_move
	if input.length() > 1.0:
		input = input.normalized()
	var surf_r := water_surface_r_at(player_pos)
	swimming = surf_r > 0.0 and player_pos.length() < surf_r - 0.25
	var speed := 14.0 if Input.is_key_pressed(KEY_SHIFT) else 6.0
	if swimming:
		speed = 3.4  # water drag: no walking-speed swimming
	var wish := (heading * input.y + right * input.x) * speed
	var radial := up * player_vel.dot(up)
	var tangent := player_vel - radial
	tangent = tangent.lerp(wish, clampf(delta * (3.0 if swimming else 8.0), 0.0, 1.0))
	if swimming:
		# buoyancy floats you toward the surface; Space swims up, C dives
		var target_r := clampf((surf_r - 1.35 - player_pos.length()) * 1.5, -2.2, 2.2)
		if Input.is_key_pressed(KEY_SPACE):
			target_r = 2.8
		elif Input.is_key_pressed(KEY_C):
			target_r = -2.8
		var rv := lerpf(player_vel.dot(up), target_r, clampf(delta * 3.0, 0.0, 1.0))
		player_vel = tangent + up * rv
	else:
		player_vel = tangent + radial - up * 18.0 * delta
		if Input.is_key_pressed(KEY_SPACE) and on_ground:
			player_vel += up * 7.0
			on_ground = false
	# rope ladder in a discovered cave: Space climbs, C descends,
	# holding neither grips in place - never trapped underground
	var rope_cave := near_rope(player_pos)
	var on_rope := not rope_cave.is_empty() and not swimming \
		and (Input.is_key_pressed(KEY_SPACE) or Input.is_key_pressed(KEY_C) \
			or player_pos.length() < cave_ceiling_r(rope_cave))
	if on_rope:
		var climb := 0.0
		if Input.is_key_pressed(KEY_SPACE):
			climb = 3.0
		elif Input.is_key_pressed(KEY_C):
			climb = -3.0
		player_vel = tangent + up * climb
	player_pos += player_vel * delta
	var dir := up_at(player_pos)
	var ground := floor_radius_for(player_pos)
	if on_rope:
		var top_r := cave_surface_r(rope_cave) + 0.05
		if player_pos.length() > top_r:
			player_pos = dir * top_r
		if player_pos.length() < cave_floor_r(rope_cave):
			player_pos = dir * cave_floor_r(rope_cave)
		on_ground = player_pos.length() <= cave_floor_r(rope_cave) + 0.05
	elif player_pos.length() <= ground:
		player_pos = dir * ground
		var inward := player_vel.dot(dir)
		if inward < 0.0:
			player_vel -= dir * inward
		on_ground = true
	else:
		on_ground = player_pos.length() - ground < 0.05
	# tunnel plug blocks the corridor until dug through; reaching the
	# far end discovers the deep cave from inside
	if tunnel_built and player_pos.length() < radius - 2.0:
		var tt2 := tunnel_t_for(player_pos)
		if plug_hp > 0 and tt2 > PLUG_T - 0.02:
			player_pos = tunnel_point(PLUG_T - 0.035) + up_at(player_pos) * 0.05
		elif plug_hp <= 0 and tt2 > 0.93 and not caves[1]["open"]:
			_open_cave(caves[1], true)
	if descent_built and descent_plug_hp > 0 and player_pos.length() < radius - 2.0:
		var dt2 := descent_t_for(player_pos)
		if dt2 > DESCENT_PLUG_T - 0.01:
			player_pos = descent_point(DESCENT_PLUG_T - 0.04) + up_at(player_pos) * 0.05
	# v0.127: the sealed empire door blocks the hall until broken
	if descent_built and empire_door_hp > 0 \
			and player_pos.length() < radius - 2.0:
		var el := empire_local(player_pos)
		if el.z > 4.55 and el.z < 6.5 and absf(el.x) < 1.5 \
				and el.y > -0.6 and el.y < 3.2:
			var axes_e := chamber_axes()
			player_pos = descent_point(1.0) + axes_e[0] * el.x \
				+ axes_e[1] * el.y + axes_e[2] * 4.55
	# v0.129 core gate blocks without the pass; corridor walls bound
	if descent_built and player_pos.length() < radius - 2.0:
		var cl2 := empire_local(player_pos)
		if not core_gate_open and cl2.x < -2.0 and cl2.x > -4.0 \
				and absf(cl2.z - 7.9) < 1.6 and cl2.y > -2.0:
			var axes_c := chamber_axes()
			player_pos = descent_point(1.0) + axes_c[0] * -2.0 \
				+ axes_c[1] * cl2.y + axes_c[2] * cl2.z
		elif in_core_road(player_pos):
			var cz := clampf(cl2.z, 6.5, 9.3)
			var cx2 := maxf(cl2.x,
				-15.0 if bedrock_hp > 0 else \
				(-22.7 if inner_wall_hp > 0 else -30.7))
			if cz != cl2.z or cx2 != cl2.x:
				var axes_c2 := chamber_axes()
				player_pos = descent_point(1.0) + axes_c2[0] * cx2 \
					+ axes_c2[1] * cl2.y + axes_c2[2] * cz
	# fragments: gravity toward centre, land on the sphere, fade out
	for i in range(fragments.size() - 1, -1, -1):
		var f: Dictionary = fragments[i]
		f["t"] = float(f["t"]) + delta
		var node: Node3D = f["node"]
		var fdir := up_at(node.position)
		var vel: Vector3 = f["vel"]
		vel -= fdir * 18.0 * delta
		node.position += vel * delta
		var g := floor_radius_for(node.position) + 0.06
		if node.position.length() < g:
			node.position = up_at(node.position) * g
			vel = vel.slide(up_at(node.position)) * 0.55
		node.rotate_x(delta * 2.0)
		f["vel"] = vel
		# bag absorption: landed fragments near the player are sucked in
		if float(f["t"]) > 0.6 and node.position.distance_to(player_pos) < 3.6 \
				and bag_kg < BAG_CAP:
			bag_kg = minf(BAG_CAP, bag_kg + float(f.get("kg", 0.2)))
			bag_value += int(f.get("yen", 2))
			node.queue_free()
			fragments.remove_at(i)
			continue
		if float(f["t"]) > 5.0:
			node.queue_free()
			fragments.remove_at(i)
	if swing_t > 0.0:
		swing_t -= delta
	if notice_t > 0.0:
		notice_t -= delta
		if notice_t <= 0.0:
			notice_label.text = ""
	# cave crystals: walk into one to collect it (deeper cave pays more)
	for cave in caves:
		if not cave["open"]:
			continue
		for cry in cave["crystals"]:
			if cry["collected"]:
				continue
			var cnode: Node3D = cry["node"]
			if cnode.global_position.distance_to(player_pos) < 1.5:
				cry["collected"] = true
				cnode.visible = false
				var yen := 150 if float(cave["ceiling"]) < 10.0 else 600
				money += yen
				_notice("洞窟の結晶を拾った！ ¥%d" % yen)
	for ob in obsidian:
		if ob["collected"]:
			continue
		var onode2: Node3D = ob["node"]
		if onode2.global_position.distance_to(player_pos) < 1.5:
			ob["collected"] = true
			onode2.visible = false
			money += 800
			_notice("黒曜石を拾った！ ¥800")
	_update_empire(delta)
	# v0.126: gold ore is dug with a hammer (dig_gold_ore), the
	# fragments land on the chamber floor and enter the bag.
	_update_mobs(delta)
	_update_fish(delta)
	_update_magma(delta)
	_update_underwater(delta)
	_update_camera()
	_update_hud()

func _update_empire(delta: float = 0.0) -> void:
	if core_notice_t > 0.0:
		core_notice_t -= maxf(delta, 0.01)
	if core_gate_node and descent_built:
		if not core_gate_open \
				and player_pos.distance_to(core_gate_pos()) < 2.4:
			try_open_core_gate()
		if core_gate_open and core_gate_node.position.y > -3.2:
			core_gate_node.position.y = maxf(-3.2,
				core_gate_node.position.y - maxf(delta, 0.0) * 1.6)
	if core_crystal_node and not core_crystal_taken \
			and core_crystal_node.global_position.distance_to(player_pos) < 1.8:
		core_crystal_taken = true
		core_crystal_node.visible = false
		money += 5000
		_notice("中心核の結晶を手に入れた！ ¥5,000 奥は超硬い岩盤だ")
	if core_metal_node and not core_metal_taken \
			and core_metal_node.global_position.distance_to(player_pos) < 1.8:
		core_metal_taken = true
		core_metal_node.visible = false
		money += 8000
		_notice("外核の金属塊を手に入れた！ ¥8,000")
	if inner_shard_node and not inner_shard_taken \
			and inner_shard_node.global_position.distance_to(player_pos) < 1.8:
		inner_shard_taken = true
		inner_shard_node.visible = false
		money += 15000
		_notice("内核のかけらを手に入れた！ ¥15,000")
	if centre_crystal_node and centre_crystal_node.visible \
			and not centre_crystal_taken \
			and centre_crystal_node.global_position.distance_to(player_pos) < 2.4:
		centre_crystal_taken = true
		centre_crystal_node.visible = false
		money += 30000
		_notice("中心核の結晶を手に入れた！ ¥30,000")
	if empire_chest_node and not empire_chest_taken \
			and empire_chest_node.global_position.distance_to(player_pos) < 1.6:
		empire_chest_taken = true
		money += 3000
		_notice("地下帝国の宝箱を開けた！ ¥3,000")
	# v0.128 audience: entering the hall, the guards challenge;
	# tribute button only near the emperor; hostile guards poke.
	var in_hall := in_empire_hall(player_pos) and empire_door_hp <= 0
	if in_hall and not empire_audience and not empire_pass:
		empire_audience = true
		_notice("皇帝「地下帝国へようこそ。通行証は貢物¥1,000か、衛兵を倒して勝ち取れ」")
	if tribute_btn:
		tribute_btn.visible = in_hall and not empire_pass \
			and not empire_hostile and empire_emperor_node != null \
			and empire_emperor_node.global_position.distance_to(player_pos) < 5.0
	for g in empire_guards:
		var spear: Node3D = g["spear"]
		var target := 0.85
		if g["state"] == "salute":
			target = 0.0
		elif g["state"] == "hostile":
			target = 1.25
		spear.rotation.x = lerpf(spear.rotation.x, target,
			clampf(delta * 4.0, 0.0, 1.0)) if delta > 0.0 else target
	if empire_hostile and delta > 0.0:
		guard_poke_t -= delta
		if guard_poke_t <= 0.0:
			for g in empire_guards:
				if int(g["hp"]) > 0 and (g["node"] as Node3D).global_position.distance_to(player_pos) < 2.4:
					guard_poke_t = 1.1
					hp -= 6.0
					_notice("衛兵の槍！ HP %d" % int(maxf(hp, 0.0)))
					if hp <= 0.0:
						hp = 100.0
						money = int(money * 0.75)
						empire_hostile = false
						player_pos = spawn_dir() * (ground_radius(spawn_dir()) + 0.05)
						_notice("衛兵に倒されて村へ運ばれた…")
					break

func _update_camera() -> void:
	if cam_override:
		return
	var up := up_at(player_pos)
	var look := (heading * cos(pitch) + up * sin(pitch)).normalized()
	var eye := player_pos + up * 1.7
	var r := up.cross(-look)
	if r.length() < 0.01:
		r = heading.cross(up)
	r = r.normalized()
	var u := (-look).cross(r).normalized()
	camera.transform = Transform3D(Basis(r, u, -look), eye)
	var swing := sin(clampf(swing_t / 0.35, 0.0, 1.0) * PI) if swing_t > 0.0 else 0.0
	hand.rotation_degrees = Vector3(-18.0 - swing * 55.0, -12, 0)
	hand.position = Vector3(0.21, -0.33 + swing * 0.08, -0.70 - swing * 0.12)

func _dig_from_screen(screen_pos: Vector2) -> void:
	if descent_built and not core_gate_open \
			and player_pos.distance_to(core_gate_pos()) < 3.2:
		try_open_core_gate()
		return
	if descent_built and inner_wall_hp <= 0 and centre_core_hp > 0 \
			and in_core_road(player_pos) \
			and player_pos.distance_to(centre_core_pos()) < 6.5:
		dig_centre_core()
		return
	if descent_built and bedrock_hp <= 0 and inner_wall_hp > 0 \
			and in_core_road(player_pos) \
			and player_pos.distance_to(inner_wall_pos()) < 5.5:
		dig_inner_wall()
		return
	if descent_built and bedrock_hp > 0 and in_core_road(player_pos) \
			and player_pos.distance_to(bedrock_pos()) < 5.5:
		dig_bedrock()
		return
	if in_empire_hall(player_pos) and not empire_pass:
		for g in empire_guards:
			if int(g["hp"]) > 0 and (g["node"] as Node3D).global_position.distance_to(player_pos) < 3.4:
				hit_guard(g)
				return
	if descent_built and empire_door_hp > 0 \
			and player_pos.distance_to(empire_gate_pos()) < 4.2:
		dig_empire_door()
		return
	for go in gold_ore:
		if not go.get("collected", false) and player_pos.distance_to(
				(go["node"] as Node3D).global_position) < 6.5:
			dig_gold_ore(go)
			return
	if descent_built and descent_plug_hp > 0 \
			and player_pos.distance_to(descent_point(DESCENT_PLUG_T)) < 6.5:
		dig_descent_plug()
		return
	if tunnel_built and plug_hp > 0 \
			and player_pos.distance_to(tunnel_point(PLUG_T)) < 6.5:
		dig_plug()
		return
	var origin := camera.project_ray_origin(screen_pos)
	var dir_ray := camera.project_ray_normal(screen_pos)
	# intersect ray with sphere of radius ~ ground near player
	var rr := ground_radius(up_at(player_pos))
	var b := origin.dot(dir_ray)
	var c := origin.length_squared() - rr * rr
	var disc := b * b - c
	if disc < 0.0:
		_notice("そこには届かない")
		return
	var t := -b - sqrt(disc)
	if t < 0.0:
		t = -b + sqrt(disc)
	if t < 0.0 or t > 9.0 + float(TOOLS[tool_level]["radius"]):
		_notice("遠すぎる（近づいて掘る）")
		return
	var hit := origin + dir_ray * t
	dig_at(hit.normalized())

func _unhandled_input(event: InputEvent) -> void:
	# v0.123: same multi-touch fix as the island - roles fixed at
	# press (left=move, right=look), emulated mouse ignored while a
	# finger is down, one event turns at most 40px worth at 0.0032.
	if event is InputEventMouseButton and touches.is_empty():
		var mb := event as InputEventMouseButton
		if mb.button_index == MOUSE_BUTTON_LEFT:
			if mb.pressed:
				mouse_down = {"pos": mb.position, "t": Time.get_ticks_msec()}
			else:
				if not mouse_down.is_empty() \
						and mb.position.distance_to(mouse_down["pos"]) < 14.0 \
						and Time.get_ticks_msec() - int(mouse_down["t"]) < 400:
					_dig_from_screen(mb.position)
				mouse_down = {}
	elif event is InputEventMouseMotion and touches.is_empty():
		var mm := event as InputEventMouseMotion
		if mm.button_mask & (MOUSE_BUTTON_MASK_LEFT | MOUSE_BUTTON_MASK_RIGHT):
			if mouse_down.is_empty() or mm.position.distance_to(mouse_down.get("pos", mm.position)) > 14.0:
				var rel := Vector2(clampf(mm.relative.x, -40.0, 40.0),
					clampf(mm.relative.y, -40.0, 40.0))
				var up := up_at(player_pos)
				heading = heading.rotated(up, -rel.x * 0.0032)
				pitch = clampf(pitch - rel.y * 0.0032, -1.35, 1.2)
	elif event is InputEventScreenTouch:
		var st_ev := event as InputEventScreenTouch
		var vp := get_viewport().get_visible_rect().size
		if st_ev.pressed:
			var role := "tap"
			if st_ev.position.x < vp.x * 0.45:
				if move_touch_id == -1:
					move_touch_id = st_ev.index
					role = "move"
			elif look_touch_id == -1:
				look_touch_id = st_ev.index
				role = "look"
			touches[st_ev.index] = {"pos": st_ev.position,
				"start": st_ev.position, "role": role,
				"t": Time.get_ticks_msec()}
			mouse_down = {}
		else:
			var rec: Dictionary = touches.get(st_ev.index, {})
			if not rec.is_empty() \
					and st_ev.position.distance_to(rec["start"]) < 16.0 \
					and Time.get_ticks_msec() - int(rec["t"]) < 400:
				_dig_from_screen(st_ev.position)
			touches.erase(st_ev.index)
			if st_ev.index == move_touch_id:
				move_touch_id = -1
				touch_move = Vector2.ZERO
			if st_ev.index == look_touch_id:
				look_touch_id = -1
	elif event is InputEventScreenDrag:
		var dr := event as InputEventScreenDrag
		var rec2: Dictionary = touches.get(dr.index, {})
		if rec2.is_empty():
			return
		if dr.index == move_touch_id:
			var off: Vector2 = dr.position - (rec2["start"] as Vector2)
			touch_move = Vector2.ZERO if off.length() < 10.0 \
				else (Vector2(off.x, -off.y) / 70.0).limit_length(1.0)
		elif dr.index == look_touch_id:
			var rel2 := Vector2(clampf(dr.relative.x, -40.0, 40.0),
				clampf(dr.relative.y, -40.0, 40.0))
			var up2 := up_at(player_pos)
			heading = heading.rotated(up2, -rel2.x * 0.0032)
			pitch = clampf(pitch - rel2.y * 0.0032, -1.35, 1.2)

# ---------- dev checks ----------
func _handle_dev_args() -> void:
	var args := OS.get_cmdline_user_args()
	if "--selftest" in args:
		_run_selftest()
	for a in args:
		if a.begins_with("--shot="):
			_take_shot(a.trim_prefix("--shot="))

func _run_selftest() -> void:
	await get_tree().physics_frame
	var fails: Array = []
	var check := func(name: String, ok: bool) -> void:
		print("SELFTEST %s %s" % ["PASS" if ok else "FAIL", name])
		if not ok:
			fails.append(name)
	check.call("radius options 96/128/160/320", RADII == [96.0, 128.0, 160.0, 320.0])
	check.call("default radius 128 circumference ~804",
		radius == 128.0 and absf(TAU * radius - 804.0) < 2.0)
	var up_spawn := up_at(spawn_dir() * radius)
	var up_anti := up_at(-spawn_dir() * radius)
	check.call("antipode up is opposite (walk around the planet)",
		up_spawn.dot(up_anti) < -0.99)
	var g0 := ground_radius(spawn_dir())
	tool_level = 0
	check.call("spoon digs topsoil", dig_at(spawn_dir()))
	check.call("spoon dent lowers ground (%.3fm)" % (g0 - ground_radius(spawn_dir())),
		g0 - ground_radius(spawn_dir()) > 0.06)
	# deep dent: spoon must fail, drill must succeed
	dents.append({"dir": spawn_dir(), "depth": 30.0, "ang": 0.05})
	var deep_before := ground_radius(spawn_dir())
	check.call("spoon blocked by hard layer", not dig_at(spawn_dir()))
	check.call("blocked dig changes nothing",
		absf(ground_radius(spawn_dir()) - deep_before) < 0.001)
	tool_level = 6
	check.call("drill digs deep layer", dig_at(spawn_dir()))
	check.call("layer names deepen", layer_at(0.0) == 0 and layer_at(50.0) == 4
		and layer_at(110.0) == 6)
	# v0.108 village economy: shop district, bag, sell, plot
	check.call("shop is a separate district (%.0fm)" % (spawn_dir().angle_to(shop_dir) * radius),
		spawn_dir().angle_to(shop_dir) * radius > 10.0)
	check.call("plot is a separate district (%.0fm)" % (spawn_dir().angle_to(plot_dir) * radius),
		spawn_dir().angle_to(plot_dir) * radius > 10.0)
	bag_kg = 12.0
	bag_value = 340
	player_pos = shop_dir * ground_radius(shop_dir)
	check.call("near shop shows sell button", near_shop())
	var money0 := money
	check.call("sell bag pays out", sell_bag() == 340 and money == money0 + 340 and bag_kg == 0.0)
	player_pos = spawn_dir() * ground_radius(spawn_dir())
	check.call("far from shop no sell", not near_shop())
	money = 9000
	player_pos = plot_dir * ground_radius(plot_dir)
	check.call("order house builds and charges", order_house() and plot_built and money == 1000)
	plot_built = false
	_build_props()
	# v0.109 mobs live on the sphere: sheep wander, villagers walk routes
	var sheep_n := 0
	var vill_n := 0
	for m in mobs:
		if m["kind"] == "sheep":
			sheep_n += 1
		else:
			vill_n += 1
	check.call("planet has sheep and villagers (%d/%d)" % [sheep_n, vill_n],
		sheep_n >= 4 and vill_n >= 3)
	var sheep0: Dictionary = mobs[0]
	sheep0["state"] = "walk"
	sheep0["timer"] = 99.0
	var sheep_dir0: Vector3 = sheep0["dir"]
	player_pos = -spawn_dir() * ground_radius(-spawn_dir())  # far: no flee
	for i in 60:
		_update_mobs(1.0 / 30.0)
	check.call("sheep walks along the surface (%.1fm)" % (sheep_dir0.angle_to(sheep0["dir"]) * radius),
		sheep_dir0.angle_to(sheep0["dir"]) * radius > 0.8)
	var snode: Node3D = sheep0["node"]
	check.call("sheep stands on local up, feet on ground",
		snode.transform.basis.y.dot((sheep0["dir"] as Vector3)) > 0.99
		and absf(snode.position.length() - ground_radius(sheep0["dir"])) < 0.12)
	# v0.134 wool: layered curl tufts with root-to-tip colour,
	# sway trails walking then settles (same coat as the island)
	var tuft := _wool_tuft()
	var tarr := tuft.surface_get_arrays(0)
	var tcols: PackedColorArray = tarr[Mesh.ARRAY_COLOR]
	var root_dark := false
	var tip_bright := false
	for c in tcols:
		if c.a < 0.05 and c.r < 0.8:
			root_dark = true
		if c.a > 0.9 and c.r > 0.88:
			tip_bright = true
	check.call("planet wool tuft root-to-tip (%d verts)" % tcols.size(),
		tcols.size() >= 80 and root_dark and tip_bright)
	var coat_instances := 0
	for c in snode.get_children():
		if c is MultiMeshInstance3D:
			coat_instances += (c as MultiMeshInstance3D).multimesh.instance_count
	check.call("planet sheep coat layered tufts (%d)" % coat_instances,
		coat_instances >= 175)
	for i in 40:
		_wool_sway(sheep0, 1.0 / 60.0, Vector3(0, 0.4, -2.6),
			Vector3.ZERO, 0.012)
	var sway_trail: Vector3 = sheep0.get("wool_sway", Vector3.ZERO)
	for i in 240:
		_wool_sway(sheep0, 1.0 / 60.0, Vector3.ZERO, Vector3.ZERO, 0.012)
	var sway_settled: Vector3 = sheep0.get("wool_sway", Vector3.ZERO)
	check.call("planet canopy wind mats (%d)" % canopy_mats.size(),
		canopy_mats.size() >= 10)
	wind_time = 10.0
	_update_canopy_wind(0.0)
	var canopy_calm := wind_strength
	wind_time = 34.0
	_update_canopy_wind(0.0)
	check.call("planet wind gusts (%.2f -> %.2f)"
		% [canopy_calm, wind_strength],
		absf(wind_strength - canopy_calm) > 0.1)
	check.call("planet water shore data (%d verts, %d shore)"
		% [water_vertex_count, water_shore_vertex_count],
		water_vertex_count >= 1000
		and water_shore_vertex_count >= 50 and water_mat != null)
	_update_canopy_wind(0.0)
	check.call("planet wind fed to water (%.2f)"
		% float(water_mat.get_shader_parameter("strength")),
		absf(float(water_mat.get_shader_parameter("strength"))
			- wind_strength) < 0.001)
	check.call("planet wool trails flee then settles (%.3f -> %.3f)"
		% [sway_trail.length(), sway_settled.length()],
		sway_trail.z > 0.03 and sway_settled.length() < 0.01)
	var vill: Dictionary = {}
	for m in mobs:
		if m["kind"] == "villager":
			vill = m
			break
	vill["route_i"] = 1  # head for the shop district
	vill["timer"] = 0.0
	var vtarget: Vector3 = (vill["route"] as Array)[1]
	var vdist0 := (vill["dir"] as Vector3).angle_to(vtarget) * radius
	for i in 90:
		_update_mobs(1.0 / 30.0)
	var vdist1 := (vill["dir"] as Vector3).angle_to(vtarget) * radius
	check.call("villager walks toward shop (%.1f->%.1fm)" % [vdist0, vdist1],
		vdist1 < vdist0 - 2.0)
	check.call("villager legs swing while walking",
		absf(((vill["legs"] as Array)[0] as Node3D).rotation.x) > 0.01
		or absf(((vill["legs"] as Array)[1] as Node3D).rotation.x) > 0.01)
	# v0.113 water only in the original sea/lake mask, never dug holes
	check.call("lake holds water", absf(water_level_h(lake_dir()) - LAKE_LEVEL_H) < 0.001)
	dents.append({"dir": spawn_dir(), "depth": 20.0, "ang": 0.05})
	check.call("dug inland pit below sea level stays dry",
		water_level_h(spawn_dir()) < -900.0)
	dents.clear()
	check.call("lake has fish (%d)" % fish.size(), fish.size() >= 6)
	oxygen = 100.0
	player_pos = lake_dir() * (radius + LAKE_LEVEL_H - 2.0)
	check.call("eye underwater in the lake", eye_under_at(player_pos))
	_update_underwater(2.0)
	check.call("oxygen drains underwater (%.0f%%)" % oxygen, oxygen < 96.0 and eye_underwater)
	player_pos = spawn_dir() * (ground_radius(spawn_dir()) + 0.05)
	_update_underwater(2.0)
	check.call("oxygen refills at the surface", oxygen >= 99.0 and not eye_underwater)
	# v0.119 caves: closed at first, dry above, dig through to discover
	check.call("caves exist and start closed (%d)" % caves.size(),
		caves.size() == 2 and not caves[0]["open"] and not caves[1]["open"])
	var cave0: Dictionary = caves[0]
	check.call("no water above the cave (dry clue, no entrance pool)",
		water_level_h(cave0["dir"]) < -900.0)
	tool_level = 2  # iron shovel
	var digs := 0
	while not cave0["open"] and digs < 30:
		dig_at(cave0["dir"])
		digs += 1
	check.call("digging through the ceiling discovers the cave (%d digs)" % digs,
		cave0["open"])
	check.call("cave interior has crystals (%d)" % (cave0["crystals"] as Array).size(),
		(cave0["crystals"] as Array).size() >= 4)
	var cave_mid: Vector3 = (cave0["dir"] as Vector3) * (cave_floor_r(cave0) + 0.05)
	check.call("cave floor is the floor inside the cave",
		absf(floor_radius_for(cave_mid) - cave_floor_r(cave0)) < 0.01)
	check.call("cave is dark underground (%.2f)" % darkness_at(cave_mid),
		darkness_at(cave_mid) > 0.5)
	check.call("surface above cave is not dark",
		darkness_at(spawn_dir() * ground_radius(spawn_dir())) < 0.02)
	var rope_pos: Vector3 = (cave0["rope_dir"] as Vector3) * (cave_floor_r(cave0) + 1.0)
	check.call("rope ladder reaches the cave floor", not near_rope(rope_pos).is_empty())
	var money_before := money
	var cry0: Dictionary = (cave0["crystals"] as Array)[0]
	player_pos = (cry0["node"] as Node3D).global_position
	for i in 3:
		_physics_process(1.0 / 60.0)
	check.call("walking into a crystal collects it (+¥%d)" % (money - money_before),
		money > money_before and cry0["collected"])
	# v0.120 tunnel: built with shallow cave, plug needs iron shovel,
	# far end discovers the deep cave, tunnel floor is walkable & dry
	check.call("tunnel built from shallow cave", tunnel_built)
	var plug_pos := tunnel_point(PLUG_T - 0.06) + tunnel_dir(PLUG_T) * 0.05
	check.call("tunnel floor is the floor in the corridor",
		absf(floor_radius_for(plug_pos) - tunnel_floor_r(PLUG_T - 0.06)) < 0.6)
	check.call("tunnel is dry (no water underground)",
		water_level_h(tunnel_dir(0.5)) < -900.0 or tunnel_dir(0.5).angle_to(lake_dir()) * radius < LAKE_R_M)
	tool_level = 0
	check.call("spoon cannot break the rock plug", not dig_plug() and plug_hp == 3)
	tool_level = 2
	var plug_digs := 0
	while plug_hp > 0 and plug_digs < 6:
		dig_plug()
		plug_digs += 1
	check.call("iron shovel digs through plug (%d digs)" % plug_digs, plug_hp == 0)
	player_pos = tunnel_point(0.97) + tunnel_dir(0.97) * 0.05
	for i in 3:
		_physics_process(1.0 / 60.0)
	check.call("tunnel far end discovers deep cave", caves[1]["open"])
	# v0.121 underground lake: real water in the deep cave only
	check.call("underground lake built with glowing fish (%d)" % ug_fish.size(),
		ug_lake_root != null and ug_fish.size() >= 3)
	var pool_pos: Vector3 = ug_lake_dir() * (ug_lake_bottom_r() + 0.05)
	check.call("pool floor is below the cave floor",
		floor_radius_for(pool_pos) < cave_floor_r(caves[1]) - 0.5)
	oxygen = 100.0
	player_pos = ug_lake_dir() * (ug_lake_surface_r() - 2.0)
	check.call("eye underwater in the underground lake", eye_under_at(player_pos))
	_update_underwater(2.0)
	check.call("oxygen drains in the underground lake (%.0f%%)" % oxygen,
		oxygen < 96.0 and eye_underwater)
	var shallow_pos: Vector3 = (cave0["dir"] as Vector3) * (cave_floor_r(cave0) + 0.05)
	check.call("shallow cave stays dry (no seepage)", not eye_under_at(shallow_pos))
	# v0.123 magma fissure: glowing pool, embers, obsidian, damage
	check.call("magma fissure built with embers (%d) and obsidian (%d)" % [embers.size(), obsidian.size()],
		magma_root != null and embers.size() >= 10 and obsidian.size() >= 3)
	var magma_pos: Vector3 = magma_dir() * (magma_surface_r() - 0.05)
	check.call("magma is not water (no swim/oxygen there)",
		not eye_under_at(magma_pos) and not in_ug_lake(magma_pos))
	check.call("heat is max at the pool, zero at spawn",
		heat_at(magma_pos) > 0.95 and heat_at(spawn_dir() * ground_radius(spawn_dir())) == 0.0)
	hp = 100.0
	player_pos = magma_pos
	_update_magma(1.0)
	check.call("standing in magma burns (HP %.0f)" % hp, hp < 90.0)
	hp = 100.0
	var rim_dir := _dir_at(magma_dir(), MAGMA_R_M + 2.2, 0.0)
	player_pos = rim_dir * (cave_floor_r(caves[1]) + 0.05)
	_update_magma(1.0)
	check.call("rim outside the pool does not burn", hp == 100.0)
	var money_ob := money
	var ob0: Dictionary = obsidian[0]
	player_pos = (ob0["node"] as Node3D).global_position
	for i in 3:
		_physics_process(1.0 / 60.0)
	check.call("walking into obsidian collects it (+¥%d)" % (money - money_ob),
		money == money_ob + 800 and ob0["collected"])
	# v0.125 magma descent: basalt plug, deeper chamber, gold ore
	check.call("descent built with gold ore (%d)" % gold_ore.size(),
		descent_built and gold_ore.size() >= 3)
	check.call("descent floor drops %.0fm" % (cave_floor_r(caves[1]) - descent_floor_r(1.0)),
		cave_floor_r(caves[1]) - descent_floor_r(1.0) > 12.0)
	var dmid := descent_point(0.5) + descent_dir(0.5) * 0.05
	check.call("descent corridor floor is walkable",
		absf(floor_radius_for(dmid) - descent_floor_r(0.5)) < 0.6)
	tool_level = 2
	check.call("iron shovel cannot break basalt plug", not dig_descent_plug() and descent_plug_hp == 4)
	tool_level = 3
	var ddigs := 0
	while descent_plug_hp > 0 and ddigs < 8:
		dig_descent_plug()
		ddigs += 1
	check.call("hammer digs through basalt plug (%d digs)" % ddigs, descent_plug_hp == 0)
	# v0.126: river centre is now the obsidian bridge; test the
	# open river beside it
	var river_pos: Vector3 = descent_point(1.0) + chamber_axes()[0] * 3.0 \
		+ descent_end_dir() * 0.05
	check.call("magma river is not water", in_magma_river(river_pos) and not eye_under_at(river_pos))
	hp = 100.0
	player_pos = river_pos
	_update_magma(1.0)
	check.call("standing in magma river burns (HP %.0f)" % hp, hp < 90.0)
	hp = 100.0
	check.call("chamber is hot, spawn is not", heat_at(river_pos) > 0.9)
	# v0.126 obsidian bridge: on the slabs = floor, no burn;
	# beside the bridge in the river still burns
	var axes_b := chamber_axes()
	var bridge_pos: Vector3 = descent_point(1.0) + axes_b[1] * 0.32
	check.call("obsidian bridge is raised floor over the river",
		on_obsidian_bridge(bridge_pos)
		and absf(floor_radius_for(bridge_pos) - (descent_floor_r(1.0) + 0.32)) < 0.05
		and not in_magma_river(bridge_pos))
	hp = 100.0
	player_pos = bridge_pos
	_update_magma(1.0)
	check.call("standing on obsidian bridge does not burn (HP %.0f)" % hp,
		hp >= 99.0)
	var off_bridge: Vector3 = descent_point(1.0) + axes_b[0] * 3.0 + axes_b[1] * 0.05
	check.call("river beside the bridge still burns",
		in_magma_river(off_bridge) and not on_obsidian_bridge(off_bridge))
	# v0.126 gold is dug into the bag, not walked into for cash
	var money_gold := money
	var go0: Dictionary = gold_ore[0]
	hp = 100.0
	oxygen = 100.0
	player_pos = (go0["node"] as Node3D).global_position \
		- axes_b[2] * 1.6 + axes_b[1] * 0.05
	for i in 3:
		_physics_process(1.0 / 60.0)
	check.call("walking into gold ore no longer pays cash",
		money == money_gold and not go0["collected"])
	tool_level = 2
	check.call("iron shovel cannot dig gold ore",
		not dig_gold_ore(go0) and int(go0["hp"]) == 3)
	tool_level = 3
	bag_kg = 0.0
	bag_value = 0
	var frag0 := fragments.size()
	var gdigs := 0
	while not go0["collected"] and gdigs < 6:
		dig_gold_ore(go0)
		gdigs += 1
	check.call("hammer digs gold ore in %d hits, fragments loose (%d)" % [
		gdigs, fragments.size() - frag0],
		go0["collected"] and gdigs == 3 and fragments.size() - frag0 >= 12)
	for i in 150:
		_physics_process(1.0 / 60.0)
	check.call("gold fragments land in chamber and fill bag (%.1fkg ¥%d)" % [
		bag_kg, bag_value], bag_kg > 8.0 and bag_value > 1200 and money == money_gold)
	# v0.127 empire gate: door blocks, hammer breaks it, hall floor
	# is real, chest pays, heat eases, no water in the hall
	check.call("empire gate built (door hp %d, chest)" % empire_door_hp,
		empire_door_node != null and empire_chest_node != null
		and empire_door_hp == 5)
	var axes_g := chamber_axes()
	player_pos = descent_point(1.0) + axes_g[2] * 5.6 + axes_g[1] * 0.05
	for i in 3:
		_physics_process(1.0 / 60.0)
	check.call("sealed empire door blocks walking (fwd %.2f)"
		% empire_local(player_pos).z, empire_local(player_pos).z < 4.7)
	tool_level = 2
	check.call("iron shovel cannot break empire door",
		not dig_empire_door() and empire_door_hp == 5)
	tool_level = 3
	var edigs := 0
	while empire_door_hp > 0 and edigs < 8:
		dig_empire_door()
		edigs += 1
	check.call("hammer breaks empire door (%d hits)" % edigs,
		empire_door_hp == 0 and edigs == 5)
	var hall_pos: Vector3 = descent_point(1.0) + axes_g[2] * 8.0 \
		+ axes_g[1] * 0.05
	check.call("empire hall floor is real and dry",
		in_empire_hall(hall_pos)
		and absf(floor_radius_for(hall_pos) - descent_floor_r(1.0)) < 0.05
		and not eye_under_at(hall_pos) and heat_at(hall_pos) < 0.6)
	var money_chest := money
	player_pos = empire_chest_node.global_position \
		- axes_g[2] * 1.0 + axes_g[1] * 0.05
	for i in 3:
		_update_empire()
	check.call("empire chest pays ¥3,000 once",
		empire_chest_taken and money == money_chest + 3000)
	# v0.128 audience: tribute route, then reset and fight route
	check.call("emperor and 2 living guards built",
		empire_emperor_node != null and empire_guards.size() == 2)
	player_pos = descent_point(1.0) + axes_g[2] * 7.0 + axes_g[1] * 0.05
	_update_empire(0.01)
	check.call("audience starts in hall, tribute button shows",
		empire_audience and tribute_btn.visible)
	var money_trib := money
	money = 500
	check.call("tribute refused when short",
		not pay_tribute() and money == 500 and not empire_pass)
	money = money_trib
	check.call("tribute ¥1,000 buys the pass, guards salute",
		pay_tribute() and empire_pass and money == money_trib - 1000
		and empire_guards[0]["state"] == "salute")
	_update_empire(0.01)
	check.call("tribute button hides once pass held",
		not tribute_btn.visible)
	# reset for the fight route
	empire_pass = false
	empire_hostile = false
	for g in empire_guards:
		g["hp"] = 3
		g["state"] = "challenge"
		(g["node"] as Node3D).rotation.x = 0.0
		(g["node"] as Node3D).position.y = 0.0
	tool_level = 2
	check.call("iron shovel cannot fight guards",
		not hit_guard(empire_guards[0]) and int(empire_guards[0]["hp"]) == 3
		and not empire_hostile)
	tool_level = 3
	hit_guard(empire_guards[0])
	check.call("hitting a guard turns both hostile",
		empire_hostile and empire_guards[1]["state"] == "hostile")
	player_pos = (empire_guards[1]["node"] as Node3D).global_position \
		- axes_g[2] * 1.2 + axes_g[1] * 0.05
	var hp_poke := hp
	guard_poke_t = 0.0
	_update_empire(0.05)
	check.call("hostile guard pokes back (hp %.0f->%.0f)" % [hp_poke, hp],
		hp < hp_poke)
	var money_fight := money
	var guard_hits := 0
	for g in empire_guards:
		while int(g["hp"]) > 0 and guard_hits < 10:
			hit_guard(g)
			guard_hits += 1
	check.call("defeating both guards: pass + ¥2,500 (%d hits)" % guard_hits,
		empire_pass and not empire_hostile and guard_hits == 5
		and money == money_fight + 2500
		and empire_guards[0]["state"] == "down")
	# v0.129 core road: gate shut without pass, opens with it,
	# slope floor real and dry, heat rises, crystal pays once
	check.call("core gate and crystal built",
		core_gate_node != null and core_crystal_node != null)
	empire_pass = false
	core_gate_open = false
	check.call("core gate refuses without pass",
		not try_open_core_gate() and not core_gate_open)
	player_pos = descent_point(1.0) + axes_g[0] * -2.6 \
		+ axes_g[2] * 7.9 + axes_g[1] * 0.05
	for i in 3:
		_physics_process(1.0 / 60.0)
	check.call("shut core gate blocks walking (x %.2f)"
		% empire_local(player_pos).x, empire_local(player_pos).x >= -2.05)
	empire_pass = true
	check.call("pass opens core gate", try_open_core_gate() and core_gate_open)
	var slope_pos: Vector3 = descent_point(1.0) + axes_g[0] * -6.65 \
		+ axes_g[2] * 7.9 + axes_g[1] * -2.95
	check.call("core road slope floor real, dry, hotter (heat %.2f)"
		% heat_at(slope_pos),
		in_core_road(slope_pos)
		and absf(floor_radius_for(slope_pos)
			- (descent_floor_r(1.0) - 3.0)) < 0.35
		and not eye_under_at(slope_pos) and heat_at(slope_pos) > 0.6)
	var money_core := money
	player_pos = core_crystal_node.global_position \
		+ axes_g[0] * 1.2 + axes_g[1] * 0.05
	for i in 3:
		_update_empire(0.01)
	check.call("core crystal pays ¥5,000 once",
		core_crystal_taken and money == money_core + 5000)
	# v0.130 bedrock needs dynamite; outer core beyond is hot,
	# dry, real floor, molten metal burns and is not water
	check.call("bedrock and core metal built",
		bedrock_node != null and core_metal_node != null
		and bedrock_hp == 3)
	tool_level = 3
	check.call("hammer cannot crack bedrock",
		not dig_bedrock() and bedrock_hp == 3)
	tool_level = 4
	var blast := 0
	while bedrock_hp > 0 and blast < 6:
		dig_bedrock()
		blast += 1
	check.call("dynamite blasts bedrock in 3 (%d)" % blast,
		bedrock_hp == 0 and blast == 3)
	var outer_pos: Vector3 = descent_point(1.0) + axes_g[0] * -19.6 \
		+ axes_g[2] * 7.9 + axes_g[1] * -8.95
	check.call("outer core floor real, dry, heat max (%.2f)"
		% heat_at(outer_pos),
		in_core_road(outer_pos)
		and absf(floor_radius_for(outer_pos)
			- (descent_floor_r(1.0) - 9.0)) < 0.35
		and not eye_under_at(outer_pos) and heat_at(outer_pos) > 0.95)
	var molten_pos: Vector3 = descent_point(1.0) + axes_g[0] * -21.5 \
		+ axes_g[2] * 7.9 + axes_g[1] * -8.95
	var hp_pool := hp
	player_pos = molten_pos
	_update_magma(0.5)
	check.call("molten metal burns, not water (hp %.0f->%.0f)"
		% [hp_pool, hp],
		in_molten_core(molten_pos) and hp < hp_pool
		and not eye_under_at(molten_pos))
	var money_metal := money
	player_pos = core_metal_node.global_position \
		+ axes_g[0] * 1.0 + axes_g[1] * 0.05
	for i in 3:
		_update_empire(0.01)
	check.call("core metal pays ¥8,000 once",
		core_metal_taken and money == money_metal + 8000)
	# v0.131 inner wall needs a hydraulic breaker; inner core
	# beyond is hot, dry, real floor, shard pays ¥15,000 once
	check.call("inner wall and shard built",
		inner_wall_node != null and inner_shard_node != null
		and inner_wall_hp == 4)
	tool_level = 4
	check.call("dynamite cannot crack inner wall",
		not dig_inner_wall() and inner_wall_hp == 4)
	tool_level = 5
	var brk := 0
	while inner_wall_hp > 0 and brk < 8:
		dig_inner_wall()
		brk += 1
	check.call("hydraulic breaker breaks inner wall in 4 (%d)" % brk,
		inner_wall_hp == 0 and brk == 4)
	var inner_pos: Vector3 = descent_point(1.0) + axes_g[0] * -27.9 \
		+ axes_g[2] * 7.9 + axes_g[1] * -11.95
	check.call("inner core floor real, dry, heat max (%.2f)"
		% heat_at(inner_pos),
		in_core_road(inner_pos)
		and absf(floor_radius_for(inner_pos)
			- (descent_floor_r(1.0) - 12.0)) < 0.35
		and not eye_under_at(inner_pos) and heat_at(inner_pos) > 0.95)
	var money_shard := money
	player_pos = inner_shard_node.global_position \
		+ axes_g[0] * 1.0 + axes_g[1] * 0.05
	for i in 3:
		_update_empire(0.01)
	check.call("inner-core shard pays ¥15,000 once",
		inner_shard_taken and money == money_shard + 15000)
	# v0.133 centre core body: drill or better, 5 taps, crystal
	check.call("centre core built, crystal hidden",
		centre_core_node != null and centre_crystal_node != null
		and centre_core_hp == 5 and not centre_crystal_node.visible)
	tool_level = 5
	check.call("hydraulic breaker cannot dig centre core",
		not dig_centre_core() and centre_core_hp == 5)
	tool_level = 6
	var cdig := 0
	while centre_core_hp > 0 and cdig < 9:
		dig_centre_core()
		cdig += 1
	check.call("drill digs centre core in 5 (%d), crystal revealed" % cdig,
		centre_core_hp == 0 and cdig == 5
		and centre_crystal_node.visible
		and not centre_core_node.visible)
	var money_centre := money
	player_pos = centre_crystal_node.global_position \
		+ axes_g[0] * 1.2 + axes_g[1] * 0.05
	for i in 3:
		_update_empire(0.01)
	check.call("centre-core crystal pays ¥30,000 once",
		centre_crystal_taken and money == money_centre + 30000)
	oxygen = 100.0
	player_pos = spawn_dir() * (ground_radius(spawn_dir()) + 0.05)
	# radius comparison rebuilds keep the player on the surface
	for r in RADII:
		radius = r
		rebuild_planet()
		check.call("radius %d player on surface (%.1f)" % [int(r), player_pos.length()],
			absf(player_pos.length() - ground_radius(spawn_dir())) < 0.2)
	radius = 128.0
	rebuild_planet()
	tool_level = 0
	print("SELFTEST DONE fails=%d" % fails.size())
	get_tree().quit(1 if fails.size() > 0 else 0)

func _take_shot(place: String) -> void:
	match place:
		"planet":
			pitch = -0.12
		"planetdig":
			tool_level = 0
			var d := _dir_at(spawn_dir(), 0.4, 1.6)
			dig_at(d)
			pitch = -0.85
		"planetanti":
			player_pos = -spawn_dir() * (ground_radius(-spawn_dir()) + 0.05)
			heading = Vector3.UP
			pitch = -0.1
		"planetfar":
			cam_override = true
			var eye := spawn_dir() * (radius * 2.6) + Vector3.UP * radius * 0.7
			camera.transform = Transform3D(
				Basis.looking_at(-eye.normalized(), Vector3.UP), eye)
			hand.visible = false
		"planetshop":
			bag_kg = 9.4
			bag_value = 260
			player_pos = _dir_at(spawn_dir(), 8.0, 4.0) * (ground_radius(_dir_at(spawn_dir(), 8.0, 4.0)) + 0.05)
			heading = Vector3.RIGHT
			pitch = -0.08
		"planetplot":
			player_pos = _dir_at(spawn_dir(), -8.0, 10.0) * (ground_radius(_dir_at(spawn_dir(), -8.0, 10.0)) + 0.05)
			heading = -Vector3.RIGHT
			pitch = -0.08
		"planetsheep":
			# v0.134 wool close-up on the planet sheep
			var sheep_mob: Dictionary = mobs[0]
			for other in mobs:
				if other != sheep_mob:
					(other["node"] as Node3D).visible = false
			var sdir: Vector3 = sheep_mob["dir"]
			var cam_dir := _dir_at(sdir, 2.5, 0.6)
			player_pos = cam_dir * (ground_radius(cam_dir) + 0.55)
			var toward: Vector3 = sdir - cam_dir * cam_dir.dot(sdir)
			heading = toward.normalized()
			pitch = -0.22
			hand.visible = false
		"planetmobs":
			for i in 90:
				_update_mobs(1.0 / 30.0)
			pitch = -0.18
		"planetlake":
			var shore := _dir_at(spawn_dir(), 12.0, -20.0)
			player_pos = shore * (ground_radius(shore) + 0.05)
			var up_l := shore
			heading = (Vector3.RIGHT - up_l * Vector3.RIGHT.dot(up_l)).normalized()
			pitch = -0.16
		"planetswim":
			player_pos = lake_dir() * (radius + LAKE_LEVEL_H - 2.1)
			var up_s := lake_dir()
			heading = (Vector3.UP - up_s * Vector3.UP.dot(up_s)).normalized()
			pitch = 0.12
			oxygen = 60.0
			_update_underwater(0.01)
		"planetcaveclue":
			var cd: Vector3 = caves[0]["dir"]
			var pd := _dir_at(cd, 0.0, -5.5)
			player_pos = pd * (ground_radius(pd) + 0.05)
			heading = (Vector3.UP - pd * Vector3.UP.dot(pd)).normalized()
			pitch = -0.38
		"planetcave":
			tool_level = 2
			var cd2: Vector3 = caves[0]["dir"]
			var guard := 0
			while not caves[0]["open"] and guard < 30:
				dig_at(cd2)
				guard += 1
			var pd2 := _dir_at(cd2, -3.4, -3.4)
			player_pos = pd2 * (cave_floor_r(caves[0]) + 0.05)
			var toward: Vector3 = cd2 - pd2 * pd2.dot(cd2)
			heading = toward.normalized()
			pitch = -0.05
			_update_underwater(0.01)
		"planettunnel":
			tool_level = 2
			var cd3: Vector3 = caves[0]["dir"]
			var guard3 := 0
			while not caves[0]["open"] and guard3 < 30:
				dig_at(cd3)
				guard3 += 1
			var tdir := tunnel_dir(0.30)
			player_pos = tunnel_point(0.30) + tdir * 0.05
			var ahead3 := tunnel_point(0.62) - player_pos
			heading = (ahead3 - tdir * ahead3.dot(tdir)).normalized()
			pitch = -0.04
			_update_underwater(0.01)
		"planetuglake", "planetugswim", "planetmagma":
			tool_level = 2
			var cd4: Vector3 = caves[0]["dir"]
			var guard4 := 0
			while not caves[0]["open"] and guard4 < 30:
				dig_at(cd4)
				guard4 += 1
			while plug_hp > 0:
				dig_plug()
			player_pos = tunnel_point(0.97) + tunnel_dir(0.97) * 0.05
			for i in 3:
				_physics_process(1.0 / 60.0)
			if place == "planetmagma":
				var pd5 := _dir_at(magma_dir(), 1.6, -3.2)
				player_pos = pd5 * (cave_floor_r(caves[1]) + 0.05)
				var toward5: Vector3 = magma_dir() - pd5 * pd5.dot(magma_dir())
				heading = toward5.normalized()
				pitch = -0.42
				for i in 30:
					_update_magma(0.05)
			elif place == "planetuglake":
				var pd4 := _dir_at(ug_lake_dir(), -5.4, -3.0)
				player_pos = pd4 * (cave_floor_r(caves[1]) + 0.05)
				var toward4: Vector3 = ug_lake_dir() - pd4 * pd4.dot(ug_lake_dir())
				heading = toward4.normalized()
				pitch = -0.20
			else:
				player_pos = ug_lake_dir() * (ug_lake_surface_r() - 1.9)
				var up4 := ug_lake_dir()
				heading = (Vector3.UP - up4 * Vector3.UP.dot(up4)).normalized()
				pitch = -0.06
				oxygen = 62.0
			_update_underwater(0.01)
			_update_fish(0.01)
		"planetempire":
			tool_level = 3
			var cd7: Vector3 = caves[0]["dir"]
			var guard7 := 0
			while not caves[0]["open"] and guard7 < 30:
				dig_at(cd7)
				guard7 += 1
			while plug_hp > 0:
				tool_level = 2
				dig_plug()
			player_pos = tunnel_point(0.97) + tunnel_dir(0.97) * 0.05
			for i in 3:
				_physics_process(1.0 / 60.0)
			tool_level = 3
			while descent_plug_hp > 0:
				dig_descent_plug()
			var edir7 := descent_end_dir()
			var efwd7 := edir7 - descent_start_dir()
			efwd7 = (efwd7 - edir7 * efwd7.dot(edir7)).normalized()
			player_pos = descent_point(1.0) + efwd7 * 0.1 + edir7 * 0.32
			heading = efwd7
			pitch = -0.04
			_update_magma(0.05)
			_update_underwater(0.01)
		"planetaudience":
			tool_level = 3
			var cd8: Vector3 = caves[0]["dir"]
			var guard8 := 0
			while not caves[0]["open"] and guard8 < 30:
				dig_at(cd8)
				guard8 += 1
			while plug_hp > 0:
				tool_level = 2
				dig_plug()
			player_pos = tunnel_point(0.97) + tunnel_dir(0.97) * 0.05
			for i in 3:
				_physics_process(1.0 / 60.0)
			tool_level = 3
			while descent_plug_hp > 0:
				dig_descent_plug()
			while empire_door_hp > 0:
				dig_empire_door()
			money = 5000
			var axes8 := chamber_axes()
			player_pos = descent_point(1.0) + axes8[2] * 5.3 + axes8[1] * 0.05
			heading = axes8[2]
			pitch = -0.06
			_update_empire(0.05)
			_update_magma(0.05)
			_update_underwater(0.01)
		"planetdescent":
			tool_level = 3
			var cd5: Vector3 = caves[0]["dir"]
			var guard5 := 0
			while not caves[0]["open"] and guard5 < 30:
				dig_at(cd5)
				guard5 += 1
			while plug_hp > 0:
				tool_level = 2
				dig_plug()
			player_pos = tunnel_point(0.97) + tunnel_dir(0.97) * 0.05
			for i in 3:
				_physics_process(1.0 / 60.0)
			tool_level = 3
			while descent_plug_hp > 0:
				dig_descent_plug()
			var edir6 := descent_end_dir()
			var efwd6 := edir6 - descent_start_dir()
			efwd6 = (efwd6 - edir6 * efwd6.dot(edir6)).normalized()
			player_pos = descent_point(1.0) - efwd6 * 4.6 + edir6 * 0.05
			heading = efwd6
			pitch = -0.22
			_update_magma(0.05)
			_update_underwater(0.01)
		"planetcore":
			tool_level = 3
			var cd9: Vector3 = caves[0]["dir"]
			var guard9 := 0
			while not caves[0]["open"] and guard9 < 30:
				dig_at(cd9)
				guard9 += 1
			while plug_hp > 0:
				tool_level = 2
				dig_plug()
			player_pos = tunnel_point(0.97) + tunnel_dir(0.97) * 0.05
			for i in 3:
				_physics_process(1.0 / 60.0)
			tool_level = 3
			while descent_plug_hp > 0:
				dig_descent_plug()
			while empire_door_hp > 0:
				dig_empire_door()
			empire_pass = true
			try_open_core_gate()
			if core_gate_node:
				core_gate_node.position.y = -3.2
			var axes9 := chamber_axes()
			player_pos = descent_point(1.0) + axes9[0] * 1.5 \
				+ axes9[2] * 7.1 + axes9[1] * 0.05
			heading = (-axes9[0] + axes9[2] * 0.22).normalized()
			pitch = 0.10
			_update_empire(0.05)
			_update_magma(0.05)
			_update_underwater(0.01)
		"planetouter":
			tool_level = 3
			var cd10: Vector3 = caves[0]["dir"]
			var guard10 := 0
			while not caves[0]["open"] and guard10 < 30:
				dig_at(cd10)
				guard10 += 1
			while plug_hp > 0:
				tool_level = 2
				dig_plug()
			player_pos = tunnel_point(0.97) + tunnel_dir(0.97) * 0.05
			for i in 3:
				_physics_process(1.0 / 60.0)
			tool_level = 3
			while descent_plug_hp > 0:
				dig_descent_plug()
			while empire_door_hp > 0:
				dig_empire_door()
			empire_pass = true
			try_open_core_gate()
			if core_gate_node:
				core_gate_node.position.y = -3.2
			tool_level = 4
			while bedrock_hp > 0:
				dig_bedrock()
			var axes10 := chamber_axes()
			player_pos = descent_point(1.0) + axes10[0] * -15.9 \
				+ axes10[2] * 7.9 + axes10[1] * -6.3
			heading = (-axes10[0]).normalized()
			pitch = -0.10
			_update_empire(0.05)
			_update_magma(0.05)
			_update_underwater(0.01)
		"planetinner":
			tool_level = 3
			var cd11: Vector3 = caves[0]["dir"]
			var guard11 := 0
			while not caves[0]["open"] and guard11 < 30:
				dig_at(cd11)
				guard11 += 1
			while plug_hp > 0:
				tool_level = 2
				dig_plug()
			player_pos = tunnel_point(0.97) + tunnel_dir(0.97) * 0.05
			for i in 3:
				_physics_process(1.0 / 60.0)
			tool_level = 3
			while descent_plug_hp > 0:
				dig_descent_plug()
			while empire_door_hp > 0:
				dig_empire_door()
			empire_pass = true
			try_open_core_gate()
			if core_gate_node:
				core_gate_node.position.y = -3.2
			tool_level = 4
			while bedrock_hp > 0:
				dig_bedrock()
			tool_level = 5
			while inner_wall_hp > 0:
				dig_inner_wall()
			for f11 in fragments:
				(f11["node"] as Node3D).queue_free()
			fragments.clear()
			var axes11 := chamber_axes()
			player_pos = descent_point(1.0) + axes11[0] * -23.0 \
				+ axes11[2] * 7.9 + axes11[1] * -8.95
			heading = (-axes11[0]).normalized()
			pitch = -0.12
			_update_empire(0.05)
			_update_magma(0.05)
			_update_underwater(0.01)
		"planetcentre":
			tool_level = 3
			var cd12: Vector3 = caves[0]["dir"]
			var guard12 := 0
			while not caves[0]["open"] and guard12 < 30:
				dig_at(cd12)
				guard12 += 1
			while plug_hp > 0:
				tool_level = 2
				dig_plug()
			player_pos = tunnel_point(0.97) + tunnel_dir(0.97) * 0.05
			for i in 3:
				_physics_process(1.0 / 60.0)
			tool_level = 3
			while descent_plug_hp > 0:
				dig_descent_plug()
			while empire_door_hp > 0:
				dig_empire_door()
			empire_pass = true
			try_open_core_gate()
			if core_gate_node:
				core_gate_node.position.y = -3.2
			tool_level = 4
			while bedrock_hp > 0:
				dig_bedrock()
			tool_level = 5
			while inner_wall_hp > 0:
				dig_inner_wall()
			tool_level = 6
			while centre_core_hp > 0:
				dig_centre_core()
			for f12 in fragments:
				(f12["node"] as Node3D).queue_free()
			fragments.clear()
			var axes12 := chamber_axes()
			player_pos = descent_point(1.0) + axes12[0] * -24.0 \
				+ axes12[2] * 7.9 + axes12[1] * -10.55
			heading = (-axes12[0]).normalized()
			pitch = -0.10
			_update_empire(0.05)
			_update_magma(0.05)
			_update_underwater(0.01)
		"planetdeep":
			tool_level = 7
			for i in 3:
				dig_at(_dir_at(spawn_dir(), 0.0, 3.0))
			pitch = -0.55
	set_physics_process(false)
	_update_camera()
	_update_hud()
	for i in 20:
		await get_tree().process_frame
	var img := get_viewport().get_texture().get_image()
	var path := "/tmp/shot_%s.png" % place
	img.save_png(path)
	print("SHOT SAVED ", path, " ", img.get_size())
	get_tree().quit(0)
