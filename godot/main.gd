extends Node3D
## ぜんぶ壊せる！ Godot版
## Smooth heightfield terrain, Jolt rigid-body fragments that pile up,
## destructible houses, wandering mobs, money and tool upgrades.

const WORLD := 192.0          # terrain size (m)
const GRID := 96              # heightmap resolution
const SEA_Y := 1.2

var heights: PackedFloat32Array
var terrain_mesh_instance: MeshInstance3D
var terrain_body: StaticBody3D
var terrain_shape: CollisionShape3D
var player: CharacterBody3D
var camera: Camera3D
var yaw := 0.0
var pitch := -0.15
var money := 0
var destroyed := 0
var tool_level := 0
var hud_label: Label
var smash_cooldown := 0.0
var mobs: Array = []
var rng := RandomNumberGenerator.new()
var touch_move := Vector2.ZERO
var move_touch_id := -1
var look_touch_id := -1
var last_look_pos := Vector2.ZERO

const TOOLS := [
	{"name": "子供用スコップ", "radius": 1.6, "cost": 0},
	{"name": "鉄のシャベル", "radius": 2.4, "cost": 800},
	{"name": "ハンマー", "radius": 3.2, "cost": 3000},
	{"name": "ダイナマイト", "radius": 4.6, "cost": 10000},
	{"name": "油圧ブレーカー", "radius": 6.0, "cost": 30000},
	{"name": "惑星破壊ドリル", "radius": 9.0, "cost": 200000},
]

func _ready() -> void:
	rng.randomize()
	_build_environment()
	_generate_heights()
	_build_terrain()
	_build_sea()
	_build_village()
	_build_trees()
	_build_player()
	_build_mobs()
	_build_hud()
	_update_hud()

# ---------- environment ----------
func _build_environment() -> void:
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-52, -35, 0)
	sun.shadow_enabled = true
	sun.light_energy = 1.15
	add_child(sun)
	var we := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_SKY
	var sky := Sky.new()
	var sky_mat := ProceduralSkyMaterial.new()
	sky_mat.sky_top_color = Color(0.18, 0.45, 0.85)
	sky_mat.sky_horizon_color = Color(0.78, 0.89, 0.97)
	sky_mat.ground_bottom_color = Color(0.25, 0.3, 0.25)
	sky.sky_material = sky_mat
	env.sky = sky
	env.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	env.tonemap_mode = Environment.TONE_MAPPER_ACES
	env.fog_enabled = true
	env.fog_light_color = Color(0.75, 0.85, 0.95)
	env.fog_density = 0.0035
	we.environment = env
	add_child(we)

# ---------- terrain ----------
func _noise(x: float, z: float) -> float:
	return sin(x * 0.045) * cos(z * 0.038) * 3.2 \
		+ sin(x * 0.013 + 2.0) * cos(z * 0.017 + 1.0) * 6.0 \
		+ sin(x * 0.11) * sin(z * 0.09) * 0.7

func _generate_heights() -> void:
	heights = PackedFloat32Array()
	heights.resize((GRID + 1) * (GRID + 1))
	for iz in GRID + 1:
		for ix in GRID + 1:
			var x := (float(ix) / GRID - 0.5) * WORLD
			var z := (float(iz) / GRID - 0.5) * WORLD
			var d := Vector2(x, z).length()
			var h := 4.0 + _noise(x, z) + maxf(0.0, d - 55.0) * 0.16
			if d < 26.0:
				h = lerpf(4.0, h, d / 26.0)  # flat village plateau
			heights[iz * (GRID + 1) + ix] = h

func height_at(x: float, z: float) -> float:
	var fx := clampf((x / WORLD + 0.5) * GRID, 0.0, GRID - 0.001)
	var fz := clampf((z / WORLD + 0.5) * GRID, 0.0, GRID - 0.001)
	var ix := int(fx)
	var iz := int(fz)
	var tx := fx - ix
	var tz := fz - iz
	var a := heights[iz * (GRID + 1) + ix]
	var b := heights[iz * (GRID + 1) + ix + 1]
	var c := heights[(iz + 1) * (GRID + 1) + ix]
	var d := heights[(iz + 1) * (GRID + 1) + ix + 1]
	return lerpf(lerpf(a, b, tx), lerpf(c, d, tx), tz)

func _terrain_color(h: float, slope: float) -> Color:
	if h < SEA_Y + 0.5:
		return Color(0.85, 0.78, 0.55)
	if slope > 0.55:
		return Color(0.45, 0.44, 0.46)
	if h > 17.0:
		return Color(0.95, 0.96, 0.98)
	return Color(0.32, 0.62, 0.28).lerp(Color(0.45, 0.7, 0.3), clampf(h / 14.0, 0.0, 1.0))

func _build_terrain() -> void:
	if terrain_mesh_instance:
		terrain_mesh_instance.queue_free()
	if terrain_body:
		terrain_body.queue_free()
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for iz in GRID:
		for ix in GRID:
			var corners: Array = []
			for dz in 2:
				for dx in 2:
					var gx := ix + dx
					var gz := iz + dz
					var x := (float(gx) / GRID - 0.5) * WORLD
					var z := (float(gz) / GRID - 0.5) * WORLD
					corners.append(Vector3(x, heights[gz * (GRID + 1) + gx], z))
			var slope := absf(corners[1].y - corners[0].y) + absf(corners[2].y - corners[0].y)
			var col := _terrain_color(corners[0].y, slope)
			for v in [corners[0], corners[2], corners[1], corners[1], corners[2], corners[3]]:
				st.set_color(col)
				st.add_vertex(v)
	st.generate_normals()
	var mat := StandardMaterial3D.new()
	mat.vertex_color_use_as_albedo = true
	mat.roughness = 0.95
	terrain_mesh_instance = MeshInstance3D.new()
	terrain_mesh_instance.mesh = st.commit()
	terrain_mesh_instance.material_override = mat
	add_child(terrain_mesh_instance)
	terrain_body = StaticBody3D.new()
	terrain_shape = CollisionShape3D.new()
	var shape := HeightMapShape3D.new()
	shape.map_width = GRID + 1
	shape.map_depth = GRID + 1
	shape.map_data = heights
	terrain_shape.shape = shape
	terrain_shape.scale = Vector3(WORLD / GRID, 1.0, WORLD / GRID)
	terrain_body.add_child(terrain_shape)
	add_child(terrain_body)

func _build_sea() -> void:
	var sea := MeshInstance3D.new()
	var plane := PlaneMesh.new()
	plane.size = Vector2(WORLD * 2.2, WORLD * 2.2)
	sea.mesh = plane
	sea.position.y = SEA_Y
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.1, 0.45, 0.85, 0.78)
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.roughness = 0.15
	mat.metallic = 0.35
	sea.material_override = mat
	add_child(sea)

# ---------- destructible houses (stacked rigid blocks) ----------
func _block(pos: Vector3, size: Vector3, color: Color, mass := 2.0) -> RigidBody3D:
	var body := RigidBody3D.new()
	body.position = pos
	body.mass = mass
	body.freeze = true  # stands until smashed
	var col := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = size
	col.shape = shape
	body.add_child(col)
	var mesh := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = size
	mesh.mesh = box
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = 0.85
	mesh.material_override = mat
	body.add_child(mesh)
	body.set_meta("destructible", true)
	add_child(body)
	return body

func _house(cx: float, cz: float, wall: Color, roof: Color) -> void:
	var gy := height_at(cx, cz)
	var w := 6.0
	var d := 5.0
	var h := 3.2
	# walls as stacked block rows
	for row in 3:
		var y := gy + 0.55 + row * 1.05
		for i in 6:
			var x := cx - w / 2 + 0.5 + i
			if row < 2 and i == 2:
				pass  # door gap on front
			else:
				_block(Vector3(x, y, cz - d / 2), Vector3(1, 1, 0.5), wall)
			_block(Vector3(x, y, cz + d / 2), Vector3(1, 1, 0.5), wall)
		for i in 5:
			var z := cz - d / 2 + 0.5 + i
			_block(Vector3(cx - w / 2, y, z), Vector3(0.5, 1, 1), wall)
			_block(Vector3(cx + w / 2, y, z), Vector3(0.5, 1, 1), wall)
	# roof slabs
	for i in 4:
		var t := float(i) / 3.0
		var y := gy + h + 0.3 + t * 1.5
		var inset := t * 2.2
		_block(Vector3(cx, y, cz - d / 2 + inset), Vector3(w + 0.8, 0.35, 1.6), roof, 1.2)
		_block(Vector3(cx, y, cz + d / 2 - inset), Vector3(w + 0.8, 0.35, 1.6), roof, 1.2)

func _build_village() -> void:
	_house(-10, -8, Color(0.92, 0.85, 0.7), Color(0.75, 0.3, 0.22))
	_house(9, -12, Color(0.85, 0.78, 0.66), Color(0.35, 0.4, 0.65))
	_house(-4, 10, Color(0.9, 0.8, 0.72), Color(0.4, 0.55, 0.35))
	_house(14, 6, Color(0.88, 0.82, 0.74), Color(0.7, 0.45, 0.25))
	# explosive barrels
	for p in [Vector3(-6, 0, -4), Vector3(-5.2, 0, -4), Vector3(12, 0, -8)]:
		var b := _block(Vector3(p.x, height_at(p.x, p.z) + 0.55, p.z),
			Vector3(0.7, 1.1, 0.7), Color(0.85, 0.15, 0.12), 1.0)
		b.set_meta("barrel", true)

func _build_trees() -> void:
	for i in 90:
		var x := rng.randf_range(-85, 85)
		var z := rng.randf_range(-85, 85)
		if Vector2(x, z).length() < 20.0:
			continue
		var gy := height_at(x, z)
		if gy < SEA_Y + 0.6:
			continue
		var trunk := MeshInstance3D.new()
		var cyl := CylinderMesh.new()
		cyl.top_radius = 0.18
		cyl.bottom_radius = 0.28
		cyl.height = 2.4
		trunk.mesh = cyl
		trunk.position = Vector3(x, gy + 1.2, z)
		var tmat := StandardMaterial3D.new()
		tmat.albedo_color = Color(0.42, 0.3, 0.2)
		trunk.material_override = tmat
		add_child(trunk)
		var leaves := MeshInstance3D.new()
		var sph := SphereMesh.new()
		sph.radius = rng.randf_range(1.4, 2.1)
		sph.height = sph.radius * 1.7
		leaves.mesh = sph
		leaves.position = Vector3(x, gy + 3.4, z)
		var lmat := StandardMaterial3D.new()
		lmat.albedo_color = Color(0.2, 0.5, 0.22)
		lmat.roughness = 1.0
		leaves.material_override = lmat
		add_child(leaves)

# ---------- player ----------
func _build_player() -> void:
	player = CharacterBody3D.new()
	player.position = Vector3(0, height_at(0, 16) + 2.0, 16)
	var col := CollisionShape3D.new()
	var cap := CapsuleShape3D.new()
	cap.radius = 0.4
	cap.height = 1.7
	col.shape = cap
	col.position.y = 0.85
	player.add_child(col)
	camera = Camera3D.new()
	camera.position.y = 1.62
	camera.fov = 72
	player.add_child(camera)
	add_child(player)

# ---------- mobs ----------
func _build_mobs() -> void:
	for i in 14:
		var mob := Node3D.new()
		var x := rng.randf_range(-30, 30)
		var z := rng.randf_range(-30, 30)
		mob.position = Vector3(x, height_at(x, z), z)
		var body := MeshInstance3D.new()
		var sph := SphereMesh.new()
		sph.radius = 0.55
		sph.height = 1.0
		body.mesh = sph
		body.position.y = 0.75
		body.scale = Vector3(1.25, 0.9, 0.9)
		var mat := StandardMaterial3D.new()
		mat.albedo_color = Color(0.95, 0.93, 0.88)
		body.material_override = mat
		mob.add_child(body)
		var head := MeshInstance3D.new()
		var hs := SphereMesh.new()
		hs.radius = 0.3
		hs.height = 0.55
		head.mesh = hs
		head.position = Vector3(0.75, 1.0, 0)
		var hmat := StandardMaterial3D.new()
		hmat.albedo_color = Color(0.35, 0.3, 0.28)
		head.material_override = hmat
		mob.add_child(head)
		add_child(mob)
		mobs.append({"node": mob, "dir": rng.randf_range(0, TAU),
			"timer": rng.randf_range(1, 4), "vel": Vector3.ZERO})

# ---------- HUD ----------
func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	# Japanese font (web builds cannot use device fonts -> mojibake without this)
	var jp_font: Font = null
	if ResourceLoader.exists("res://fonts/NotoSansJP.ttf"):
		jp_font = load("res://fonts/NotoSansJP.ttf")
	hud_label = Label.new()
	hud_label.position = Vector2(16, 12)
	hud_label.add_theme_font_size_override("font_size", 26)
	hud_label.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.7))
	hud_label.add_theme_constant_override("shadow_offset_x", 2)
	hud_label.add_theme_constant_override("shadow_offset_y", 2)
	if jp_font: hud_label.add_theme_font_override("font", jp_font)
	layer.add_child(hud_label)
	var help := Label.new()
	help.text = "WASD移動 / マウス視点 / クリックで壊す / Eで装備アップグレード\nスマホ: 左ドラッグ移動・右ドラッグ視点・「壊す！」ボタン"
	help.position = Vector2(16, 96)
	help.add_theme_font_size_override("font_size", 17)
	if jp_font: help.add_theme_font_override("font", jp_font)
	layer.add_child(help)
	var smash_btn := Button.new()
	smash_btn.text = "壊す！"
	smash_btn.custom_minimum_size = Vector2(150, 84)
	smash_btn.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	smash_btn.position = Vector2(-180, -120)
	smash_btn.add_theme_font_size_override("font_size", 32)
	smash_btn.pressed.connect(func() -> void: smash())
	if jp_font: smash_btn.add_theme_font_override("font", jp_font)
	layer.add_child(smash_btn)
	var jump_btn := Button.new()
	jump_btn.text = "ジャンプ"
	jump_btn.custom_minimum_size = Vector2(130, 64)
	jump_btn.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	jump_btn.position = Vector2(-170, -210)
	jump_btn.pressed.connect(func() -> void:
		if player.is_on_floor():
			player.velocity.y = 8.5)
	if jp_font: jump_btn.add_theme_font_override("font", jp_font)
	layer.add_child(jump_btn)

func _update_hud() -> void:
	var tool: Dictionary = TOOLS[tool_level]
	var next_text := ""
	if tool_level + 1 < TOOLS.size():
		next_text = "　次: %s ¥%d（E）" % [TOOLS[tool_level + 1]["name"], TOOLS[tool_level + 1]["cost"]]
	hud_label.text = "¥%d　壊した数 %d\n%s%s" % [money, destroyed, tool["name"], next_text]

# ---------- destruction ----------
func _spawn_fragment(pos: Vector3, color: Color, impulse: Vector3) -> void:
	var body := RigidBody3D.new()
	body.position = pos
	body.mass = 0.35
	body.physics_material_override = PhysicsMaterial.new()
	body.physics_material_override.bounce = 0.25
	body.physics_material_override.friction = 0.9
	var size := Vector3(rng.randf_range(0.22, 0.5), rng.randf_range(0.18, 0.4), rng.randf_range(0.22, 0.5))
	var col := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = size
	col.shape = shape
	body.add_child(col)
	var mesh := MeshInstance3D.new()
	var prism := PrismMesh.new()
	prism.size = size
	mesh.mesh = prism
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color.darkened(rng.randf_range(0.0, 0.25))
	mat.roughness = 0.95
	mesh.material_override = mat
	body.add_child(mesh)
	add_child(body)
	body.apply_central_impulse(impulse)
	body.apply_torque_impulse(Vector3(rng.randf_range(-1, 1), rng.randf_range(-1, 1), rng.randf_range(-1, 1)) * 0.08)
	# fragments stay and pile up; only cull far-away sleepers eventually
	get_tree().create_timer(90.0).timeout.connect(func() -> void:
		if is_instance_valid(body) and body.sleeping:
			body.queue_free())

func smash() -> void:
	if smash_cooldown > 0.0:
		return
	smash_cooldown = 0.28
	var tool: Dictionary = TOOLS[tool_level]
	var radius: float = tool["radius"]
	var from := camera.global_position
	var dir := -camera.global_transform.basis.z
	var target := from + dir * 14.0
	var space := get_world_3d().direct_space_state
	var query := PhysicsRayQueryParameters3D.create(from, target)
	query.exclude = [player.get_rid()]
	var hit := space.intersect_ray(query)
	var center: Vector3
	if hit:
		center = hit["position"]
	else:
		center = from + dir * 6.0
	_explode(center, radius)

func _explode(center: Vector3, radius: float) -> void:
	# deform terrain into a crater
	var changed := false
	var cell := WORLD / GRID
	var min_ix := clampi(int((center.x - radius) / cell + GRID / 2.0), 0, GRID)
	var max_ix := clampi(int((center.x + radius) / cell + GRID / 2.0), 0, GRID)
	var min_iz := clampi(int((center.z - radius) / cell + GRID / 2.0), 0, GRID)
	var max_iz := clampi(int((center.z + radius) / cell + GRID / 2.0), 0, GRID)
	for iz in range(min_iz, max_iz + 1):
		for ix in range(min_ix, max_ix + 1):
			var x := (float(ix) / GRID - 0.5) * WORLD
			var z := (float(iz) / GRID - 0.5) * WORLD
			var d := Vector2(x - center.x, z - center.z).length()
			if d < radius:
				var depth := (1.0 - d / radius) * radius * 0.55
				var idx := iz * (GRID + 1) + ix
				if heights[idx] > center.y - depth:
					heights[idx] = maxf(heights[idx] - depth, -6.0)
					changed = true
	if changed:
		_build_terrain()
		money += int(radius * 22)
		destroyed += int(radius * 6)
		for i in 16:
			var p := center + Vector3(rng.randf_range(-1, 1), rng.randf_range(0, 1), rng.randf_range(-1, 1)) * radius * 0.5
			_spawn_fragment(p, Color(0.45, 0.38, 0.3),
				Vector3(rng.randf_range(-3, 3), rng.randf_range(3, 7), rng.randf_range(-3, 3)))
	# break destructible blocks in range into fragments
	var space := get_world_3d().direct_space_state
	var shape_query := PhysicsShapeQueryParameters3D.new()
	var sphere := SphereShape3D.new()
	sphere.radius = radius
	shape_query.shape = sphere
	shape_query.transform = Transform3D(Basis.IDENTITY, center)
	var results := space.intersect_shape(shape_query, 64)
	var barrels: Array = []
	for r in results:
		var body: Object = r["collider"]
		if body is RigidBody3D and body.has_meta("destructible"):
			if body.has_meta("barrel"):
				barrels.append(body.global_position)
			money += 45
			destroyed += 1
			for i in 4:
				_spawn_fragment(body.global_position + Vector3(rng.randf_range(-.4,.4), rng.randf_range(-.4,.4), rng.randf_range(-.4,.4)),
					Color(0.8, 0.72, 0.6),
					(body.global_position - center).normalized() * rng.randf_range(2, 5) + Vector3.UP * rng.randf_range(2, 5))
			body.queue_free()
	# unfreeze nearby blocks so unsupported parts collapse
	var big := PhysicsShapeQueryParameters3D.new()
	var big_sphere := SphereShape3D.new()
	big_sphere.radius = radius + 7.0
	big.shape = big_sphere
	big.transform = Transform3D(Basis.IDENTITY, center)
	for r in space.intersect_shape(big, 128):
		var body: Object = r["collider"]
		if body is RigidBody3D and body.has_meta("destructible"):
			body.freeze = false
	# launch mobs
	for m in mobs:
		var node: Node3D = m["node"]
		if node.position.distance_to(center) < radius + 3.0:
			m["vel"] = (node.position - center).normalized() * 9.0 + Vector3.UP * 8.0
			money += 120
	_update_hud()
	for bp in barrels:
		await get_tree().create_timer(0.18).timeout
		_explode(bp, 5.0)

# ---------- input & movement ----------
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
				Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			else:
				smash()
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		yaw -= event.relative.x * 0.0026
		pitch = clampf(pitch - event.relative.y * 0.0026, -1.35, 1.35)
	if event is InputEventKey and event.pressed and event.keycode == KEY_E:
		_upgrade()
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event is InputEventScreenTouch:
		var vp := get_viewport().get_visible_rect().size
		if event.pressed:
			if event.position.x < vp.x * 0.45 and move_touch_id == -1:
				move_touch_id = event.index
			elif look_touch_id == -1:
				look_touch_id = event.index
				last_look_pos = event.position
		else:
			if event.index == move_touch_id:
				move_touch_id = -1
				touch_move = Vector2.ZERO
			if event.index == look_touch_id:
				look_touch_id = -1
	if event is InputEventScreenDrag:
		if event.index == move_touch_id:
			touch_move = (touch_move + event.relative * 0.02).limit_length(1.0)
		elif event.index == look_touch_id:
			yaw -= event.relative.x * 0.005
			pitch = clampf(pitch - event.relative.y * 0.005, -1.35, 1.35)

func _upgrade() -> void:
	if tool_level + 1 >= TOOLS.size():
		return
	var cost: int = TOOLS[tool_level + 1]["cost"]
	if money >= cost:
		money -= cost
		tool_level += 1
		_update_hud()

func _physics_process(delta: float) -> void:
	smash_cooldown = maxf(0.0, smash_cooldown - delta)
	var input_dir := Vector2.ZERO
	if Input.is_key_pressed(KEY_W): input_dir.y -= 1
	if Input.is_key_pressed(KEY_S): input_dir.y += 1
	if Input.is_key_pressed(KEY_A): input_dir.x -= 1
	if Input.is_key_pressed(KEY_D): input_dir.x += 1
	input_dir += touch_move
	input_dir = input_dir.limit_length(1.0)
	var basis_yaw := Basis(Vector3.UP, yaw)
	var wish := (basis_yaw * Vector3(input_dir.x, 0, input_dir.y))
	var speed := 11.0 if Input.is_key_pressed(KEY_SHIFT) else 7.0
	player.velocity.x = wish.x * speed
	player.velocity.z = wish.z * speed
	if not player.is_on_floor():
		player.velocity.y -= 24.0 * delta
	elif Input.is_key_pressed(KEY_SPACE):
		player.velocity.y = 8.5
	player.rotation.y = yaw
	camera.rotation.x = pitch
	player.move_and_slide()
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		smash()
	# mobs wander / flee / fly
	for m in mobs:
		var node: Node3D = m["node"]
		var vel: Vector3 = m["vel"]
		if vel.length() > 0.5:
			vel.y -= 24.0 * delta
			node.position += vel * delta
			node.rotation.z += delta * 6.0
			var gy := height_at(node.position.x, node.position.z)
			if node.position.y <= gy:
				node.position.y = gy
				node.rotation.z = 0
				vel = Vector3.ZERO
			m["vel"] = vel
		else:
			m["timer"] -= delta
			if m["timer"] <= 0.0:
				m["timer"] = rng.randf_range(1.5, 4.0)
				m["dir"] = rng.randf_range(0, TAU)
			var dir: float = m["dir"]
			node.position.x += sin(dir) * delta * 1.1
			node.position.z += cos(dir) * delta * 1.1
			node.position.y = height_at(node.position.x, node.position.z)
			node.rotation.y = dir
