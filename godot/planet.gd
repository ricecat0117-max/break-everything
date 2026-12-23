extends Node3D
## v0.240 (205th, full inspection): island army truck/
## soldiers steer around walls (see main.gd). Planet
## unchanged this round except the version marker.
## v0.237 (202nd): island monsters steer around buildings
## (see main.gd); planet version marker only.
## v0.236 (201st): planet sheep and villagers steer around
## water, steep drops and tree trunks instead of walking
## straight through (island sheep got this in v0.229; the
## planet mobs still moved on a straight great circle).
## A probe 1.8 m ahead rejects headings whose ground is
## under the original sea/lake water, drops or rises
## sharply (dug pits included), or passes through a trunk;
## the nearest clear heading wins, cached per mob at 4 Hz.
## v0.230 (195th inspection): DEBUG marker synced from
## v0.210; planet otherwise unchanged this round.
## v0.179 pondside scenery (see main.gd); v0.178 housing-lane scenery (see main.gd); v0.177 north-gate-road scenery (see main.gd); v0.176 east-gate-road scenery (see main.gd); v0.175 south-road scenery (see main.gd); v0.174 guard damage+repair (see main.gd); planet
## version marker only.
## v0.170 total-inspection round on the island (see main.gd);
## planet version marker only.
## v0.166 equipment shop on the island (see main.gd); planet
## version marker only.
## v0.165 defence robot on the island; planet version only.
## v0.164 west-road scenery on the island; planet version only.
## v0.162 plaza scenery upgrade on the island (see main.gd); planet
## unchanged except version marker.
## v0.157 planet tree fire (realism pillar, island v0.040/v0.042
## ported): lightning that lands by a tree on dry-enough ground
## sets it alight - layered emissive flames flicker and lean
## with the same wind that bends the canopies, smoke motes rise,
## the canopy blackens and shrinks over ~14 s to a charred
## stump, and after a few seconds the fire spreads to the
## nearest living tree within 7 m. Rain douses a young fire
## (scorched canopy stays), soaked ground will not catch at
## all, and standing in the flames burns like magma. Simplified:
## only trees burn on the planet (no wooden-block fire yet),
## flames are emissive cones, not a fluid simulation.
## v0.156 planet puddles (realism pillar, island v0.139 ported):
## rainwater only stands where the ground is already saturated -
## shallow hollows on the flat village ground fill after the soil
## soaks, mirror the sky, ripple with expanding rain rings while
## it rains, and shrink away as the ground dries. Puddles never
## appear on dry ground, underground, or in the lake/sea (that
## water is the real water body, not rain standing on soil).
## Simplified: fixed hollow spots near the village (no per-dent
## pooling yet), puddles are look-only (not bucket-scoopable).
## v0.155 planet thunderstorm + rainbow (realism pillar, island
## v0.043 ported): rain on the sphere is a thunderstorm - bolts
## fall along the local up to a real surface point 16-42 m from
## the player, flash-light the ground, scorch a small crater
## dent where they land (never underground / in the shaft), and
## thunder rumbles in after a delay set by the strike distance
## (sound synthesized like the material voices). When the storm
## passes over soaked ground a six-band rainbow stands in the
## sky ahead, following the player's tangent frame so it stays
## upright anywhere on the sphere, fading as the ground dries.
## Simplified: no tree ignition / pump explosion on the planet
## yet (no fire system here), rainbow is translucent torus bands.
## v0.154 planet rain + wet ground (realism pillar, island
## v0.041/v0.139 ported): showers pass over the sphere - streaks
## fall toward the centre along the local up, slanted by the same
## wind that bends the canopies, never underground or in the
## shaft. Rain dims the sun and sky and strengthens the wind.
## The ground soaks while it rains and dries slowly after:
## saturated grass/dirt squelches as mud underfoot and when dug,
## raises almost no dust, heels kick none up, and the terrain
## itself darkens and turns glossy while wet, outlasting the
## shower. Simplified: rain is planet-wide weather (no local
## storm cell yet), no puddle stipple shader like the island,
## no lightning/rainbow, lake/sea level does not rise.
## v0.153 planet material sounds (realism pillar, island v0.141
## ported): the planet had no audio at all. Footsteps and digging
## now sound like the material they touch, read from the same
## rules that colour the terrain and raise the dust (v0.152):
## grass swishes, sand hisses, snow crunches, deep rock and
## underground floors click hard, a wet lake/sea bed squelches
## when dug and splashes when waded. Stride and loudness follow
## real travel and speed; no steps while swimming, airborne, on
## the rope ladder or floating in the through-shaft. Heel dust
## kicks up only off dry sand/dirt at a run. Sounds are
## synthesized in code like the island's, no audio files.
## Simplified: no rain on the planet yet, so no wet-ground
## squelch change; underground hits all share the rock voice.
## v0.152 planet airborne fines (realism pillar, island v0.142
## ported): digging dry ground raises dust of the material cut
## (grass / dirt / sand / snow / deep rock, same rules that colour
## the terrain), each mote a small body that expands, thins,
## settles toward the centre and drifts with the same wind that
## bends the canopies - projected onto the local tangent, so it
## follows the sphere. Underwater digging raises no dust at all;
## underground rock hits shed dust that hangs with no wind.
## Capped at 300 motes. Simplified: dust is translucent spheres,
## visible as grains at very close range (same as the island).
## v0.151 planet living gait & gaze (realism pillar, island
## v0.143 ported): sheep stop to graze head-down nibbling, a
## player within 4 m interrupts them - head up, watching him,
## shuffling away still facing him if crowded under 1.6 m -
## ears flick, eyes blink, and walking is a diagonal trot tied
## to speed. Villagers get a real head pivot with eyes: they
## look along their route while walking, turn to a nearby
## player while paused at a stop, and blink. Simplified: gaze
## is head direction, the eyeballs themselves do not move.
## v0.150 planet collapse: at the final breaking stage one more
## planet-drill tap inside the shaft splits the planet. Crust
## chunks tear off around both mouths and along the crack lines,
## drifting outward and tumbling while the quake runs; gravity
## fades to 15% as the mass breaks up, so jumps float and the
## shaft no longer pulls hard to the centre. Simplified: the
## terrain shell itself stays (chunks + gravity loss carry the
## breakup); full disappearance is the next stage.
## v0.149 planet breaking stage: inside the through-shaft, tapping
## with the planet drill widens the shaft itself (radius 1.6 m ->
## 6.4 m in 6 stages). The tube, rings, ladder and both mouths grow
## with it, the player can drift across the wider bore, each stage
## shakes the planet and glowing cracks run across the surface
## around both mouths, longer and more numerous per stage. The HUD
## names the stage; at the last stage the planet is ready to split
## (the collapse itself is next). Simplified: cracks are surface
## ribbons, the bore stays one straight tube.
## v0.148 planet through-shaft: past the centre-core crystal the
## far wall is bedrock to the other side of the planet. Only the
## planet drill (tool 7; the plain drill cannot) digs it, 6 taps,
## opening a real straight shaft along the radial line through
## the centre to the antipode surface. Inside, gravity pulls
## toward the centre in proportion to distance from it (zero at
## the centre, flipping past it), so you fall in, float through
## the middle and climb the ladder rungs out the far side
## (W / stick up toward the antipode, S back). The exit mouth
## is a real dent with a rock rim on the far surface and can be
## re-entered for the trip back. Simplified: the shaft is one
## straight tube with rings/rungs/lights, not chunked terrain.
## v0.147 planet impact timing: a tap no longer digs instantly.
## The target is fixed at the tap, the swing winds up, and the
## dig / hit lands when the strike does (spoon 0.12 s, hammer
## 0.30 s, planet drill 0.48 s), with the next swing gated by
## the tool's total time. The held mass also trails view turns
## (look lag) and bobs with walking, damped by tool weight -
## the last of the island hand feel ported over.
## v0.146 planet tool shapes + weight: the planet hand is no
## longer a spoon for every tool. All 8 tools (spoon .. planet
## drill) have their own first-person shape with forearm and
## fist, only the equipped one shows, and the swing follows the
## island's mass phases (wind-up, accelerating strike, spring
## recovery) with recoil landing at impact - heavy tools haul
## back, land late and kick; the spoon flicks. DEBUG version
## also synced (was stale at v0.138).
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
var motes: Array = []        # v0.152 airborne fines {node, vel, age, life, size, alpha, basis, wind_k}
# v0.153 material sounds: synthesized step/dig voices per material
var sfx_players: Array = []
var sfx_streams := {}
var sfx_counts := {}
var sfx_last_msec := {}
var sfx_next := 0
var step_counts := {}       # material -> footsteps played, selftest
var dig_counts := {}        # material -> dig sounds played, selftest
var step_accum := 0.0
var step_side := 1.0
var foot_material := "grass"
# v0.154 weather: rain + soaked ground (island v0.041/v0.139)
var raining := false
var rain_level := 0.0
var ground_wetness := 0.0
var weather_timer := 70.0
var rain_mm: MultiMesh
var rain_mi: MultiMeshInstance3D
# v0.155 thunderstorm + rainbow (island v0.043)
var lightning_timer := 9.0
var lightning_t := 99.0
var lightning_root: Node3D
var lightning_count := 0
var thunder_delay := -1.0  # seconds until the rumble arrives
var rainbow_root: Node3D
var rainbow_mats: Array = []
var rainbow_timer := 0.0
var rainbow_alpha := 0.0
var rain_drops: Array = []  # tangent-frame offsets around player
# v0.156 puddles: standing rainwater on saturated ground
var puddles: Array = []  # {node, ring, dir, full:Vector2, phase}
var puddle_fill := 0.0   # 0 dry .. 1 full, lags ground_wetness
# v0.157 tree fire: {node, dir, trunk, canopy, canopy2, state, t, flames, light}
var planet_trees: Array = []
var trees_ignited := 0
var trees_charred := 0
var fires_doused := 0
var sun_light: DirectionalLight3D
var terrain_mat: StandardMaterial3D
var _phys_prev_pos := Vector3.ZERO
var _step_blocked := false  # rope ladder / shaft: no footsteps
var mote_mesh: SphereMesh
var destroyed := 0
var tool_level := 0
var player_pos := Vector3.ZERO
var player_vel := Vector3.ZERO
var heading := Vector3.UP    # tangent forward
var pitch := -0.15
var on_ground := true
# v0.146 tool weight (same phases as the island, 8 tools here)
const TOOL_SWING := [
	{"kg": 0.05, "wind": 0.05, "strike": 0.07, "recover": 0.14,
		"arc": 70.0, "recoil": 0.15},
	{"kg": 0.25, "wind": 0.08, "strike": 0.08, "recover": 0.20,
		"arc": 85.0, "recoil": 0.30},
	{"kg": 1.2, "wind": 0.13, "strike": 0.09, "recover": 0.30,
		"arc": 100.0, "recoil": 0.55},
	{"kg": 3.0, "wind": 0.20, "strike": 0.10, "recover": 0.42,
		"arc": 115.0, "recoil": 1.0},
	{"kg": 0.5, "wind": 0.12, "strike": 0.12, "recover": 0.30,
		"arc": 90.0, "recoil": 0.40},
	{"kg": 8.0, "wind": 0.24, "strike": 0.14, "recover": 0.55,
		"arc": 120.0, "recoil": 1.5},
	{"kg": 10.0, "wind": 0.27, "strike": 0.16, "recover": 0.62,
		"arc": 125.0, "recoil": 1.8},
	{"kg": 14.0, "wind": 0.30, "strike": 0.18, "recover": 0.70,
		"arc": 130.0, "recoil": 2.2},
]
var swing_time := 99.0
var swing_level := 0
var pending_recoil := 0.0
# v0.147 impact timing: queued tap action fired at strike time
var pending_action := Callable()
var pending_hit_t := -1.0
var swing_cooldown := 0.0
var _impact_firing := false
var tool_lag := Vector2.ZERO
var tool_lag_vel := Vector2.ZERO
var prev_heading := Vector3.ZERO
var prev_pitch := 0.0
var bob_phase := 0.0
var bob_offset := 0.0
var prev_player_pos := Vector3.ZERO
var recoil_pos := 0.0
var recoil_vel := 0.0
var last_recoil := 0.0
var tool_views: Array = []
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
var cross_label: Label
var ui_buttons: Array = []
var btn_presses := {}
var yard_sell_t := 0.0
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
# v0.148 through-shaft to the antipode (planet drill only)
var shaft_hp := 6
var shaft_open := false
var shaft_plug_node: Node3D
var shaft_root: Node3D
var in_shaft := false
var shaft_axis := Vector3.ZERO  # entry direction; exit is -axis
var shaft_entry := Vector3.ZERO
var shaft_side := Vector3.RIGHT
var shaft_up := Vector3.UP
var shaft_yaw := 0.0
var shaft_mouth_armed := false
var shaft_reached_antipode := false
# v0.149 widening the shaft toward planet collapse
const SHAFT_MAX_STAGE := 6
var shaft_radius := 1.6
var shaft_widen_stage := 0
var shaft_basis := Basis.IDENTITY
var shaft_tubes: Array = []
var shaft_rings: Array = []
var shaft_ladder: Node3D
var shaft_mouth_node: MeshInstance3D
var shaft_entry_disc: MeshInstance3D
var crack_root: Node3D
var crack_count := 0
var quake_t := 0.0
# v0.150 planet collapse
var collapse_state := 0  # 0 intact, 1 collapsing, 2 collapsed
var collapse_t := 0.0
var crust_chunks: Array = []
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
	if shaft_open and shaft_axis != Vector3.ZERO:
		var ss := pos.dot(shaft_axis)
		if ss < shaft_entry.length() + 1.0 \
				and ss > -radius - 1.0 \
				and (pos - shaft_axis * ss).length() < shaft_radius + 0.4:
			return clampf(1.05 - absf(ss) / radius * 1.15, 0.0, 1.0)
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
	_start_swing()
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
	_start_swing()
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
	_start_swing()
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

func shaft_entry_pos() -> Vector3:
	var axes := chamber_axes()
	return descent_point(1.0) + axes[0] * -31.0 + axes[1] * -11.85 \
		+ axes[2] * 7.9

func dig_shaft() -> bool:
	# v0.148: only the planet drill can pierce to the antipode;
	# the plain drill that opened the centre core cannot.
	if shaft_open or centre_core_hp > 0 or not descent_built:
		return false
	_start_swing()
	if tool_level < 7:
		_notice("惑星の反対側への岩盤だ！ 惑星破壊ドリルで貫通できる")
		return false
	shaft_hp -= 1
	destroyed += 1
	_spawn_loose_fragments(shaft_entry_pos() + descent_end_dir() * 0.4,
		descent_end_dir(), Color(0.65, 0.85, 1.0), 10, 1.2, 400)
	if shaft_plug_node:
		var sc := 0.45 + 0.09 * float(shaft_hp)
		shaft_plug_node.scale = Vector3(sc, sc, sc)
	if shaft_hp <= 0:
		_open_shaft()
	else:
		_notice("反対側へ掘り進んだ（あと%d回）" % shaft_hp)
	return true

func _open_shaft() -> void:
	shaft_open = true
	if shaft_plug_node:
		shaft_plug_node.visible = false
	shaft_entry = shaft_entry_pos()
	shaft_axis = shaft_entry.normalized()
	var edir := descent_end_dir()
	var up0 := (edir - shaft_axis * edir.dot(shaft_axis)).normalized()
	shaft_side = shaft_axis.cross(up0).normalized()
	shaft_up = shaft_side.cross(shaft_axis).normalized()
	var exit_dir := -shaft_axis
	# the far mouth is a real dent in the antipode surface
	dents.append({"dir": exit_dir, "depth": 0.45,
		"ang": 2.2 / radius})
	_build_terrain_mesh()
	var exit_r := ground_radius(exit_dir)
	var entry_s := shaft_entry.length()
	shaft_root = Node3D.new()
	descent_root.add_child(shaft_root)
	var basis := Basis(shaft_side, shaft_axis,
		shaft_side.cross(shaft_axis).normalized())
	shaft_basis = basis
	shaft_tubes.clear()
	shaft_rings.clear()
	# tube in 16 m segments so each piece only meets nearby lights
	# tube ends just inside both mouths, never poking into the
	# chamber or out of the far surface
	var s_top := entry_s - 0.5
	var s_bot := -(exit_r - 0.5)
	var seg_n := int(ceil((s_top - s_bot) / 16.0))
	for i in seg_n:
		var s0 := s_top - float(i) * 16.0
		var s1 := maxf(s0 - 16.0, s_bot)
		var tube := MeshInstance3D.new()
		var cm := CylinderMesh.new()
		cm.top_radius = 1.6
		cm.bottom_radius = 1.6
		cm.height = s0 - s1
		cm.radial_segments = 20
		tube.mesh = cm
		var tm := StandardMaterial3D.new()
		var mid := (s0 + s1) * 0.5
		var hot := clampf(1.0 - absf(mid) / radius, 0.0, 1.0)
		tm.albedo_color = Color(0.21, 0.18, 0.16).lerp(
			Color(0.34, 0.18, 0.11), hot)
		tm.roughness = 1.0
		# double-sided so the inside faces catch the shaft lights;
		# near the centre the walls themselves glow with heat
		tm.cull_mode = BaseMaterial3D.CULL_DISABLED
		if hot > 0.35:
			tm.emission_enabled = true
			tm.emission = Color(1.0, 0.42, 0.10)
			tm.emission_energy_multiplier = 0.16 * hot
		tube.material_override = tm
		tube.transform = Transform3D(basis, shaft_axis * mid)
		shaft_root.add_child(tube)
		shaft_tubes.append(tube)
	# rings + ladder rails/rungs the whole way through
	var ring_s := entry_s - 4.0
	while ring_s > -exit_r + 3.0:
		var ring := MeshInstance3D.new()
		var tor := TorusMesh.new()
		tor.inner_radius = 1.28
		tor.outer_radius = 1.62
		tor.rings = 20
		tor.ring_segments = 8
		ring.mesh = tor
		var rm := StandardMaterial3D.new()
		if absf(ring_s) < 24.0:
			rm.albedo_color = Color(1.0, 0.55, 0.18)
			rm.emission_enabled = true
			rm.emission = Color(1.0, 0.45, 0.10)
			rm.emission_energy_multiplier = 1.4
		elif ring_s < -exit_r + 28.0:
			rm.albedo_color = Color(0.45, 0.75, 1.0)
			rm.emission_enabled = true
			rm.emission = Color(0.30, 0.60, 1.0)
			rm.emission_energy_multiplier = 1.2
		else:
			rm.albedo_color = Color(0.62, 0.58, 0.52)
		ring.material_override = rm
		ring.transform = Transform3D(basis, shaft_axis * ring_s)
		shaft_root.add_child(ring)
		shaft_rings.append(ring)
		ring_s -= 8.0
	var ladder := Node3D.new()
	ladder.transform = Transform3D(basis, Vector3.ZERO)
	shaft_root.add_child(ladder)
	shaft_ladder = ladder
	var rail_len := s_top - s_bot
	for rx in [-0.35, 0.35]:
		_box(ladder, Vector3(0.07, rail_len, 0.07),
			Vector3(rx, (s_top + s_bot) * 0.5, -1.28),
			Color(0.55, 0.48, 0.36))
	var rung_s := entry_s - 2.0
	while rung_s > -exit_r + 2.0:
		_box(ladder, Vector3(0.77, 0.07, 0.07),
			Vector3(0, rung_s, -1.28), Color(0.62, 0.54, 0.40))
		rung_s -= 6.0
	for ls in [80.0, 64.0, 48.0, 32.0, 16.0, 0.0, -16.0, -32.0,
			-48.0, -64.0, -80.0, -96.0, -112.0]:
		var ol := OmniLight3D.new()
		ol.position = shaft_axis * ls
		ol.light_color = Color(1.0, 0.62, 0.30).lerp(
			Color(0.55, 0.75, 1.0), clampf(-ls / radius, 0.0, 1.0))
		ol.light_energy = 1.7
		ol.omni_range = 17.0
		ol.omni_attenuation = 1.0
		shaft_root.add_child(ol)
	# entry mouth: black disc where the plug was, in the chamber wall
	var entry_disc := MeshInstance3D.new()
	var edm := CylinderMesh.new()
	edm.top_radius = 1.55
	edm.bottom_radius = 1.55
	edm.height = 0.12
	entry_disc.mesh = edm
	var edmat := StandardMaterial3D.new()
	edmat.albedo_color = Color(0.03, 0.03, 0.04)
	entry_disc.material_override = edmat
	entry_disc.transform = Transform3D(basis,
		shaft_entry - shaft_axis * 0.10)
	shaft_root.add_child(entry_disc)
	shaft_entry_disc = entry_disc
	# far mouth: dark hole disc + broken rock rim on the surface
	var mouth := MeshInstance3D.new()
	var mm := CylinderMesh.new()
	mm.top_radius = 1.6
	mm.bottom_radius = 1.6
	mm.height = 0.12
	mouth.mesh = mm
	var mmat := StandardMaterial3D.new()
	mmat.albedo_color = Color(0.03, 0.03, 0.04)
	mouth.material_override = mmat
	mouth.transform = Transform3D(_basis_for(exit_dir, 0.0),
		exit_dir * (exit_r + 0.30))
	shaft_root.add_child(mouth)
	shaft_mouth_node = mouth
	for j in 9:
		var a := TAU * float(j) / 9.0
		var rim_dir := _dir_at(exit_dir, cos(a) * 2.3, sin(a) * 2.3)
		var rock := _sphere(shaft_root, rng.randf_range(0.22, 0.38),
			rim_dir * (ground_radius(rim_dir) + 0.08),
			Color(0.40, 0.35, 0.30))
		rock.transform = Transform3D(
			_basis_for(rim_dir, a).scaled(Vector3(1.15, 0.55, 0.9)),
			rim_dir * (ground_radius(rim_dir) + 0.08))
	_notice("貫通した！ 惑星の反対側への穴が開いた")

func shaft_exit_pos() -> Vector3:
	return -shaft_axis * ground_radius(-shaft_axis)

func widen_shaft() -> bool:
	# v0.149: the planet drill bores the through-shaft wider.
	# Each stage shakes the planet and cracks run over the surface
	# around both mouths - the road from a hole to a broken planet.
	if not shaft_open or collapse_state > 0:
		return false
	_start_swing()
	if tool_level < 7:
		_notice("シャフトの壁だ！ 惑星破壊ドリルで広げられる")
		return false
	if shaft_widen_stage >= SHAFT_MAX_STAGE:
		return start_collapse()
	shaft_widen_stage += 1
	shaft_radius = 1.6 + 0.8 * float(shaft_widen_stage)
	destroyed += 1
	quake_t = 1.4
	var ratio := shaft_radius / 1.6
	for tube in shaft_tubes:
		(tube as Node3D).scale = Vector3(ratio, 1.0, ratio)
	for ring in shaft_rings:
		(ring as Node3D).scale = Vector3(ratio, 1.0, ratio)
	if shaft_ladder:
		shaft_ladder.transform = Transform3D(
			shaft_basis.scaled(Vector3(ratio, 1.0, ratio)),
			Vector3.ZERO)
	if shaft_mouth_node:
		shaft_mouth_node.scale = Vector3(ratio, 1.0, ratio)
	if shaft_entry_disc:
		shaft_entry_disc.scale = Vector3(ratio, 1.0, ratio)
	_build_planet_cracks()
	_spawn_loose_fragments(player_pos + shaft_up * 0.3, shaft_up,
		Color(0.65, 0.85, 1.0), 12, 1.5, 500)
	if shaft_widen_stage >= SHAFT_MAX_STAGE:
		_notice("惑星が悲鳴を上げている！ シャフト半径%.1fm 破壊段階%d/%d"
			% [shaft_radius, shaft_widen_stage, SHAFT_MAX_STAGE])
	else:
		_notice("シャフトが広がった！ 半径%.1fm 破壊段階%d/%d 地表にひびが走った"
			% [shaft_radius, shaft_widen_stage, SHAFT_MAX_STAGE])
	_update_hud()
	return true

func gravity_scale() -> float:
	# v0.150: as the planet breaks up its pull fades to 15%
	if collapse_state == 0:
		return 1.0
	var k := clampf(collapse_t / 5.0, 0.0, 1.0)
	return 1.0 - 0.85 * k * k * (3.0 - 2.0 * k)

func start_collapse() -> bool:
	# v0.150: the final tap splits the planet. Crust chunks tear
	# off around both shaft mouths and along the equator crack
	# ring, drifting outward and tumbling; gravity fades with
	# the breakup (see gravity_scale).
	if collapse_state > 0 or shaft_widen_stage < SHAFT_MAX_STAGE:
		return false
	collapse_state = 1
	collapse_t = 0.0
	quake_t = 6.0
	destroyed += 1
	var crng := RandomNumberGenerator.new()
	crng.seed = 1500
	var cols := [Color(0.35, 0.50, 0.26), Color(0.42, 0.35, 0.28),
		Color(0.55, 0.48, 0.40), Color(0.30, 0.26, 0.24)]
	for i in 110:
		var dir: Vector3
		if i < 70:
			# around both mouths, following the crack fields
			var mouth: Vector3 = -shaft_axis if i % 2 == 0 else shaft_axis
			var ang := crng.randf_range(0.0, TAU)
			var dist := shaft_radius + crng.randf_range(1.0, 34.0)
			dir = _dir_at(mouth, cos(ang) * dist, sin(ang) * dist)
		else:
			# a ring of crust along the great circle through
			# both mouths: the split line itself
			var t := TAU * float(i - 70) / 40.0
			dir = (shaft_axis * cos(t) + shaft_side * sin(t)
				+ shaft_up * crng.randf_range(-0.06, 0.06)).normalized()
		var sz := crng.randf_range(0.8, 3.2)
		var col: Color = cols[i % cols.size()]
		var node := _box(self, Vector3(sz, sz * crng.randf_range(0.35, 0.7),
			sz * crng.randf_range(0.7, 1.3)),
			dir * (ground_radius(dir) + 0.3), col)
		node.rotation = Vector3(crng.randf_range(0, TAU),
			crng.randf_range(0, TAU), crng.randf_range(0, TAU))
		if i % 5 == 0:
			# glowing magma underside on some chunks
			var m := StandardMaterial3D.new()
			m.albedo_color = Color(0.25, 0.10, 0.05)
			m.emission_enabled = true
			m.emission = Color(1.0, 0.35, 0.06)
			m.emission_energy_multiplier = 0.45
			node.material_override = m
		var tangent := dir.cross(shaft_up)
		if tangent.length() < 0.05:
			tangent = dir.cross(shaft_side)
		tangent = tangent.normalized()
		var vel := dir * crng.randf_range(1.2, 4.5) \
			+ tangent * crng.randf_range(-1.2, 1.2)
		crust_chunks.append({"node": node, "vel": vel,
			"spin": Vector3(crng.randf_range(-0.7, 0.7),
				crng.randf_range(-0.7, 0.7), crng.randf_range(-0.7, 0.7))})
	_notice("惑星が割れ始めた！ 地殻が剥がれて飛んでいく")
	_update_hud()
	return true

func _update_collapse(delta: float) -> void:
	if collapse_state == 0:
		return
	collapse_t += delta
	if collapse_state == 1:
		quake_t = maxf(quake_t, 1.2)
		if collapse_t >= 5.0:
			collapse_state = 2
			quake_t = 2.0
			_notice("惑星が割れた！ 重力が弱まり、破片が漂っている")
			_update_hud()
	for c in crust_chunks:
		var node: Node3D = c["node"]
		node.position += (c["vel"] as Vector3) * delta
		var spin: Vector3 = c["spin"]
		node.rotate_x(spin.x * delta)
		node.rotate_y(spin.y * delta)
		node.rotate_z(spin.z * delta)

func _build_planet_cracks() -> void:
	if crack_root:
		crack_root.queue_free()
	crack_root = Node3D.new()
	add_child(crack_root)
	crack_count = 0
	var crack_rng := RandomNumberGenerator.new()
	crack_rng.seed = 1490 + shaft_widen_stage
	# cracks radiate from both mouths: the antipode exit and the
	# surface above the centre-core chamber
	for mouth_dir in [-shaft_axis, shaft_axis]:
		var n := shaft_widen_stage * (4 if mouth_dir == -shaft_axis else 2)
		for ci in n:
			var ang := TAU * float(ci) / float(maxi(n, 1)) \
				+ crack_rng.randf_range(-0.25, 0.25)
			var dist := shaft_radius + 0.8
			var length := 7.0 + float(shaft_widen_stage) * 5.0 \
				+ crack_rng.randf_range(0.0, 8.0)
			while dist < length:
				var seg := 3.0
				var mid_d := dist + seg * 0.5
				var dir := _dir_at(mouth_dir, cos(ang) * mid_d,
					sin(ang) * mid_d)
				var up := dir
				var fwd := (cos(ang) * Vector3.RIGHT \
					+ sin(ang) * Vector3.UP)
				fwd = (fwd - up * fwd.dot(up)).normalized()
				var right := fwd.cross(up).normalized()
				var mi := MeshInstance3D.new()
				var bm := BoxMesh.new()
				var taper := 1.0 - dist / length
				bm.size = Vector3(0.035 + 0.13 * taper, 0.04, seg + 0.2)
				mi.mesh = bm
				var m := StandardMaterial3D.new()
				m.albedo_color = Color(0.07, 0.04, 0.03)
				m.emission_enabled = true
				m.emission = Color(1.0, 0.38, 0.08)
				m.emission_energy_multiplier = 0.55
				mi.material_override = m
				mi.transform = Transform3D(Basis(right, up, -fwd),
					dir * (ground_radius(dir) + 0.05))
				crack_root.add_child(mi)
				crack_count += 1
				dist += seg
				ang += crack_rng.randf_range(-0.45, 0.45)

func _check_shaft_mouths() -> void:
	if not shaft_open or in_shaft:
		return
	var exit_pos := shaft_exit_pos()
	if player_pos.distance_to(exit_pos) > shaft_radius + 2.0:
		shaft_mouth_armed = true
	elif shaft_mouth_armed \
			and player_pos.distance_to(exit_pos) < shaft_radius * 0.75:
		# walk back into the far mouth for the return trip
		shaft_mouth_armed = false
		in_shaft = true
		shaft_yaw = PI
		pitch = 0.0
		player_pos = exit_pos + shaft_axis * 1.5
		player_vel = shaft_axis * 2.0
		_notice("貫通シャフトだ。Wで中心核へ、Sで反対側へ戻る")
		return
	if player_pos.distance_to(shaft_entry) < 1.55 \
			and empire_local(player_pos).x < -30.0:
		in_shaft = true
		shaft_yaw = 0.0
		pitch = -0.08
		player_vel = -shaft_axis * 2.5
		_notice("貫通シャフトだ。中心へ落ちる。Wで反対側へ、Sで戻る")

func _update_shaft(delta: float, climb_override := 999.0) -> void:
	# gravity inside the planet points at the centre and fades
	# with distance from it: fall in, float at the middle, then
	# it pulls you back until you climb out the far side.
	player_vel += -player_pos * (18.0 / radius) * gravity_scale() * delta
	var climb := climb_override
	if climb > 900.0:
		climb = 0.0
		if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
			climb -= 1.0
		if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
			climb += 1.0
		climb -= touch_move.y
		climb = clampf(climb, -1.0, 1.0)
	var axial := player_vel.dot(shaft_axis)
	var perp_vel := player_vel - shaft_axis * axial
	if climb != 0.0:
		# ladder grip: haul along the rungs against gravity
		axial = lerpf(axial, climb * 7.5, clampf(delta * 3.5, 0.0, 1.0))
	else:
		axial *= exp(-0.03 * delta)
	var side_in := touch_move.x
	if Input.is_key_pressed(KEY_A):
		side_in -= 1.0
	if Input.is_key_pressed(KEY_D):
		side_in += 1.0
	perp_vel = perp_vel.lerp(shaft_side * clampf(side_in, -1.0, 1.0) * 2.0,
		clampf(delta * 4.0, 0.0, 1.0))
	player_vel = shaft_axis * axial + perp_vel
	player_pos += player_vel * delta
	var s := player_pos.dot(shaft_axis)
	var perp := player_pos - shaft_axis * s
	if perp.length() > shaft_radius - 0.55:
		perp = perp.normalized() * (shaft_radius - 0.55)
		player_pos = shaft_axis * s + perp
		var out_v := player_vel - shaft_axis * player_vel.dot(shaft_axis)
		player_vel -= out_v
		player_vel += out_v.slide(perp.normalized()) * 0.4
	on_ground = false
	swimming = false
	if s > shaft_entry.length() + 1.0:
		# climbed back into the centre-core chamber
		in_shaft = false
		var axes := chamber_axes()
		player_pos = descent_point(1.0) + axes[0] * -29.9 \
			+ axes[2] * 7.9 + axes[1] * -11.95
		heading = axes[0]
		pitch = -0.05
		player_vel = Vector3.ZERO
		_notice("中心核の広間に戻った")
	elif s < -(ground_radius(-shaft_axis) - 0.3):
		in_shaft = false
		shaft_reached_antipode = true
		shaft_mouth_armed = false
		player_pos = shaft_exit_pos() + (-shaft_axis) * 0.05
		heading = (shaft_up - (-shaft_axis)
			* shaft_up.dot(-shaft_axis)).normalized()
		pitch = -0.05
		player_vel = Vector3.ZERO
		_notice("惑星の反対側に出た！ 穴から戻れる")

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
	_start_swing()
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
	_start_swing()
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
	_start_swing()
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
	_play_dig("rock")  # v0.153: door/ore/plug hits click hard
	# v0.152: the fine fraction of the hit hangs as dust of the
	# broken material's own colour (never underwater)
	var surf := water_surface_r(up_at(at))
	if surf <= 0.0 or at.length() >= surf:
		_spawn_motes(at + up * 0.2, up, color.lightened(0.08),
			mini(10, n), 0.7, 0.15, 0.16)

func dig_descent_plug() -> bool:
	if descent_plug_hp <= 0 or not descent_built:
		return false
	_start_swing()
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
	if in_shaft:
		return -1.0  # the through-shaft stays dry end to end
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
	if in_shaft:
		return 0.0  # no floor: gravity to the centre rules here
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
	_start_swing()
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
	sun_light = sun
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
	_build_sfx()
	_build_rain()
	_build_rainbow()
	_build_puddles()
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
	for m in motes:
		(m["node"] as Node3D).queue_free()
	motes.clear()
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
	if terrain_mat == null:
		terrain_mat = StandardMaterial3D.new()
		terrain_mat.vertex_color_use_as_albedo = true
	terrain_mi.mesh = st.commit()
	terrain_mi.material_override = terrain_mat
	_apply_wet_look()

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
		+ 0.22 * sin(wind_time * 0.041 + 1.3)
		+ rain_level * 0.45, 0.22, 1.6)  # v0.154 rain wind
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
	planet_trees.clear()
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
		var trunk := _box(tree, Vector3(0.35, 2.2, 0.35), Vector3(0, 1.1, 0), Color(0.4, 0.28, 0.18))
		var cr := rng.randf_range(1.2, 1.9)
		var canopy := _sphere(tree, cr, Vector3(0, 3.1, 0), Color(0.18, 0.5, 0.22))
		canopy.material_override = _canopy_material(Color(0.18, 0.5, 0.22), cr)
		canopy.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
		var canopy2 := _sphere(tree, 0.9, Vector3(0.8, 2.5, 0.3), Color(0.22, 0.56, 0.26))
		canopy2.material_override = _canopy_material(Color(0.22, 0.56, 0.26), 0.9)
		canopy2.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
		planet_trees.append({"node": tree, "dir": d, "trunk": trunk,
			"canopy": canopy, "canopy2": canopy2, "state": 0,
			"t": 0.0, "flames": null, "light": null, "spread": false})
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
	# v0.181 (user report: sheep crowd the spawn): five pasture
	# homes well away from the spawn plaza and the shop/plot/lake
	# districts, each sheep jittered inside its own home range
	for home_off in [Vector2(-26.0, 22.0), Vector2(24.0, 24.0),
			Vector2(-32.0, -6.0), Vector2(34.0, -2.0),
			Vector2(-4.0, -34.0)]:
		var home_dir := _dir_at(base, home_off.x, home_off.y)
		var ang := rng.randf_range(0.0, TAU)
		var rad := sqrt(rng.randf()) * 4.5
		_spawn_sheep(_dir_at(home_dir, cos(ang) * rad, sin(ang) * rad),
			home_dir)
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
# One tuft = eight rounded curl locks (v0.193 tube locks). Each strand rises from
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
	var root_c := Color(0.78, 0.73, 0.65)
	var mid_c := Color(0.88, 0.83, 0.75)
	var tip_c := Color(0.96, 0.93, 0.86)
	for strand in 8:
		var ang := TAU * float(strand) / 8.0 + wrng.randf_range(-0.3, 0.3)
		var out := Vector3(cos(ang), 0, sin(ang))
		var side0 := Vector3(-sin(ang), 0, cos(ang))
		var root := out * wrng.randf_range(0.0, 0.075)
		var length := wrng.randf_range(0.12, 0.17)
		var tilt := wrng.randf_range(0.05, 0.35)  # lean outward
		var curl := wrng.randf_range(0.10, 0.16)  # tip curls over
		var curl_dir := side0 * (1.0 if strand % 2 == 0 else -1.0)
		var twist := wrng.randf_range(3.6, 5.6) * (1.0 if strand % 3 else -1.0)
		var width0 := wrng.randf_range(0.115, 0.145)
		var base := verts.size()
		for ring in 7:
			var t := float(ring) / 6.0
			var centre := root \
				+ Vector3.UP * (length * (1.25 * t - 1.05 * t * t * t)) \
				+ out * (tilt * length * 0.55 * t) \
				+ curl_dir * (curl * 1.15 * t * t)
			# helical wiggle: the strand spirals as it curls
			var helix := ang + twist * t
			centre += Vector3(cos(helix), 0, sin(helix)) * 0.030 * sin(t * PI * 0.85)
			# v0.193: a rounded 5-sided tube lock, not a flat ribbon
			# (ribbons read as paper/straw up close). Radius bulges
			# mid-lock and rounds off at the tip; normals are radial
			# so light wraps softly around each curl.
			var rad := width0 * 0.72 * (0.62 + 0.55 * sin(t * PI)) \
				* (1.0 - 0.45 * t * t)
			var col := root_c.lerp(mid_c, clampf(t * 0.95, 0.0, 1.0)) \
				.lerp(tip_c, clampf((t - 0.72) * 3.2, 0.0, 1.0))
			col.a = t * t  # flexibility: root pinned, tip free
			for side in 5:
				var sa := helix + TAU * float(side) / 5.0
				var dir := Vector3(cos(sa), 0.35 * sin(twist * t + sa), sin(sa)).normalized()
				verts.append(centre + dir * rad)
				normals.append(dir)
				colors.append(col)
		for ring in 6:
			for side in 5:
				var a := base + ring * 5 + side
				var b := base + ring * 5 + (side + 1) % 5
				indices.append_array([a, b, a + 5, b, b + 5, a + 5])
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


func _spawn_sheep(dir: Vector3, home_dir := Vector3.ZERO) -> void:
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
	var ears: Array = []
	var eyes: Array = []
	for side in [-1.0, 1.0]:
		# floppy ears clear of the coat
		var ear := _sphere(head, 0.14, Vector3(side * 0.32, 0.10, -0.02),
			Color(0.40, 0.34, 0.32))
		ear.scale = Vector3(1.15, 0.5, 0.75)
		ear.rotation.z = side * -0.85
		ears.append(ear)
		# big glossy eyes with highlight, blush cheeks
		var eye := _sphere(head, 0.075, Vector3(side * 0.14, 0.06, -0.34),
			Color(0.06, 0.05, 0.06))
		eye.scale = Vector3(1, 1.25, 0.55)
		eyes.append(eye)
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
		"legs": legs, "head": head, "ears": ears, "eyes": eyes,
		"route": [], "route_i": 0, "look_cool": 0.0,
		"phase": rng.randf_range(0, TAU), "wool_mats": wool_mats,
		"home_dir": home_dir if home_dir.length() > 0.5 else dir,
		"home_radius_m": 9.0}
	mobs.append(mob)
	_place_mob(mob)

func _spawn_villager(dir: Vector3, shirt: Color, route: Array) -> void:
	var node := Node3D.new()
	props_root.add_child(node)
	_box(node, Vector3(0.52, 0.72, 0.3), Vector3(0, 1.12, 0), shirt)  # torso
	# head pivot (v0.151): gaze turns it, eyes blink; forward is -z
	var vhead := Node3D.new()
	vhead.position = Vector3(0, 1.66, 0)
	node.add_child(vhead)
	_sphere(vhead, 0.27, Vector3(0, 0.06, 0), Color(0.92, 0.72, 0.55))
	var veyes: Array = []
	for side in [-1.0, 1.0]:
		var veye := _sphere(vhead, 0.04, Vector3(side * 0.10, 0.10, -0.24),
			Color(0.08, 0.06, 0.06))
		veye.scale = Vector3(1, 1, 0.5)
		veyes.append(veye)
	_sphere(vhead, 0.05, Vector3(0, 0.0, -0.26), Color(0.88, 0.66, 0.50))  # nose
	_box(vhead, Vector3(0.56, 0.14, 0.56), Vector3(0, 0.30, 0), Color(0.85, 0.7, 0.35))  # straw hat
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
		"legs": legs, "head": vhead, "eyes": veyes, "arms": arms, "route": route,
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

func _mob_heading_clear(dir: Vector3, heading: Vector3) -> bool:
	var axis := dir.cross(heading).normalized()
	var ahead := dir.rotated(axis, 1.8 / radius).normalized()
	var lvl := water_level_h(ahead)
	if lvl > -900.0 and terrain_h(ahead) < lvl - 0.05:
		return false
	if absf(ground_radius(ahead) - ground_radius(dir)) > 0.85:
		return false
	for rec in planet_trees:
		if int(rec.get("state", 0)) < 2 \
				and ahead.angle_to(rec["dir"]) * radius < 0.75:
			return false
	return true

func _mob_steer(mob: Dictionary, dir: Vector3,
		heading: Vector3, delta: float) -> Vector3:
	mob["steer_t"] = float(mob.get("steer_t", 0.0)) - delta
	if float(mob["steer_t"]) > 0.0 and mob.has("steer_dir"):
		var cached: Vector3 = mob["steer_dir"]
		cached = cached - dir * cached.dot(dir)
		if cached.length() > 0.01:
			return cached.normalized()
	mob["steer_t"] = 0.25
	var best := heading
	if not _mob_heading_clear(dir, heading):
		for off in [0.5, -0.5, 1.0, -1.0, 1.6, -1.6, 2.4, -2.4]:
			var cand := heading.rotated(dir, off).normalized()
			if _mob_heading_clear(dir, cand):
				best = cand
				break
	mob["steer_dir"] = best
	return best

func _update_mobs(delta: float) -> void:
	# v0.151: island v0.143 gait & gaze on the sphere. Sheep
	# graze head-down, watch a close player, shuffle away still
	# facing him when crowded, trot diagonally; villagers look
	# along their route or at a nearby player while paused.
	var tsec := Time.get_ticks_msec() / 1000.0
	for mob in mobs:
		var dir: Vector3 = mob["dir"]
		var heading: Vector3 = mob["heading"]
		var move_dir := heading
		var speed := 0.0
		# tangent direction + surface distance to the player
		var pdir := player_pos.normalized()
		var pdist := dir.angle_to(pdir) * radius \
			if player_pos.length() > radius * 0.5 else 999.0
		var to_player := pdir - dir * dir.dot(pdir)
		to_player = to_player.normalized() if to_player.length() > 0.001 \
			else heading
		if mob["kind"] == "sheep":
			mob["look_cool"] = maxf(0.0,
				float(mob.get("look_cool", 0.0)) - delta)
			if pdist < 4.0 and mob["state"] != "look" \
					and float(mob["look_cool"]) <= 0.0:
				mob["state"] = "look"
				mob["timer"] = rng.randf_range(1.0, 1.8)
				mob["looks"] = int(mob.get("looks", 0)) + 1
			mob["timer"] = float(mob["timer"]) - delta
			if float(mob["timer"]) <= 0.0:
				if mob["state"] == "look":
					mob["look_cool"] = rng.randf_range(3.0, 6.0)
					mob["state"] = "walk"
					heading = heading.rotated(dir,
						rng.randf_range(-1.4, 1.4))
					mob["timer"] = rng.randf_range(1.5, 4.0)
				elif mob["state"] == "graze":
					mob["state"] = "walk"
					heading = heading.rotated(dir,
						rng.randf_range(-1.4, 1.4))
					mob["timer"] = rng.randf_range(2.0, 5.0)
				elif rng.randf() < 0.55:
					mob["state"] = "graze"
					mob["timer"] = rng.randf_range(2.5, 6.0)
					mob["grazes"] = int(mob.get("grazes", 0)) + 1
				else:
					mob["state"] = "walk"
					heading = heading.rotated(dir,
						rng.randf_range(-1.4, 1.4))
					mob["timer"] = rng.randf_range(1.5, 4.0)
			# v0.181: wander inside the home pasture; if a sheep
			# drifts out of it (or into the spawn plaza), head back
			if mob["state"] == "walk" and mob.has("home_dir"):
				var home_dir: Vector3 = mob["home_dir"]
				var home_dist := dir.angle_to(home_dir) * radius
				var spawn_dist := dir.angle_to(spawn_dir()) * radius
				if home_dist > float(mob.get("home_radius_m", 9.0)) \
						or spawn_dist < 14.0:
					var to_home := home_dir - dir * dir.dot(home_dir)
					if to_home.length() > 0.001:
						heading = to_home.normalized().rotated(dir,
							rng.randf_range(-0.3, 0.3))
						mob["heading"] = heading
			if mob["state"] == "walk":
				speed = 0.85
				var steered := _mob_steer(mob, dir, heading, delta)
				heading = heading.slerp(steered,
					clampf(delta * 3.0, 0.0, 1.0)).normalized()
				move_dir = heading
			elif mob["state"] == "look" and pdist < 1.6:
				# crowded: shuffle away, body still facing him
				heading = to_player
				move_dir = -to_player
				speed = 0.8
			# head: down nibbling / up watching / gentle walk bob
			var head: Node3D = mob["head"]
			var want_pitch := 0.0
			var want_yaw := 0.0
			if mob["state"] == "graze":
				want_pitch = 0.85 + sin(tsec * 5.0
					+ float(mob["phase"])) * 0.07
			elif mob["state"] == "look":
				want_yaw = clampf(heading.signed_angle_to(
					to_player, dir), -0.95, 0.95)
				want_pitch = -0.10
			elif mob["state"] == "walk":
				want_pitch = 0.12 + sin(float(mob["phase"]) * 2.0) * 0.05
			head.rotation.x = lerpf(head.rotation.x, want_pitch,
				clampf(delta * 4.5, 0.0, 1.0))
			head.rotation.y = lerpf(head.rotation.y, want_yaw,
				clampf(delta * 5.0, 0.0, 1.0))
			# ear flicks
			mob["ear_t"] = float(mob.get("ear_t",
				rng.randf_range(2.0, 6.0))) - delta
			if float(mob["ear_t"]) <= 0.0:
				mob["ear_t"] = rng.randf_range(2.0, 7.0)
				mob["ear_flick"] = 0.22
				mob["ear_side"] = rng.randi_range(0, 1)
			mob["ear_flick"] = maxf(0.0,
				float(mob.get("ear_flick", 0.0)) - delta)
			if mob.has("ears"):
				var ears: Array = mob["ears"]
				for ei in ears.size():
					var side := -1.0 if ei == 0 else 1.0
					var flick := 0.0
					if float(mob["ear_flick"]) > 0.0 \
							and int(mob.get("ear_side", 0)) == ei:
						flick = sin(float(mob["ear_flick"])
							/ 0.22 * PI) * 0.55
					(ears[ei] as Node3D).rotation.z = side * (-0.85 - flick)
		else:  # villager: walk the district route, pause at stops
			var route: Array = mob["route"]
			var paused := false
			if not route.is_empty():
				var target: Vector3 = route[int(mob["route_i"]) % route.size()]
				var dist_m := dir.angle_to(target) * radius
				if dist_m < 1.4:
					mob["timer"] = float(mob["timer"]) + delta
					speed = 0.0
					paused = true
					if float(mob["timer"]) > 1.6:
						mob["timer"] = 0.0
						mob["route_i"] = (int(mob["route_i"]) + 1) % route.size()
				else:
					var toward := target - dir * dir.dot(target)
					if toward.length() > 0.001:
						var want := toward.normalized()
						heading = heading.slerp(want,
							clampf(delta * 2.5, 0.0, 1.0)).normalized()
						if dist_m > 2.5:
							var vsteered := _mob_steer(mob, dir, heading, delta)
							heading = heading.slerp(vsteered,
								clampf(delta * 3.0, 0.0, 1.0)).normalized()
					speed = 1.6
					move_dir = heading
			for ai in (mob["arms"] as Array).size():
				var arm: Node3D = mob["arms"][ai]
				arm.rotation.x = sin(float(mob["phase"])) * 0.55 \
					* speed / 1.6 * (1.0 if ai == 0 else -1.0)
			# gaze: at a nearby player while paused, else ahead
			var vhead: Node3D = mob["head"]
			var vyaw := 0.0
			var vpitch := 0.0
			if paused and pdist < 6.5 and pdist > 0.05:
				vyaw = clampf(heading.signed_angle_to(
					to_player, dir), -0.85, 0.85)
				vpitch = -0.06
				mob["looked_at_player"] = true
			vhead.rotation.y = lerpf(vhead.rotation.y, vyaw,
				clampf(delta * 5.0, 0.0, 1.0))
			vhead.rotation.x = lerpf(vhead.rotation.x, vpitch,
				clampf(delta * 5.0, 0.0, 1.0))
		# blink, sheep and villagers alike
		mob["blink_t"] = float(mob.get("blink_t",
			rng.randf_range(2.0, 5.0))) - delta
		if float(mob["blink_t"]) <= 0.0:
			mob["blink_t"] = rng.randf_range(2.2, 5.5)
			mob["blinking"] = 0.13
		mob["blinking"] = maxf(0.0, float(mob.get("blinking", 0.0)) - delta)
		if mob.has("eyes"):
			var base_y := 1.25 if mob["kind"] == "sheep" else 1.0
			for eye_node in mob["eyes"]:
				(eye_node as Node3D).scale.y = \
					0.12 if float(mob["blinking"]) > 0.0 else base_y
		# gait phase tied to actual speed (diagonal trot below)
		mob["phase"] = float(mob["phase"]) + delta * speed * 6.5 \
			if mob["kind"] == "sheep" else float(mob["phase"]) \
			+ delta * (2.2 + speed * 2.4)
		mob["speed"] = speed
		if speed > 0.01:
			# advance along the great circle; heading rotates with
			# dir so both stay tangent, up points out of the planet
			var axis := dir.cross(move_dir).normalized()
			var ang := speed * delta / radius
			dir = dir.rotated(axis, ang).normalized()
			heading = heading.rotated(axis, ang).normalized()
		mob["dir"] = dir
		mob["heading"] = heading
		_place_mob(mob)
		var swing := sin(float(mob["phase"])) \
			* clampf(speed, 0.0, 1.6) * 0.42
		var legs: Array = mob["legs"]
		for li in legs.size():
			# sheep: diagonal pairs together (0+3, 1+2);
			# villagers: left/right opposite
			var sign := 1.0
			if mob["kind"] == "sheep":
				sign = 1.0 if li == 0 or li == 3 else -1.0
			else:
				sign = 1.0 if li % 2 == 0 else -1.0
			var leg := legs[li] as Node3D
			leg.rotation.x = lerpf(leg.rotation.x, swing * sign,
				clampf(delta * 14.0, 0.0, 1.0))
		if speed > 0.01:  # walking bob along local up
			var node: Node3D = mob["node"]
			node.position += dir * absf(sin(float(mob["phase"]))) * 0.045
		if mob["kind"] == "sheep":
			# coat lags walking and player contact (v0.134)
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
	shaft_hp = 6
	shaft_open = false
	shaft_plug_node = null
	shaft_root = null
	in_shaft = false
	shaft_axis = Vector3.ZERO
	shaft_mouth_armed = false
	shaft_reached_antipode = false
	shaft_radius = 1.6
	shaft_widen_stage = 0
	shaft_tubes.clear()
	shaft_rings.clear()
	shaft_ladder = null
	shaft_mouth_node = null
	shaft_entry_disc = null
	if crack_root:
		crack_root.queue_free()
	crack_root = null
	crack_count = 0
	quake_t = 0.0
	collapse_state = 0
	collapse_t = 0.0
	for c in crust_chunks:
		(c["node"] as Node3D).queue_free()
	crust_chunks.clear()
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
	# v0.148 bedrock plug to the antipode, behind the centre core:
	# dark disc with blue-white cracks, planet drill only.
	shaft_plug_node = Node3D.new()
	chamber.add_child(shaft_plug_node)
	shaft_plug_node.position = Vector3(-31.0, -11.85, -7.9)
	var plug_disc := MeshInstance3D.new()
	var pdm := CylinderMesh.new()
	pdm.top_radius = 1.55
	pdm.bottom_radius = 1.55
	pdm.height = 0.35
	plug_disc.mesh = pdm
	var pdmat := StandardMaterial3D.new()
	pdmat.albedo_color = Color(0.10, 0.12, 0.20)
	pdmat.roughness = 0.9
	plug_disc.material_override = pdmat
	shaft_plug_node.add_child(plug_disc)
	for j in 5:
		var crack3 := _box(shaft_plug_node, Vector3(0.85, 0.06, 0.07),
			Vector3(-0.8 + float(j) * 0.4, 0.20,
			-0.9 + float(j % 3) * 0.8), Color(0.55, 0.85, 1.0))
		crack3.rotation.y = 0.6 - float(j) * 0.3
		var cm3 := StandardMaterial3D.new()
		cm3.albedo_color = Color(0.55, 0.85, 1.0)
		cm3.emission_enabled = true
		cm3.emission = Color(0.35, 0.65, 1.0)
		cm3.emission_energy_multiplier = 1.8
		crack3.material_override = cm3
	var slab := Label3D.new()
	slab.text = "惑星の反対側へ"
	slab.font_size = 128
	slab.pixel_size = 0.0024
	slab.modulate = Color(0.65, 0.9, 1.0)
	slab.position = Vector3(-31.45, -8.35, -7.9)
	slab.rotation.y = PI / 2.0
	slab.double_sided = true
	if jp_font:
		slab.font = jp_font
	_box(chamber, Vector3(0.12, 0.6, 2.2), Vector3(-31.6, -8.35, -7.9),
		Color(0.16, 0.13, 0.12))
	chamber.add_child(slab)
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

func _vm_mat(c: Color, metal := 0.0, rough := 0.55) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = c
	m.metallic = metal
	m.roughness = rough
	m.emission_enabled = true
	m.emission = c * 0.55
	m.emission_energy_multiplier = 0.22
	return m

func _vm_part(parent: Node3D, mesh: Mesh, mat: Material,
		pos: Vector3, rot := Vector3.ZERO,
		scl := Vector3.ONE) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.material_override = mat
	mi.position = pos
	mi.rotation_degrees = rot
	mi.scale = scl
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	parent.add_child(mi)
	return mi

func _vm_box(parent: Node3D, size: Vector3, mat: Material,
		pos: Vector3, rot := Vector3.ZERO) -> MeshInstance3D:
	var b := BoxMesh.new()
	b.size = size
	return _vm_part(parent, b, mat, pos, rot)

func _vm_cyl(parent: Node3D, r_top: float, r_bot: float, h: float,
		mat: Material, pos: Vector3,
		rot := Vector3.ZERO) -> MeshInstance3D:
	var c := CylinderMesh.new()
	c.top_radius = r_top
	c.bottom_radius = r_bot
	c.height = h
	c.radial_segments = 14
	return _vm_part(parent, c, mat, pos, rot)

func _vm_sphere(parent: Node3D, r: float, mat: Material,
		pos: Vector3, scl := Vector3.ONE) -> MeshInstance3D:
	var s := SphereMesh.new()
	s.radius = r
	s.height = r * 2.0
	s.radial_segments = 16
	s.rings = 10
	return _vm_part(parent, s, mat, pos, Vector3.ZERO, scl)

func _build_hand() -> void:
	# v0.146: 8 distinct tool shapes in hand (was: one spoon for
	# every tool), forearm + fist on the grip, equipped only.
	for c in hand.get_children():
		c.queue_free()
	hand.position = Vector3(0.27, -0.34, -1.0)
	hand.rotation_degrees = Vector3(-18, -12, 24)
	hand.scale = Vector3.ONE * 0.62
	var steel := _vm_mat(Color(0.72, 0.76, 0.83), 0.35, 0.35)
	var dark_steel := _vm_mat(Color(0.34, 0.37, 0.42), 0.45, 0.4)
	var wood := _vm_mat(Color(0.55, 0.38, 0.22), 0.0, 0.8)
	var wood_dark := _vm_mat(Color(0.4, 0.27, 0.16), 0.0, 0.85)
	tool_views.clear()
	for lvl in TOOLS.size():
		var root := Node3D.new()
		root.name = "tool%d" % lvl
		hand.add_child(root)
		tool_views.append(root)
		match lvl:
			0:  # spoon: slim handle, hollow oval bowl
				_vm_cyl(root, 0.016, 0.02, 0.42, steel, Vector3(0, 0.02, 0))
				_vm_sphere(root, 0.08, steel, Vector3(0, 0.32, 0),
					Vector3(0.78, 1.25, 0.32))
				_vm_sphere(root, 0.08,
					_vm_mat(Color(0.42, 0.47, 0.56), 0.35, 0.45),
					Vector3(0, 0.32, 0.014), Vector3(0.6, 1.02, 0.2))
			1:  # kids' scoop: fat red plastic handle, wide yellow blade
				var red := _vm_mat(Color(0.85, 0.22, 0.18), 0.0, 0.45)
				var yellow := _vm_mat(Color(0.98, 0.78, 0.15), 0.0, 0.45)
				_vm_cyl(root, 0.035, 0.042, 0.34, red, Vector3(0, 0.0, 0))
				_vm_sphere(root, 0.05, red, Vector3(0, -0.19, 0))
				_vm_box(root, Vector3(0.2, 0.3, 0.035), yellow,
					Vector3(0, 0.34, 0), Vector3(-8, 0, 0))
				_vm_box(root, Vector3(0.2, 0.3, 0.02),
					_vm_mat(Color(0.82, 0.62, 0.1), 0.0, 0.5),
					Vector3(0, 0.34, 0.02), Vector3(-8, 0, 0))
				for sx in [-0.09, 0.09]:
					_vm_box(root, Vector3(0.025, 0.3, 0.07), yellow,
						Vector3(sx, 0.34, 0.015), Vector3(-8, 0, 0))
			2:  # iron shovel: long wood shaft, D-grip, pointed blade
				_vm_cyl(root, 0.026, 0.03, 0.62, wood, Vector3(0, 0.08, 0))
				_vm_cyl(root, 0.02, 0.02, 0.16, wood_dark,
					Vector3(0, -0.28, 0), Vector3(0, 0, 90))
				for sx in [-0.07, 0.07]:
					_vm_cyl(root, 0.016, 0.016, 0.12, wood_dark,
						Vector3(sx, -0.21, 0))
				_vm_cyl(root, 0.045, 0.055, 0.14, dark_steel,
					Vector3(0, 0.42, 0))
				_vm_sphere(root, 0.13, steel, Vector3(0, 0.62, 0),
					Vector3(0.85, 1.35, 0.22))
				_vm_cyl(root, 0.001, 0.07, 0.18, steel,
					Vector3(0, 0.84, 0), Vector3(0, 0, 0))
				_vm_box(root, Vector3(0.03, 0.34, 0.02), dark_steel,
					Vector3(0, 0.62, 0.025))
			3:  # sledge hammer: thick shaft, big steel head, wedges
				_vm_cyl(root, 0.032, 0.04, 0.66, wood, Vector3(0, 0.08, 0))
				_vm_cyl(root, 0.045, 0.045, 0.1, wood_dark,
					Vector3(0, -0.22, 0))
				_vm_cyl(root, 0.105, 0.105, 0.34, dark_steel,
					Vector3(0, 0.46, 0), Vector3(0, 0, 90))
				for sx in [-0.18, 0.18]:
					_vm_cyl(root, 0.115, 0.115, 0.035, steel,
						Vector3(sx, 0.46, 0), Vector3(0, 0, 90))
				_vm_box(root, Vector3(0.07, 0.05, 0.07), wood_dark,
					Vector3(0, 0.575, 0))
			4:  # dynamite: three red sticks, bands, fuse with spark
				var red := _vm_mat(Color(0.78, 0.16, 0.12), 0.0, 0.6)
				var paper := _vm_mat(Color(0.92, 0.85, 0.7), 0.0, 0.8)
				for off in [Vector3(-0.075, 0.12, 0), Vector3(0.075, 0.12, 0),
						Vector3(0, 0.16, 0.06)]:
					_vm_cyl(root, 0.055, 0.055, 0.5, red, off)
					_vm_cyl(root, 0.057, 0.057, 0.07, paper,
						off + Vector3(0, 0.05, 0))
				for by in [-0.02, 0.28]:
					_vm_cyl(root, 0.14, 0.14, 0.045, wood_dark,
						Vector3(0, by, 0.02))
				_vm_cyl(root, 0.012, 0.012, 0.22,
					_vm_mat(Color(0.25, 0.2, 0.15), 0.0, 0.9),
					Vector3(0.05, 0.5, 0.03), Vector3(0, 0, -28))
				_vm_sphere(root, 0.035,
					_vm_mat(Color(1.0, 0.75, 0.2), 0.0, 0.3),
					Vector3(0.11, 0.6, 0.03), Vector3.ONE)
			5:  # hydraulic breaker: motor body, side handles, chisel
				var body := _vm_mat(Color(0.9, 0.55, 0.1), 0.2, 0.5)
				_vm_box(root, Vector3(0.24, 0.42, 0.24), body,
					Vector3(0, 0.28, 0))
				_vm_box(root, Vector3(0.28, 0.1, 0.28), dark_steel,
					Vector3(0, 0.52, 0))
				for sx in [-0.2, 0.2]:
					_vm_cyl(root, 0.028, 0.028, 0.3, dark_steel,
						Vector3(sx, 0.05, 0), Vector3(0, 0, 90))
					_vm_cyl(root, 0.035, 0.035, 0.14,
						_vm_mat(Color(0.15, 0.15, 0.16), 0.0, 0.8),
						Vector3(sx * 1.35, 0.05, 0), Vector3(0, 0, 90))
				_vm_cyl(root, 0.07, 0.09, 0.16, dark_steel,
					Vector3(0, 0.02, 0))
				_vm_cyl(root, 0.001, 0.05, 0.34, steel,
					Vector3(0, 0.72, 0))
				_vm_cyl(root, 0.02, 0.02, 0.3,
					_vm_mat(Color(0.2, 0.2, 0.22), 0.0, 0.7),
					Vector3(0.14, 0.3, -0.1), Vector3(18, 0, -12))
			6:  # drill: teal housing, shorter spiral bit than planet drill
				var body := _vm_mat(Color(0.1, 0.55, 0.55), 0.3, 0.45)
				_vm_cyl(root, 0.13, 0.16, 0.3, body, Vector3(0, 0.08, 0))
				_vm_cyl(root, 0.16, 0.16, 0.06, dark_steel,
					Vector3(0, 0.26, 0))
				for sx in [-0.2, 0.2]:
					_vm_cyl(root, 0.026, 0.026, 0.17, dark_steel,
						Vector3(sx, -0.06, 0), Vector3(0, 0, 90))
				_vm_cyl(root, 0.001, 0.11, 0.46, steel,
					Vector3(0, 0.55, 0))
				for i in 4:
					var fy := 0.36 + float(i) * 0.1
					var fr := lerpf(0.12, 0.04, float(i) / 3.0)
					var tor := TorusMesh.new()
					tor.inner_radius = fr * 0.72
					tor.outer_radius = fr
					_vm_part(root, tor, dark_steel, Vector3(0, fy, 0),
						Vector3(90, 0, float(i) * 40.0))
			7:  # planet drill: housing + spiral conical bit
				var body := _vm_mat(Color(0.25, 0.45, 0.85), 0.3, 0.45)
				_vm_cyl(root, 0.16, 0.19, 0.34, body, Vector3(0, 0.1, 0))
				_vm_cyl(root, 0.19, 0.19, 0.07, dark_steel,
					Vector3(0, 0.3, 0))
				for sx in [-0.24, 0.24]:
					_vm_cyl(root, 0.03, 0.03, 0.2, dark_steel,
						Vector3(sx, -0.08, 0), Vector3(0, 0, 90))
				_vm_cyl(root, 0.001, 0.15, 0.62, steel,
					Vector3(0, 0.66, 0))
				for i in 5:
					var fy := 0.42 + float(i) * 0.11
					var fr := lerpf(0.16, 0.045, float(i) / 4.0)
					var tor := TorusMesh.new()
					tor.inner_radius = fr * 0.72
					tor.outer_radius = fr
					_vm_part(root, tor, dark_steel, Vector3(0, fy, 0),
						Vector3(90, 0, float(i) * 36.0))
				_vm_sphere(root, 0.045,
					_vm_mat(Color(1.0, 0.6, 0.15), 0.0, 0.3),
					Vector3(0, 0.99, 0))
	# forearm, sleeve cuff and fist wrapped on the grip
	var skin := _vm_mat(Color(0.82, 0.55, 0.36), 0.0, 0.7)
	var sleeve := _vm_mat(Color(0.2, 0.42, 0.78), 0.0, 0.7)
	var grip := Vector3(0, -0.15, 0)
	var dir := Vector3(0.24, -0.86, 0.45).normalized()
	var arm := _vm_cyl(hand, 0.052, 0.062, 0.62, skin, grip + dir * 0.3)
	arm.transform = Transform3D(Basis(Quaternion(Vector3.UP, dir)),
		grip + dir * 0.3)
	var cuff := _vm_cyl(hand, 0.072, 0.082, 0.24, sleeve,
		grip + dir * 0.52)
	cuff.transform = Transform3D(Basis(Quaternion(Vector3.UP, dir)),
		grip + dir * 0.52)
	_vm_sphere(hand, 0.078, skin, grip, Vector3(1.0, 0.88, 1.18))
	_sync_tool_view()

func _sync_tool_view() -> void:
	for i in tool_views.size():
		(tool_views[i] as Node3D).visible = i == tool_level

# ---------- tool weight swing (v0.146, island phases) ----------
func _swing_spec(level: int) -> Dictionary:
	return TOOL_SWING[clampi(level, 0, TOOL_SWING.size() - 1)]

func _swing_total(level: int) -> float:
	var sp := _swing_spec(level)
	return float(sp["wind"]) + float(sp["strike"]) + float(sp["recover"])

func _swing_impact_time(level: int) -> float:
	var sp := _swing_spec(level)
	return float(sp["wind"]) + float(sp["strike"])

func _swing_pose(level: int, t: float) -> float:
	var sp := _swing_spec(level)
	var wind := float(sp["wind"])
	var strike := float(sp["strike"])
	var recover := float(sp["recover"])
	if t < wind:
		var u := t / wind
		return -0.38 * (1.0 - pow(1.0 - u, 2.0))
	if t < wind + strike:
		var u := (t - wind) / strike
		return lerpf(-0.38, 1.0, u * u)
	var u := clampf((t - wind - strike) / recover, 0.0, 1.0)
	var damp := lerpf(3.2, 1.6, clampf(float(sp["kg"]) / 14.0, 0.0, 1.0))
	return exp(-damp * u) * cos(u * PI * 1.15)

func _start_swing() -> void:
	if _impact_firing:
		return  # the queued action landing must not restart it
	swing_time = 0.0
	swing_level = tool_level
	pending_recoil = float(_swing_spec(tool_level)["recoil"])

# v0.147: queue a tap's effect for the strike moment. The target
# (dir / guard / ore) is captured now, so turning or walking
# during the wind-up does not move the hit; a second tap while
# the tool is still recovering is ignored, like the island.
func _queue_swing(action: Callable) -> bool:
	if swing_cooldown > 0.0 or pending_action.is_valid():
		return false
	_start_swing()
	pending_action = action
	pending_hit_t = _swing_impact_time(tool_level)
	swing_cooldown = maxf(0.24, _swing_total(tool_level) * 0.9)
	return true

func _update_tool_swing(delta: float) -> void:
	var was := swing_time
	swing_time += delta
	swing_cooldown = maxf(0.0, swing_cooldown - delta)
	if pending_action.is_valid() and pending_hit_t >= 0.0 \
			and was < pending_hit_t and swing_time >= pending_hit_t:
		var action := pending_action
		pending_action = Callable()
		pending_hit_t = -1.0
		var held := tool_level
		tool_level = swing_level  # the tool that was swung lands it
		_impact_firing = true
		action.call()
		_impact_firing = false
		tool_level = held
		_sync_tool_view()
	if pending_recoil > 0.0 and was < _swing_impact_time(swing_level) \
			and swing_time >= _swing_impact_time(swing_level):
		last_recoil = pending_recoil
		recoil_vel += pending_recoil * 2.6
		pending_recoil = 0.0
	var sp := _swing_spec(swing_level if swing_time < 2.0 else tool_level)
	var stiff := lerpf(90.0, 34.0, clampf(float(sp["kg"]) / 14.0, 0.0, 1.0))
	recoil_vel += (-stiff * recoil_pos - 7.0 * recoil_vel) * delta
	recoil_pos += recoil_vel * delta
	# look lag: the held mass trails heading/pitch turns, then
	# catches up with an overshoot (heavier = more lag)
	if prev_heading.length() < 0.01:
		prev_heading = heading
		prev_pitch = pitch
		prev_player_pos = player_pos
	var up := up_at(player_pos)
	var dyaw := prev_heading.signed_angle_to(heading, up)
	var dpitch := pitch - prev_pitch
	prev_heading = heading
	prev_pitch = pitch
	var lag_gain := clampf(0.25 + float(sp["kg"]) * 0.16, 0.25, 2.2)
	tool_lag_vel += (-42.0 * tool_lag - 8.0 * tool_lag_vel) * delta \
		- Vector2(dyaw, dpitch) * lag_gain * 6.0
	tool_lag = (tool_lag + tool_lag_vel * delta).limit_length(0.22)
	# walking bob from real travel, damped by the mass in hand;
	# teleports (respawn / radius rebuild) do not count as steps
	var step := player_pos.distance_to(prev_player_pos)
	prev_player_pos = player_pos
	var spd := step / maxf(delta, 0.001) if step < 1.0 else 0.0
	if spd > 0.4 and on_ground and not swimming:
		bob_phase += delta * spd * 1.9
	var bob_amp := 0.012 / (1.0 + float(sp["kg"]) * 0.35) \
		* clampf(spd / 4.0, 0.0, 1.0)
	bob_offset = sin(bob_phase * 2.0) * bob_amp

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

# v0.188: same fix as the island - buttons dead on the real
# phone through gui_input, so _input hit-tests every visible
# button's global rect, consumes the event, fires on release.
func _button_at(pos: Vector2) -> Button:
	for i in range(ui_buttons.size() - 1, -1, -1):
		var btn: Button = ui_buttons[i]
		if is_instance_valid(btn) and btn.is_visible_in_tree() \
				and btn.get_global_rect().has_point(pos):
			return btn
	return null

func _btn_press(idx: int, pos: Vector2) -> bool:
	var btn := _button_at(pos)
	if btn == null:
		return false
	btn_presses[idx] = btn
	if not btn.disabled:
		btn.modulate = Color(0.7, 0.85, 1.0)
		btn.button_down.emit()
	get_viewport().set_input_as_handled()
	return true

func _btn_release(idx: int, pos: Vector2) -> bool:
	if not btn_presses.has(idx):
		return false
	var btn: Button = btn_presses[idx]
	btn_presses.erase(idx)
	get_viewport().set_input_as_handled()
	if is_instance_valid(btn):
		btn.modulate = Color.WHITE
		if not btn.disabled:
			btn.button_up.emit()
			if btn.is_visible_in_tree() \
					and btn.get_global_rect().has_point(pos):
				btn.pressed.emit()
	return true

func _btn_drag(idx: int, pos: Vector2) -> bool:
	if not btn_presses.has(idx):
		return false
	var btn: Button = btn_presses[idx]
	get_viewport().set_input_as_handled()
	if is_instance_valid(btn) and not btn.disabled:
		btn.modulate = Color(0.7, 0.85, 1.0) \
			if btn.get_global_rect().has_point(pos) else Color.WHITE
	return true

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		var touch := event as InputEventScreenTouch
		if touch.pressed:
			_btn_press(touch.index, touch.position)
		else:
			_btn_release(touch.index, touch.position)
	elif event is InputEventScreenDrag:
		var drag := event as InputEventScreenDrag
		_btn_drag(drag.index, drag.position)
	elif event is InputEventMouseButton:
		var mb := event as InputEventMouseButton
		if mb.button_index == MOUSE_BUTTON_LEFT and touches.is_empty():
			if mb.pressed:
				_btn_press(-100, mb.position)
			else:
				_btn_release(-100, mb.position)
	elif event is InputEventMouseMotion:
		if btn_presses.has(-100):
			_btn_drag(-100, (event as InputEventMouseMotion).position)

func _test_tap_button(btn: Button) -> void:
	var center := btn.get_global_rect().get_center()
	var down := InputEventScreenTouch.new()
	down.index = 0
	down.position = center
	down.pressed = true
	get_viewport().push_input(down, true)
	await get_tree().physics_frame
	await get_tree().physics_frame
	var up := InputEventScreenTouch.new()
	up.index = 0
	up.position = center
	up.pressed = false
	get_viewport().push_input(up, true)
	for i in 6:
		await get_tree().physics_frame

func _mk_btn(parent: Node, text: String, pos: Vector2, cb: Callable) -> Button:
	var b := Button.new()
	b.text = text
	b.custom_minimum_size = Vector2(118, 58)
	b.position = pos
	b.add_theme_font_size_override("font_size", 20)
	if jp_font:
		b.add_theme_font_override("font", jp_font)
	b.pressed.connect(cb)
	b.focus_mode = Control.FOCUS_NONE
	b.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_buttons.append(b)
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
	help.offset_top = 208
	help.text = "画面中央の＋が照準。タップ／長押しで照準の先を掘る\n左ドラッグ移動・右ドラッグ視点／WASD移動・Spaceジャンプ・泳ぐ／C潜る\n星を歩いて回れる。中心へ掘るほど硬くなり強い道具が要る"
	notice_label = _mk_label(layer, 24, Color(1, 0.95, 0.6))
	notice_label.set_anchors_preset(Control.PRESET_CENTER_TOP)
	notice_label.offset_left = -340
	notice_label.offset_right = 340
	notice_label.offset_top = 296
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
	var cross := _mk_label(layer, 38, Color(1, 1, 1, 0.85))
	cross_label = cross
	cross.text = "+"
	cross.set_anchors_preset(Control.PRESET_CENTER)
	cross.position = Vector2(-14, -34)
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
	if in_shaft:
		hud_label.text += "\n貫通シャフト 中心まで%.0fm 重力%.0f%%　W:反対側へ S:戻る" % [
			player_pos.length(),
			clampf(player_pos.length() / radius, 0.0, 1.0) * 100.0]
	if shaft_open:
		var stage_note := " シャフト内でタップ"
		if collapse_state == 1:
			stage_note = " 崩壊中！ 重力%.0f%%" % (gravity_scale() * 100.0)
		elif collapse_state == 2:
			stage_note = " 惑星は割れた 重力%.0f%%" % (gravity_scale() * 100.0)
		elif shaft_widen_stage >= SHAFT_MAX_STAGE:
			stage_note = " 割れかけている シャフト内で最後の一掘り"
		hud_label.text += "\n破壊段階 %d/%d 半径%.1fm%s" % [
			shaft_widen_stage, SHAFT_MAX_STAGE, shaft_radius, stage_note]
	tool_btn.text = "道具：%s ▸" % TOOLS[tool_level]["name"]
	if shop_btn:
		if near_shop() and bag_kg > 0.01:
			shop_btn.visible = true
			shop_btn.text = "自動売却 ¥%d（%.1fkg）" % [bag_value, bag_kg]
		elif near_shop():
			shop_btn.visible = true
			shop_btn.text = "瓦礫買取・袋（袋は空）"
		elif near_plot() and not plot_built:
			shop_btn.visible = true
			shop_btn.text = "建築を頼む 家 ¥8,000"
		else:
			shop_btn.visible = false
	debug_label.text = "DEBUG v0.240 planet R=%d 中心から%.1fm 上=(%.2f,%.2f,%.2f) 層=%s 足元:%s" % [
		int(radius), player_pos.length(), dir.x, dir.y, dir.z, LAYERS[lay]["name"], foot_material]
	var open_n := 0
	for cave in caves:
		if cave["open"]:
			open_n += 1
	debug_label.text += " 洞窟%d/%d発見 暗さ%.2f 雨%.0f%% 濡れ%.0f%%" % [
		open_n, caves.size(), darkness_at(player_pos),
		rain_level * 100.0, ground_wetness * 100.0]

func dig_at(dir: Vector3) -> bool:
	var dig_mat := _surface_material(dir)
	var tool: Dictionary = TOOLS[tool_level]
	var cur := depth_at(dir)
	var need := layer_at(cur + float(tool["depth"]) * 0.5)
	if tool_level < need:
		_notice("硬すぎる！ %sには%s以上が要る" % [
			LAYERS[need]["name"], TOOLS[need]["name"]])
		_start_swing()
		return false
	dents.append({"dir": dir, "depth": float(tool["depth"]),
		"ang": float(tool["radius"]) / radius})
	destroyed += 1
	for cave in caves:
		if not cave["open"] \
				and dir.angle_to(cave["dir"]) * radius < 3.2 \
				and maxf(dent_depth(dir), dent_depth(cave["dir"])) >= float(cave["ceiling"]):
			_open_cave(cave)
	_start_swing()
	_build_terrain_mesh()
	_spawn_crater(dir, float(tool["radius"]) * 0.85, float(tool["depth"]))
	_spawn_fragments(dir, tool)
	_dig_dust(dir, tool)
	# v0.154: saturated grass/dirt digs as mud, not dry soil
	if ground_wetness > 0.55 and dig_mat in ["grass", "dirt"]:
		dig_mat = "mud"
	_play_dig(dig_mat)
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

# ---------- airborne fines (v0.152, island v0.142 ported) ----------
# Dust is the fine fraction of broken material: real little
# bodies with drag, slow settling toward the centre, and drift
# in the same wind that bends the canopies (v0.136), projected
# onto the local tangent so it follows the sphere. Underground
# there is no wind and the dust just hangs and thins.
func _surface_material(dir: Vector3) -> String:
	# same rules that colour the terrain in _color_at
	if water_level_h(dir) > -900.0:
		return "mud"  # lake/sea bed: wet, raises no dust
	if depth_at(dir) > 0.4 and layer_at(depth_at(dir)) >= 2:
		return "rock"
	var h := terrain_h(dir)
	if h < -radius * 0.004:
		return "sand"
	if h > radius * 0.02:
		return "snow"
	return "grass" if depth_at(dir) <= 0.4 else "dirt"

func _dust_color(mat: String) -> Color:
	match mat:
		"sand": return Color(0.87, 0.78, 0.58)
		"rock": return Color(0.62, 0.62, 0.64)
		"snow": return Color(0.96, 0.97, 1.0)
		"mud": return Color(0.36, 0.28, 0.20)
		"grass": return Color(0.52, 0.48, 0.32)
		_: return Color(0.62, 0.52, 0.38)  # dirt

func _wind_at(pos: Vector3) -> Vector3:
	# canopy shader wind blows toward (0.8, 0, 0.6); on the
	# sphere only its tangent part can carry dust along
	var up := up_at(pos)
	var w := Vector3(0.8, 0.0, 0.6)
	w = w - up * w.dot(up)
	if w.length() < 0.01:
		return Vector3.ZERO
	return w.normalized() * wind_strength * 1.4

func _spawn_motes(pos: Vector3, up: Vector3, color: Color,
		count: int, speed: float, size: float, alpha: float) -> void:
	if count <= 0:
		return
	if mote_mesh == null:
		mote_mesh = SphereMesh.new()
		mote_mesh.radius = 0.5
		mote_mesh.height = 1.0
		mote_mesh.radial_segments = 8
		mote_mesh.rings = 4
	var north := Vector3.UP - up * Vector3.UP.dot(up)
	if north.length() < 0.01:
		north = Vector3.RIGHT - up * Vector3.RIGHT.dot(up)
	north = north.normalized()
	var east := north.cross(up).normalized()
	for i in count:
		var node := MeshInstance3D.new()
		node.mesh = mote_mesh
		var mat := StandardMaterial3D.new()
		var c := color.lightened(rng.randf_range(0.0, 0.12)) \
			if rng.randf() < 0.5 else color.darkened(rng.randf_range(0.0, 0.12))
		c.a = alpha
		mat.albedo_color = c
		mat.roughness = 1.0
		mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		node.material_override = mat
		node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		var sc := size * rng.randf_range(0.7, 1.45)
		var basis := _basis_for(up, rng.randf_range(0, TAU))
		node.transform = Transform3D(
			Basis(basis.x * sc, basis.y * sc * 0.62, basis.z * sc),
			pos + (east * rng.randf_range(-0.35, 0.35)
				+ north * rng.randf_range(-0.35, 0.35))
				+ up * rng.randf_range(-0.08, 0.22))
		add_child(node)
		var ang := rng.randf_range(0, TAU)
		var vel := (east * cos(ang) + north * sin(ang)) \
			* speed * rng.randf_range(0.25, 1.0) \
			+ up * rng.randf_range(0.25, 1.0) * speed * 0.55
		motes.append({"node": node, "vel": vel, "age": 0.0,
			"life": 1.5 * rng.randf_range(0.7, 1.3),
			"size": sc, "alpha": alpha, "basis": basis,
			"wind_k": 1.0 if pos.length() > radius - 2.0 else 0.0})
	while motes.size() > 300:
		var old: Dictionary = motes.pop_front()
		if is_instance_valid(old["node"]):
			(old["node"] as Node).queue_free()

func _update_motes(delta: float) -> void:
	for i in range(motes.size() - 1, -1, -1):
		var m: Dictionary = motes[i]
		var node: MeshInstance3D = m["node"]
		if not is_instance_valid(node):
			motes.remove_at(i)
			continue
		m["age"] = float(m["age"]) + delta
		var k := float(m["age"]) / float(m["life"])
		if k >= 1.0:
			node.queue_free()
			motes.remove_at(i)
			continue
		var up := up_at(node.position)
		var vel: Vector3 = m["vel"]
		var radial := up * vel.dot(up)
		var tangent := vel - radial
		# drag to a near stop, then drift downwind; settle slowly
		tangent = tangent.lerp(_wind_at(node.position) * 0.85
			* float(m["wind_k"]), clampf(delta * 1.6, 0.0, 1.0))
		var rv := move_toward(vel.dot(up), -0.06, delta * 0.55)
		vel = tangent + up * rv
		m["vel"] = vel
		var grow := float(m["size"]) * (1.0 + k * 1.9)
		var basis: Basis = m["basis"]
		node.transform = Transform3D(
			Basis(basis.x * grow, basis.y * grow * 0.62, basis.z * grow),
			node.position + vel * delta)
		# fade in fast, out slow - no popping at either end
		var fade := clampf(k / 0.12, 0.0, 1.0) \
			* (1.0 - smoothstep(0.55, 1.0, k))
		var mat := node.material_override as StandardMaterial3D
		if mat != null:
			var c := mat.albedo_color
			c.a = float(m["alpha"]) * fade
			mat.albedo_color = c

func _dig_dust(dir: Vector3, tool: Dictionary) -> void:
	# how much dust a scoop raises depends on what it cut:
	# dry sand and rock powder, snow puffs white, grass roots
	# hold the soil, and a wet lake/sea bed raises none at all
	var mat := _surface_material(dir)
	if mat == "mud":
		return
	var base := 7.0 + float(tool["radius"]) * 7.0 \
		+ float(tool_level) * 1.5
	match mat:
		"sand": base *= 1.5
		"rock": base *= 1.25
		"snow": base *= 1.35
		"grass": base *= 0.55
	# v0.154: soaked ground clumps instead of powdering
	var dry := 1.0 - ground_wetness * (0.35 if mat == "snow" else 0.88)
	_spawn_motes(dir * (ground_radius(dir) + 0.15), dir,
		_dust_color(mat), clampi(int(round(base * dry)), 2, 48),
		0.8 + float(tool["radius"]) * 0.55,
		0.16 + float(tool["radius"]) * 0.07, 0.17)

# ---------- material sounds (v0.153, island v0.141 ported) ----------
func _synth_sfx(kind: String) -> AudioStreamWAV:
	# No audio files: each voice synthesized like the island's.
	var rate := 22050
	var dur := 1.6 if kind == "thunder" else \
		(0.22 if kind.begins_with("step_") else 0.2)
	var frames := int(rate * dur)
	var data := PackedByteArray()
	data.resize(frames * 2)
	# own rng: synthesizing voices must not shift world randomness
	var srng := RandomNumberGenerator.new()
	srng.seed = 141 + kind.length() * 31 + kind.unicode_at(5)
	var noise := 0.0
	for i in frames:
		var t := float(i) / rate
		var u := float(i) / frames
		noise = noise * 0.72 + srng.randf_range(-1.0, 1.0) * 0.28
		var grit := srng.randf_range(-1.0, 1.0)
		var mat := kind.substr(5) if kind.begins_with("step_") \
			else kind.substr(4)
		var hit := kind.begins_with("dig_")
		var v := 0.0
		if kind == "thunder":
			# crack, then a low rolling rumble that dies away
			v = grit * exp(-t * 22.0) * 0.8 \
				+ noise * sin(PI * clampf(u * 1.15, 0.0, 1.0)) \
				* (0.75 - 0.45 * u) \
				+ sin(TAU * lerpf(64.0, 38.0, u) * t) \
				* exp(-t * 2.6) * 0.5
			data.encode_s16(i * 2, int(clampf(v, -1.0, 1.0) * 12000.0))
			continue
		match mat:
			"grass":  # soft swish of bent blades, almost no body
				v = noise * sin(PI * u) * (0.55 if hit else 0.4) \
					+ grit * exp(-t * 60.0) * 0.08
			"sand":  # dry hiss that falls away grain by grain
				v = (grit * 0.5 + noise * 0.5) * exp(-t * 16.0) \
					* (0.8 if hit else 0.62)
			"rock":  # hard click + short stone ring
				v = grit * exp(-t * 90.0) * 0.7 \
					+ sin(TAU * 640.0 * t) * exp(-t * 55.0) * 0.35 \
					+ sin(TAU * 1180.0 * t) * exp(-t * 80.0) * 0.18
			"snow":  # crunch: grit bursts as crystals collapse
				var crunch := 1.0 if fmod(t, 0.045) < 0.02 else 0.35
				v = grit * crunch * exp(-t * 14.0) * 0.75 \
					+ noise * exp(-t * 20.0) * 0.3
			"mud":  # wet squelch: low suck, then a bubble blip
				var suck := sin(TAU * lerpf(180.0, 70.0, u) * t) \
					* sin(PI * clampf(u * 1.4, 0.0, 1.0))
				v = suck * 0.55 + noise * exp(-t * 25.0) * 0.35 \
					+ sin(TAU * 420.0 * t) * exp(-absf(t - 0.13) * 60.0) * 0.3
			"water":  # wading splash
				v = (grit * 0.35 + noise * 0.65) * sin(PI * u) * 0.8 \
					+ sin(TAU * 300.0 * t) * exp(-t * 30.0) * 0.2
			_:  # dirt: soft low thud with grit
				v = sin(TAU * 82.0 * t) * exp(-t * 26.0) \
					* (0.75 if hit else 0.4) \
					+ noise * exp(-t * 34.0) * (0.45 if hit else 0.3)
		data.encode_s16(i * 2, int(clampf(v, -1.0, 1.0) * 12000.0))
	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = rate
	stream.data = data
	return stream

func _build_sfx() -> void:
	for kind in ["step_grass", "step_sand", "step_rock", "step_snow",
			"step_mud", "step_dirt", "step_water",
			"dig_grass", "dig_sand", "dig_rock", "dig_snow",
			"dig_mud", "dig_dirt", "thunder"]:
		sfx_streams[kind] = _synth_sfx(kind)
	for i in 8:
		var pl := AudioStreamPlayer.new()
		pl.volume_db = -10.0
		add_child(pl)
		sfx_players.append(pl)

func _play_sfx(kind: String, pitch := 1.0) -> void:
	# throttle identical sounds to one per 70 ms
	var now := Time.get_ticks_msec()
	if now - int(sfx_last_msec.get(kind, -1000)) < 70:
		return
	sfx_last_msec[kind] = now
	sfx_counts[kind] = int(sfx_counts.get(kind, 0)) + 1
	if sfx_players.is_empty() or not sfx_streams.has(kind):
		return
	var pl: AudioStreamPlayer = sfx_players[sfx_next % sfx_players.size()]
	sfx_next += 1
	pl.stream = sfx_streams[kind]
	pl.pitch_scale = pitch * rng.randf_range(0.92, 1.08)
	pl.volume_db = -16.0 if kind.begins_with("step_") \
		else (-6.0 if kind == "thunder" else -10.0)
	pl.play()

func _play_dig(mat: String) -> void:
	dig_counts[mat] = int(dig_counts.get(mat, 0)) + 1
	# heavier tools land lower and harder
	_play_sfx("dig_" + mat, clampf(1.08 - float(tool_level) * 0.045,
		0.72, 1.08))

func _foot_material_at(pos: Vector3) -> String:
	# underground floors are rock whatever the surface above is;
	# a wet lake/sea bed splashes underfoot instead of squelching
	if pos.length() < radius - 2.0:
		return "rock"
	var mat := _surface_material(up_at(pos))
	if mat == "mud":
		return "water"
	# v0.154: rain-saturated grass/dirt squelches as mud
	if ground_wetness > 0.55 and mat in ["grass", "dirt"]:
		return "mud"
	return mat

func _update_footsteps(moved: float, speed: float,
		on_ground_now: bool, wading: bool) -> void:
	# One step per stride of real travel; stride stretches with
	# speed, so running steps come faster but not machine-gun fast.
	if not on_ground_now or moved <= 0.0:
		step_accum = 0.0
		return
	step_accum += moved
	var stride := clampf(1.5 + speed * 0.14, 1.6, 3.1)
	if step_accum >= stride:
		step_accum = 0.0
		foot_material = "water" if wading \
			else _foot_material_at(player_pos)
		step_counts[foot_material] = int(
			step_counts.get(foot_material, 0)) + 1
		step_side = -step_side
		_play_sfx("step_" + foot_material,
			(0.94 + 0.06 * step_side)
			* clampf(0.9 + speed * 0.02, 0.9, 1.12))
		# heels kick dust only off dry loose ground at a run
		if speed > 3.2 and foot_material in ["dirt", "sand"] \
				and ground_wetness < 0.45:
			_spawn_motes(player_pos + up_at(player_pos) * 0.06,
				up_at(player_pos), _dust_color(foot_material),
				3 if speed < 5.5 else 5, 0.55, 0.15, 0.16)


# ---------- weather (v0.154, island v0.041/v0.139 ported) ----------
func _build_rain() -> void:
	# thin streaks in the player's tangent frame; local +Y is
	# the sphere's up, so drops fall toward the centre anywhere
	var drop := BoxMesh.new()
	drop.size = Vector3(0.022, 0.7, 0.022)
	rain_mm = MultiMesh.new()
	rain_mm.transform_format = MultiMesh.TRANSFORM_3D
	rain_mm.mesh = drop
	rain_mm.instance_count = 900
	var rrng := RandomNumberGenerator.new()
	rrng.seed = 20261221
	for i in 900:
		rain_drops.append(Vector3(rrng.randf_range(-19, 19),
			rrng.randf_range(0, 22), rrng.randf_range(-19, 19)))
	rain_mi = MultiMeshInstance3D.new()
	rain_mi.multimesh = rain_mm
	rain_mi.custom_aabb = AABB(Vector3(-220, -220, -220),
		Vector3(440, 440, 440))
	rain_mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var rmat := StandardMaterial3D.new()
	rmat.albedo_color = Color(0.8, 0.88, 1.0, 0.55)
	rmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	rmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	rain_mi.material_override = rmat
	rain_mi.visible = false
	add_child(rain_mi)

func _set_rain(on: bool) -> void:
	raining = on
	if on:
		lightning_timer = rng.randf_range(6.0, 12.0)
		rainbow_timer = 0.0
		_notice("雷雨が来た。地面が濡れて足元がぬかるむ")
	elif ground_wetness > 0.15:
		rainbow_timer = 45.0  # rainbow over soaked ground (v0.155)
		_notice("雨が上がって虹が出た。地面はまだ濡れている")
	else:
		_notice("雨が上がった。地面はまだ濡れている")

func _build_rainbow() -> void:
	# six translucent bands; placed each frame in the player's
	# tangent frame so the arc stands upright anywhere (v0.155)
	rainbow_root = Node3D.new()
	var cols := [Color(0.95, 0.25, 0.2), Color(0.98, 0.55, 0.15),
		Color(0.98, 0.85, 0.2), Color(0.3, 0.85, 0.35),
		Color(0.25, 0.55, 0.95), Color(0.55, 0.35, 0.9)]
	for i in cols.size():
		var mi := MeshInstance3D.new()
		var tor := TorusMesh.new()
		tor.inner_radius = 58.0 - i * 1.6
		tor.outer_radius = 59.6 - i * 1.6
		tor.rings = 48
		tor.ring_segments = 6
		mi.mesh = tor
		mi.rotation.x = PI / 2.0  # stand the ring up
		var m := StandardMaterial3D.new()
		var c: Color = cols[i]
		c.a = 0.0
		m.albedo_color = c
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		m.cull_mode = BaseMaterial3D.CULL_DISABLED
		mi.material_override = m
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		rainbow_mats.append(m)
		rainbow_root.add_child(mi)
	rainbow_root.visible = false
	add_child(rainbow_root)

func _strike_lightning(target_dir := Vector3.ZERO) -> void:
	# bolt along the local up to a real surface point (v0.155);
	# scorches a small crater dent, thunder delayed by distance
	var dir := target_dir
	if dir == Vector3.ZERO:
		var a := rng.randf_range(0.0, TAU)
		var d := rng.randf_range(16.0, 42.0)
		dir = _dir_at(up_at(player_pos), cos(a) * d, sin(a) * d)
	var target := dir * ground_radius(dir)
	lightning_count += 1
	if is_instance_valid(lightning_root):
		lightning_root.queue_free()
	lightning_root = Node3D.new()
	add_child(lightning_root)
	lightning_t = 0.0
	var basis := _basis_for(dir, 0.0)
	var top := target + dir * 42.0 \
		+ basis.x * rng.randf_range(-4.0, 4.0) \
		+ basis.z * rng.randf_range(-4.0, 4.0)
	var prev := top
	var bmat := StandardMaterial3D.new()
	bmat.albedo_color = Color(0.9, 0.95, 1.0)
	bmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	bmat.emission_enabled = true
	bmat.emission = Color(0.85, 0.9, 1.0)
	bmat.emission_energy_multiplier = 2.5
	for i in range(1, 10):
		var k := float(i) / 9.0
		var pt := top.lerp(target, k)
		if i < 9:
			pt += (basis.x * rng.randf_range(-1.6, 1.6)
				+ basis.z * rng.randf_range(-1.6, 1.6)) * (1.0 - k)
		var seg := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = Vector3(0.32, 0.32, prev.distance_to(pt))
		seg.mesh = bm
		seg.material_override = bmat
		seg.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		lightning_root.add_child(seg)
		seg.look_at_from_position((prev + pt) * 0.5, pt, dir)
		prev = pt
	var flash := OmniLight3D.new()
	flash.position = target + dir * 9.0
	flash.light_color = Color(0.85, 0.9, 1.0)
	flash.light_energy = 9.0
	flash.omni_range = 65.0
	lightning_root.add_child(flash)
	# consequence: scorched crater where it lands (dry land only;
	# a bolt into the lake/sea just flashes and steams in place)
	if _surface_material(dir) != "mud":
		dents.append({"dir": dir, "depth": 0.12,
			"ang": 0.9 / radius})
		_build_terrain_mesh()
		_spawn_crater(dir, 0.9, 0.12)
		_spawn_motes(target + dir * 0.2, dir,
			Color(0.25, 0.22, 0.2), 10, 1.1, 0.3, 0.3)
	thunder_delay = player_pos.distance_to(target) / 343.0
	# v0.157: a bolt by a tree on dry-enough ground sets it alight
	var lit := false
	if ground_wetness < 0.65:
		for rec in planet_trees:
			if rec["state"] == 0 and (rec["dir"] as Vector3).angle_to(dir) * radius < 3.5:
				lit = _ignite_tree(rec)
				break
	_notice("落雷で木が燃え上がった！" if lit else "稲妻が落ちた！")

func _ignite_tree(rec: Dictionary) -> bool:
	# v0.157: layered emissive flames + real light on the canopy
	if rec["state"] != 0:
		return false
	rec["state"] = 1
	rec["t"] = 0.0
	rec["spread"] = false
	trees_ignited += 1
	var flames := Node3D.new()
	flames.position = Vector3(0, 3.3, 0)
	(rec["node"] as Node3D).add_child(flames)
	var cols := [Color(0.95, 0.35, 0.08), Color(1.0, 0.6, 0.12),
		Color(1.0, 0.85, 0.3)]
	for i in 7:
		var mi := MeshInstance3D.new()
		var cone := CylinderMesh.new()
		cone.top_radius = 0.02
		cone.bottom_radius = 0.9 - i * 0.07
		cone.height = 4.4 - i * 0.3
		cone.radial_segments = 7
		mi.mesh = cone
		var m := StandardMaterial3D.new()
		var c: Color = cols[i % 3]
		c.a = 0.75
		m.albedo_color = c
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		m.emission_enabled = true
		m.emission = cols[i % 3]
		m.emission_energy_multiplier = 1.6
		mi.material_override = m
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		var a := TAU * float(i) / 7.0
		mi.position = Vector3(cos(a) * 1.25, 0.6, sin(a) * 1.25)
		flames.add_child(mi)
	var light := OmniLight3D.new()
	light.position = Vector3(0, 3.2, 0)
	light.light_color = Color(1.0, 0.55, 0.2)
	light.light_energy = 2.2
	light.omni_range = 11.0
	(rec["node"] as Node3D).add_child(light)
	rec["flames"] = flames
	rec["light"] = light
	return true

func _end_tree_fire(rec: Dictionary, charred: bool) -> void:
	if is_instance_valid(rec["flames"]):
		(rec["flames"] as Node3D).queue_free()
	if is_instance_valid(rec["light"]):
		(rec["light"] as OmniLight3D).queue_free()
	rec["flames"] = null
	rec["light"] = null
	if charred:
		rec["state"] = 2
		trees_charred += 1
		(rec["canopy"] as MeshInstance3D).visible = false
		(rec["canopy2"] as MeshInstance3D).visible = false
		var tm := StandardMaterial3D.new()
		tm.albedo_color = Color(0.08, 0.07, 0.07)
		tm.roughness = 1.0
		(rec["trunk"] as MeshInstance3D).material_override = tm
		(rec["trunk"] as MeshInstance3D).scale = Vector3(0.8, 0.75, 0.8)
	else:
		rec["state"] = 0  # doused: scorched but alive, can re-catch
		fires_doused += 1

func _update_tree_fires(delta: float) -> void:
	# burn ~14 s: canopy blackens/shrinks, flames flicker and
	# lean downwind, smoke rises, spread at 4 s, rain douses
	for rec in planet_trees:
		if rec["state"] != 1:
			continue
		rec["t"] = float(rec["t"]) + delta
		var t: float = rec["t"]
		var dir: Vector3 = rec["dir"]
		if rain_level > 0.55 and t > 1.0:
			_spawn_motes(dir * (ground_radius(dir) + 3.4), dir,
				Color(0.85, 0.88, 0.9), 8, 0.7, 0.35, 0.5)
			_end_tree_fire(rec, false)
			_notice("雨で火が消えた")
			continue
		var k := clampf(t / 14.0, 0.0, 1.0)
		for key in ["canopy", "canopy2"]:
			var c := rec[key] as MeshInstance3D
			if is_instance_valid(c):
				c.scale = Vector3.ONE * (1.0 - 0.75 * k)
		var flames := rec["flames"] as Node3D
		if is_instance_valid(flames):
			var flick := 1.0 + 0.18 * sin(t * 23.0) \
				+ 0.12 * sin(t * 41.0 + 1.7)
			flames.scale = Vector3(flick, flick * (1.0 - 0.4 * k), flick)
			var wind := _wind_at(dir * radius)
			var local := (rec["node"] as Node3D).global_transform.basis.inverse() * wind
			flames.rotation = Vector3(local.z * 0.10, 0.0, -local.x * 0.10)
		var light := rec["light"] as OmniLight3D
		if is_instance_valid(light):
			light.light_energy = 2.2 * (1.0 - 0.5 * k) \
				* (1.0 + 0.25 * sin(t * 31.0))
		if rng.randf() < delta * 6.0:
			_spawn_motes(dir * (ground_radius(dir) + 4.2), dir,
				Color(0.3, 0.3, 0.32), 2, 1.3, 0.4, 0.45)
		# standing in the flames burns
		if player_pos.distance_to(dir * ground_radius(dir)) < 1.8 \
				and player_pos.length() > radius - 3.0:
			hp = maxf(0.0, hp - delta * 9.0)
		if t > 4.0 and not rec["spread"]:
			rec["spread"] = true
			var best: Dictionary = {}
			var best_d := 7.0
			for other in planet_trees:
				if other["state"] == 0:
					var dd: float = (other["dir"] as Vector3).angle_to(dir) * radius
					if dd < best_d:
						best_d = dd
						best = other
			if not best.is_empty() and ground_wetness < 0.8:
				if _ignite_tree(best):
					_notice("火が隣の木へ燃え移った！")
		if t >= 14.0:
			_end_tree_fire(rec, true)
			_notice("木が燃え尽きて炭になった")

func _build_puddles() -> void:
	# shallow hollows on the flat village ground; each is a flat
	# sky-mirroring disc in the local tangent frame plus a rain
	# ring. Spots are on grass/dirt only - never in lake/sea.
	var spots := [
		[3.2, 5.5, 1.5, 1.0], [-4.5, 3.0, 1.1, 0.8],
		[6.5, -2.5, 1.8, 1.2], [-2.0, -5.0, 1.3, 0.9],
		[9.0, 7.0, 1.0, 0.7], [-8.0, -1.5, 1.6, 1.1],
		[1.5, 11.0, 1.2, 0.8], [-6.0, 9.5, 0.9, 0.65],
	]
	var prng := RandomNumberGenerator.new()
	prng.seed = 20261222
	for sp in spots:
		var dir := _dir_at(spawn_dir(), sp[0], sp[1])
		if water_level_h(dir) > -900.0:
			continue
		var mi := MeshInstance3D.new()
		var cyl := CylinderMesh.new()
		cyl.top_radius = 1.0
		cyl.bottom_radius = 1.0
		cyl.height = 0.03
		cyl.radial_segments = 28
		mi.mesh = cyl
		var m := StandardMaterial3D.new()
		m.albedo_color = Color(0.62, 0.76, 0.92, 0.0)
		m.metallic = 0.55
		m.roughness = 0.08
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		mi.material_override = m
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(mi)
		var ring := MeshInstance3D.new()
		var tor := TorusMesh.new()
		tor.inner_radius = 0.92
		tor.outer_radius = 1.0
		tor.rings = 28
		tor.ring_segments = 4
		ring.mesh = tor
		var rm := StandardMaterial3D.new()
		rm.albedo_color = Color(0.9, 0.96, 1.0, 0.0)
		rm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		rm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		rm.cull_mode = BaseMaterial3D.CULL_DISABLED
		ring.material_override = rm
		ring.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(ring)
		puddles.append({"node": mi, "ring": ring, "dir": dir,
			"full": Vector2(sp[2], sp[3]),
			"phase": prng.randf(), "yaw": prng.randf_range(0.0, TAU)})
	_update_puddles(0.0)

func _update_puddles(delta: float) -> void:
	# water stands only once the soil is saturated; fill lags the
	# wetness so puddles grow through a shower and outlast it a
	# little, then shrink as the ground dries (v0.156)
	var target := clampf((ground_wetness - 0.55) / 0.45, 0.0, 1.0)
	puddle_fill = move_toward(puddle_fill, target,
		delta * (0.10 if target > puddle_fill else 0.05))
	if delta == 0.0:
		puddle_fill = target
	var t := Time.get_ticks_msec() / 1000.0
	for pd in puddles:
		var dir: Vector3 = pd["dir"]
		var full: Vector2 = pd["full"]
		var node := pd["node"] as MeshInstance3D
		var ring := pd["ring"] as MeshInstance3D
		var k := puddle_fill
		node.visible = k > 0.02
		ring.visible = node.visible and rain_level > 0.05
		if not node.visible:
			continue
		var basis := _basis_for(dir, pd["yaw"])
		var pos := dir * (ground_radius(dir) + 0.035)
		node.transform = Transform3D(
			basis.scaled(Vector3(full.x * k, 1.0, full.y * k)), pos)
		var m := node.material_override as StandardMaterial3D
		# mirror the sky: grey under rain, blue after it passes
		var sky := Color(0.55, 0.62, 0.72).lerp(
			Color(0.62, 0.78, 0.95), 1.0 - rain_level)
		sky.a = 0.82 * minf(k * 2.0, 1.0)
		m.albedo_color = sky
		if ring.visible:
			var ph := fmod(t * 0.7 + pd["phase"], 1.0)
			ring.transform = Transform3D(
				basis.scaled(Vector3(full.x * k * ph, 1.0,
					full.y * k * ph)),
				pos + dir * 0.03)
			var rm := ring.material_override as StandardMaterial3D
			var rc := rm.albedo_color
			rc.a = 0.55 * (1.0 - ph) * rain_level
			rm.albedo_color = rc

func _apply_wet_look() -> void:
	# soaked soil is darker and glossier; dry ground is matte
	if terrain_mat:
		var k := ground_wetness
		terrain_mat.albedo_color = Color(1, 1, 1).lerp(
			Color(0.62, 0.66, 0.72), k)
		terrain_mat.roughness = lerpf(0.95, 0.45, k)

func _update_weather(delta: float) -> void:
	weather_timer -= delta
	if weather_timer <= 0.0:
		_set_rain(not raining)
		weather_timer = rng.randf_range(40.0, 65.0) if raining \
			else rng.randf_range(80.0, 140.0)
	rain_level = move_toward(rain_level,
		1.0 if raining else 0.0, delta * 0.25)
	if rain_level > 0.02:
		ground_wetness = move_toward(ground_wetness, 1.0,
			delta * 0.05 * rain_level)
	else:
		ground_wetness = move_toward(ground_wetness, 0.0,
			delta * 0.012)
	# v0.155: bolts only over the surface, thunder by distance,
	# rainbow stands in the player's tangent frame after the storm
	if raining and not in_shaft \
			and player_pos.length() > radius - 2.0:
		lightning_timer -= delta
		if lightning_timer <= 0.0:
			_strike_lightning()
			lightning_timer = rng.randf_range(7.0, 14.0)
	lightning_t += delta
	if lightning_t > 0.35 and is_instance_valid(lightning_root):
		lightning_root.queue_free()
		lightning_root = null
	if thunder_delay >= 0.0:
		thunder_delay -= delta
		if thunder_delay < 0.0:
			_play_sfx("thunder")
	if rainbow_timer > 0.0:
		rainbow_timer -= delta
	rainbow_alpha = move_toward(rainbow_alpha,
		0.55 if rainbow_timer > 3.0 else 0.0, delta * 0.25)
	if rainbow_root:
		rainbow_root.visible = rainbow_alpha > 0.01 \
			and not in_shaft \
			and player_pos.length() > radius - 2.0
		if rainbow_root.visible:
			var up2 := up_at(player_pos)
			var fwd := heading - up2 * heading.dot(up2)
			if fwd.length() < 0.01:
				fwd = Vector3.UP.cross(up2)
			fwd = fwd.normalized()
			var right2 := fwd.cross(up2).normalized()
			rainbow_root.transform = Transform3D(
				Basis(right2, up2, -fwd),
				up_at(player_pos) * ground_radius(up_at(player_pos))
					+ fwd * 95.0)
			for m in rainbow_mats:
				var c: Color = (m as StandardMaterial3D).albedo_color
				c.a = rainbow_alpha
				(m as StandardMaterial3D).albedo_color = c
	_apply_wet_look()
	_update_puddles(delta)
	if sun_light:
		sun_light.light_energy = 1.15 * (1.0 - 0.45 * rain_level)
	if world_env:
		world_env.background_color = Color(0.35, 0.62, 0.88).lerp(
			Color(0.42, 0.50, 0.62), rain_level)
		world_env.ambient_light_energy = 0.55 - 0.18 * rain_level
	if rain_mi:
		# no rain underground or inside the through-shaft
		rain_mi.visible = raining and not in_shaft \
			and player_pos.length() > radius - 2.0
		if rain_mi.visible:
			var up := up_at(player_pos)
			var basis := _basis_for(up, 0.0)
			var wind := _wind_at(player_pos)
			var slant := Vector2(wind.dot(basis.x),
				wind.dot(basis.z)) * 2.2
			for i in rain_drops.size():
				var d: Vector3 = rain_drops[i]
				d.y -= delta * 19.0
				d.x += delta * slant.x
				d.z += delta * slant.y
				if d.y < -1.0:
					d.y = 21.0
					d.x = rng.randf_range(-19, 19)
					d.z = rng.randf_range(-19, 19)
				if d.x > 19.0:
					d.x = -19.0
				elif d.x < -19.0:
					d.x = 19.0
				if d.z > 19.0:
					d.z = -19.0
				elif d.z < -19.0:
					d.z = 19.0
				rain_drops[i] = d
				rain_mm.set_instance_transform(i, Transform3D(
					basis, player_pos + basis * d))

func _update_crosshair() -> void:
	if cross_label == null or camera == null:
		return
	var centre := get_viewport().get_visible_rect().size * 0.5
	var origin := camera.project_ray_origin(centre)
	var dir_ray := camera.project_ray_normal(centre)
	var rr := ground_radius(up_at(player_pos))
	var b := origin.dot(dir_ray)
	var c := origin.length_squared() - rr * rr
	var disc := b * b - c
	var col := Color(1, 1, 1, 0.85)
	if disc >= 0.0:
		var t := -b - sqrt(disc)
		if t < 0.0:
			t = -b + sqrt(disc)
		if t >= 0.0 and t <= 9.0 + float(TOOLS[tool_level]["radius"]):
			col = Color(0.45, 1.0, 0.45, 0.95)
		elif t >= 0.0:
			col = Color(1.0, 0.45, 0.4, 0.9)
	cross_label.add_theme_color_override("font_color", col)

func _update_yard_autosell(delta: float) -> void:
	# v0.188: entering the buy-back area sells the bag by itself
	if near_shop() and bag_kg > 0.01:
		yard_sell_t += delta
		if yard_sell_t >= 0.45:
			yard_sell_t = 0.0
			sell_bag()
	else:
		yard_sell_t = 0.0

func _physics_process(delta: float) -> void:
	_update_crosshair()
	_update_yard_autosell(delta)
	_phys_prev_pos = player_pos
	_step_blocked = in_shaft
	quake_t = maxf(0.0, quake_t - delta)
	_update_collapse(delta)
	_update_canopy_wind(delta)
	_update_weather(delta)
	_update_tree_fires(delta)
	_update_motes(delta)
	if in_shaft:
		_update_shaft(delta)
	else:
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
			player_vel = tangent + radial - up * 18.0 * gravity_scale() * delta
			if Input.is_key_pressed(KEY_SPACE) and on_ground:
				player_vel += up * 7.0
				on_ground = false
		# rope ladder in a discovered cave: Space climbs, C descends,
		# holding neither grips in place - never trapped underground
		var rope_cave := near_rope(player_pos)
		var on_rope := not rope_cave.is_empty() and not swimming \
			and (Input.is_key_pressed(KEY_SPACE) or Input.is_key_pressed(KEY_C) \
				or player_pos.length() < cave_ceiling_r(rope_cave))
		_step_blocked = on_rope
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
	# v0.153 footsteps from real tangent travel this frame
	if not in_shaft:
		var moved_v := (player_pos - _phys_prev_pos).slide(
			up_at(player_pos))
		var surf_now := water_surface_r_at(player_pos)
		var wading := surf_now > 0.0 \
			and player_pos.length() < surf_now - 0.05 \
			and not swimming
		_update_footsteps(moved_v.length(),
			moved_v.length() / maxf(delta, 0.001),
			on_ground and not _step_blocked and not swimming,
			wading)
	# fragments: gravity toward centre, land on the sphere, fade out
	for i in range(fragments.size() - 1, -1, -1):
		var f: Dictionary = fragments[i]
		f["t"] = float(f["t"]) + delta
		var node: Node3D = f["node"]
		var fdir := up_at(node.position)
		var vel: Vector3 = f["vel"]
		vel -= fdir * 18.0 * gravity_scale() * delta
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
	_update_tool_swing(delta)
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
	_check_shaft_mouths()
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
	var look := (heading * cos(pitch + recoil_pos * 0.045) + up * sin(pitch + recoil_pos * 0.045)).normalized()
	var eye := player_pos + up * 1.7
	if in_shaft:
		# fixed shaft frame: local up never flips at the centre
		up = shaft_up
		var hs := (-shaft_axis * cos(shaft_yaw)
			+ shaft_side * sin(shaft_yaw)).normalized()
		look = (hs * cos(pitch + recoil_pos * 0.045)
			+ up * sin(pitch + recoil_pos * 0.045)).normalized()
		eye = player_pos + up * 0.35
	if quake_t > 0.0:
		var qt := Time.get_ticks_msec() * 0.001
		eye += (heading * sin(qt * 47.0) + up * cos(qt * 39.0)) \
			* 0.05 * quake_t
	var r := up.cross(-look)
	if r.length() < 0.01:
		r = heading.cross(up)
	r = r.normalized()
	var u := (-look).cross(r).normalized()
	camera.transform = Transform3D(Basis(r, u, -look), eye)
	var pose := _swing_pose(swing_level, swing_time) \
		if swing_time < _swing_total(swing_level) else 0.0
	var arc := float(_swing_spec(swing_level)["arc"])
	hand.rotation_degrees = Vector3(
		-18.0 - pose * arc + recoil_pos * 26.0 + tool_lag.y * 30.0,
		-12.0 + tool_lag.x * 34.0,
		24.0 - pose * arc * 0.32 + recoil_pos * 9.0)
	hand.position = Vector3(0.27 - pose * 0.16 + tool_lag.x * 0.10,
		-0.34 + pose * 0.14 + recoil_pos * 0.05 + bob_offset,
		-1.0 - pose * 0.15 + recoil_pos * 0.06)
	_sync_tool_view()

func _dig_from_screen(screen_pos: Vector2) -> void:
	if in_shaft:
		_queue_swing(Callable(self, "widen_shaft"))
		return
	if descent_built and not core_gate_open \
			and player_pos.distance_to(core_gate_pos()) < 3.2:
		try_open_core_gate()
		return
	if descent_built and inner_wall_hp <= 0 and centre_core_hp > 0 \
			and in_core_road(player_pos) \
			and player_pos.distance_to(centre_core_pos()) < 6.5:
		_queue_swing(Callable(self, "dig_centre_core"))
		return
	if descent_built and centre_core_hp <= 0 and not shaft_open \
			and in_core_road(player_pos) \
			and player_pos.distance_to(shaft_entry_pos()) < 6.5:
		_queue_swing(Callable(self, "dig_shaft"))
		return
	if descent_built and bedrock_hp <= 0 and inner_wall_hp > 0 \
			and in_core_road(player_pos) \
			and player_pos.distance_to(inner_wall_pos()) < 5.5:
		_queue_swing(Callable(self, "dig_inner_wall"))
		return
	if descent_built and bedrock_hp > 0 and in_core_road(player_pos) \
			and player_pos.distance_to(bedrock_pos()) < 5.5:
		_queue_swing(Callable(self, "dig_bedrock"))
		return
	if in_empire_hall(player_pos) and not empire_pass:
		for g in empire_guards:
			if int(g["hp"]) > 0 and (g["node"] as Node3D).global_position.distance_to(player_pos) < 3.4:
				_queue_swing(Callable(self, "hit_guard").bind(g))
				return
	if descent_built and empire_door_hp > 0 \
			and player_pos.distance_to(empire_gate_pos()) < 4.2:
		_queue_swing(Callable(self, "dig_empire_door"))
		return
	for go in gold_ore:
		if not go.get("collected", false) and player_pos.distance_to(
				(go["node"] as Node3D).global_position) < 6.5:
			_queue_swing(Callable(self, "dig_gold_ore").bind(go))
			return
	if descent_built and descent_plug_hp > 0 \
			and player_pos.distance_to(descent_point(DESCENT_PLUG_T)) < 6.5:
		_queue_swing(Callable(self, "dig_descent_plug"))
		return
	if tunnel_built and plug_hp > 0 \
			and player_pos.distance_to(tunnel_point(PLUG_T)) < 6.5:
		_queue_swing(Callable(self, "dig_plug"))
		return
	# v0.188: tap starts the dig, centre crosshair aims it
	var centre := get_viewport().get_visible_rect().size * 0.5
	var origin := camera.project_ray_origin(centre)
	var dir_ray := camera.project_ray_normal(centre)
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
	_queue_swing(Callable(self, "dig_at").bind(hit.normalized()))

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
				if in_shaft:
					shaft_yaw -= rel.x * 0.0032
				else:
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
			if in_shaft:
				shaft_yaw -= rel2.x * 0.0032
			else:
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
	_update_hud()
	check.call("near shop shows sell button", near_shop()
		and shop_btn.visible and shop_btn.text.begins_with("自動売却"))
	var money0 := money
	# v0.181: real finger tap through the viewport GUI, not sell_bag()
	await _test_tap_button(shop_btn)
	_update_hud()
	check.call("touch sell button pays out (money %d, bag %.1f)"
		% [money, bag_kg],
		money == money0 + 340 and bag_kg == 0.0
		and shop_btn.text.contains("袋は空"))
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
	# v0.181: no sheep in the spawn plaza, each in its own pasture
	var nearest_sheep_m := 999.0
	var sheep_homes := {}
	for m in mobs:
		if m["kind"] == "sheep":
			nearest_sheep_m = minf(nearest_sheep_m,
				(m["dir"] as Vector3).angle_to(spawn_dir()) * radius)
			var hd: Vector3 = m.get("home_dir", Vector3.ZERO)
			sheep_homes["%.2f,%.2f,%.2f" % [hd.x, hd.y, hd.z]] = true
	check.call("sheep dispersed from spawn (nearest %.0fm, %d pastures)"
		% [nearest_sheep_m, sheep_homes.size()],
		nearest_sheep_m > 18.0 and sheep_homes.size() >= 5)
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
	# v0.151 gait & gaze: graze head-down still, watch a close
	# player, diagonal trot, villager gaze + blink
	player_pos = -spawn_dir() * ground_radius(-spawn_dir())
	sheep0["state"] = "graze"
	sheep0["timer"] = 99.0
	for i in 60:
		_update_mobs(1.0 / 30.0)
	var shead: Node3D = sheep0["head"]
	check.call("planet sheep grazes head-down still (pitch %.2f)"
		% shead.rotation.x,
		shead.rotation.x > 0.6 and float(sheep0["speed"]) < 0.01)
	var sdir2: Vector3 = sheep0["dir"]
	var near_dir := _dir_at(sdir2, 2.5, 0.0)
	player_pos = near_dir * (ground_radius(near_dir) + 0.05)
	sheep0["look_cool"] = 0.0
	for i in 20:
		_update_mobs(1.0 / 30.0)
	check.call("planet sheep watches close player (state %s yaw %.2f)"
		% [sheep0["state"], shead.rotation.y],
		sheep0["state"] == "look" and shead.rotation.x < 0.2)
	player_pos = -spawn_dir() * ground_radius(-spawn_dir())
	sheep0["state"] = "walk"
	sheep0["timer"] = 99.0
	sheep0["phase"] = 1.2
	_update_mobs(1.0 / 60.0)
	var slegs: Array = sheep0["legs"]
	check.call("planet sheep diagonal trot (%.2f %.2f %.2f %.2f)"
		% [(slegs[0] as Node3D).rotation.x, (slegs[1] as Node3D).rotation.x,
		(slegs[2] as Node3D).rotation.x, (slegs[3] as Node3D).rotation.x],
		(slegs[0] as Node3D).rotation.x * (slegs[3] as Node3D).rotation.x > 0.0
		and (slegs[0] as Node3D).rotation.x * (slegs[1] as Node3D).rotation.x < 0.0)
	# v0.236 planet mob steering: heading into the lake is
	# rejected and the sheep veers to a dry heading instead
	var lake_edge := _dir_at(lake_dir(), -9.0, 0.0)
	var into_lake := (lake_dir() - lake_edge
		* lake_edge.dot(lake_dir())).normalized()
	sheep0["dir"] = lake_edge
	sheep0["heading"] = into_lake
	sheep0.erase("steer_dir")
	sheep0["steer_t"] = 0.0
	var veered := _mob_steer(sheep0, lake_edge, into_lake, 1.0 / 60.0)
	var veer_ang := absf(into_lake.signed_angle_to(veered, lake_edge))
	check.call("v0.236 planet sheep veers from lake (veer %.2f rad, dry %s)"
		% [veer_ang, str(_mob_heading_clear(lake_edge, veered))],
		not _mob_heading_clear(lake_edge, into_lake)
		and veer_ang > 0.3
		and _mob_heading_clear(lake_edge, veered))
	sheep0["state"] = "graze"
	sheep0["timer"] = 99.0
	# villager paused at a stop turns to a nearby player, blinks
	var vdir: Vector3 = vill["dir"]
	vill["route"] = [vdir]
	vill["route_i"] = 0
	vill["timer"] = 0.0
	var vnear := _dir_at(vdir, 3.0, 1.0)
	player_pos = vnear * (ground_radius(vnear) + 0.05)
	for i in 45:
		_update_mobs(1.0 / 30.0)
	var vhead2: Node3D = vill["head"]
	check.call("planet villager gazes at player (yaw %.2f)" % vhead2.rotation.y,
		bool(vill.get("looked_at_player", false))
		and absf(vhead2.rotation.y) > 0.15)
	vill["blink_t"] = 0.01
	_update_mobs(1.0 / 30.0)
	var veye2: Node3D = (vill["eyes"] as Array)[0]
	check.call("planet villager blinks (eye scale %.2f)" % veye2.scale.y,
		veye2.scale.y < 0.5)
	player_pos = spawn_dir() * (ground_radius(spawn_dir()) + 0.05)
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
	# v0.148 through-shaft: planet drill only, gravity to centre,
	# climb out the antipode, re-enter and come back.
	check.call("shaft plug built, sealed (hp %d)" % shaft_hp,
		shaft_plug_node != null and not shaft_open and shaft_hp == 6)
	tool_level = 6
	check.call("plain drill cannot pierce to antipode",
		not dig_shaft() and shaft_hp == 6 and not shaft_open)
	tool_level = 7
	var sdig := 0
	while shaft_hp > 0 and sdig < 10:
		dig_shaft()
		sdig += 1
	check.call("planet drill pierces in 6 (%d), shaft open" % sdig,
		shaft_open and sdig == 6 and shaft_root != null
		and shaft_root.get_child_count() > 20
		and not shaft_plug_node.visible)
	check.call("shaft exit is the antipode (dot %.2f)"
		% shaft_axis.dot(-shaft_axis),
		shaft_axis.dot(-shaft_axis) < -0.99
		and shaft_exit_pos().normalized().dot(shaft_axis) < -0.99)
	# interior gravity: half-way in, half gravity toward centre
	in_shaft = true
	player_pos = shaft_axis * 64.0
	player_vel = Vector3.ZERO
	_update_shaft(0.5, 0.0)
	check.call("shaft gravity fades toward centre (v %.1f)"
		% player_vel.dot(shaft_axis),
		player_vel.dot(shaft_axis) < -3.5
		and player_vel.dot(shaft_axis) > -5.5)
	# float through the centre: crosses, keeps most of its speed
	player_pos = shaft_axis * 2.0
	player_vel = -shaft_axis * 3.0
	for i in 60:
		_update_shaft(1.0 / 60.0, 0.0)
	check.call("floats through centre (s %.1f, v %.1f)"
		% [player_pos.dot(shaft_axis), player_vel.dot(shaft_axis)],
		player_pos.dot(shaft_axis) < -0.5
		and player_vel.dot(shaft_axis) < -2.0
		and heat_at(player_pos) > 0.9)
	# climb the whole way out the far side
	player_pos = shaft_entry - shaft_axis * 2.0
	player_vel = Vector3.ZERO
	var steps := 0
	while in_shaft and steps < 60 * 70:
		_update_shaft(1.0 / 60.0, -1.0)
		steps += 1
	check.call("climbs out the antipode (%d steps)" % steps,
		not in_shaft and shaft_reached_antipode
		and player_pos.normalized().dot(shaft_axis) < -0.98
		and absf(player_pos.length()
			- ground_radius(player_pos.normalized())) < 0.3)
	# walk away, come back to the mouth, re-enter, return trip
	var exit_pos := shaft_exit_pos()
	player_pos = _dir_at(-shaft_axis, 6.0, 0.0) \
		* ground_radius(_dir_at(-shaft_axis, 6.0, 0.0))
	_check_shaft_mouths()
	check.call("far mouth arms after leaving", shaft_mouth_armed
		and not in_shaft)
	player_pos = exit_pos
	_check_shaft_mouths()
	check.call("re-enters far mouth", in_shaft)
	steps = 0
	while in_shaft and steps < 60 * 70:
		_update_shaft(1.0 / 60.0, 1.0)
		steps += 1
	check.call("return trip reaches centre chamber (%d steps)" % steps,
		not in_shaft and in_core_road(player_pos))
	# v0.149 widening: planet drill only, bore + cracks grow
	tool_level = 6
	check.call("plain drill cannot widen shaft",
		not widen_shaft() and shaft_widen_stage == 0)
	tool_level = 7
	in_shaft = true
	player_pos = shaft_axis * 30.0
	var widened := widen_shaft()
	check.call("planet drill widens shaft (r %.1f, cracks %d)"
		% [shaft_radius, crack_count],
		widened and shaft_widen_stage == 1
		and shaft_radius > 2.3 and crack_count > 10
		and quake_t > 0.0)
	while shaft_widen_stage < SHAFT_MAX_STAGE:
		widen_shaft()
	check.call("shaft widens to final stage (r %.1f, cracks %d)"
		% [shaft_radius, crack_count],
		shaft_widen_stage == SHAFT_MAX_STAGE
		and shaft_radius > 6.3 and crack_count > 150)
	player_pos = shaft_axis * 30.0 + shaft_side * 20.0
	player_vel = Vector3.ZERO
	_update_shaft(1.0 / 60.0, 0.0)
	var perp_now := player_pos - shaft_axis * player_pos.dot(shaft_axis)
	check.call("wide bore lets player drift (perp %.1f)" % perp_now.length(),
		perp_now.length() > 5.0
		and perp_now.length() <= shaft_radius - 0.5)
	# v0.150 collapse: final tap splits the planet, gravity fades
	tool_level = 6
	check.call("plain drill cannot split planet",
		not widen_shaft() and collapse_state == 0)
	tool_level = 7
	var chunk0 := Vector3.ZERO
	var split := widen_shaft()
	if not crust_chunks.is_empty():
		chunk0 = (crust_chunks[0]["node"] as Node3D).position
	check.call("planet drill splits planet (chunks %d)" % crust_chunks.size(),
		split and collapse_state == 1 and crust_chunks.size() >= 100
		and gravity_scale() > 0.99)
	for i in 60 * 6:
		_update_collapse(1.0 / 60.0)
	var chunk1 := (crust_chunks[0]["node"] as Node3D).position
	check.call("collapse completes, chunks drift, gravity %.2f"
		% gravity_scale(),
		collapse_state == 2 and gravity_scale() < 0.2
		and chunk1.distance_to(chunk0) > 5.0
		and not start_collapse())
	in_shaft = false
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
	# v0.146 planet tool shapes + mass swing
	var shapes_ok := tool_views.size() == TOOLS.size()
	var part_counts := {}
	for v in tool_views:
		part_counts[(v as Node3D).get_child_count()] = true
	check.call("planet 8 tool shapes (%d kinds of part counts)" % part_counts.size(),
		shapes_ok and part_counts.size() >= 5)
	tool_level = 3
	_sync_tool_view()
	var vis_n := 0
	for v in tool_views:
		if (v as Node3D).visible:
			vis_n += 1
	check.call("only equipped planet tool shows", vis_n == 1
		and (tool_views[3] as Node3D).visible)
	check.call("planet swing lands later when heavy (hammer %.2fs spoon %.2fs)"
		% [_swing_impact_time(3), _swing_impact_time(0)],
		_swing_impact_time(3) > _swing_impact_time(0) + 0.12
		and _swing_total(7) > _swing_total(6)
		and _swing_total(6) > _swing_total(3)
		and _swing_total(3) > _swing_total(0))
	check.call("planet swing winds back then strikes (%.2f -> %.2f)"
		% [_swing_pose(3, 0.18), _swing_pose(3, _swing_impact_time(3))],
		_swing_pose(3, 0.18) < -0.25
		and _swing_pose(3, _swing_impact_time(3)) > 0.95)
	tool_level = 7
	_start_swing()
	for i in 40:
		_update_tool_swing(1.0 / 60.0)
	check.call("planet drill recoil lands at impact (%.1f)" % last_recoil,
		last_recoil > 2.0 and pending_recoil == 0.0)
	# v0.147 impact timing: tap queues, ground breaks at strike
	tool_level = 3
	swing_cooldown = 0.0
	pending_action = Callable()
	var destroyed_before := destroyed
	var qdir := _dir_at(spawn_dir(), 2.0, -2.0)
	var queued := _queue_swing(Callable(self, "dig_at").bind(qdir))
	check.call("planet tap queues instead of digging instantly",
		queued and destroyed == destroyed_before
		and pending_action.is_valid())
	_update_tool_swing(0.1)
	check.call("planet wind-up has not dug yet (hammer)",
		destroyed == destroyed_before)
	var second := _queue_swing(Callable(self, "dig_at").bind(qdir))
	check.call("planet second tap ignored while recovering",
		not second)
	for i in 30:
		_update_tool_swing(1.0 / 60.0)
	check.call("planet dig lands at impact (%d -> %d)"
		% [destroyed_before, destroyed],
		destroyed == destroyed_before + 1
		and not pending_action.is_valid())
	# look lag + walking bob
	tool_level = 3
	prev_heading = heading
	prev_pitch = pitch
	heading = heading.rotated(up_at(player_pos), 0.5)
	for i in 6:
		_update_tool_swing(1.0 / 60.0)
	var lag_peak := tool_lag.length()
	for i in 120:
		_update_tool_swing(1.0 / 60.0)
	check.call("planet tool lags view turn then settles (%.3f -> %.3f)"
		% [lag_peak, tool_lag.length()],
		lag_peak > 0.02 and tool_lag.length() < lag_peak * 0.5)
	var bob_before := bob_phase
	on_ground = true
	swimming = false
	prev_player_pos = player_pos
	for i in 30:
		player_pos += heading * 0.08
		_update_tool_swing(1.0 / 60.0)
	check.call("planet hand bobs while walking (%.2f -> %.2f)"
		% [bob_before, bob_phase], bob_phase > bob_before + 0.5)
	tool_level = 0
	swing_time = 99.0
	swing_cooldown = 0.0
	# v0.152 airborne fines: dry dig raises dust, wet bed none,
	# wind carries it downwind, cap holds
	for m in motes:
		(m["node"] as Node3D).queue_free()
	motes.clear()
	var dust_dir := _dir_at(spawn_dir(), -3.0, -3.0)
	dig_at(dust_dir)
	var dry_motes := motes.size()
	check.call("planet dry dig raises dust (%d motes, %s)"
		% [dry_motes, _surface_material(dust_dir)], dry_motes >= 3)
	# track one named mote (motes[0] changes identity as short-lived
	# motes expire, which made this check flaky) in a steady wind
	wind_strength = 1.0
	var tracked: Dictionary = motes[0]
	tracked["life"] = 5.0
	var tracked_node := tracked["node"] as Node3D
	var mote0 := tracked_node.position
	var wind_v := _wind_at(mote0)
	for i in 60:
		_update_motes(1.0 / 60.0)
	var drift := (tracked_node.position - mote0).dot(wind_v.normalized())
	check.call("planet dust drifts downwind (%.2fm)" % drift,
		drift > 0.15)
	for m in motes:
		(m["node"] as Node3D).queue_free()
	motes.clear()
	tool_level = 2
	dig_at(lake_dir())
	check.call("planet underwater dig raises no dust (%d)"
		% motes.size(), motes.is_empty()
		and _surface_material(lake_dir()) == "mud")
	tool_level = 0
	_spawn_motes(spawn_dir() * (radius + 1.0), spawn_dir(),
		Color(0.6, 0.5, 0.4), 400, 0.8, 0.16, 0.17)
	check.call("planet dust capped (%d)" % motes.size(),
		motes.size() == 300)
	for m in motes:
		(m["node"] as Node3D).queue_free()
	motes.clear()
	# v0.153 material sounds: voices exist, steps pace by stride
	# and material, silence in air/swim, dig voices per material
	var voices_ok := sfx_streams.size() == 14
	for kind in sfx_streams:
		voices_ok = voices_ok and (sfx_streams[kind] as AudioStreamWAV).data.size() > 4000
	check.call("planet material voices synthesized (%d)" % sfx_streams.size(),
		voices_ok)
	player_pos = spawn_dir() * (ground_radius(spawn_dir()) + 0.05)
	step_accum = 0.0
	var steps_before := 0
	for k in step_counts:
		steps_before += int(step_counts[k])
	for i in 30:
		_update_footsteps(0.12, 7.0, true, false)  # 3.6 m of walking
	var steps_after := 0
	for k in step_counts:
		steps_after += int(step_counts[k])
	check.call("planet stride paces footsteps (%d in 3.6m, %s)"
		% [steps_after - steps_before, foot_material],
		steps_after - steps_before >= 1
		and steps_after - steps_before <= 3)
	for i in 30:
		_update_footsteps(0.12, 7.0, false, false)  # airborne
	var steps_air := 0
	for k in step_counts:
		steps_air += int(step_counts[k])
	check.call("planet no footsteps in the air", steps_air == steps_after)
	_update_footsteps(3.0, 6.0, true, true)  # wading stride
	check.call("planet wading splashes (%s)" % foot_material,
		foot_material == "water"
		and int(step_counts.get("water", 0)) >= 1)
	var dig_before := int(dig_counts.get("mud", 0))
	tool_level = 2
	dig_at(lake_dir())
	check.call("planet wet bed dig squelches (mud %d)"
		% int(dig_counts.get("mud", 0)),
		int(dig_counts.get("mud", 0)) == dig_before + 1)
	tool_level = 0
	check.call("planet underground floor is rock underfoot",
		_foot_material_at(spawn_dir() * (radius - 10.0)) == "rock")
	# v0.154 rain + wet ground: falls to centre, none underground,
	# soaks/lingers/dries, mud underfoot, dust suppressed, darkens
	var saved_raining := raining
	var saved_wet := ground_wetness
	var saved_timer := weather_timer
	weather_timer = 999.0
	player_pos = spawn_dir() * (ground_radius(spawn_dir()) + 0.05)
	raining = true
	rain_level = 1.0
	rain_drops[0] = Vector3(0, 10, 0)
	_update_weather(0.5)
	check.call("planet rain falls toward centre (y %.1f)" % (rain_drops[0] as Vector3).y,
		rain_mi.visible and (rain_drops[0] as Vector3).y < 2.0)
	player_pos = spawn_dir() * (radius - 10.0)
	_update_weather(0.01)
	check.call("planet no rain underground", not rain_mi.visible)
	player_pos = spawn_dir() * (ground_radius(spawn_dir()) + 0.05)
	ground_wetness = 0.0
	_update_weather(12.0)
	var soaked := ground_wetness
	raining = false
	rain_level = 0.0
	_update_weather(12.0)
	var lingered := ground_wetness
	_update_weather(400.0)
	check.call("planet wetness soaks lingers dries (%.2f %.2f %.2f)"
		% [soaked, lingered, ground_wetness],
		soaked > 0.4 and lingered > 0.2 and ground_wetness < 0.05)
	ground_wetness = 1.0
	_apply_wet_look()
	check.call("planet wet ground mud + dark (foot %s alb %.2f)"
		% [_foot_material_at(player_pos), terrain_mat.albedo_color.r],
		_foot_material_at(player_pos) == "mud"
		and terrain_mat.albedo_color.r < 0.8
		and terrain_mat.roughness < 0.6)
	for m in motes:
		(m["node"] as Node3D).queue_free()
	motes.clear()
	_dig_dust(_dir_at(spawn_dir(), -6.0, -6.0), TOOLS[2])
	var wet_motes := motes.size()
	ground_wetness = 0.0
	for m in motes:
		(m["node"] as Node3D).queue_free()
	motes.clear()
	_dig_dust(_dir_at(spawn_dir(), -6.0, -6.0), TOOLS[2])
	check.call("planet wet dig dust suppressed (%d vs %d)"
		% [wet_motes, motes.size()], wet_motes < motes.size())
	for m in motes:
		(m["node"] as Node3D).queue_free()
	motes.clear()
	# v0.155 thunderstorm + rainbow: bolt lands on the surface and
	# scorches, thunder delay follows distance, no bolts underground,
	# rainbow rises after rain over soaked ground and fades
	var bolts_before := lightning_count
	var dents_before := dents.size()
	player_pos = spawn_dir() * (ground_radius(spawn_dir()) + 0.05)
	_strike_lightning(_dir_at(spawn_dir(), 20.0, 0.0))
	check.call("planet lightning scorches surface (bolts %d dents %d delay %.3f)"
		% [lightning_count, dents.size(), thunder_delay],
		lightning_count == bolts_before + 1
		and dents.size() == dents_before + 1
		and thunder_delay > 0.03 and thunder_delay < 0.2
		and is_instance_valid(lightning_root))
	var thunder_before := int(sfx_counts.get("thunder", 0))
	raining = false
	_update_weather(1.0)
	check.call("planet thunder rumbles after delay (%d)"
		% int(sfx_counts.get("thunder", 0)),
		int(sfx_counts.get("thunder", 0)) == thunder_before + 1
		and lightning_root == null)
	raining = true
	lightning_timer = 0.01
	player_pos = spawn_dir() * (radius - 10.0)
	_update_weather(0.5)
	check.call("planet no lightning underground",
		lightning_count == bolts_before + 1)
	player_pos = spawn_dir() * (ground_radius(spawn_dir()) + 0.05)
	ground_wetness = 0.8
	_set_rain(false)
	for i in 30:
		_update_weather(1.0 / 30.0)
	check.call("planet rainbow after storm (timer %.0f alpha %.2f)"
		% [rainbow_timer, rainbow_alpha],
		rainbow_timer > 40.0 and rainbow_alpha > 0.2
		and rainbow_root.visible and rainbow_mats.size() == 6)
	rainbow_timer = 0.0
	for i in 90:
		_update_weather(1.0 / 30.0)
	check.call("planet rainbow fades (alpha %.2f)" % rainbow_alpha,
		rainbow_alpha < 0.01 and not rainbow_root.visible)
	# v0.156 puddles: none on dry ground, fill only when the
	# soil is saturated, rain rings while it rains, shrink dry
	ground_wetness = 0.0
	rain_level = 0.0
	_update_puddles(0.0)
	var dry_visible := 0
	for pd in puddles:
		if (pd["node"] as MeshInstance3D).visible:
			dry_visible += 1
	check.call("planet no puddles on dry ground (%d spots %d vis)"
		% [puddles.size(), dry_visible],
		puddles.size() >= 6 and dry_visible == 0
		and puddle_fill < 0.01)
	ground_wetness = 0.4
	for i in 60:
		_update_puddles(1.0 / 30.0)
	check.call("planet puddles wait for saturation (fill %.2f)"
		% puddle_fill, puddle_fill < 0.01)
	ground_wetness = 1.0
	rain_level = 1.0
	for i in 600:
		_update_puddles(1.0 / 30.0)
	var wet_visible := 0
	var rings_visible := 0
	for pd in puddles:
		if (pd["node"] as MeshInstance3D).visible:
			wet_visible += 1
		if (pd["ring"] as MeshInstance3D).visible:
			rings_visible += 1
	check.call("planet puddles fill + rain rings (fill %.2f vis %d rings %d)"
		% [puddle_fill, wet_visible, rings_visible],
		puddle_fill > 0.95 and wet_visible == puddles.size()
		and rings_visible == puddles.size())
	ground_wetness = 0.0
	rain_level = 0.0
	for i in 1200:
		_update_puddles(1.0 / 30.0)
	check.call("planet puddles shrink as ground dries (fill %.2f)"
		% puddle_fill, puddle_fill < 0.01)
	# v0.157 tree fire: ignite, spread, char; rain douses;
	# soaked ground never catches from lightning
	var fire_saved_rain := rain_level
	rain_level = 0.0
	ground_wetness = 0.1
	var alive: Array = []
	for rec in planet_trees:
		if rec["state"] == 0:
			alive.append(rec)
	check.call("planet trees recorded (%d)" % planet_trees.size(),
		planet_trees.size() >= 8 and alive.size() >= 3)
	var ign0 := trees_ignited
	var lit_ok: bool = alive.size() > 0 and _ignite_tree(alive[0])
	check.call("planet tree ignites with flames+light",
		lit_ok and trees_ignited == ign0 + 1
		and is_instance_valid(alive[0]["flames"])
		and is_instance_valid(alive[0]["light"]))
	for i in 200:
		_update_tree_fires(1.0 / 30.0)
	var burning_now := 0
	for rec in planet_trees:
		if rec["state"] == 1:
			burning_now += 1
	check.call("planet fire spreads or burns on (burning %d ignited %d)"
		% [burning_now, trees_ignited],
		burning_now >= 1 and float(alive[0]["t"]) > 4.0)
	var char0 := trees_charred
	for i in 900:
		_update_tree_fires(1.0 / 30.0)
	check.call("planet trees burn to charred stumps (charred %d)"
		% trees_charred,
		trees_charred > char0 and alive[0]["state"] == 2
		and not (alive[0]["canopy"] as MeshInstance3D).visible)
	var alive2: Array = []
	for rec in planet_trees:
		if rec["state"] == 0:
			alive2.append(rec)
	var douse_ok := false
	if alive2.size() > 0:
		_ignite_tree(alive2[0])
		rain_level = 1.0
		var doused0 := fires_doused
		for i in 90:
			_update_tree_fires(1.0 / 30.0)
		douse_ok = fires_doused > doused0 and alive2[0]["state"] == 0
	check.call("planet rain douses tree fire", douse_ok)
	rain_level = fire_saved_rain
	raining = saved_raining
	rain_level = 1.0 if raining else 0.0
	ground_wetness = saved_wet
	weather_timer = saved_timer
	_update_weather(0.0)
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
		"planetdust":
			# v0.152: shovel dig, dust puff expanded and drifting
			tool_level = 2
			var dd := _dir_at(spawn_dir(), 0.4, 1.8)
			dig_at(dd)
			for i in 14:
				_update_motes(1.0 / 30.0)
			pitch = -0.72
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
		"planetgaze":
			# v0.151: sheep watching the player + villager gaze
			var gsheep: Dictionary = mobs[0]
			var gsdir: Vector3 = gsheep["dir"]
			var gcam := _dir_at(gsdir, 3.0, 0.8)
			player_pos = gcam * (ground_radius(gcam) + 0.05)
			# face the sheep three-quarters toward the camera so
			# the watching head and eyes read in the shot
			var gface: Vector3 = gcam - gsdir * gsdir.dot(gcam)
			gsheep["heading"] = gface.normalized().rotated(gsdir, 0.5)
			gsheep["state"] = "graze"
			gsheep["look_cool"] = 0.0
			for i in 25:
				_update_mobs(1.0 / 30.0)
			var gtoward: Vector3 = gsdir - gcam * gcam.dot(gsdir)
			heading = gtoward.normalized()
			pitch = -0.20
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
		"planetshaft", "planetshaftmid", "planetantipode", "planetcracks", "planetshaftwide", "planetcollapse":
			_open_cave(caves[1])
			empire_door_hp = 0
			if empire_door_node:
				empire_door_node.visible = false
			empire_pass = true
			try_open_core_gate()
			if core_gate_node:
				core_gate_node.position.y = -3.2
			bedrock_hp = 0
			if bedrock_node:
				bedrock_node.visible = false
			inner_wall_hp = 0
			if inner_wall_node:
				inner_wall_node.visible = false
			centre_core_hp = 0
			if centre_core_node:
				centre_core_node.visible = false
			if centre_crystal_node:
				centre_crystal_node.visible = false
			centre_crystal_taken = true
			tool_level = 7
			while shaft_hp > 0:
				dig_shaft()
			for f13 in fragments:
				(f13["node"] as Node3D).queue_free()
			fragments.clear()
			if place == "planetcollapse":
				while shaft_widen_stage < SHAFT_MAX_STAGE:
					widen_shaft()
				widen_shaft()
				for ci in 60 * 3:
					_update_collapse(1.0 / 60.0)
				quake_t = 0.0
				var exit_dir3 := -shaft_axis
				var pd15 := _dir_at(exit_dir3, 20.0, 8.0)
				player_pos = pd15 * (ground_radius(pd15) + 0.05)
				var toward15: Vector3 = exit_dir3 \
					- pd15 * pd15.dot(exit_dir3)
				heading = toward15.normalized()
				pitch = -0.05
			elif place in ["planetcracks", "planetshaftwide"]:
				for wi in 4:
					widen_shaft()
				quake_t = 0.0
				for f14 in fragments:
					(f14["node"] as Node3D).queue_free()
				fragments.clear()
				if place == "planetshaftwide":
					in_shaft = true
					player_pos = shaft_axis * 30.0 + shaft_side * 2.0
					shaft_yaw = 0.12
					pitch = 0.0
				else:
					var exit_dir2 := -shaft_axis
					var pd14 := _dir_at(exit_dir2, 16.0, 6.0)
					player_pos = pd14 * (ground_radius(pd14) + 0.05)
					var toward14: Vector3 = exit_dir2 \
						- pd14 * pd14.dot(exit_dir2)
					heading = toward14.normalized()
					pitch = -0.38
			elif place == "planetshaft":
				var axes13 := chamber_axes()
				player_pos = descent_point(1.0) + axes13[0] * -26.2 \
					+ axes13[2] * 7.9 + axes13[1] * -11.2
				heading = (-axes13[0]).normalized()
				pitch = -0.06
			elif place == "planetshaftmid":
				in_shaft = true
				player_pos = shaft_axis * 30.0
				shaft_yaw = 0.12
				pitch = 0.0
			else:
				var exit_dir := -shaft_axis
				var pd13 := _dir_at(exit_dir, 7.0, 2.0)
				player_pos = pd13 * (ground_radius(pd13) + 0.05)
				var toward13: Vector3 = exit_dir \
					- pd13 * pd13.dot(exit_dir)
				heading = toward13.normalized()
				pitch = -0.42
			_update_underwater(0.01)
		"planettool", "planetdrill":
			tool_level = 3 if place == "planettool" else 7
			pitch = -0.12
			_start_swing()
			swing_time = _swing_impact_time(tool_level) * 0.55
		"planetwindup":
			# hammer hauled back, ground not yet broken
			tool_level = 3
			pitch = -0.55
			_queue_swing(Callable(self, "dig_at").bind(
				_dir_at(spawn_dir(), 0.0, 2.2)))
			swing_time = _swing_impact_time(3) * 0.6
		"planetimpact":
			# same tap stepped past the strike: crater + fragments
			tool_level = 3
			pitch = -0.85
			_queue_swing(Callable(self, "dig_at").bind(
				_dir_at(spawn_dir(), 0.0, 2.2)))
			for i in 40:
				_update_tool_swing(1.0 / 60.0)
		"planetstorm":
			# v0.155: bolt in view over spawn in the rain
			raining = true
			rain_level = 1.0
			ground_wetness = 0.85
			pitch = 0.18
			_strike_lightning(_dir_at(spawn_dir(), 2.0, 24.0))
			for i in 6:
				_update_weather(1.0 / 60.0)
		"planetrainbow":
			# v0.155: arc ahead over soaked ground after the storm
			raining = false
			rain_level = 0.0
			ground_wetness = 0.8
			rainbow_timer = 45.0
			pitch = 0.22
			for i in 90:
				_update_weather(1.0 / 30.0)
		"planetfire":
			# v0.157: nearest tree ablaze ahead of spawn
			raining = false
			rain_level = 0.0
			ground_wetness = 0.1
			var best: Dictionary = {}
			var best_d := 1e9
			for rec in planet_trees:
				var dd: float = (rec["dir"] as Vector3).angle_to(spawn_dir()) * radius
				if rec["state"] == 0 and dd < best_d:
					best_d = dd
					best = rec
			if not best.is_empty():
				_ignite_tree(best)
				var toward: Vector3 = (best["dir"] as Vector3) \
					- spawn_dir() * spawn_dir().dot(best["dir"])
				heading = toward.normalized()
				for i in 240:
					_update_tree_fires(1.0 / 30.0)
			pitch = 0.05
		"planetpuddle":
			# v0.156: saturated ground, puddles mirroring the sky
			raining = false
			rain_level = 0.0
			ground_wetness = 1.0
			puddle_fill = 1.0
			pitch = -0.42
			_update_puddles(0.0)
		"planetrain":
			# v0.154: shower over spawn, soaked dark ground
			raining = true
			rain_level = 1.0
			ground_wetness = 0.85
			pitch = -0.28
			for i in 30:
				_update_weather(1.0 / 30.0)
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
