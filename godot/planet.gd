extends Node3D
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
	if caves.size() < 2 or magma_root == null:
		return 0.0
	var d := pos.normalized().angle_to(magma_dir()) * radius
	if pos.length() > cave_ceiling_r(caves[1]) + 0.5:
		return 0.0
	return clampf(1.0 - maxf(0.0, d - MAGMA_R_M) / 3.0, 0.0, 1.0)

func water_surface_r_at(pos: Vector3) -> float:
	# position-based: the underground lake only counts below ground,
	# surface sea/lake only by their original mask
	if in_ug_lake(pos):
		return ug_lake_surface_r()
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
	# the mask ignores dents, so digging never extends the water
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
				st.add_vertex(d * (radius + lvl))
	st.generate_normals()
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.1, 0.42, 0.72, 0.78)
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.roughness = 0.15
	mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	water_mi.mesh = st.commit()
	water_mi.material_override = mat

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
		_sphere(tree, rng.randf_range(1.2, 1.9), Vector3(0, 3.1, 0), Color(0.18, 0.5, 0.22))
		_sphere(tree, 0.9, Vector3(0.8, 2.5, 0.3), Color(0.22, 0.56, 0.26))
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
	var lake_sign := Node3D.new()
	props_root.add_child(lake_sign)
	_place(lake_sign, _dir_at(lake_dir(), -8.5, 3.0), -PI / 2.0, 0.0)
	_box(lake_sign, Vector3(0.12, 1.3, 0.12), Vector3(0, 0.65, 0), Color(0.45, 0.32, 0.2))
	_sign(lake_sign, "湖", Vector3(0, 1.55, 0), 1.1, 0.8)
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

func _spawn_sheep(dir: Vector3) -> void:
	var node := Node3D.new()
	props_root.add_child(node)
	# fluffy body: overlapping wool spheres, dark face, four real legs
	_sphere(node, 0.58, Vector3(0, 0.78, 0), Color(0.97, 0.96, 0.94))
	_sphere(node, 0.45, Vector3(0.38, 0.95, 0.25), Color(0.99, 0.98, 0.96))
	_sphere(node, 0.45, Vector3(-0.38, 0.92, -0.2), Color(0.95, 0.94, 0.92))
	_sphere(node, 0.4, Vector3(0, 1.05, 0.35), Color(0.99, 0.98, 0.96))
	var head := Node3D.new()
	head.position = Vector3(0, 0.9, -0.55)
	node.add_child(head)
	_sphere(head, 0.28, Vector3(0, 0, -0.12), Color(0.35, 0.3, 0.3))
	_sphere(head, 0.2, Vector3(0, 0.18, 0.02), Color(0.97, 0.96, 0.94))
	_box(head, Vector3(0.22, 0.07, 0.12), Vector3(-0.3, 0.08, 0), Color(0.4, 0.34, 0.34))
	_box(head, Vector3(0.22, 0.07, 0.12), Vector3(0.3, 0.08, 0), Color(0.4, 0.34, 0.34))
	var legs: Array = []
	for lx in [-0.3, 0.3]:
		for lz in [-0.32, 0.32]:
			legs.append(_leg(node, Vector3(lx, 0.55, lz), 0.55, Color(0.35, 0.3, 0.3)))
	var mob := {"node": node, "kind": "sheep", "dir": dir,
		"heading": Vector3.UP.cross(dir).normalized().rotated(dir, rng.randf_range(0, TAU)),
		"speed": 0.0, "timer": rng.randf_range(0.5, 3.0), "state": "graze",
		"legs": legs, "head": head, "route": [], "route_i": 0, "phase": rng.randf_range(0, TAU)}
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
	if in_magma(player_pos):
		hp -= 14.0 * delta
		if notice_t <= 0.0:
			_notice("熱い！マグマだ、離れろ！")
		if hp <= 0.0:
			hp = 100.0
			money = int(money * 0.75)
			reset_player()
			_notice("熱さで倒れて村へ運ばれた…")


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
		_sign(plot_root, "新しい家", Vector3(0, 2.2, -2.15), 2.6, 0.8)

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
	debug_label.text = "DEBUG v0.123 planet R=%d 中心から%.1fm 上=(%.2f,%.2f,%.2f) 層=%s" % [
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
	# fragments: gravity toward centre, land on the sphere, fade out
	for i in range(fragments.size() - 1, -1, -1):
		var f: Dictionary = fragments[i]
		f["t"] = float(f["t"]) + delta
		var node: Node3D = f["node"]
		var fdir := up_at(node.position)
		var vel: Vector3 = f["vel"]
		vel -= fdir * 18.0 * delta
		node.position += vel * delta
		var g := ground_radius(up_at(node.position)) + 0.06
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
	_update_mobs(delta)
	_update_fish(delta)
	_update_magma(delta)
	_update_underwater(delta)
	_update_camera()
	_update_hud()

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
