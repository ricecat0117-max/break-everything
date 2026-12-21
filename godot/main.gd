extends Node3D
## v0.179 scenery stage 10: the village pond shore is a
## purchasable upgrade (\u00a518,000) - a ring of thick stone
## slabs around the water (walkable, bucket reach kept),
## benches facing the pond, flower beds, planter trees and
## three real street lamps on completion. Tall pieces keep
## off the ring; the plot sign stands north-west, clear of the yard.
## v0.178 scenery stage 9: the housing lane in front of the
## house and inn (x -22..-4, z~4.5) is a purchasable upgrade
## (¥17,000) - thick stone paving sunk into the slope, hedges
## and a bench on the south side, flower beds and planter
## trees in front of the houses, three real street lamps on
## completion. The lane centre stays tall-free to walk; the
## plot sign stands south of the lane, clear of the house.
## v0.178 scenery stage 8: the north gate road along the
## inside of the north fence (castle to the NE turn) is a
## purchasable upgrade (¥16,000) - stone paving, hedges by
## the fence, flower beds, a bench, planter trees and three
## real street lamps on completion. Tall pieces keep off
## the guard's north route band (z~-21); the plot sign
## stands at the east turn, clear of the hill garden.
## v0.176 scenery stage 7: the east gate road from the koban
## to the east gate is a purchasable upgrade (¥15,000) - stone
## paving to the gate threshold, hedges, flower beds, benches,
## planter trees and three real street lamps on completion.
## The guard's east/north route corridor (x~32.5) and the gate
## approach stay clear of tall pieces; the plot sign stands
## south of the gate approach, readable from the road.
## v0.175 scenery stage 6: the south road from the plaza to
## the south gate is a purchasable upgrade (¥14,000) - stone
## paving to the gate threshold, hedges, flower beds, benches,
## planter trees and three real street lamps on completion.
## The guard patrol band (z~33) and the spawn point stay
## clear: hedges/benches/trees sit north of the patrol line,
## the plot sign stands by the gate so no build button pops
## up at spawn. All real blocks; the road stays walkable.
## v0.174 guard damage + repair: monsters that get within
## reach maul the defence robot (they target it when close).
## Durability falls with sparks; under half it smokes, at zero
## it breaks down where it stands - head drooped, lamp flashing,
## no patrol, no water gun. Beside it the player can pay a
## repair fee scaled to the damage; repair takes seconds with
## sparks while durability climbs back, then patrol resumes.
## The Lv2 armour now also halves monster damage.
## v0.173 drone helper (user proposal 2026-12-21): after the
## large-hopper/solar upgrade, a second upgrade (\u00a516,000)
## fits four rotor arms with guard rings and a belly cable
## claw. The helper then flies at about 4 m over walls, holes
## and water, hovers and winches pieces up on the cable -
## including pieces in the pond and on roofs the tracked
## machine could not reach - and lands at the dock to dump
## and charge. Flight is faster (about 4.4 m/s) but drains
## the battery much faster, so the solar panel still matters.
## v0.172 north-front defence (user proposal 2026-12-21): the
## equipment shop sells a fourth guard upgrade, the north-gate
## sensor + patrol expansion (\u00a514,000, second sensor mast +
## dish on the other side of the head). The guard then also
## answers slimes coming from the north: it routes east
## and north inside the fences, then west to inside the north
## fence, sprays through/over the fence line, and routes back
## south afterwards. South/east still win by distance; finite
## water/battery mean a north trip leaves the south thin.
## v0.171 scenery stage 5: a small hill garden east of the
## houses (\u00a513,000) - terraced grass/soil mound the player
## climbs by stone treads, picket fence with a gate gap, flower
## beds, vegetable rows, bench + planter tree on top, one real
## street lamp at the gate on completion. All real blocks.
## v0.170 total-inspection round (user 2026-12-21, every 0.010
## before the batched push): full island+planet scenario suites
## and a 405x720 shot set (spawn/spoon/wallhole/blocktop/
## downdig/guide/sheep/underwater/cavern/raid/plaza). Found and
## fixed: fragment cull timers captured the piece node itself,
## so every piece collected into the bag (freed) made its
## 24-36s/90s timer lambda error when it fired - 701 errors in
## one selftest run. Timers now capture a WeakRef. Known from
## shots: guide destination shots sit inside the yard sign
## (ring not legible in that framing), sheep wool still
## straw-like up close, spoon fragments read as flat plates.
## v0.169 east-front defence (user proposal 2026-12-21): the
## equipment shop sells a third guard upgrade, the east-gate
## sensor + patrol expansion (\u00a512,000, visible sensor mast and
## dish). The guard then also answers goblins coming from the
## east: it drives the inside route along the south fence and
## up the east side to the east gate, sprays through/over the
## fence line, and routes back to the south patrol afterwards.
## South monsters still win by distance; water/battery limits
## and dock refills are unchanged, so the east trip can leave
## the south thin - walls and the player still matter.
## v0.168 helper robot upgrade (user proposal 2026-12-21):
## beside the owned robot a context shop button sells the
## large hopper + solar panel for \u00a59,000 - capacity
## 600 -> 1,200 kg, battery drain halved while driving and
## picking up, visible side hopper boxes, taller rear wall
## and a tilted solar panel over the hopper. Label and HUD
## show the new capacity; full-load return uses it too.
## v0.167 scenery stage 4: the north road from the plaza to the
## houses/ruins is a purchasable upgrade (\u00a512,000) - stone
## paving, hedges, flower beds, benches, planter trees and
## three real street lamps on completion. All real blocks;
## the road stays walkable and digging beside it still works.
## v0.166 equipment shop (user proposal 2026-12-21): a new
## building plot in the SE machine district (\u00a518,000, villager-built
## in 3 stages, real breakable blocks). Once built it sells
## guard equipment in order: Lv1 high-pressure nozzle
## (\u00a59,000, twin visible barrels, faster/stronger/longer
## spray) then Lv2 big tank + armour (\u00a514,000, visible side
## tanks and plates, half water use, longer patrols). Buying
## needs the guard itself; parts appear on the machine.
## v0.165 defence robot mk1 (user proposal 2026-12-21): a
## \u00a515,000 guard unit displayed by the south gate. Bought, it
## patrols inside the south fence line, drives to slimes/goblins
## approaching from the south and pushes them back with a water
## gun (real knockback + 1 damage per 0.9 s shot, blue spray).
## Water tank and battery are finite: low on either it returns
## to its dock to refill/charge, so walls and the player still
## matter. East/north fronts and the equipment shop are next.
## Also fixes the island DEBUG label stuck at v0.162.
## v0.164 scenery stage 3: the west road to the market/pond
## district is a purchasable upgrade (\u00a511,000) - stone paving
## square to the road, hedges and flower beds, benches and
## planter trees, and three real street lamps (waterwheel-fed,
## breakable poles) added on completion so the road is lit at
## night. All real blocks; the road stays walkable.
## v0.163 scenery stage 2: the east road from the plaza toward
## the koban is a purchasable shopping-street upgrade (¥10,000).
## A villager lays checkerboard stone paving rotated to follow
## the road (rotation survives break/rebuild), then flower beds
## and benches on the south side, then planter street trees on
## the north side. All real blocks; the road stays walkable.
## v0.162 plaza scenery upgrade stage 1 (user report 2026-12-21:
## the village looks rough). The open plaza in front of spawn is
## now a purchasable town plot (¥8,000, sign on its east edge):
## a villager builds it in three stages - checkerboard stone
## paving with a terracotta border, then flower beds and benches,
## then planter street trees and a low south fence. Everything is
## real blocks: breakable, rubble-sellable, villager-rebuilt
## (tree canopies ride on their trunk block and return on rebuild).
## Roads through the plaza stay open; spawn view stays clear.
## v0.161 helper robot (user proposal + price plan 2026-12-21):
## a ¥12,000 tracked partner at the buy-back yard. It drives to
## nearby rubble, picks pieces into its 600 kg hopper with its
## arm, hauls a full load back to the yard dock, dumps and sells
## it (money + popup), charges there and goes out again. Modes
## collect / follow / wait cycle from a context button shown
## only beside it; overhead label shows load, battery and mode.
## It steers around walls, steep steps, holes and water, slows
## under load, and heads home on low battery. Island only;
## planet version marker only.
## v0.160 total-inspection round (user 2026-12-21): scenario
## part 3 chains tree felling, town building, night defence and
## cave rope climb end to end before the batched push; parts 1-2
## (wall/footing/guide, walk/jump/dig/swim/vehicle) still run.
## v0.158 wall damage + block footing (user report 2026-12-21):
## a spoon no longer shatters a whole wall - hits dent, crack and
## chip one block, a small hole opens after several hits, and the
## rest of the wall stays until it loses support. Stronger tools
## damage more blocks at once. Standing/walking/jumping on rigid
## blocks is stabilised (step assist, floor snap, coyote + jump
## buffer, rubble no longer collides with the player), and digging
## straight down sinks smoothly instead of bouncing on fragments.
## v0.157 planet tree fire (see planet.gd); v0.156 planet puddles (island v0.139 ported to the
## sphere); island unchanged except version.
## v0.155 planet thunderstorm + rainbow (island v0.043 ported
## to the sphere); island unchanged except version.
## v0.154 planet rain + wet ground (island v0.041/v0.139 ported
## to the sphere); island unchanged except version.
## v0.153 planet material sounds (island v0.141 ported to
## the sphere); island unchanged except version.
## v0.152 planet airborne fines (island v0.142 dust ported to
## the sphere); island unchanged except version.
## v0.151 planet sheep/villager gait & gaze (island v0.143
## ported to the sphere); island unchanged except version.
## v0.150 planet collapse: final planet-drill tap splits the
## planet - crust chunks drift off, gravity fades to 15%.
## v0.149 planet breaking stage: planet drill widens the
## through-shaft in 6 stages; cracks run over the surface.
## v0.148 planet through-shaft: planet drill pierces past the
## centre core to the antipode; interior gravity to the centre.
## v0.147 planet impact timing + look lag / walking bob.
## v0.146 planet tool shapes + weight ported (8 tools, mass
## swing, recoil); island unchanged except version marker.
## v0.145 tool shapes: every tool now looks like itself in hand -
## kids' plastic scoop, iron shovel with D-grip, sledge hammer,
## dynamite bundle with fuse, hydraulic breaker with chisel,
## planet drill with spiral bit - instead of a scaled-up spoon.
## v0.144 tool weight (realism pillar): a swing is no longer the
## same 0.31 s sine for every tool. Each tool has a mass: the
## spoon flicks (short wind-up, quick strike, fast recovery), the
## hammer and breaker haul back, accelerate down, land with a
## recoil kick through the hand and camera, and take their time
## coming back. The dig itself now lands when the strike does -
## the ray is captured at the tap, so turning during the wind-up
## does not move the hit - and a miss follows through with almost
## no recoil while a solid hit bounces back. Walking bob and
## look-lag also follow the mass: heavy tools trail the view and
## settle with a spring overshoot. Island only; planet tool view
## keeps the old swing for now.
## v0.143 living gait & gaze (realism pillar): sheep no longer pace
## in lockstep forever. They walk with a diagonal trot tied to
## their speed, stop to graze with the head down nibbling, flick
## an ear, and lift their heads to watch the player who comes
## close (stepping away if he crowds them). Villagers' heads turn
## to their work, to the player when idle nearby, and they blink;
## walk swing and body bob follow actual speed, so fleeing,
## hauling and strolling read differently. Island only for now;
## planet sheep keep the v0.134 coat without the new behaviour.
## v0.142 airborne fines (realism pillar): the fine fraction of
## what you break now hangs in the air and behaves like its
## material. Digging dry soil/sand/rock/snow raises a dust puff
## coloured by the ground material (v0.141 rules) that expands,
## drags to a stop and drifts downwind; rain-soaked ground and
## mud barely dust at all - wet soil clumps instead. Chopping
## sprays pale sawdust from the notch and shakes leaf flakes out
## of the canopy that flutter, sway and ride the wind down;
## a felled tree lands in a ring of dust and leaves. Running on
## dry dirt or sand kicks small puffs at your heels, grass and
## wet ground do not. Broken blocks shed a little dust of their
## own colour. The coarse pieces are still the real rubble; this
## is only the fines that were missing between them.
## v0.141 material sounds (realism pillar): footsteps and digging
## now sound like the ground they touch. The material is read from
## the same rules that colour the terrain (coast sand, snowline,
## cliff/gravel rock, dirt patches, wet mud by the water, grass),
## so what you see is what you hear. Grass swishes, sand hisses,
## rock clicks hard, snow crunches, mud squelches - and ground
## soaked by rain (v0.139) turns grass/dirt steps to squelch and
## lowers the dig pitch, while wading splashes. Stride length and
## loudness follow actual speed; no steps while swimming, climbing
## or riding.
## ぜんぶ壊せる！ Godot版
## v0.140 text audit (user report 2026-12-20): the food stalls
## are gone as a system - no stall names, prices, buy button,
## festival-food hotbar slot or favorite-food sharing. The west
## pavilions stay as plain textless background buildings (real
## breakable counters, lanterns at night, villagers gather,
## fireworks still launch from breakable tubes). Every sign was
## audited: text remains only where it names a real result -
## buy, sell, build, dig, ride, a consequence. Decorative name
## boards (scale, lighthouse, underground empire, planet lake)
## were removed. The village fund is now fed only by exports,
## and its sign says so.
## v0.139 wet ground (realism pillar): rain soaks the island.
## Wetness is a real state that builds while it rains and lingers
## after the shower (drying faster in daylight), so the ground
## stays dark and glossy under the rainbow. Soil and sand drink
## deepest and darken most, grass less, rock and snow least.
## Puddle sites are baked per vertex from the real terrain -
## flat hollows (a dug scoop counts) hold standing water once
## the ground is saturated, mirroring the sky, stippled by rain
## rings only while it actually rains, shrinking as it dries.
## v0.138 living water (realism pillar): the sea is no longer a
## flat sheet. Directional waves travel with the same wind field
## that bends the grass (stronger and faster in rain), flatten
## and break into moving foam bands over the shallows, and the
## waterline itself laps up the beach and retreats along the
## real uphill direction baked per vertex. Shallow water turns
## turquoise, crests catch light, rain stipples the surface with
## expanding rings and wading leaves a ripple ring around the
## player. The river ribbon ripples downstream along its real
## flow direction. Same waves + shore foam on the planet sea.
## v0.137 tree felling (realism pillar): tapping a trunk wounds it -
## a pale fresh-wood notch grows with each hit, bark chips and leaves
## fly as real rubble, and the whole tree sways on a spring and
## settles. Chop through and it creaks over away from you, leaves
## scattering as it falls; the fallen trunk, branches and leaf piles
## break into wood rubble the bag collects, leaving a stump that
## sprouts back. Dynamite and better blast trees over too.
## v0.136 living wind (realism pillar): one wind field veers and
## gusts over time and strengthens with rain. Grass, reeds, flower
## stems/heads, ferns and clover bend in a travelling gust wave
## (root fixed, tip free); tree canopies and conifers sway so their
## shadows move; clouds drift with the wind and rain slants with
## it. Plants near the player are pushed aside by contact and
## spring back as he passes. Same canopy sway on the planet trees.
## v0.134 sheep wool rebuilt (user report 2026-12-20: the wool was
## just round balls stuck on, not fluffy). The coat is now layered
## curl tufts: each tuft is nine tapered, twisting ribbon strands
## that curl over, dark warm roots to cream tips, instanced in two
## layers (short dark undercoat, longer irregular outer coat) so
## the silhouette is uneven, never a row of spheres. A shader
## bends each strand by its flexibility (root fixed, tip free):
## wind gusts travel across the coat, and a per-sheep spring lag
## makes the wool trail behind walking, bouncing, flying and
## being bumped by the player. Face, ears, legs and hooves stay
## clear of the coat. Same coat on the planet sheep.
## Smooth heightfield terrain, Jolt rigid-body fragments that pile up,
## destructible houses, wandering mobs, money and tool upgrades.

const WORLD := 192.0          # terrain size (m)
# v0.072 emergency fix: the spoon dent was huge and straight-edged
# because the heightfield cell was 1 m and digging had a 0.95 m radius
# floor. The heightfield is now 0.125 m per cell (GRID 1536), built
# as 16 m chunks: fine (step 1) near the player, coarse (step 8 = 1 m)
# far away, so a spoon-sized elliptical scoop is real geometry
# without rendering 2.4M vertices everywhere.
const GRID := 1536             # heightmap resolution (0.125 m cells)
const BASE_GRID := 192         # analytic world shape, upsampled x8
const CHUNK := 128             # heightfield cells per terrain chunk
const CHUNKS := GRID / CHUNK   # 12 x 12 chunks of 16 m
const SEA_Y := 1.2
const SHAFT_POS := Vector2(26.0, 26.0)  # former shaft site; now plain ground (v0.110)
const UNDER_Y := -16.0                  # underground floor height
const MAGMA_RECT := Rect2(-14.0, 30.0, 8.0, 6.0)  # x, z, w, d in the cavern
# River (v3 fluid): a real carved channel from the NW hill to the SW sea.
# Water exists only inside this channel (plus sea / underground lake);
# digging dry inland ground never makes water well up.
const RIVER_PATH := [Vector2(-34, -54), Vector2(-40, -42), Vector2(-36, -30),
	Vector2(-43, -18), Vector2(-38, -6), Vector2(-44, 6), Vector2(-40, 20),
	Vector2(-47, 34), Vector2(-54, 46), Vector2(-62, 56)]
const RIVER_Y := [10.8, 9.2, 6.2, 4.9, 3.8, 3.55, 3.15, 2.85, 2.2, 1.25]

var heights: PackedFloat32Array
var original_heights: PackedFloat32Array  # undug terrain (v0.054 channel flow)
var terrain_mesh_instance: MeshInstance3D
var terrain_body: StaticBody3D
var terrain_shape: CollisionShape3D
var terrain_chunks: Array = []  # {mi, body, shape, cx, cz, fine}
var terrain_mat: ShaderMaterial  # v0.139 wet-ground shader
var terrain_index_cache := {}
var terrain_lod_timer := 0.0
var player: CharacterBody3D
var camera: Camera3D
var yaw := 0.0
var pitch := -0.15
var money := 0
var destroyed := 0
var tool_level := 0
var hud_label: Label
var help_label: Label
var debug_label: Label
var debug_errors: Array = []
var smash_cooldown := 0.0
var mobs: Array = []
var fish: Array = []
var rng := RandomNumberGenerator.new()
var touch_move := Vector2.ZERO
var move_touch_id := -1
var look_touch_id := -1
var last_look_pos := Vector2.ZERO
var sun: DirectionalLight3D
var world_env: Environment
var darkness := 0.0            # 0 = surface daylight, 1 = deep underground
var torches := 12              # placeable torches (cheap, early game)
var torches_bought := 0        # v0.095: lifetime torches bought, selftest
const TORCH_PACK_COST := 100   # v0.095: 10 torches for ¥100, buyable from hotbar
const TORCH_PACK_COUNT := 10
var placed_torches: Array = [] # {root, light, flame, phase, normal}
# v0.105 (user report: torch flame white, wall behind it pitch black):
# Compatibility renderer caps lights per object (default 8) and big
# walls/floors intersect dozens of omni lights, so the nearest torch
# was dropped from the list. Only lights near the player stay enabled
# (see _update_torch_lights) and the cap is raised in project.godot.
const TORCH_LIGHT_ENERGY := 2.4
const TORCH_LIGHT_RANGE := 12.0
const LIGHT_CULL_DIST := 20.0  # omni lights farther than this sleep
var held_torch_light: OmniLight3D
var light_cull_t := 0.0
var has_headlamp := false      # mid-game: ¥15,000
var headlamp_on := false
var headlamp: SpotLight3D
var hp := 100.0
# v0.110 underwater: oxygen, eye-under-surface state, cave discovery
var oxygen := 100.0
var eye_underwater := false
var water_depth := 0.0
var bubble_t := 0.0
var cave_ceilings: Array = []  # {body, rect, ceil_y, opened}
var cave_ropes: Array = []  # v0.111 {pos:Vector3 top, bottom_y} rope ladders in dug holes
var climb_held := false     # mobile climb button held
var jump_buffer_t := 0.0    # v0.158: pressed jump waits briefly for footing
var coyote_t := 0.0         # v0.158: jump still works just after leaving a block edge
var prev_jump_key := false
var wall_chips := 0         # v0.158 selftest: chip hits that did not break a block
var bubbles: Array = []
var day_hour := 9.0            # starts mid-morning; full cycle below
const DAY_LENGTH_SEC := 480.0  # 8 real minutes = 1 game day
var cloud_mat: StandardMaterial3D
var sea_mat: ShaderMaterial
var water_mats: Array = []       # sea + river, fed by _update_wind (v0.139)
var sea_vertex_count := 0
var sea_shore_vertex_count := 0
var star_mat: StandardMaterial3D
var moon: MeshInstance3D
var ore_count := 0
var river_mat: ShaderMaterial
var foam_mm: MultiMesh
var foam_s: Array = []        # arc-length positions of foam streaks
var foam_lat: Array = []      # lateral offsets inside the channel
var fragments: Array = []     # live rigid fragments (river current pushes them)
var dam_total := 0
var dam_broken := 0
var surge_time := 0.0         # dam-break flood: strong downstream current
var surge_wave: MeshInstance3D
var surge_s := 0.0            # arc position of the flood wave front
var tree_count := 0
var terrain_vertex_count := 0
var chest_count := 0
var diggable_rock_count := 0
var dozer: Node3D                 # bulldozer (v0.040): first vehicle
var dozer_owned := false          # bought for DOZER_COST, then F to ride
var riding_dozer := false
var dozer_yaw := 0.45
var dozer_speed := 0.0
var dozer_hit_cooldown := 0.0
var dozer_blade: MeshInstance3D   # blade + edge + arms move together (v0.040)
var dozer_edge: MeshInstance3D
var dozer_arms: Array = []
var blade_down := true            # down: breaks + scrapes. up: travel, faster
var blade_lift := 0.0             # animated 0=down .. 1=raised
var track_marks: Array = []       # dark tread prints left on the ground
var track_mark_dist := 0.0
var blade_btn: Button
var tank: Node3D                  # tank (v0.062): second vehicle
var tank_owned := false
var riding_tank := false
var tank_yaw := 0.5
var tank_speed := 0.0
var tank_fuel := 100.0
var tank_turret: Node3D           # turret follows the aim, hull steers
var airship: Node3D               # airship (v0.075): third vehicle, flies
var airship_owned := false
var riding_airship := false
var airship_yaw := 0.4
var airship_speed := 0.0
var airship_vspeed := 0.0
var airship_fuel := 100.0
var airship_prop: Node3D          # rear propeller, spins with throttle
var bomb_cooldown := 0.0
# engine sound (v0.083): one synthesized loop, pitch/volume follow
# whichever vehicle you ride; silent on foot and with an empty tank
var engine_player: AudioStreamPlayer
var engine_pitch := 0.0   # smoothed pitch_scale, for selftest/HUD
var engine_level := 0.0   # smoothed 0..1 loudness
# effect sounds (v0.085): synthesized dig thud / block crack / boom,
# played through a small pool so overlapping breaks layer instead
# of cutting each other off; counts are for the selftest
var sfx_players: Array = []
var sfx_streams := {}
var sfx_counts := {"dig": 0, "crack": 0, "boom": 0,
	"launch": 0, "burst": 0, "baa": 0, "whistle": 0}
# material sounds (v0.141): step/dig kinds per ground material
var step_counts := {}       # material -> footsteps played, selftest
var dig_counts := {}        # material -> dig sounds played, selftest
var step_accum := 0.0       # metres walked since the last footstep
var step_side := 1.0        # alternate feet: pitch wobbles L/R
var foot_material := "grass"  # material under the player, for DEBUG
const ROAD_SEGMENTS := [[Vector2(0, 27), Vector2(0, -4)], [Vector2(0, 20), Vector2(-17, 12)], [Vector2(-13, 15), Vector2(-16, 24)], [Vector2(0, 20), Vector2(18, 16)], [Vector2(12, 19), Vector2(17, 28)], [Vector2(0, 20), Vector2(0, 36)], [Vector2(-6, 8), Vector2(-19, -1)], [Vector2(10, 8), Vector2(25, 6)], [Vector2(0, -4), Vector2(2, -11)], [Vector2(-8, 36), Vector2(-16, 36)], [Vector2(-24, 36), Vector2(-27, 32)], [Vector2(8, 39.4), Vector2(14, 42)], [Vector2(18, 16), Vector2(36, 14)]]  # v0.141: dirt roads sound like dirt
# siren & sheep (v0.088): patrol siren is its own wailing loop, on
# only while the car is dispatched, louder as it closes in; a sheep
# near the player bleats now and then
var siren_player: AudioStreamPlayer
var siren_level := 0.0   # smoothed 0..1 loudness, for selftest
# army horn & whistle (v0.098): the truck blares a low two-tone horn
# (nothing like the patrol wail) with an amber beacon flashing on the
# cab roof; once deployed, the squad leader whistles in bursts while
# chasing, right arm up to his mouth
var army_horn_player: AudioStreamPlayer
var army_horn_level := 0.0
var army_beacon: MeshInstance3D
var army_beacon_mat: StandardMaterial3D
var army_beacon_phase := 0.0
var soldier_whistle_timer := 0.0
var soldier_whistle_flash := 0.0  # arm-up time left after a whistle
var soldier_whistles := 0         # lifetime whistles, selftest
var police_yielding := false      # v0.099: army in, police stand down
var police_yields := 0            # times police yielded, selftest
var villagers_evacuated := 0      # villagers sent fleeing by whistle
var sheep_bleat_timer := 6.0
var sfx_last_msec := {}
var sfx_next := 0
var bombs_dropped := 0
var air_up_btn: Button
var air_down_btn: Button
var air_touch_lift := 0.0         # -1/0/1 from the phone lift buttons
const AIRSHIP_HOME := Vector2(32.0, 8.0)  # vehicle lot, east district (v0.105)
var cannon_cooldown := 0.0
var shells: Array = []            # {node, vel, t} live cannon shells
var shells_fired := 0
var waterwheel: Node3D             # rotating wheel (v0.063)
var waterwheel_pos := Vector3.ZERO # axle centre, downstream of the dam
var waterwheel_hut_pos := Vector3.ZERO
var waterwheel_speed := 0.0        # rad/s right now (inertia smoothed)
var waterwheel_angle := 0.0
var flour_kg := 0.0                # milled flour waiting in sacks
var flour_sold_yen := 0            # lifetime flour income, selftest
var waterwheel_sign_labels: Array = []
var waterwheel_sign_timer := 0.0
var flour_sacks: Array = []        # sack meshes, shown as flour piles up
var streetlamps: Array = []        # {light} village lamps (v0.064)
var lamp_bulb_mat: StandardMaterial3D  # shared bulb material, glows with power
var lamp_level := 0.0              # 0..1 smoothed brightness right now
var lamp_time := 0.0               # flicker clock when power is weak
var lamp_lit := false              # notice latch for lamps coming on
var lamps_broken := 0              # street lamps smashed (v0.065)
var lamp_pole_mesh: CylinderMesh   # shared pole mesh, reused on rebuild
var market_stalls: Array = []      # west pavilions, textless (v0.140)
var market_active := false         # lanterns lit: night + lamps on
var market_lantern_mat: StandardMaterial3D
var village_fund := 0              # export-fed village fund (v0.140)
var fund_lamps_built := 0          # extra lamps the fund paid for
var fund_houses_built := 0         # new houses the fund paid for (v0.071)
var fund_sign_labels: Array = []
const FUND_LAMP_COST := 3000
const FUND_LAMP_SPOTS := [Vector2(-7.0, 20.0), Vector2(7.0, 20.0),
	Vector2(-16.0, 14.0), Vector2(18.0, 20.0)]
const FUND_HOUSE_COST := 12000
const FUND_HOUSE_PLOTS := [Vector2(-24.0, -6.0), Vector2(24.0, -14.0),
	Vector2(-16.0, -20.0)]
const FUND_HOUSE_WALLS := [Color(0.9, 0.82, 0.66), Color(0.84, 0.88, 0.8),
	Color(0.92, 0.8, 0.76)]
const FUND_HOUSE_ROOFS := [Color(0.3, 0.5, 0.7), Color(0.75, 0.4, 0.2),
	Color(0.45, 0.35, 0.6)]
const FUND_VILLAGER_SHIRTS := [Color(0.85, 0.6, 0.2), Color(0.55, 0.3, 0.75),
	Color(0.2, 0.7, 0.65)]
# town building (v0.105, user report: everything was piled on the
# spawn point and the bag yard looked like a takoyaki stall). The
# spawn front is an open plaza; shops live in districts 10-20 m
# apart joined by roads. Ruins and marked building plots wait
# north/south: pay at the plot sign and a villager scaffolds it
# and builds it in stages - nothing pops in instantly. Built
# things are real blocks: breakable, rubble-sellable, rebuildable.
var town_plots: Array = []  # {pos,name,cost,state,stage,t,specs,sign,scaffold,kind}
var town_built := 0         # plots finished, selftest
# v0.115 monster raid: slimes come from the south at night. The
# fence / stone wall plots are real defence - monsters stop at the
# line and bite the blocks (wood breaks sooner than stone), the
# gate gap and unbuilt stretches let them in, villagers flee, and
# tapping a slime with your tool damages it. A finished watchtower
# spots the raid at spawn; without it you only hear them close in.
var monsters: Array = []    # {node, hp, phase, attack_t, vel, warned}
var raid_active := false
var raid_night_done := false
var monsters_defeated := 0  # lifetime, selftest
var defence_broken := 0     # defence blocks bitten through, selftest
var raid_warned_early := false
# v0.115 moat: a dug, water-filled trench in front of the south
# defence line (z=39.4, x -24..8, bridge at the gate gap). The
# water is a real bounded body (rect pool): bucket/pump can drain
# it, the player swims in it, and slimes wading it are slowed,
# sunk, and slowly dissolve - a drained moat defends nothing.
var moat_pool: Dictionary = {}
var monsters_dissolved := 0  # slimes dissolved in the moat, selftest
# v0.118 gate doors: south + east gates get real double doors.
# Open by day, shut at night (monsters must bite through the wood),
# and they swing open when the player comes close so nobody is
# locked out. Broken doors are rebuilt by villagers after a while.
var gate_doors: Array = []  # {kind,center,pivots,signs,open_frac,hp,broken,repair_t}
var gate_night_announced := false
var smithy_timer := 60.0    # smithy order income once built
var shop_plot := -1         # plot the big shop button would build
var firework_rockets: Array = []   # {node, vel, t, fuse, color} (v0.067)
var firework_sparks: Array = []    # {node, vel, t, life} burst sparks
var firework_timer := 1.2          # countdown to next launch
var fireworks_launched := 0
var fireworks_burst := 0
var firework_mortars: Array = []  # {pos, tilt, alive} launch tubes (v0.069)
var mortar_tube_mesh: CylinderMesh  # shared tube mesh, reused on rebuild
var mortars_broken := 0           # launch tubes smashed (v0.069)
var firework_flash: OmniLight3D    # brief light at each burst
var firework_flash_t := 0.0
const FIREWORK_COLORS := [Color(1.0, 0.35, 0.3), Color(1.0, 0.75, 0.25),
	Color(0.4, 0.9, 0.45), Color(0.35, 0.6, 1.0), Color(0.85, 0.45, 1.0),
	Color(1.0, 0.55, 0.8)]
const MARKET_SPOTS := [Vector2(-19.0, 9.0), Vector2(-15.0, 6.0), Vector2(-19.0, 3.0)]  # west district (v0.105)
const FLOUR_SACK_KG := 10.0
const FLOUR_SACK_YEN := 300
var fuel := 100.0                  # litres in the tank (v0.040)
var fuel_cost_accum := 0.0         # fractional yen while refuelling
var fuel_empty_warned := false
var fuel_pumps: Array = []         # destructible pump bodies at the station
var exhaust_puffs: Array = []      # {node, t} diesel smoke while driving
var exhaust_timer := 0.0
var carrying_can := false         # jerrycan 20L rescue (v0.040)
var fires: Array = []             # {root, light, flames, t, life, spread} (v0.040)
var fires_started := 0            # total ignitions, for selftest
var burning: Array = []           # {body, t} wooden blocks on fire (v0.040)
var wood_burned := 0              # wooden blocks burned through, selftest
var tree_records: Array = []      # {pos, r, parts, state} per tree (v0.042)
var tree_mms: Array = []          # trunk/canopy/conifer MultiMeshes
var burning_trees: Array = []     # {rec, t} trees on fire (v0.042)
var trees_burned := 0             # trees burned to stumps, selftest
var regrowing_trees: Array = []   # {rec, t} stumps sprouting back (v0.044)
var trees_felled := 0             # trees chopped/blasted down (v0.137)
var swaying_trees: Array = []     # recs rocking after a chop (v0.137)
var falling_trees: Array = []     # recs toppling over (v0.137)
var villagers: Array = []         # village builders who rebuild houses (v0.045)
# police & wanted level (v0.073): breaking village blocks raises
# crime points; officers from the koban chase you, catching you
# costs a fine, and lying low (far away / underground) cools it off
const KOBAN_POS := Vector2(18.0, 14.0)  # east district (v0.105)
var officers: Array = []          # {node, legs, arms, phase, dir, timer, extra}
var crime_points := 0.0
var crime_cooldown := 0.0         # seconds since the last crime
var police_catches := 0           # times caught, selftest
var police_fines := 0             # total yen paid in fines, selftest
var koban_lamp_mat: StandardMaterial3D  # red lamp, flashes when wanted
var koban_light: OmniLight3D
# patrol car (v0.074): parked at the koban; at two stars it rolls
# out with its light bar flashing and chases faster than officers
# on foot, so outrunning the police stops working at ★2
var patrol_car: Node3D
var patrol_wheels: Array = []
var patrol_lamp_mat: StandardMaterial3D
var patrol_light: OmniLight3D
var patrol_yaw := 0.0
var patrol_speed := 0.0
var patrol_active := false
var patrol_warmup := 0.0          # siren spin-up before it rolls
var patrol_catches := 0           # times the car caught you, selftest
const PATROL_HOME := Vector2(22.5, 14.6)  # parking spot by the koban
# army (v0.076): keep breaking things at three stars and the
# crime points climb to a fourth star; an army truck rolls in
# from the village edge and three soldiers chase on foot, faster
# than the police. Caught by them the fine is heavier still
var army_truck: Node3D
var army_wheels: Array = []
var army_yaw := 0.0
var army_speed := 0.0
var army_active := false
var army_deployed := false       # soldiers have jumped off the truck
var soldiers: Array = []         # {node, legs, arms, phase}
var army_catches := 0            # times soldiers caught you, selftest
const ARMY_HOME := Vector2(42.0, 44.0)  # off-village staging point
# lighthouse (v0.077): first giant structure, on the NE coast. A
# tapered red/white tower of real stacked blocks; at night its lamp
# throws two rotating beams over the sea. Break enough of the tower
# and the whole thing topples as physics bodies, lamp and all
const LIGHTHOUSE_POS := Vector2(52.0, -28.0)
var lighthouse_bodies: Array = []  # every tower block, for toppling
var lighthouse_total := 0
var lighthouse_broken := 0
var lighthouse_toppled := false
var lighthouse_lamp: RigidBody3D   # glowing lamp block the beams follow
var lighthouse_pivot: Node3D       # rotating beam assembly
var lighthouse_beam_mat: StandardMaterial3D
var lighthouse_lamp_mat: StandardMaterial3D
var lighthouse_spots: Array = []   # two SpotLight3D in the pivot
var lighthouse_angle := 0.0
# cargo ship (v0.078): sails the offshore lane east of the lighthouse,
# guided by its beams at night. If the lamp is dark at night the ship
# loses the channel, veers shoreward and grounds, spilling real cargo
var ship: Node3D
var ship_pos := Vector3(84.0, SEA_Y, 26.0)
var ship_yaw := PI  # heading north (-z)
var ship_speed := 3.2
var ship_target := Vector2(84.0, -62.0)
var ship_grounded := false
var ship_list := 0.0  # roll angle; grows when grounded
var ship_cargo: Array = []  # spilled destructible crates
var ship_refloating := false  # dug free: backing off the shoal (v0.086)
var ship_refloat_moved := 0.0
var ship_refloats := 0  # lifetime refloats, selftest
var ship_wake: Array = []  # {node,t} fading foam
var ship_wake_timer := 0.0
var ship_lantern: OmniLight3D
var ship_time := 0.0
var ship_state := "sail"  # sail / docked at the port (v0.079)
var ship_leg := 0  # 0 north end, 1 south turn, 2 dock approach
var ship_dock_timer := 0.0
var ship_dock_crates := 0  # crates unloaded this docking
# port (v0.079): pier, warehouse and a gantry crane on the east
# coast. The cargo ship docks here each round trip and the crane
# unloads real destructible crates onto the pier.
const PORT_POS := Vector2(62.0, 12.0)  # flattened harbour pad centre
const PORT_DECK_Y := 3.55  # pier deck top
var port_blocks: Array = []
var crane_frame: Node3D  # gantry legs + beam, travels along z
var crane_trolley: Node3D
var crane_hook: Node3D
var crane_cable: MeshInstance3D
var crane_load: MeshInstance3D  # container hanging on the hook
var crane_phase := 0
var crane_x := 76.0  # trolley world x (beam runs west-east)
var crane_z := 12.0  # gantry world z (travels along the pier)
var crane_hook_y := 11.5
var port_crates: Array = []  # unloaded crates on the pier
var port_unloaded := 0  # lifetime crates unloaded, selftest
# crane damage & repair (v0.089): iron shovel or better dents the
# gantry (hardness 3), enough hits break it - a hanging container
# drops to the pier as a real crate, unloading/export stops, the
# ship waits, smoke rises, and the port worker repairs it
var crane_hp := 8
var crane_broken := false
var crane_repairs := 0  # lifetime repairs finished, selftest
var crane_repair_t := 0.0  # seconds of hammering still needed
var crane_smoke_timer := 0.0
# falling crane load (v0.091): a container dropped by a broken
# crane falls under gravity from the hook; landing on pier cargo
# crushes that crate (it fractures into its own pieces) and the
# container keeps falling to the deck - a real chain, no teleport
var falling_loads: Array = []  # {body, vy, spin}
var crane_load_drops := 0  # containers that finished falling
var crane_load_crushes := 0  # pier crates crushed by a falling load
# forklift (v0.080): carries each unloaded container from the pier
# stack into the warehouse, where the stock piles up for real
var forklift: Node3D
var fork_carriage: Node3D  # mast carriage + forks, rises with load
var fork_wheels: Array = []
var fork_state := "idle"  # idle/to_crate/lift/back_out/to_warehouse/lower/back_warehouse/park
var fork_crate: RigidBody3D  # the real container on the forks
var fork_route: Array = []  # Vector3 waypoints on the pier deck
var fork_slot := Vector3.ZERO  # warehouse slot the load is bound for
var fork_carry_y := 0.0  # current centre height of the carried crate
var fork_lift_top := 0.0  # height the lift raises the crate to
var fork_delivered := 0  # lifetime crates stored, selftest
# forklift damage & repair (v0.087): iron shovel or better dents it
# (hardness 3), enough hits break it - load dropped, port work stops,
# smoke rises, and the port worker walks over and repairs it
var fork_hp := 6
var fork_broken := false
var fork_repairs := 0  # lifetime repairs finished, selftest
var fork_repair_t := 0.0  # seconds of hammering still needed
var fork_smoke_timer := 0.0
var fork_driver: Node3D  # seated driver, climbs down when broken
var port_worker: Dictionary = {}  # warehouse worker who repairs it
var port_worker_home := Vector3(65.6, PORT_DECK_Y, 9.2)
# second port worker (v0.091): when crane and forklift are both
# broken the two repair in parallel instead of one queueing
var port_worker2: Dictionary = {}
var port_worker2_home := Vector3(65.6, PORT_DECK_Y, 14.8)
var dual_repairs := 0  # crane repairs finished by worker 2, selftest
var warehouse_crates: Array = []  # containers stored inside
var port_sign_labels: Array = []
# export (v0.081): a full warehouse (6) is shipped out on the next
# docking instead of unloading: forklift hauls crates back to the
# pier, the crane loads them aboard, ¥1,500 each (vs ¥900 smashed)
var export_active := false
var export_loaded := 0  # crates loaded aboard this export
var export_income := 0  # lifetime export yen, selftest
var export_fund_total := 0  # export yen paid into village fund (v0.082)
# warehouse expansion (v0.102): once lifetime export income reaches
# ¥9,000 (one full 6-crate export) the port builds a second real
# warehouse annex north of the first; capacity 6 -> 12 crates, and
# the forklift hauls into / out of the annex through its own door
var warehouse_expanded := false
var warehouse_annex_blocks := 0  # annex blocks built, selftest
var fork_dest := "warehouse"  # where the carried crate is bound
var rebuild_queue: Array = []     # {pos,size,color,hardness,wood,wait} broken house parts
var blocks_rebuilt := 0           # house parts villagers put back, selftest
var trees_regrown := 0            # trees fully regrown, selftest
var raining := false               # weather (v0.041): rain douses fire, swells river
var rain_level := 0.0              # 0..1 smoothed rain strength
var ground_wetness := 0.0          # v0.139: soaked ground, outlasts the rain
var weather_timer := 70.0          # first shower a bit into the session
# v0.136 living wind: direction veers slowly, strength gusts and
# rises with rain; every swaying plant shares these uniforms
var wind_time := 0.0
var wind_dir := Vector2(0.8, 0.6)
var wind_strength := 0.7
var wind_mats: Array = []          # ShaderMaterials fed by _update_wind
var motes: Array = []             # v0.142 airborne fines {node,vel,age,life,kind,...}
var mote_counts := {}             # kind -> motes spawned, selftest
var mote_mesh_dust: SphereMesh
var mote_mesh_flake: BoxMesh
var rain_mm: MultiMesh
var rain_mi: MultiMeshInstance3D
var rain_drops: Array = []         # Vector3 offsets around the player
var river_mi: MeshInstance3D       # raised by rain_level while it rains
var river_mis: Array = []          # upstream + downstream ribbons (v0.050)
var dam_lake: Dictionary = {}      # bounded pool behind the dam (v0.050)
var dam_lake_mi: MeshInstance3D    # its ribbon, lowered as volume drops
var dam_bed_fish: Array = []       # fish stranded when the lake drains (v0.052)
var dam_chest: RigidBody3D         # sunken chest on the lake bed (v0.052)
var dam_bed_exposed := false       # bed treasure reachable right now
var flop_time := 0.0               # stranded-fish flop animation clock
var dam_lake_s0 := 0.0             # arc range of the lake reach
var dam_lake_s1 := 0.0
const DAM_LAKE_LEN := 12.0         # metres of channel held by the dam
const DAM_LAKE_DEPTH := 0.45       # full depth over the channel bed
const DAM_LAKE_INFLOW := 60.0      # litres/s the river refills it
var lightning_timer := 9.0         # thunderstorm (v0.043)
var lightning_t := 99.0            # age of the current bolt flash
var lightning_root: Node3D
var lightning_count := 0           # strikes so far, selftest
var rainbow_root: Node3D           # arc shown after rain (v0.043)
var rainbow_mats: Array = []
var rainbow_timer := 0.0
var rainbow_alpha := 0.0
var can_btn: Button
var pools: Array = []              # bounded water bodies (v0.046): {center,radius,bottom_y,volume,mi,name}
var bucket_litres := 0.0           # water carried in the bucket (v0.046)
var water_btn: Button  # ONE water-tool slot: bucket, replaced by pump (v0.084)
var bucket_root: Node3D
var bucket_water_view: MeshInstance3D
var bucket_fish_view: MeshInstance3D  # orange fish riding in the bucket (v0.053)
var bucket_fish := false              # carrying a rescued stranded fish (v0.053)
var fish_rescued := 0                 # stranded fish returned to water (v0.053)
var channel_flow_total := 0.0          # litres moved through dug channels (v0.054)
var channel_timer := 0.0
var channel_notice_shown := false
var river_divert_total := 0.0       # litres diverted from the river (v0.056)
var river_stream: MeshInstance3D    # visible flow through a river cut
var channel_doused := 0              # fires put out by channel water (v0.059)
var fish_migrated := 0               # fish that swam down a dug channel (v0.059)
var fish_migrate_cooldown := 0.0
var river_notice_shown := false
const BUCKET_MAX := 50.0           # one big bucket = 50 litres
var pump_owned := false            # portable pump, bucket's big brother (v0.047)
var pump_state := 0                # 0 idle, 1 intake set, 2 running
var pump_source: Dictionary = {}   # bounded pool being drained ({} = sea/river)
var pump_dest: Dictionary = {}     # bounded pool being filled ({} = sea/river)
var pump_intake := Vector3.ZERO
var pump_outlet := Vector3.ZERO
var pump_moved := 0.0              # litres moved in the current run
var pump_total_moved := 0.0        # litres moved ever, selftest
var pump_root: Node3D              # unit + hoses, shown while set up
var fires_doused := 0              # fires put out with bucket/pump water (v0.049)
var steam_puffs: Array = []        # {mi, t} white steam where water hits fire
# rubble bag (v0.057): broken pieces are sucked into the bag you carry
# and sold at the village buy-back yard. Start: a found plastic bag.
# v0.092 (user report "bag never fills"): suction range starts at
# 3.6 m, past the ~2.6 m ahead where a normal downward dig lands,
# and once a landed piece is in range it homes into the bag mouth
# for certain instead of fighting gravity and ground friction.
const BAGS := [
	{"name": "ビニール袋", "cap": 40.0, "range": 3.6, "speed": 4.5, "cost": 0, "load": 0.35},
	{"name": "エコバッグ", "cap": 90.0, "range": 4.2, "speed": 5.5, "cost": 200, "load": 0.32},
	{"name": "リュック", "cap": 350.0, "range": 5.0, "speed": 7.0, "cost": 1000, "load": 0.28},
	{"name": "大型回収バッグ", "cap": 1000.0, "range": 6.0, "speed": 9.0, "cost": 3500, "load": 0.24},
	{"name": "コンテナバッグ", "cap": 3000.0, "range": 7.5, "speed": 12.0, "cost": 12000, "load": 0.18},
	{"name": "吸引トレーラー", "cap": 9000.0, "range": 9.5, "speed": 16.0, "cost": 45000, "load": 0.12},
	{"name": "惑星回収バキューム", "cap": 30000.0, "range": 12.0, "speed": 24.0, "cost": 200000, "load": 0.06},
]
const RUBBLE_SHOP_POS := Vector2(-16.0, 26.0)  # SW yard district (v0.105)
var bag_level := 0
var bag_kg := 0.0              # rubble weight inside the bag right now
var bag_value := 0             # base yen of contents, before market
# v0.058: contents tracked per material; buy-back prices drift per
# material over a ~4 minute cycle, so when you sell matters
const RUBBLE_MATERIALS := ["土", "木", "石", "金属・鉱石"]
var bag_contents := {}         # material -> {"kg": float, "yen": int}
var market_phase := 0.0        # advances in real time, drives prices
var market_sign_labels: Array = []  # v0.062 live price board at the yard
var market_sign_timer := 0.0
var market_rumor_material := ""    # material last announced as high
var rubble_collected := 0      # pieces sucked up, selftest
var rubble_sold_yen := 0       # lifetime rubble income, selftest
var bag_btn: Button
var shop_btn: Button          # v0.103: one big sell/buy button at shops
var shop_btn_style: StyleBoxFlat
var shop_action := ""         # bag/pump/can/vehicle/build (nearest shop)
# helper robot (v0.161): see _build_robot / _update_robot below
const ROBOT_COST := 12000
const ROBOT_CAP := 600.0
const ROBOT_CAP2 := 1200.0  # v0.168 large-hopper upgrade
const ROBOT_UP_COST := 9000
const ROBOT_DRONE_COST := 16000  # v0.173 drone conversion
const ROBOT_HOME := Vector2(-12.2, 28.6)  # display + charging dock by the yard
var robot: Node3D
var robot_body: Node3D
var robot_owned := false
var robot_level := 0  # v0.168: 1 = large hopper + solar; v0.173: 2 = drone
var robot_mode := "collect"   # collect / follow / wait
var robot_state := "display"  # display/seek/pickup/to_yard/dumping/charging/follow/wait/idle/dead
var robot_kg := 0.0
var robot_contents := {}      # material -> {"kg": float, "yen": int}
var robot_battery := 100.0
var robot_target: RigidBody3D
var robot_pick_t := 0.0
var robot_pick_from := Vector3.ZERO
var robot_pick_material := "石"
var robot_dump_t := 0.0
var robot_dump_kg0 := 0.0
var robot_charge_from := 100.0
var robot_yaw := -PI / 2.0
var robot_speed_now := 0.0
var robot_stuck_t := 0.0
var robot_search_t := 0.0
var robot_label_t := 0.0
var robot_blink_t := 0.0
var robot_low_warned := false
var robot_wheels: Array = []
var robot_eyes: Array = []
var robot_batt_bars: Array = []
var robot_arm_r: Node3D
var robot_arm_l: Node3D
var robot_head: Node3D
var robot_hopper: Node3D
var robot_up_parts: Node3D  # v0.168 upgrade parts, hidden till bought
var robot_drone_parts: Node3D  # v0.173 rotor arms, hidden till bought
var robot_rotors: Array = []  # v0.173 spinning rotor pivots
var robot_cable: MeshInstance3D  # v0.173 winch cable, pickup only
var robot_claw: MeshInstance3D
var robot_heap: Node3D
var robot_lamp_mat: StandardMaterial3D
var robot_eye_mat: StandardMaterial3D
var robot_label: Label3D
var robot_btn: Button
var robot_picked := 0         # pieces picked up, selftest
var robot_sold_yen := 0       # lifetime robot sale income, selftest
var robot_trips := 0          # completed sell trips, selftest
# defence robot (v0.165): see _build_guard / _update_guard below
const GUARD_COST := 15000
const GUARD_HOME := Vector2(5.2, 31.2)  # display + dock inside south gate
var guard: Node3D
var guard_body: Node3D
var guard_head: Node3D
var guard_nozzle: Node3D
var guard_tank: MeshInstance3D
var guard_owned := false
var guard_state := "display"  # display/patrol/to_dock/refill/broken/repairing
var guard_battery := 100.0
var guard_water := 100.0
var guard_yaw := PI  # face south, toward the gate
var guard_wp := 0
var guard_fire_t := 0.0
var guard_shots := 0          # water-gun shots, selftest
var guard_kills := 0          # monsters finished by the guard
var guard_speed_now := 0.0
var guard_label_t := 0.0
var guard_wheels: Array = []
var guard_lamp_mat: StandardMaterial3D
var guard_label: Label3D
var guard_equip := 0          # v0.166: 0 none, 1 nozzle, 2 tank+armour, 3 east, 4 north sensor
var guard_hp := 100.0         # v0.174 durability; 0 = broken down
var guard_smoke_t := 0.0      # smoke puff timer when damaged
var guard_hit_t := 0.0        # shake timer after a monster hit
var guard_repair_t := 0.0     # seconds of repair left
var guard_repair_dur := 1.0
var guard_repair_from := 0.0  # durability when repair started
var guard_repairs := 0        # completed repairs, selftest
const GUARD_REPAIR_MAX := 3500  # fee at zero durability
var guard_equip_parts: Array = []  # [lv1 parts..., lv2 parts...] toggled
const GUARD_EQUIP_POS := Vector2(28.0, 25.0)  # SE machine district
const GUARD_EQUIP_COSTS := [9000, 14000, 12000, 14000]  # +east v0.169, +north v0.172
var tap_touches := {}         # index -> {pos, moved, t, role} v0.103
var mouse_tap_pos := Vector2.ZERO
var mouse_tap_moved := 0.0
var mouse_tap_t := 0.0
var mouse_held := false
var mouse_dragged := false
var mouse_look_held := false
var ride_btn: Button
var jump_btn: Button
var torch_btn: Button
var ride_prompt: Label3D  # floating 乗る over the nearest vehicle (v0.084)
var bag_body_mat: StandardMaterial3D
var bag_fill_view: MeshInstance3D
var bag_root: Node3D
# hotbar (v0.092, user proposal): Minecraft-style square slots along
# the bottom - tool / bag / bucket-or-pump / torch / jerrycan. What
# you carry lives in a slot; the selected slot is what your hand
# holds on screen (with forearm and hand, not floating objects).
# The bag collects rubble because it sits in the hotbar.
const HOTBAR_SLOTS := 5
var hotbar_slot := 0            # 0 tool, 1 bag, 2 water, 3 torch, 4 can
var hotbar_btns: Array = []     # the slot Buttons, bottom centre
var bag_popup_label: Label      # "+1.6kg 袋へ" feedback above the hotbar
var bag_popup_kg := 0.0
var bag_popup_timer := 0.0
var torch_view: Node3D          # held torch (hotbar slot 3)
var can_view: Node3D            # held jerrycan (hotbar slot 4)
var pump_view: Node3D           # held pump unit after the upgrade
const PUMP_COST := 8000
const PUMP_RATE := 400.0           # litres per second = 8 buckets a second
const POND_POS := Vector2(-20.0, 19.0)  # west district pond (v0.105)
const CAN_COST := 500
const CAN_LITRES := 20.0
const FUEL_MAX := 100.0
const FUEL_PRICE := 30             # yen per litre; full tank = ¥3,000
const PUMP_POS := Vector2(17.0, 30.0)  # gas station, SE district (v0.105)
var notice := ""                  # short HUD message (purchase hints etc.)
var notice_timer := 0.0
const DOZER_COST := 30000
const TANK_COST := 80000
const AIRSHIP_COST := 120000
var jp_font: Font = null
var _part_mats := {}  # shared materials for mob parts (web draw cost)
# v0.01 bisect: every 3D object is invisible in the web build
# since the MultiMesh vegetation/sea-life landed, while the same build
# renders fine locally. Turn all MultiMesh off to test that suspect;
# re-enable (or replace) once the public build shows houses/sheep.
const USE_MULTIMESH := true  # restored in v-l: MultiMesh was not the cause

const TOOLS := [
	{"name": "スプーン", "reach": 4.0, "radius": 0.55, "power": 1, "cost": 0,
		"dw": 0.24, "dl": 0.36, "dd": 0.10, "dp": 1.0},
	{"name": "子供用スコップ", "reach": 4.2, "radius": 1.0, "power": 2, "cost": 300,
		"dw": 0.38, "dl": 0.52, "dd": 0.18, "dp": 1.0},
	{"name": "鉄のシャベル", "reach": 4.5, "radius": 1.6, "power": 3, "cost": 1500,
		"dw": 0.55, "dl": 0.80, "dd": 0.32, "dp": 1.0},
	{"name": "ハンマー", "reach": 4.5, "radius": 2.4, "power": 4, "cost": 6000,
		"dw": 0.85, "dl": 0.85, "dd": 0.38, "dp": 0.55},
	{"name": "ダイナマイト", "reach": 10.0, "radius": 3.6, "power": 6, "cost": 20000,
		"dw": 2.2, "dl": 2.2, "dd": 1.4, "dp": 0.8},
	{"name": "油圧ブレーカー", "reach": 6.5, "radius": 5.0, "power": 8, "cost": 60000,
		"dw": 3.2, "dl": 3.2, "dd": 2.0, "dp": 0.8},
	{"name": "惑星破壊ドリル", "reach": 9.0, "radius": 8.0, "power": 99, "cost": 300000,
		"dw": 5.5, "dl": 5.5, "dd": 3.5, "dp": 0.8},
]

func _mat() -> StandardMaterial3D:
	# web builds culled every object mesh (only sky/terrain/HUD showed);
	# render both faces everywhere
	var m := StandardMaterial3D.new()
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	return m

func _fix_aabb(node: Node) -> void:
	# Only MultiMesh needs help: its instances span the whole island, so
	# give it a world-sized custom AABB. Regular meshes (houses, sheep,
	# trees) keep their correct mesh AABBs and default culling; setting
	# extra_cull_margin on everything did not fix the web build.
	if node is MultiMeshInstance3D:
		node.custom_aabb = AABB(Vector3(-110, -25, -110), Vector3(220, 70, 220))
	for child in node.get_children():
		_fix_aabb(child)

func _ready() -> void:
	rng.randomize()
	if ResourceLoader.exists("res://fonts/NotoSansJP.ttf"):
		jp_font = load("res://fonts/NotoSansJP.ttf")
	_build_environment()
	_generate_heights()
	_build_terrain()
	_build_sea()
	_build_river()
	_build_village()
	_build_pond()
	_build_dam_lake()
	_build_pump_sale()
	_build_rubble_shop()
	_build_robot()
	_build_guard()
	_build_waterwheel()
	_build_streetlamps()
	_build_night_market()
	_build_town()
	_build_bulldozer()
	_build_tank()
	_build_airship()
	_build_gas_station()
	_build_trees()
	_build_vegetation()
	_build_sea_life()
	_build_underground()
	_build_player()
	_build_mobs()
	_build_villagers()
	_build_police()
	_build_lighthouse()
	_build_ship()
	_build_port()
	_build_hud()
	_build_guide()
	_build_engine_audio()
	_build_sfx()
	_build_siren_audio()
	_build_army_audio()
	_build_rain()
	_build_rainbow()
	_update_daynight(0.0)
	_update_hud()
	# web builds culled every object mesh; disable frustum culling via AABB
	# _fix_aabb(self)  # DEBUG web
	_handle_dev_args()

# ---------- engine sound (v0.084) ----------
func _build_engine_audio() -> void:
	# Synthesize a 1-second diesel-ish loop in code (no audio files to
	# ship): a 55Hz pulse train with harmonics and a little smoothed
	# noise, crossfaded at the loop point so it does not click.
	var rate := 22050
	var frames := rate
	var data := PackedByteArray()
	data.resize(frames * 2)
	var noise := 0.0
	for i in frames:
		var t := float(i) / rate
		var ph := fmod(t * 55.0, 1.0)
		var v := sin(TAU * 55.0 * t) * 0.55 + sin(TAU * 110.0 * t) * 0.28 \
			+ sin(TAU * 165.0 * t) * 0.14 + (0.5 - ph) * 0.35
		noise = noise * 0.82 + rng.randf_range(-1.0, 1.0) * 0.18
		v += noise * 0.22
		var fade := minf(1.0, minf(float(i), float(frames - i)) / 600.0)
		var sample := int(clampf(v * fade, -1.0, 1.0) * 9000.0)
		data.encode_s16(i * 2, sample)
	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = rate
	stream.data = data
	stream.loop_mode = AudioStreamWAV.LOOP_FORWARD
	stream.loop_begin = 0
	stream.loop_end = frames
	engine_player = AudioStreamPlayer.new()
	engine_player.stream = stream
	engine_player.volume_db = -60.0
	add_child(engine_player)

func _update_engine_audio(delta: float) -> void:
	# Idle rumble while riding, rising with speed; airship is a higher
	# propeller drone. Empty tank or on foot: the engine stops.
	var target_pitch := 0.0
	var target_level := 0.0
	if riding_dozer and fuel > 0.0:
		target_pitch = 0.85 + absf(dozer_speed) * 0.09
		target_level = 0.55 + minf(absf(dozer_speed) * 0.05, 0.4)
	elif riding_tank and tank_fuel > 0.0:
		target_pitch = 0.75 + absf(tank_speed) * 0.08
		target_level = 0.6 + minf(absf(tank_speed) * 0.04, 0.4)
	elif riding_airship and airship_fuel > 0.0:
		target_pitch = 1.5 + absf(airship_speed) * 0.05 + absf(airship_vspeed) * 0.04
		target_level = 0.45 + minf(absf(airship_speed) * 0.03, 0.35)
	var k := clampf(delta * 3.5, 0.0, 1.0)
	engine_pitch = lerpf(engine_pitch, target_pitch, k)
	engine_level = lerpf(engine_level, target_level, k)
	if engine_player == null:
		return
	if target_level > 0.0:
		if not engine_player.playing:
			engine_player.play()
		engine_player.pitch_scale = maxf(engine_pitch, 0.2)
		engine_player.volume_db = lerpf(-26.0, -9.0, clampf(engine_level, 0.0, 1.0))
	elif engine_level < 0.03 and engine_player.playing:
		engine_player.stop()
		engine_pitch = 0.0
	elif engine_player.playing:
		engine_player.volume_db = lerpf(-26.0, -9.0, clampf(engine_level, 0.0, 1.0))

# ---------- effect sounds (v0.085) ----------
func _synth_sfx(kind: String) -> AudioStreamWAV:
	# No audio files: each sound is synthesized like the engine loop.
	# dig = soft low thud with grit, crack = short noise bursts like
	# wood/stone splitting, boom = deep falling sine plus noise wash.
	var rate := 22050
	var dur := 0.18
	if kind == "crack": dur = 0.28
	elif kind == "boom": dur = 0.95
	elif kind == "launch": dur = 0.7
	elif kind == "burst": dur = 0.85
	elif kind == "baa": dur = 0.78
	elif kind == "whistle": dur = 0.5
	elif kind.begins_with("step_"): dur = 0.22
	elif kind.begins_with("dig_"): dur = 0.2
	var frames := int(rate * dur)
	var data := PackedByteArray()
	data.resize(frames * 2)
	var noise := 0.0
	var baa_phase := 0.0
	for i in frames:
		var t := float(i) / rate
		var u := float(i) / frames
		noise = noise * 0.72 + rng.randf_range(-1.0, 1.0) * 0.28
		var v := 0.0
		if kind == "dig":
			v = sin(TAU * 82.0 * t) * exp(-t * 26.0) * 0.75 \
				+ noise * exp(-t * 34.0) * 0.45
		elif kind == "crack":
			var burst := 1.0 if fmod(t, 0.07) < 0.018 else 0.25
			v = noise * burst * exp(-t * 13.0) * 0.95 \
				+ sin(TAU * 190.0 * t) * exp(-t * 30.0) * 0.3
		elif kind == "boom":
			var freq := lerpf(96.0, 34.0, u)
			v = sin(TAU * freq * t) * exp(-t * 4.2) * 0.95 \
				+ noise * exp(-t * 6.5) * 0.7
		elif kind == "launch":
			# rising whistle as the rocket climbs, fading at the top;
			# phase is the integral of the swept frequency
			var ph2 := 620.0 * t + 1150.0 * t * t
			v = sin(TAU * ph2) * sin(PI * u) * 0.42 \
				+ noise * exp(-t * 5.0) * 0.35
		elif kind == "burst":
			# opening pop, then a rain of small crackles
			var crackle := 1.0 if fmod(t * 23.0, 1.0) < 0.3 else 0.15
			v = sin(TAU * lerpf(150.0, 60.0, u) * t) * exp(-t * 9.0) * 0.8 \
				+ noise * crackle * exp(-t * 3.2) * 0.75
		elif kind == "whistle":
			# two sharp peeps (v0.098): 2.35kHz with a fast vibrato and
			# a breath of noise, gated so the gap reads as a real whistle
			var gate := 1.0 if (t < 0.16 or (t > 0.24 and t < 0.44)) else 0.0
			var edge := clampf(minf(t, 0.5 - t) / 0.02, 0.0, 1.0)
			var wf := 2350.0 + 90.0 * sin(TAU * 31.0 * t)
			v = (sin(TAU * wf * t) * 0.62 + noise * 0.3) * gate * edge
		elif kind.begins_with("step_") or kind.begins_with("dig_"):
			# v0.141 material sounds. A second, faster noise source
			# (raw grit) lets sand hiss and snow crunch where the
			# smoothed noise alone would just thud.
			var grit := rng.randf_range(-1.0, 1.0)
			var mat := kind.substr(5) if kind.begins_with("step_") \
				else kind.substr(4)
			var hit := kind.begins_with("dig_")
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
				_:  # dirt: the old dig thud, softer for a footstep
					v = sin(TAU * 82.0 * t) * exp(-t * 26.0) \
						* (0.75 if hit else 0.4) \
						+ noise * exp(-t * 34.0) * (0.45 if hit else 0.3)
		else:  # baa (v0.181): a soft "mee", not a rotating buzz.
			# The old 510 Hz tone multiplied a fast 11 Hz wobble by t
			# inside the sine, so its instantaneous pitch swept by
			# over a kilohertz and read as "kyurururu". Integrate the
			# phase instead: 355 -> 285 Hz with a gentle 6 Hz vibrato,
			# shallow 13 Hz tremor, weak upper harmonics, a breath of
			# low-passed noise, and a slow attack / long decay.
			var f0 := lerpf(355.0, 285.0, u) + 10.0 * sin(TAU * 6.0 * t)
			baa_phase += f0 / rate
			var trem := 0.82 + 0.18 * sin(TAU * 13.0 * t - PI * 0.5)
			var env := smoothstep(0.0, 0.10, u) \
				* (1.0 - smoothstep(0.55, 1.0, u))
			v = (sin(TAU * baa_phase) * 0.58 \
				+ sin(TAU * baa_phase * 2.0) * 0.24 \
				+ sin(TAU * baa_phase * 3.0) * 0.09 \
				+ sin(TAU * baa_phase * 4.0) * 0.035 \
				+ noise * 0.05) * trem * env * 0.72
		var sample := int(clampf(v, -1.0, 1.0) * 12000.0)
		data.encode_s16(i * 2, sample)
	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = rate
	stream.data = data
	return stream

func _build_sfx() -> void:
	for kind in ["dig", "crack", "boom", "launch", "burst", "baa", "whistle",
			"step_grass", "step_sand", "step_rock", "step_snow",
			"step_mud", "step_dirt", "step_water",
			"dig_grass", "dig_sand", "dig_rock", "dig_snow",
			"dig_mud", "dig_dirt"]:
		sfx_streams[kind] = _synth_sfx(kind)
	for i in 8:
		var pl := AudioStreamPlayer.new()
		pl.volume_db = -8.0
		add_child(pl)
		sfx_players.append(pl)

func _play_sfx(kind: String, pitch := 1.0) -> void:
	# Throttle identical sounds to one per 70 ms so a collapsing house
	# does not stack dozens of cracks into distortion.
	var now := Engine.get_physics_frames()
	if now - int(sfx_last_msec.get(kind, -1000)) < 70:
		return
	sfx_last_msec[kind] = now
	sfx_counts[kind] = int(sfx_counts.get(kind, 0)) + 1
	if sfx_players.is_empty() or not sfx_streams.has(kind):
		return
	var pl: AudioStreamPlayer = sfx_players[sfx_next % sfx_players.size()]
	sfx_next += 1
	pl.stream = sfx_streams[kind]
	pl.pitch_scale = pitch * (rng.randf_range(0.98, 1.02) if kind == "baa" else rng.randf_range(0.92, 1.08))
	pl.volume_db = -6.0 if kind in ["boom", "burst"] else -10.0
	if kind == "baa": pl.volume_db = -15.0
	if kind == "whistle": pl.volume_db = -12.0
	if kind.begins_with("step_"): pl.volume_db = -16.0
	pl.play()

# ---------- material sounds (v0.141) ----------
func _ground_material(x: float, z: float) -> String:
	# The same rules _terrain_color paints with, so the sound
	# matches the ground you see: coast sand, snowline, cliff and
	# gravel rock, bare dirt, wet mud by the water, else grass.
	var h := height_at(x, z)
	if h < -1.0:
		return "rock"  # exposed rock in a dug shaft
	if h < SEA_Y + 0.5:
		return "sand" if Vector2(x, z).length() > 50.0 else "dirt"
	var slope := maxf(absf(height_at(x + 0.6, z) - h),
		absf(height_at(x, z + 0.6) - h)) / 0.6
	if slope > 0.5:
		return "rock"
	if h > 17.0:
		return "snow"
	var n := _patch_noise(x, z)
	var n2 := _patch_noise(x * 2.7 + 40.0, z * 2.7)
	if n > 0.62:
		return "dirt"
	if n < -0.68:
		return "rock"  # gravel
	if h < SEA_Y + 1.1 and n2 > 0.25:
		return "mud"
	# the village dirt roads are laid over the grass (v0.141)
	var here := Vector2(x, z)
	for seg in ROAD_SEGMENTS:
		var a: Vector2 = seg[0]
		var b: Vector2 = seg[1]
		var ab := b - a
		var tt := clampf((here - a).dot(ab) / ab.length_squared(),
			0.0, 1.0)
		if here.distance_to(a + ab * tt) < 1.25:
			return "dirt"
	return "grass"

func _step_material(x: float, z: float) -> String:
	# Rain-soaked ground (v0.139) squelches: grass and dirt turn
	# to mud underfoot once the soil is saturated.
	var mat := _ground_material(x, z)
	if ground_wetness > 0.55 and mat in ["grass", "dirt"]:
		return "mud"
	return mat

func _play_step(mat: String, speed: float) -> void:
	step_counts[mat] = int(step_counts.get(mat, 0)) + 1
	step_side = -step_side
	# alternate feet wobble the pitch a touch; running lands harder
	_play_sfx("step_" + mat,
		(0.94 + 0.06 * step_side) * clampf(0.9 + speed * 0.02, 0.9, 1.12))

func _update_footsteps(moved: float, speed: float,
		on_ground: bool, wading: bool) -> void:
	# One step per stride of real travel; stride stretches with
	# speed, so running steps come faster but not machine-gun fast.
	if not on_ground or moved <= 0.0:
		step_accum = 0.0
		return
	step_accum += moved
	var stride := clampf(1.5 + speed * 0.14, 1.6, 3.1)
	if step_accum >= stride:
		step_accum = 0.0
		foot_material = "water" if wading else _step_material(
			player.position.x, player.position.z)
		_play_step(foot_material, speed)
		# v0.142: heels kick dust only off dry loose ground, and
		# only once you are actually moving fast over it
		if speed > 3.2 and foot_material in ["dirt", "sand"] \
				and ground_wetness < 0.45:
			var heel := player.position + Vector3(
				rng.randf_range(-0.15, 0.15), 0.06,
				rng.randf_range(-0.15, 0.15))
			_spawn_motes(heel, _dust_color(foot_material),
				3 if speed < 5.5 else 5, "dust", 0.55, 0.9, 0.15, 0.16)

# ---------- patrol siren (v0.088) ----------
func _build_siren_audio() -> void:
	# Two-second wail loop synthesized in code: frequency sweeps
	# 650..1250Hz, phase integrated sample by sample. Over one loop
	# the mean frequency is 950Hz = 1900 whole cycles, so it loops
	# without a click.
	var rate := 22050
	var frames := rate * 2
	var data := PackedByteArray()
	data.resize(frames * 2)
	var phase := 0.0
	for i in frames:
		var t := float(i) / rate
		var freq := 950.0 + 300.0 * sin(TAU * 0.5 * t)
		phase += freq / rate
		var v := sin(TAU * phase) * 0.72 \
			+ sin(TAU * phase * 2.0) * 0.18
		var sample := int(clampf(v, -1.0, 1.0) * 8200.0)
		data.encode_s16(i * 2, sample)
	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = rate
	stream.data = data
	stream.loop_mode = AudioStreamWAV.LOOP_FORWARD
	stream.loop_begin = 0
	stream.loop_end = frames
	siren_player = AudioStreamPlayer.new()
	siren_player.stream = stream
	siren_player.volume_db = -60.0
	add_child(siren_player)

func _update_siren_audio(delta: float) -> void:
	# On only while dispatched (warmup included: you hear it coming
	# before it rolls). Parked or heat off: it winds down and stops.
	# Loudness follows the distance to the player.
	var target := 0.0
	if patrol_active and patrol_car and player:
		var dist := patrol_car.position.distance_to(player.position)
		target = clampf(1.15 - dist / 85.0, 0.22, 1.0)
	siren_level = lerpf(siren_level, target,
		clampf(delta * 3.0, 0.0, 1.0))
	if siren_player == null:
		return
	if target > 0.0:
		if not siren_player.playing:
			siren_player.play()
		siren_player.volume_db = lerpf(-30.0, -11.0,
			clampf(siren_level, 0.0, 1.0))
	elif siren_level < 0.03 and siren_player.playing:
		siren_player.stop()
	elif siren_player.playing:
		siren_player.volume_db = lerpf(-30.0, -11.0,
			clampf(siren_level, 0.0, 1.0))

# ---------- army horn (v0.098) ----------
func _build_army_audio() -> void:
	# 1.6-second two-tone horn loop: 392Hz / 311Hz alternating every
	# 0.4s with a short dip at each switch, phase integrated so the
	# tone change does not click. Low and blunt, unlike the patrol
	# car's wail, so you know which one is coming by ear.
	var rate := 22050
	var frames := int(rate * 1.6)
	var data := PackedByteArray()
	data.resize(frames * 2)
	var phase := 0.0
	for i in frames:
		var t := float(i) / rate
		var seg := int(t / 0.4) % 2
		var freq := 392.0 if seg == 0 else 311.0
		phase += freq / rate
		var in_seg := fmod(t, 0.4)
		var gate := clampf(minf(in_seg, 0.4 - in_seg) / 0.03, 0.25, 1.0)
		var v := (sin(TAU * phase) * 0.66
			+ sin(TAU * phase * 2.0) * 0.24
			+ sin(TAU * phase * 3.0) * 0.1) * gate
		var sample := int(clampf(v, -1.0, 1.0) * 7600.0)
		data.encode_s16(i * 2, sample)
	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = rate
	stream.data = data
	stream.loop_mode = AudioStreamWAV.LOOP_FORWARD
	stream.loop_begin = 0
	stream.loop_end = frames
	army_horn_player = AudioStreamPlayer.new()
	army_horn_player.stream = stream
	army_horn_player.volume_db = -60.0
	add_child(army_horn_player)

func _update_army_audio(delta: float) -> void:
	# Horn blares only while the truck is dispatched, louder as it
	# closes in; heat off or caught: it winds down and stops.
	var target := 0.0
	if army_active and army_truck and player:
		var dist := army_truck.position.distance_to(player.position)
		target = clampf(1.15 - dist / 95.0, 0.22, 1.0)
	army_horn_level = lerpf(army_horn_level, target,
		clampf(delta * 3.0, 0.0, 1.0))
	if army_horn_player == null:
		return
	if target > 0.0:
		if not army_horn_player.playing:
			army_horn_player.play()
		army_horn_player.volume_db = lerpf(-30.0, -12.0,
			clampf(army_horn_level, 0.0, 1.0))
	elif army_horn_level < 0.03 and army_horn_player.playing:
		army_horn_player.stop()
	elif army_horn_player.playing:
		army_horn_player.volume_db = lerpf(-30.0, -12.0,
			clampf(army_horn_level, 0.0, 1.0))

func _soldier_whistle() -> void:
	# Squad leader's whistle burst (v0.098): sound plus his right arm
	# up to his mouth for a moment, so it reads on screen too.
	soldier_whistles += 1
	soldier_whistle_flash = 0.55
	_play_sfx("whistle", rng.randf_range(0.97, 1.05))
	# v0.099: the whistle is also an evacuation order - villagers
	# within earshot of the leader throw their hands up and run
	# clear of the squad (and of you), then go back to rebuilding
	if army_deployed and not soldiers.is_empty():
		var leader: Node3D = soldiers[0]["node"]
		for v in villagers:
			var vnode: Node3D = v["node"]
			var away := Vector2(vnode.position.x - leader.position.x,
				vnode.position.z - leader.position.z)
			if away.length() < 20.0 and float(v["flee"]) <= 0.0:
				if away.length() < 0.2:
					away = Vector2(0, 1)
				v["flee"] = 2.8
				v["flee_dir"] = atan2(away.x, away.y)
				villagers_evacuated += 1

func _update_sheep_bleats(delta: float) -> void:
	# A sheep within earshot bleats every so often; far sheep stay
	# quiet so the meadow does not become a chorus from anywhere.
	sheep_bleat_timer -= delta
	if sheep_bleat_timer > 0.0 or not player:
		return
	sheep_bleat_timer = rng.randf_range(9.0, 17.0)
	var nearest := 14.0
	var found := false
	for m in mobs:
		if not m.has("wool_mats"):
			continue  # surface sheep only, not underground mobs
		var node: Node3D = m["node"]
		var dist := node.position.distance_to(player.position)
		if dist < nearest and node.position.y > -2.0:
			nearest = dist
			found = true
	if found:
		_play_sfx("baa", rng.randf_range(0.96, 1.05))

# ---------- environment ----------
func _build_environment() -> void:
	sun = DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-52, -35, 0)
	sun.shadow_enabled = true  # restored in v-l: shadows were not the cause
	sun.light_energy = 0.95
	add_child(sun)
	var we := WorldEnvironment.new()
	var env := Environment.new()
	# v0.01 bisect: in the web build only sky + HUD showed and the
	# flat green "ground" was the sky's ground colour, i.e. the
	# ProceduralSky may be covering every 3D object on WebGL. Use a plain
	# background colour (darkened underground in _update_darkness) and
	# colour ambient light instead of the sky.
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.35, 0.62, 0.88)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.75, 0.85, 0.95)
	env.ambient_light_energy = 0.55
	env.tonemap_exposure = 0.92
	env.tonemap_mode = Environment.TONE_MAPPER_ACES
	env.fog_enabled = false  # DEBUG: fog may wash out objects on web
	env.fog_light_color = Color(0.75, 0.85, 0.95)
	env.fog_density = 0.0035
	env.ambient_light_energy = 1.0
	world_env = env
	we.environment = env
	add_child(we)
	_build_clouds()
	_build_sky_bodies()

var cloud_root: Node3D
var tool_view: Node3D
var tool_views: Array = []  # v0.145 one viewmodel per tool
var swing_t := 1.0
# v0.144 tool weight: mass-driven swing phases + recoil spring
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
	{"kg": 14.0, "wind": 0.30, "strike": 0.18, "recover": 0.70,
		"arc": 130.0, "recoil": 2.2},
]
var swing_time := 99.0        # seconds since the swing started
var swing_level := 0          # tool level captured at the tap
var pending_hit_t := -1.0     # swing_time at which the hit lands
var pending_from := Vector3.ZERO
var pending_dir := Vector3.FORWARD
var pending_screen := Vector2(-1, -1)
var recoil_pos := 0.0         # spring: hand/camera kick, radians-ish
var recoil_vel := 0.0
var last_recoil := 0.0        # impulse of the last landed hit, selftest
var tool_lag := Vector2.ZERO  # view-lag spring (yaw, pitch)
var tool_lag_vel := Vector2.ZERO
var prev_yaw := 0.0
var prev_pitch := 0.0
var bob_phase := 0.0
var look_touch_start := Vector2.ZERO
var look_touch_moved := 0.0
# v0.123 (user report: view flies while moving+looking): touch roles
# are fixed at press (left=move, right=look), emulated mouse from
# touch is off in project.godot and ignored here while any finger is
# down, and one event can never turn the view more than the clamp.
const LOOK_SENS := 0.0032
const LOOK_MAX_REL := 40.0
var guide_arrow: Node3D
var guide_ring: Node3D
var guide_ring_label: Label3D
var guide_label: Label
var guide_kind := ''


func _hand_mat(color: Color) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = color
	m.roughness = 0.8
	m.emission_enabled = true
	m.emission = color
	m.emission_energy_multiplier = 0.1
	return m

func _build_hand(parent: Node3D, grip: Vector3) -> void:
	# v0.092 (user report): held items floated with no hand, reading
	# as objects placed in the world. Every held view now carries a
	# forearm coming in from the bottom-right corner, a sleeve cuff,
	# and a hand wrapped around the grip point, Minecraft-style.
	var skin := _hand_mat(Color(0.82, 0.55, 0.36))
	var sleeve := _hand_mat(Color(0.20, 0.42, 0.78))
	var dir := Vector3(0.24, -0.86, 0.45).normalized()
	var arm := MeshInstance3D.new()
	var ac := CylinderMesh.new()
	ac.top_radius = 0.052
	ac.bottom_radius = 0.062
	ac.height = 0.62
	ac.radial_segments = 12
	arm.mesh = ac
	arm.material_override = skin
	arm.transform = Transform3D(Basis(Quaternion(Vector3.UP, dir)),
		grip + dir * 0.30)
	arm.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	parent.add_child(arm)
	var cuff := MeshInstance3D.new()
	var cc := CylinderMesh.new()
	cc.top_radius = 0.072
	cc.bottom_radius = 0.082
	cc.height = 0.24
	cc.radial_segments = 12
	cuff.mesh = cc
	cuff.material_override = sleeve
	cuff.transform = Transform3D(Basis(Quaternion(Vector3.UP, dir)),
		grip + dir * 0.52)
	cuff.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	parent.add_child(cuff)
	var hand := MeshInstance3D.new()
	var hs := SphereMesh.new()
	hs.radius = 0.078
	hs.height = 0.156
	hs.radial_segments = 14
	hs.rings = 9
	hand.mesh = hs
	hand.material_override = skin
	hand.scale = Vector3(1.0, 0.88, 1.18)
	hand.position = grip
	hand.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	parent.add_child(hand)
	# three curled fingers across the front of the grip + a thumb
	for i in 3:
		var finger := MeshInstance3D.new()
		var fc := CylinderMesh.new()
		fc.top_radius = 0.019
		fc.bottom_radius = 0.019
		fc.height = 0.085
		fc.radial_segments = 8
		finger.mesh = fc
		finger.material_override = skin
		finger.position = grip + Vector3(-0.045 + float(i) * 0.045,
			-0.028, 0.062)
		finger.rotation_degrees = Vector3(18, 0, 90)
		finger.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		parent.add_child(finger)
	var thumb := MeshInstance3D.new()
	var tc := CylinderMesh.new()
	tc.top_radius = 0.021
	tc.bottom_radius = 0.021
	tc.height = 0.09
	tc.radial_segments = 8
	thumb.mesh = tc
	thumb.material_override = skin
	thumb.position = grip + Vector3(-0.075, 0.015, 0.045)
	thumb.rotation_degrees = Vector3(30, 0, 35)
	thumb.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	parent.add_child(thumb)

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

func _build_tool_view() -> void:
	# v0.145: first-person tool bottom-right; each of the 7 tools
	# has its own shape (was: one spoon scaled up). Grip at y=-0.15
	# where the shared hand sits; heads point +Y.
	tool_view = Node3D.new()
	tool_view.position = Vector3(0.44, -0.4, -1.0)
	tool_view.rotation_degrees = Vector3(-18, -12, 24)
	tool_view.scale = Vector3.ONE * 0.62
	camera.add_child(tool_view)
	var steel := _vm_mat(Color(0.72, 0.76, 0.83), 0.35, 0.35)
	var dark_steel := _vm_mat(Color(0.34, 0.37, 0.42), 0.45, 0.4)
	var wood := _vm_mat(Color(0.55, 0.38, 0.22), 0.0, 0.8)
	var wood_dark := _vm_mat(Color(0.4, 0.27, 0.16), 0.0, 0.85)
	tool_views.clear()
	for lvl in TOOLS.size():
		var root := Node3D.new()
		root.name = "tool%d" % lvl
		tool_view.add_child(root)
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
			6:  # planet drill: housing + spiral conical bit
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
	_build_hand(tool_view, Vector3(0, -0.15, 0))
	_sync_tool_view()

func _sync_tool_view() -> void:
	for i in tool_views.size():
		(tool_views[i] as Node3D).visible = i == tool_level


func _build_bucket_view() -> void:
	# v0.092: the bucket is held by its handle in your hand (hotbar
	# slot 2), not floating at lower-left like a placed object.
	# Blue water shows inside only while carrying.
	var root := Node3D.new()
	bucket_root = root
	root.position = Vector3(0.42, -0.5, -0.95)
	root.rotation_degrees = Vector3(12, -8, 0)
	root.scale = Vector3.ONE * 0.58
	camera.add_child(root)
	var steel := StandardMaterial3D.new()
	steel.albedo_color = Color(0.55, 0.62, 0.7)
	steel.metallic = 0.4
	steel.roughness = 0.4
	steel.emission_enabled = true
	steel.emission = Color(0.3, 0.34, 0.4)
	steel.emission_energy_multiplier = 0.15
	steel.cull_mode = BaseMaterial3D.CULL_DISABLED
	var body := MeshInstance3D.new()
	var cyl := CylinderMesh.new()
	cyl.top_radius = 0.17
	cyl.bottom_radius = 0.13
	cyl.height = 0.26
	cyl.radial_segments = 18
	cyl.cap_top = false
	body.mesh = cyl
	body.material_override = steel
	body.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	root.add_child(body)
	var rim := MeshInstance3D.new()
	var tor := TorusMesh.new()
	tor.inner_radius = 0.155
	tor.outer_radius = 0.18
	tor.rings = 24
	tor.ring_segments = 6
	rim.mesh = tor
	rim.rotation.x = PI / 2.0
	rim.position.y = 0.13
	rim.material_override = steel
	rim.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	root.add_child(rim)
	# flat rim ring around the mouth (the vertical torus is the handle)
	var lip := MeshInstance3D.new()
	var lt := TorusMesh.new()
	lt.inner_radius = 0.15
	lt.outer_radius = 0.175
	lt.rings = 24
	lt.ring_segments = 6
	lip.mesh = lt
	lip.position.y = 0.13
	lip.material_override = steel
	lip.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	root.add_child(lip)
	bucket_water_view = MeshInstance3D.new()
	var disc := CylinderMesh.new()
	disc.top_radius = 0.15
	disc.bottom_radius = 0.15
	disc.height = 0.02
	disc.radial_segments = 18
	bucket_water_view.mesh = disc
	var wmat := _mat()
	wmat.albedo_color = Color(0.15, 0.55, 0.95, 0.9)
	wmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	wmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	bucket_water_view.material_override = wmat
	bucket_water_view.position.y = 0.1
	bucket_water_view.visible = false
	bucket_water_view.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	root.add_child(bucket_water_view)
	bucket_fish_view = MeshInstance3D.new()
	var fb := SphereMesh.new()
	fb.radius = 0.09
	fb.height = 0.18
	fb.radial_segments = 10
	fb.rings = 6
	bucket_fish_view.mesh = fb
	bucket_fish_view.scale = Vector3(0.7, 0.8, 1.9)
	var ffmat := _mat()
	ffmat.albedo_color = Color(0.98, 0.55, 0.15)
	ffmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	bucket_fish_view.material_override = ffmat
	bucket_fish_view.position = Vector3(0, 0.14, 0)
	bucket_fish_view.rotation_degrees = Vector3(-18, 25, 0)
	bucket_fish_view.visible = false
	bucket_fish_view.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	root.add_child(bucket_fish_view)
	_build_hand(root, Vector3(0, 0.31, 0))

func _held_root() -> Node3D:
	var root := Node3D.new()
	root.position = Vector3(0.42, -0.42, -0.95)
	root.rotation_degrees = Vector3(8, -10, 6)
	root.scale = Vector3.ONE * 0.6
	root.visible = false
	camera.add_child(root)
	return root

func _build_torch_view() -> void:
	# held torch (hotbar slot 3): wooden stick, wrapped head, flame
	torch_view = _held_root()
	var stick := MeshInstance3D.new()
	var sc := CylinderMesh.new()
	sc.top_radius = 0.028
	sc.bottom_radius = 0.036
	sc.height = 0.52
	sc.radial_segments = 10
	stick.mesh = sc
	stick.material_override = _hand_mat(Color(0.45, 0.30, 0.16))
	stick.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	torch_view.add_child(stick)
	var head := MeshInstance3D.new()
	var hc := CylinderMesh.new()
	hc.top_radius = 0.055
	hc.bottom_radius = 0.042
	hc.height = 0.14
	hc.radial_segments = 10
	head.mesh = hc
	head.material_override = _hand_mat(Color(0.30, 0.20, 0.12))
	head.position.y = 0.3
	head.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	torch_view.add_child(head)
	var flame := MeshInstance3D.new()
	var fs := SphereMesh.new()
	fs.radius = 0.07
	fs.height = 0.14
	fs.radial_segments = 10
	fs.rings = 7
	flame.mesh = fs
	var fmat := StandardMaterial3D.new()
	fmat.albedo_color = Color(1.0, 0.55, 0.12)
	fmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	flame.material_override = fmat
	flame.scale = Vector3(0.8, 1.5, 0.8)
	flame.position.y = 0.45
	flame.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	torch_view.add_child(flame)
	_build_hand(torch_view, Vector3(0, -0.12, 0))

func _build_can_view() -> void:
	# held jerrycan (hotbar slot 4): red body, handle on top
	can_view = _held_root()
	can_view.position.y = -0.5
	var body := MeshInstance3D.new()
	var bb := BoxMesh.new()
	bb.size = Vector3(0.3, 0.38, 0.16)
	body.mesh = bb
	body.material_override = _hand_mat(Color(0.82, 0.16, 0.12))
	body.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	can_view.add_child(body)
	var handle := MeshInstance3D.new()
	var hb := BoxMesh.new()
	hb.size = Vector3(0.24, 0.045, 0.07)
	handle.mesh = hb
	handle.material_override = _hand_mat(Color(0.62, 0.10, 0.08))
	handle.position.y = 0.24
	handle.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	can_view.add_child(handle)
	_build_hand(can_view, Vector3(0, 0.26, 0))

func _build_pump_view() -> void:
	# held pump unit (hotbar slot 2 after the upgrade replaces the
	# bucket): red body, blue hose loop, nozzle in hand
	pump_view = _held_root()
	pump_view.position.y = -0.48
	var body := MeshInstance3D.new()
	var bb := BoxMesh.new()
	bb.size = Vector3(0.34, 0.26, 0.24)
	body.mesh = bb
	body.material_override = _hand_mat(Color(0.85, 0.22, 0.16))
	body.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	pump_view.add_child(body)
	var hose := MeshInstance3D.new()
	var ht := TorusMesh.new()
	ht.inner_radius = 0.13
	ht.outer_radius = 0.17
	ht.rings = 20
	ht.ring_segments = 8
	hose.mesh = ht
	hose.material_override = _hand_mat(Color(0.15, 0.4, 0.9))
	hose.rotation.x = PI / 2.0
	hose.position = Vector3(0, 0.05, 0.14)
	hose.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	pump_view.add_child(hose)
	var grip_bar := MeshInstance3D.new()
	var gb := BoxMesh.new()
	gb.size = Vector3(0.26, 0.04, 0.06)
	grip_bar.mesh = gb
	grip_bar.material_override = _hand_mat(Color(0.25, 0.25, 0.28))
	grip_bar.position.y = 0.2
	grip_bar.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	pump_view.add_child(grip_bar)
	_build_hand(pump_view, Vector3(0, 0.22, 0))

func _build_clouds() -> void:
	# Fluffy drifting clouds: clusters of flattened white puffs.
	cloud_root = Node3D.new()
	add_child(cloud_root)
	var mat := StandardMaterial3D.new()
	cloud_mat = mat
	mat.albedo_color = Color(1, 1, 1, 0.95)
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.roughness = 1.0  # shaded spheres read as volume, not flat discs
	var puff := SphereMesh.new()
	puff.radius = 1.0
	puff.height = 2.0
	puff.radial_segments = 10
	puff.rings = 6
	for i in 16:
		var cloud := Node3D.new()
		var cx := rng.randf_range(-110.0, 110.0)
		var cz := rng.randf_range(-110.0, 110.0)
		cloud.position = Vector3(cx, rng.randf_range(38.0, 55.0), cz)
		var n := rng.randi_range(5, 8)
		for j in n:
			var m := MeshInstance3D.new()
			m.mesh = puff
			m.material_override = mat
			m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			var sc := rng.randf_range(2.2, 4.6)
			# centre puff tallest, edges lower: a cumulus silhouette
			var lift := 1.6 if j == 0 else rng.randf_range(-0.4, 0.8)
			m.scale = Vector3(sc * 1.35, sc * 0.8, sc)
			m.position = Vector3(rng.randf_range(-5.0, 5.0), lift, rng.randf_range(-2.4, 2.4))
			cloud.add_child(m)
		cloud_root.add_child(cloud)

# ---------- day / night cycle (v3) ----------
func _build_sky_bodies() -> void:
	# Stars: one MultiMesh of tiny unshaded spheres on a dome, faded in
	# at night. Moon: one pale sphere opposite the sun.
	var star := SphereMesh.new()
	star.radius = 0.55
	star.height = 1.1
	star.radial_segments = 6
	star.rings = 4
	var ts: Array = []
	var srng := RandomNumberGenerator.new()
	srng.seed = 20261217
	for i in 320:
		var az := srng.randf_range(0.0, TAU)
		var el := srng.randf_range(0.12, 1.45)
		var pos := Vector3(cos(az) * cos(el), sin(el), sin(az) * cos(el)) * 185.0
		var sc := srng.randf_range(0.6, 1.7)
		ts.append(Transform3D(Basis().scaled(Vector3.ONE * sc), pos))
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.mesh = star
	mm.instance_count = ts.size()
	for i in ts.size():
		mm.set_instance_transform(i, ts[i])
	var mmi := MultiMeshInstance3D.new()
	mmi.multimesh = mm
	mmi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mmi.custom_aabb = AABB(Vector3(-200, -10, -200), Vector3(400, 220, 400))
	star_mat = StandardMaterial3D.new()
	star_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	star_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	star_mat.albedo_color = Color(1, 1, 1, 0.0)
	mmi.material_override = star_mat
	add_child(mmi)
	moon = MeshInstance3D.new()
	var moon_mesh := SphereMesh.new()
	moon_mesh.radius = 5.0
	moon_mesh.height = 10.0
	moon_mesh.radial_segments = 20
	moon_mesh.rings = 12
	moon.mesh = moon_mesh
	moon.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var moon_mat := StandardMaterial3D.new()
	moon_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	moon_mat.albedo_color = Color(0.92, 0.94, 0.98)
	moon.material_override = moon_mat
	add_child(moon)

func day_factor(hour: float) -> float:
	# 1 = full daylight, 0 = night; smooth dawn (5-7h) and dusk (17-19h)
	return smoothstep(5.0, 7.0, hour) * (1.0 - smoothstep(17.0, 19.0, hour))

func _sky_color(hour: float) -> Color:
	var f := day_factor(hour)
	var col := Color(0.03, 0.05, 0.13).lerp(Color(0.35, 0.62, 0.88), f)
	# warm tint while the sun is low (dawn / dusk)
	var low := clampf(1.0 - absf(sin((hour - 6.0) / 12.0 * PI)) * 2.2, 0.0, 1.0)
	if hour > 4.5 and hour < 20.0:
		col = col.lerp(Color(0.95, 0.55, 0.32), low * 0.45)
	return col

func _clock_text() -> String:
	var hh := int(day_hour)
	var mm := int((day_hour - hh) * 60.0)
	var phase := "夜"
	if day_hour >= 5.0 and day_hour < 8.0: phase = "朝"
	elif day_hour >= 8.0 and day_hour < 16.5: phase = "昼"
	elif day_hour >= 16.5 and day_hour < 19.0: phase = "夕方"
	var wx := "雷雨" if raining else ("虹" if rainbow_timer > 0.0 else "晴れ")
	return "%s %02d:%02d %s" % [phase, hh, mm, wx]

func _update_daynight(delta: float) -> void:
	day_hour = fmod(day_hour + delta * 24.0 / DAY_LENGTH_SEC, 24.0)
	var f := day_factor(day_hour)
	# sun arcs east->west; at night it becomes faint blue moonlight so
	# shapes stay readable but the world is clearly night
	var ang := (day_hour - 6.0) / 12.0 * PI  # 0 at 6h, PI at 18h
	sun.rotation_degrees = Vector3(-rad_to_deg(sin(ang)) * 0.9 - 4.0,
		-35.0 - rad_to_deg(ang) * 0.55, 0)
	sun.light_energy = lerpf(0.30, 0.95, f) * (1.0 - 0.45 * rain_level)
	sun.light_color = Color(0.55, 0.65, 0.95).lerp(Color(1.0, 0.97, 0.9), f)
	if star_mat:
		star_mat.albedo_color.a = (1.0 - f) * 0.95
	if moon:
		moon.visible = f < 0.85
		var mang := (day_hour - 18.0) / 12.0 * PI
		moon.position = Vector3(cos(mang) * 120.0,
			maxf(sin(mang), -0.2) * 52.0 + 24.0, -110.0)
	if cloud_mat:
		var c := Color(0.34, 0.38, 0.52, 0.95).lerp(Color(1, 1, 1, 0.95), f)
		cloud_mat.albedo_color = c.lerp(Color(0.42, 0.46, 0.55, 0.97), rain_level)
	if sea_mat:
		sea_mat.set_shader_parameter("albedo",
			Color(0.02, 0.08, 0.22, 0.85).lerp(
				Color(0.08, 0.42, 0.82, 0.78), f))

# ---------- terrain ----------
func _noise(x: float, z: float) -> float:
	return sin(x * 0.045) * cos(z * 0.038) * 3.2 \
		+ sin(x * 0.013 + 2.0) * cos(z * 0.017 + 1.0) * 6.0 \
		+ sin(x * 0.11) * sin(z * 0.09) * 0.7

func _generate_heights() -> void:
	# The world shape (island, pond basin, river channel, shaft) is
	# analytic at 1 m; upsample it bilinearly to the 0.125 m digging
	# grid so the world is unchanged but a spoon scoop has real
	# vertices to shape. Digging then deforms the fine grid.
	var coarse := PackedFloat32Array()
	coarse.resize((BASE_GRID + 1) * (BASE_GRID + 1))
	for iz in BASE_GRID + 1:
		for ix in BASE_GRID + 1:
			var x := (float(ix) / BASE_GRID - 0.5) * WORLD
			var z := (float(iz) / BASE_GRID - 0.5) * WORLD
			var d := Vector2(x, z).length()
			var h := 4.0 + _noise(x, z) + maxf(0.0, d - 55.0) * 0.1
			# island: the land sinks into a real seabed toward the edges,
			# so the sea has depth, seaweed and fish. Inland stays dry.
			var sea_t := smoothstep(64.0, 90.0, d)
			h = lerpf(h, -4.5 + _noise(x * 0.5, z * 0.5) * 0.4, sea_t)
			var vd := Vector2(x, z - 10.0).length()
			if vd < 38.0:
				# flat town plateau covering every district (v0.105):
				# plaza, market west, koban/gas east, plots north
				h = lerpf(4.0, h, smoothstep(27.0, 38.0, vd))
			# village pond basin (v0.046): a real bounded hollow, so the
			# pond water inside it can drop when scooped and rise when poured
			var pd := Vector2(x, z).distance_to(POND_POS)
			if pd < 2.4:
				h = lerpf(3.3, h, smoothstep(1.15, 2.4, pd))
			# harbour pad (v0.079): flat ground for the port warehouse
			# and pier root on the east coast, blending into the hill
			var hd := Vector2(x, z).distance_to(PORT_POS)
			if hd < 15.0:
				h = lerpf(3.3, h, smoothstep(8.5, 15.0, hd))
			# river channel: bed below the water profile, banks blended out
			var ri := river_info(Vector2(x, z))
			if ri["dist"] < 4.2:
				var bed: float = ri["water_y"] - 0.95
				var t := smoothstep(1.9, 4.2, ri["dist"])
				h = lerpf(bed, h, t)
			# v0.110: no pre-dug shaft. The ground above the cave is
			# ordinary dry land (the old funnel dipped below sea level,
			# so sea tiles pooled in the entrance). Dig down to find it.
			coarse[iz * (BASE_GRID + 1) + ix] = h
	heights = PackedFloat32Array()
	heights.resize((GRID + 1) * (GRID + 1))
	var ratio := float(GRID) / float(BASE_GRID)
	for iz in GRID + 1:
		var fz := float(iz) / ratio
		var cz := mini(int(fz), BASE_GRID - 1)
		var tz := fz - float(cz)
		var row0 := cz * (BASE_GRID + 1)
		var row1 := row0 + BASE_GRID + 1
		var out_row := iz * (GRID + 1)
		for ix in GRID + 1:
			var fx := float(ix) / ratio
			var cx := mini(int(fx), BASE_GRID - 1)
			var tx := fx - float(cx)
			var a := coarse[row0 + cx]
			var b := coarse[row0 + cx + 1]
			var c := coarse[row1 + cx]
			var e := coarse[row1 + cx + 1]
			heights[out_row + ix] = lerpf(lerpf(a, b, tx),
				lerpf(c, e, tx), tz)
	original_heights = heights.duplicate()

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

func _patch_noise(x: float, z: float) -> float:
	return sin(x * 0.21 + sin(z * 0.17) * 2.0) * cos(z * 0.19 + sin(x * 0.13) * 2.0)

func _terrain_color(h: float, slope: float, x := 0.0, z := 0.0) -> Color:
	if h < -1.0:
		return Color(0.32, 0.3, 0.32)  # exposed rock in the shaft
	if h < SEA_Y + 0.5:
		# sand only at the real coast; a dug inland crater is dirt and rock,
		# never water-colored
		if Vector2(x, z).length() > 50.0:
			return Color(0.85, 0.78, 0.55)
		return Color(0.4, 0.31, 0.22)
	if slope > 0.5:
		# cliff: banded rock strata
		var band := int(floor(h * 1.4)) % 3
		return [Color(0.4, 0.34, 0.3), Color(0.5, 0.42, 0.34),
			Color(0.34, 0.3, 0.28)][band]
	if h > 17.0:
		return Color(0.95, 0.96, 0.98)
	var n := _patch_noise(x, z)
	var n2 := _patch_noise(x * 2.7 + 40.0, z * 2.7)
	if n > 0.62:
		return Color(0.45, 0.34, 0.22)  # bare dirt patch
	if n < -0.68:
		return Color(0.38, 0.36, 0.34)  # gravel / exposed rock
	if h < SEA_Y + 1.1 and n2 > 0.25:
		return Color(0.3, 0.26, 0.2)  # wet mud near water
	var grass := Color(0.16, 0.42, 0.16).lerp(Color(0.3, 0.54, 0.2),
		clampf(h / 14.0, 0.0, 1.0))
	return grass.lerp(Color(0.42, 0.58, 0.22), clampf(n2 * 0.5 + 0.5, 0.0, 1.0) * 0.45)

func _terrain_indices(step: int) -> PackedInt32Array:
	if terrain_index_cache.has(step):
		return terrain_index_cache[step]
	var n := CHUNK / step
	var indices := PackedInt32Array()
	indices.resize(n * n * 6)
	var k := 0
	for iz in n:
		for ix in n:
			var a := iz * (n + 1) + ix
			var b := a + 1
			var c := a + n + 1
			var d := c + 1
			# alternate the quad diagonal checkerboard-style, so a
			# small scoop's colour/depth interpolation does not read
			# as a diamond aligned with one diagonal
			if (ix + iz) % 2 == 0:
				indices[k] = a
				indices[k + 1] = b
				indices[k + 2] = c
				indices[k + 3] = b
				indices[k + 4] = d
				indices[k + 5] = c
			else:
				indices[k] = a
				indices[k + 1] = b
				indices[k + 2] = d
				indices[k + 3] = a
				indices[k + 4] = d
				indices[k + 5] = c
			k += 6
	terrain_index_cache[step] = indices
	return indices

func _build_chunk_mesh(chunk: Dictionary) -> void:
	# One 16 m chunk of the heightfield. Fine chunks sample every
	# 0.125 m cell (a spoon scoop is ~4x6 vertices, smooth rim);
	# coarse chunks sample every 1 m, as the whole terrain used to.
	var step := 1 if bool(chunk["fine"]) else 8
	var n := CHUNK / step
	var cell := WORLD / GRID
	var ox: int = chunk["cx"] * CHUNK
	var oz: int = chunk["cz"] * CHUNK
	var verts := PackedVector3Array()
	var normals := PackedVector3Array()
	var colors := PackedColorArray()
	verts.resize((n + 1) * (n + 1))
	normals.resize((n + 1) * (n + 1))
	colors.resize((n + 1) * (n + 1))
	var vi := 0
	for jz in n + 1:
		var iz := oz + jz * step
		var z := (float(iz) / GRID - 0.5) * WORLD
		for jx in n + 1:
			var ix := ox + jx * step
			var x := (float(ix) / GRID - 0.5) * WORLD
			var idx := iz * (GRID + 1) + ix
			var h := heights[idx]
			var hx0 := heights[iz * (GRID + 1) + maxi(ix - step, 0)]
			var hx1 := heights[iz * (GRID + 1) + mini(ix + step, GRID)]
			var hz0 := heights[maxi(iz - step, 0) * (GRID + 1) + ix]
			var hz1 := heights[mini(iz + step, GRID) * (GRID + 1) + ix]
			var dhdx := (hx1 - hx0) / (2.0 * cell * step)
			var dhdz := (hz1 - hz0) / (2.0 * cell * step)
			verts[vi] = Vector3(x, h, z)
			normals[vi] = Vector3(-dhdx, 1.0, -dhdz).normalized()
			var slope := absf(dhdx) + absf(dhdz)
			var col := _terrain_color(h, slope, x, z)
			# dug soil reads as bare dirt, blending in with depth, so a
			# fresh scoop is visible as a smooth brown hollow
			var dug := original_heights[idx] - h
			if dug > 0.015 and h > -1.0:
				col = col.lerp(Color(0.34, 0.23, 0.14),
					clampf(dug * 11.0, 0.0, 0.95))
			col.a = _puddle_factor(ix, iz, h, slope, col)  # v0.139
			colors[vi] = col
			vi += 1
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = verts
	arrays[Mesh.ARRAY_NORMAL] = normals
	arrays[Mesh.ARRAY_COLOR] = colors
	arrays[Mesh.ARRAY_COLOR] = colors
	arrays[Mesh.ARRAY_INDEX] = _terrain_indices(step)
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	(chunk["mi"] as MeshInstance3D).mesh = mesh

func _build_chunk_collision(chunk: Dictionary) -> void:
	var cell := WORLD / GRID
	var ox: int = chunk["cx"] * CHUNK
	var oz: int = chunk["cz"] * CHUNK
	var data := PackedFloat32Array()
	for jz in CHUNK + 1:
		var row := (oz + jz) * (GRID + 1) + ox
		data.append_array(heights.slice(row, row + CHUNK + 1))
	var shape := HeightMapShape3D.new()
	shape.map_width = CHUNK + 1
	shape.map_depth = CHUNK + 1
	shape.map_data = data
	var col: CollisionShape3D = chunk["shape"]
	col.shape = shape
	col.scale = Vector3(cell, 1.0, cell)

# v0.139: how much standing water a vertex can hold. Real
# cause and effect: flat hollows collect it (a dug scoop too,
# since this reads the current heights), slopes shed it, the
# sea and the snowline never puddle.
func _puddle_factor(ix: int, iz: int, h: float, slope: float,
		base := Color(0.45, 0.34, 0.22)) -> float:
	if h < SEA_Y + 0.18 or h > 15.5 or slope > 0.34:
		return 0.0
	var r := 20  # 2.5 m ring: is this spot a hollow?
	var ring := 0.0
	for d in [Vector2i(r, 0), Vector2i(-r, 0), Vector2i(0, r),
			Vector2i(0, -r), Vector2i(r, r), Vector2i(-r, -r),
			Vector2i(r, -r), Vector2i(-r, r)]:
		var jx := clampi(ix + d.x, 0, GRID)
		var jz := clampi(iz + d.y, 0, GRID)
		ring += heights[jz * (GRID + 1) + jx]
	ring /= 8.0
	var hollow := clampf((ring - h - 0.01) * 7.0, 0.0, 1.0)
	var flat := clampf(1.0 - slope * 2.6, 0.0, 1.0)
	# flat dirt and paths puddle first, grass sheds most of it
	var absorb := clampf(0.85 - (base.g - base.r) * 2.0, 0.35, 1.0)
	return flat * absorb * (0.38 + 0.62 * hollow)

func _puddle_factor_at(ix: int, iz: int) -> float:
	# same bake, with the real local slope (dev checks / shots)
	var h := heights[iz * (GRID + 1) + ix]
	var cell := WORLD / GRID
	var dhdx := (heights[iz * (GRID + 1) + mini(ix + 8, GRID)]
		- heights[iz * (GRID + 1) + maxi(ix - 8, 0)]) / (16.0 * cell)
	var dhdz := (heights[mini(iz + 8, GRID) * (GRID + 1) + ix]
		- heights[maxi(iz - 8, 0) * (GRID + 1) + ix]) / (16.0 * cell)
	return _puddle_factor(ix, iz, h, absf(dhdx) + absf(dhdz))

func _terrain_material() -> ShaderMaterial:
	# vertex COLOR rgb = ground colour, a = puddle factor (v0.139)
	var sh := Shader.new()
	sh.code = """
shader_type spatial;
render_mode cull_disabled, diffuse_burley, specular_schlick_ggx;
uniform float wetness = 0.0;
uniform float rain_level = 0.0;
varying vec3 wp;
varying vec4 vcol;
float hash12(vec2 p) {
	vec3 p3 = fract(vec3(p.xyx) * 0.1031);
	p3 += dot(p3, p3.yzx + 33.33);
	return fract((p3.x + p3.y) * p3.z);
}
float vnoise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash12(i), hash12(i + vec2(1, 0)), f.x),
		mix(hash12(i + vec2(0, 1)), hash12(i + vec2(1, 1)), f.x),
		f.y);
}
varying vec3 wn;
void vertex() {
	wp = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	wn = normalize((MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz);
	vcol = COLOR;
}
void fragment() {
	vec3 base = vcol.rgb;
	float lum = dot(base, vec3(0.333));
	// soil and sand drink deepest, grass less, snow least
	float absorb = clamp(0.76 - (base.g - base.r) * 2.4, 0.26, 0.72);
	absorb *= 1.0 - smoothstep(0.72, 0.92, lum) * 0.8;
	float wet = wetness * absorb;
	vec3 col = base * (1.0 - wet * 0.40);
	col = mix(vec3(dot(col, vec3(0.333))), col, 1.0 + wet * 0.35);
	float rough = mix(0.95, 0.42, wet);
	float spec = mix(0.22, 0.65, wet);
	// standing water only once the ground is saturated, only
	// in the baked hollows; it shrinks back as the ground dries
	// baked hollows hold the most; flat dirt and paths also
	// puddle in patches, grass and slopes shed the water
	float pud_patch = smoothstep(0.52, 0.74,
		vnoise(wp.xz * 0.32) * 0.65 + vnoise(wp.xz * 0.09) * 0.35);
	float flatness = smoothstep(0.86, 0.985, wn.y);
	float hold = max(vcol.a, pud_patch * flatness * absorb * 0.85);
	float pud = smoothstep(0.26, 0.62,
		hold * smoothstep(0.45, 0.95, wetness));
	if (pud > 0.003) {
		float fres = pow(1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0),
			2.0);
		vec3 water = mix(vec3(0.16, 0.20, 0.23),
			vec3(0.44, 0.54, 0.63), 0.30 + fres * 0.55);
		if (rain_level > 0.02) {
			vec2 cell = floor(wp.xz * 3.4);
			float hh = hash12(cell);
			vec2 cpos = (cell + 0.2 + 0.6 * vec2(hh,
				hash12(cell + 7.0))) / 3.4;
			float rr = length(wp.xz - cpos);
			float phase = fract(TIME * 0.9 + hh * 7.0);
			float ring = smoothstep(0.024, 0.0,
				abs(rr - phase * 0.11)) * (1.0 - phase);
			water += vec3(0.18) * ring * rain_level;
		}
		col = mix(col, water, pud);
		rough = mix(rough, 0.06, pud);
		spec = mix(spec, 1.0, pud);
	}
	ALBEDO = col;
	ROUGHNESS = rough;
	SPECULAR = spec;
}
"""
	var m := ShaderMaterial.new()
	m.shader = sh
	return m

func _build_terrain() -> void:
	terrain_vertex_count = (GRID + 1) * (GRID + 1)
	if terrain_chunks.is_empty():
		terrain_mat = _terrain_material()
		for cz in CHUNKS:
			for cx in CHUNKS:
				var mi := MeshInstance3D.new()
				mi.material_override = terrain_mat
				mi.custom_aabb = AABB(
					Vector3(-WORLD / 2.0 + cx * 16.0, -25.0,
						-WORLD / 2.0 + cz * 16.0),
					Vector3(16.0, 70.0, 16.0))
				add_child(mi)
				var body := StaticBody3D.new()
				body.collision_layer = 2
				body.collision_mask = 0
				body.position = Vector3(
					-WORLD / 2.0 + (cx + 0.5) * 16.0, 0.0,
					-WORLD / 2.0 + (cz + 0.5) * 16.0)
				var col := CollisionShape3D.new()
				body.add_child(col)
				add_child(body)
				var chunk := {"mi": mi, "body": body, "shape": col,
					"cx": cx, "cz": cz, "fine": false}
				terrain_chunks.append(chunk)
				_build_chunk_mesh(chunk)
				_build_chunk_collision(chunk)
		terrain_mesh_instance = terrain_chunks[0]["mi"]
		terrain_body = terrain_chunks[0]["body"]
		terrain_shape = terrain_chunks[0]["shape"]
		_update_terrain_lod(true)
	else:
		for chunk in terrain_chunks:
			_build_chunk_mesh(chunk)
			_build_chunk_collision(chunk)

func _rebuild_terrain_region(center: Vector3, radius: float) -> void:
	# Rebuild only the chunks a dig touched (plus a margin for edge
	# normals), instead of the whole 2.4M-vertex heightfield.
	var r := radius + 0.35
	var min_cx := clampi(int(floor((center.x - r + WORLD / 2.0) / 16.0)),
		0, CHUNKS - 1)
	var max_cx := clampi(int(floor((center.x + r + WORLD / 2.0) / 16.0)),
		0, CHUNKS - 1)
	var min_cz := clampi(int(floor((center.z - r + WORLD / 2.0) / 16.0)),
		0, CHUNKS - 1)
	var max_cz := clampi(int(floor((center.z + r + WORLD / 2.0) / 16.0)),
		0, CHUNKS - 1)
	for cz in range(min_cz, max_cz + 1):
		for cx in range(min_cx, max_cx + 1):
			var chunk: Dictionary = terrain_chunks[cz * CHUNKS + cx]
			_build_chunk_mesh(chunk)
			_build_chunk_collision(chunk)

func _update_terrain_lod(force := false) -> void:
	# Fine 0.125 m chunks within ~30 m of the player (where digging
	# shape is visible), coarse 1 m chunks beyond. One conversion per
	# call unless forced, so walking never hitches on a batch.
	var center := Vector2(0, 27)
	if player:
		center = Vector2(player.position.x, player.position.z)
	for chunk in terrain_chunks:
		var cc := Vector2(-WORLD / 2.0 + (chunk["cx"] + 0.5) * 16.0,
			-WORLD / 2.0 + (chunk["cz"] + 0.5) * 16.0)
		var want_fine := cc.distance_to(center) < 34.0
		if want_fine != bool(chunk["fine"]):
			chunk["fine"] = want_fine
			_build_chunk_mesh(chunk)
			if not force:
				return


# ---------- living water (v0.139, realism pillar) ----------
# One shader for sea and river. Vertex COLOR carries the shore
# data baked from the real terrain: r = shallowness (0 deep,
# 0.88 at the waterline, 1 above it), g/b = uphill (sea) or
# downstream (river) direction encoded 0..1. Waves travel with
# the shared wind field, flatten and foam over the shallows,
# and the waterline laps up the beach and retreats. Rain rings
# and a wading ripple around the player are cause-and-effect,
# not decoration: no rain / dry feet, no rings.
var _water_shader: Shader

func _water_material(albedo: Color, amp: float, shore: float,
		flow: float) -> ShaderMaterial:
	if not _water_shader:
		_water_shader = Shader.new()
		_water_shader.code = """
shader_type spatial;
render_mode blend_mix, depth_draw_never, cull_disabled,
	diffuse_burley, specular_schlick_ggx;
uniform vec4 albedo : source_color = vec4(0.08, 0.42, 0.82, 0.78);
uniform vec3 wind_vec = vec3(0.5, 0.0, 0.4);
uniform vec2 wind_dir = vec2(0.8, 0.6);
uniform vec3 player_pos = vec3(0.0, -100.0, 0.0);
uniform float rain_level = 0.0;
uniform float wave_amp = 0.09;
uniform float shore_data = 1.0;
uniform float flow_data = 0.0;
varying vec3 wp;
varying vec4 vcol;
varying float crest;
float hash12(vec2 p) {
	vec3 p3 = fract(vec3(p.xyx) * 0.1031);
	p3 += dot(p3, p3.yzx + 33.33);
	return fract((p3.x + p3.y) * p3.z);
}
void vertex() {
	wp = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	vcol = COLOR;
	float shallow = shore_data > 0.5 ? COLOR.r : 0.45;
	vec2 uphill = COLOR.gb * 2.0 - 1.0;
	float wspeed = length(wind_vec.xz);
	// waves shoal: full height offshore, flatten at the beach
	float shoal = 1.0 - 0.78 * smoothstep(0.60, 0.92, shallow);
	float amp = wave_amp * (0.45 + 0.65 * wspeed) * shoal;
	vec2 side = vec2(-wind_dir.y, wind_dir.x);
	float p1 = dot(wp.xz, wind_dir) * 0.52
		- TIME * (1.05 + wspeed * 0.85);
	float p2 = dot(wp.xz, side) * 0.86
		+ dot(wp.xz, wind_dir) * 0.24 - TIME * 1.65;
	float h = (sin(p1) * 0.68 + sin(p2) * 0.32) * amp;
	vec2 grad = (wind_dir * (cos(p1) * 0.68 * 0.52)
		+ (side * 0.86 + wind_dir * 0.24) * (cos(p2) * 0.32))
		* amp;
	if (flow_data > 0.5) {
		// river: ripples run downstream along the baked flow dir
		float pf = dot(wp.xz, uphill) * 2.1 - TIME * 4.2;
		h += sin(pf) * wave_amp * 0.55;
		grad += uphill * cos(pf) * wave_amp * 1.15;
	}
	crest = amp > 0.001 ? h / max(amp, 0.001) : 0.0;
	VERTEX.y += h;
	NORMAL = normalize(vec3(-grad.x, 1.0, -grad.y));
	if (shore_data > 0.5) {
		// the waterline laps up the sand and retreats; phase
		// varies along the coast so the whole island never
		// pulses in sync
		float lap_band = smoothstep(0.55, 0.90, shallow);
		float lap = lap_band * (0.5 + 0.5 * sin(TIME * 0.85
			+ wp.x * 0.075 + wp.z * 0.058));
		VERTEX.xz += uphill * lap * 0.60;
		VERTEX.y += lap * 0.045;
	}
}
void fragment() {
	float shallow = shore_data > 0.5 ? vcol.r : 0.45;
	vec3 deep = albedo.rgb * 0.86;
	vec3 shoal_col = mix(albedo.rgb, vec3(0.20, 0.62, 0.66),
		0.38);
	vec3 col = mix(deep, shoal_col,
		smoothstep(0.15, 0.88, shallow));
	// sun glitter on crests + fresnel sky sheen
	col += vec3(0.07, 0.09, 0.10) * smoothstep(0.35, 1.0, crest);
	float fres = pow(1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0), 3.0);
	col = mix(col, vec3(0.55, 0.72, 0.88), fres * 0.25);
	// moving foam bands where the water shallows and breaks
	float n = sin(wp.x * 2.1 + sin(wp.z * 1.7) * 2.0)
		* sin(wp.z * 2.3 + sin(wp.x * 1.3) * 2.0);
	float band = sin(shallow * 14.0 - TIME * 1.9 + n * 2.4);
	float foam = smoothstep(0.68, 0.90, shallow)
		* smoothstep(0.45, 0.95, band) * 0.40 * shore_data;
	foam += smoothstep(0.90, 0.985, shallow) * 0.45 * shore_data;
	foam += smoothstep(0.82, 1.0, crest) * 0.12
		* clamp(length(wind_vec.xz), 0.0, 1.5);
	// rain stipple: expanding rings in hashed cells
	if (rain_level > 0.02) {
		vec2 cell = floor(wp.xz * 2.2);
		float hh = hash12(cell);
		vec2 cpos = (cell + 0.2 + 0.6 * vec2(hh,
			hash12(cell + 7.0))) / 2.2;
		float rr = length(wp.xz - cpos);
		float phase = fract(TIME * 0.85 + hh * 7.0);
		float ring = smoothstep(0.028, 0.0,
			abs(rr - phase * 0.17)) * (1.0 - phase);
		foam += ring * rain_level * 0.38;
	}
	// ripple ring around the wading player
	float pd = length(wp.xz - player_pos.xz);
	if (pd < 2.4 && abs(player_pos.y - wp.y) < 1.6) {
		float ring = smoothstep(0.10, 0.0,
			abs(pd - 0.45 - 0.35 * sin(TIME * 2.6)))
			* (1.0 - pd / 2.4);
		foam += ring * 0.5;
	}
	foam = clamp(foam, 0.0, 1.0);
	col = mix(col, vec3(0.96, 0.99, 1.0), foam);
	ALBEDO = col;
	ALPHA = clamp(albedo.a
		* (1.0 - smoothstep(0.94, 1.0, shallow) * shore_data)
		+ foam * 0.35, 0.0, 1.0);
	ROUGHNESS = mix(0.28, 0.55, foam);
	SPECULAR = 0.40;
}
"""
	var mat := ShaderMaterial.new()
	mat.shader = _water_shader
	mat.set_shader_parameter("albedo", albedo)
	mat.set_shader_parameter("wave_amp", amp)
	mat.set_shader_parameter("shore_data", shore)
	mat.set_shader_parameter("flow_data", flow)
	water_mats.append(mat)
	return mat

# GDScript mirror of the shader wave height, for the selftest:
# amplitude grows with wind and flattens over the shallows.
func _wave_height_at(pos: Vector2, t: float, shallow: float) -> float:
	var shoal := 1.0 - 0.78 * smoothstep(0.60, 0.92, shallow)
	var amp := 0.09 * (0.45 + 0.65 * wind_strength) * shoal
	var side := Vector2(-wind_dir.y, wind_dir.x)
	var p1 := pos.dot(wind_dir) * 0.52 - t * (1.05 + wind_strength * 0.85)
	var p2 := pos.dot(side) * 0.86 + pos.dot(wind_dir) * 0.24 - t * 1.65
	return (sin(p1) * 0.68 + sin(p2) * 0.32) * amp

# GDScript mirror of the shore lap: 0 in deep water, pulsing
# 0..0.6 m up the beach at the waterline.
func _shore_lap_at(pos: Vector2, t: float, shallow: float) -> float:
	var band := smoothstep(0.55, 0.90, shallow)
	return band * (0.5 + 0.5 * sin(t * 0.85 + pos.x * 0.075
		+ pos.y * 0.058)) * 0.60

func _sea_vertex_color(x: float, z: float) -> Color:
	# shallowness + uphill direction from the real terrain
	var h := height_at(x, z)
	var shallow := clampf((h - (SEA_Y - 1.1)) / 1.25, 0.0, 1.0)
	if Vector2(x, z).length() > WORLD * 0.55:
		shallow = 0.0  # open sea past the terrain edge
	var grad := Vector2(height_at(x + 1.5, z) - height_at(x - 1.5, z),
		height_at(x, z + 1.5) - height_at(x, z - 1.5))
	var up := grad.normalized() if grad.length() > 0.001 else Vector2.ZERO
	return Color(shallow, up.x * 0.5 + 0.5, up.y * 0.5 + 0.5, 1.0)

func _build_sea() -> void:
	# Sea surface exists ONLY where the seabed is really below sea
	# level (plus a narrow lap band just above the waterline so
	# the edge can wash up the sand and retreat, v0.139). There
	# is no water plane under the island, so digging inland
	# never makes water seep out.
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var step := 2.0
	var ext := WORLD * 0.75
	sea_vertex_count = 0
	sea_shore_vertex_count = 0
	var x := -ext
	while x < ext:
		var z := -ext
		while z < ext:
			var corners := [Vector2(x, z), Vector2(x + step, z),
				Vector2(x, z + step), Vector2(x + step, z + step)]
			var lowest := 1e9
			for c in corners:
				lowest = minf(lowest, height_at(c.x, c.y))
			if lowest < SEA_Y + 0.32 \
					or Vector2(x, z).length() > WORLD * 0.52:
				for idx in [0, 1, 2, 1, 3, 2]:
					var c: Vector2 = corners[idx]
					var col := _sea_vertex_color(c.x, c.y)
					st.set_normal(Vector3.UP)
					st.set_color(col)
					st.add_vertex(Vector3(c.x, SEA_Y, c.y))
					sea_vertex_count += 1
					if col.r > 0.55 and col.r < 0.99:
						sea_shore_vertex_count += 1
			z += step
		x += step
	var sea := MeshInstance3D.new()
	sea.mesh = st.commit()
	sea.custom_aabb = AABB(Vector3(-ext, -2, -ext),
		Vector3(ext * 2, 6, ext * 2))
	sea.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	sea_mat = _water_material(Color(0.08, 0.42, 0.82, 0.78),
		0.09, 1.0, 0.0)
	sea.material_override = sea_mat
	add_child(sea)

# ---------- river & waterfall & dam (v3 fluid) ----------
func river_info(p: Vector2) -> Dictionary:
	# nearest point on the river polyline: distance, water height there,
	# downstream direction and arc-length position
	var best := {"dist": 1e9, "water_y": SEA_Y, "dir": Vector2(0, 1), "s": 0.0}
	var arc := 0.0
	for i in RIVER_PATH.size() - 1:
		var a: Vector2 = RIVER_PATH[i]
		var b: Vector2 = RIVER_PATH[i + 1]
		var ab := b - a
		var seg_len := ab.length()
		var t := clampf((p - a).dot(ab) / (seg_len * seg_len), 0.0, 1.0)
		var q := a + ab * t
		var d := p.distance_to(q)
		if d < best["dist"]:
			best = {"dist": d, "dir": ab / seg_len, "s": arc + seg_len * t,
				"water_y": lerpf(RIVER_Y[i], RIVER_Y[i + 1], t)}
		arc += seg_len
	return best

func river_length() -> float:
	var total := 0.0
	for i in RIVER_PATH.size() - 1:
		total += RIVER_PATH[i].distance_to(RIVER_PATH[i + 1])
	return total

func river_point_at(s_pos: float) -> Dictionary:
	var arc := 0.0
	for i in RIVER_PATH.size() - 1:
		var a: Vector2 = RIVER_PATH[i]
		var b: Vector2 = RIVER_PATH[i + 1]
		var seg_len := a.distance_to(b)
		if s_pos <= arc + seg_len or i == RIVER_PATH.size() - 2:
			var t := clampf((s_pos - arc) / seg_len, 0.0, 1.0)
			var q := a.lerp(b, t)
			return {"pos": Vector3(q.x, lerpf(RIVER_Y[i], RIVER_Y[i + 1], t), q.y),
				"dir": (b - a) / seg_len}
		arc += seg_len
	return {"pos": Vector3.ZERO, "dir": Vector2(0, 1)}

func _river_ribbon(s0: float, s1: float) -> MeshInstance3D:
	# one stretch of the water ribbon between two arc positions
	var verts := PackedVector3Array()
	var normals := PackedVector3Array()
	var colors := PackedColorArray()
	var indices := PackedInt32Array()
	var steps := maxi(2, int((s1 - s0) / river_length() * 140.0))
	for i in steps + 1:
		var rp := river_point_at(lerpf(s0, s1, float(i) / steps))
		var pos: Vector3 = rp["pos"]
		var dir: Vector2 = rp["dir"]
		var side := Vector3(-dir.y, 0, dir.x)
		verts.append(pos - side * 1.85)
		verts.append(pos + side * 1.85)
		normals.append(Vector3.UP)
		normals.append(Vector3.UP)
		# v0.139: bake downstream dir so ripples run with the flow
		var fcol := Color(0.45, dir.x * 0.5 + 0.5,
			dir.y * 0.5 + 0.5, 1.0)
		colors.append(fcol)
		colors.append(fcol)
		if i < steps:
			var a := i * 2
			indices.append_array(PackedInt32Array([a, a + 1, a + 2, a + 1, a + 3, a + 2]))
	var arrays := []
	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = verts
	arrays[Mesh.ARRAY_NORMAL] = normals
	arrays[Mesh.ARRAY_INDEX] = indices
	var mesh := ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.custom_aabb = AABB(Vector3(-80, -5, -70), Vector3(80, 25, 140))
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mi.material_override = river_mat
	add_child(mi)
	return mi

func _build_river() -> void:
	# water ribbon following the carved channel, descending to the sea;
	# the steep drop below (-40,-42) is the waterfall reach. The reach
	# behind the dam is its own ribbon (v0.050): that water is a bounded
	# volume, so its surface drops as the bucket/pump take litres out.
	river_mat = _water_material(Color(0.12, 0.5, 0.85, 0.82),
		0.022, 0.0, 1.0)
	var total := river_length()
	dam_lake_s1 = river_info(Vector2(-42, 13))["s"]
	dam_lake_s0 = dam_lake_s1 - DAM_LAKE_LEN
	river_mis.append(_river_ribbon(0.0, dam_lake_s0))
	dam_lake_mi = _river_ribbon(dam_lake_s0, dam_lake_s1)
	river_mi = _river_ribbon(dam_lake_s1, total)
	river_mis.append(river_mi)
	# foam streaks that actually travel downstream (one MultiMesh draw)
	var foam_mesh := SphereMesh.new()
	foam_mesh.radius = 0.32
	foam_mesh.height = 0.64
	foam_mesh.radial_segments = 8
	foam_mesh.rings = 5
	foam_mm = MultiMesh.new()
	foam_mm.transform_format = MultiMesh.TRANSFORM_3D
	foam_mm.mesh = foam_mesh
	foam_mm.instance_count = 110
	var frng := RandomNumberGenerator.new()
	frng.seed = 20261218
	for i in 110:
		foam_s.append(frng.randf_range(0.0, total))
		foam_lat.append(frng.randf_range(-1.25, 1.25))
	var foam_mi := MultiMeshInstance3D.new()
	foam_mi.multimesh = foam_mm
	foam_mi.custom_aabb = AABB(Vector3(-80, -5, -70), Vector3(80, 25, 140))
	foam_mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var foam_mat := _mat()
	foam_mat.albedo_color = Color(0.95, 0.98, 1.0, 0.75)
	foam_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	foam_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	foam_mi.material_override = foam_mat
	add_child(foam_mi)
	_update_foam(0.0)
	# waterfall sheet: near-vertical white water on the steep reach
	var fall_top := river_point_at(river_info(Vector2(-39, -39))["s"])
	var fall_bot := river_point_at(river_info(Vector2(-36.5, -31))["s"])
	var ft: Vector3 = fall_top["pos"]
	var fb: Vector3 = fall_bot["pos"]
	var fdir: Vector2 = fall_top["dir"]
	var fside := Vector3(-fdir.y, 0, fdir.x)
	var fall_mat := _mat()
	fall_mat.albedo_color = Color(0.82, 0.93, 1.0, 0.72)
	fall_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	fall_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	for k in 7:
		var off := (float(k) - 3.0) * 0.48
		var strip := MeshInstance3D.new()
		var quad := QuadMesh.new()
		quad.size = Vector2(0.42, ft.y - fb.y + 0.6)
		strip.mesh = quad
		strip.material_override = fall_mat
		strip.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		strip.position = (ft + fb) * 0.5 + fside * off + Vector3(0, 0.15, 0)
		strip.rotation.y = atan2(-fdir.x, -fdir.y)
		add_child(strip)
	# waterfall mist: soft white puffs at the foot of the steep reach
	var mist_mat := _mat()
	mist_mat.albedo_color = Color(1, 1, 1, 0.09)
	mist_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mist_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	var puff := SphereMesh.new()
	puff.radius = 1.0
	puff.height = 2.0
	puff.radial_segments = 10
	puff.rings = 6
	for i in 9:
		var m := MeshInstance3D.new()
		m.mesh = puff
		m.material_override = mist_mat
		m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		var base: Vector3 = river_point_at(river_info(Vector2(-36, -30))["s"])["pos"]
		m.position = base + Vector3(frng.randf_range(-1.6, 1.6),
			frng.randf_range(0.2, 1.5), frng.randf_range(-1.6, 1.6))
		var sc := frng.randf_range(0.4, 0.75)
		m.scale = Vector3(sc, sc * 0.6, sc)
		add_child(m)
	# wooden dam across the river: break half of it and the flood comes
	var dam_s: float = river_info(Vector2(-42, 13))["s"]
	var dam_rp := river_point_at(dam_s)
	var dam_pos: Vector3 = dam_rp["pos"]
	var dam_dir: Vector2 = dam_rp["dir"]
	var dam_side := Vector3(-dam_dir.y, 0, dam_dir.x)
	var wood := Color(0.52, 0.36, 0.2)
	for row in 3:
		for k in 7:
			var off := (float(k) - 3.0) * 0.82
			var bp := dam_pos + dam_side * off + Vector3(0, -0.35 + row * 0.85, 0)
			var b := _block(bp, Vector3(0.8, 0.82, 0.55), wood.darkened(row * 0.08), 1.6)
			b.rotation.y = atan2(dam_dir.x, dam_dir.y)
			b.set_meta("dam", true)
			b.set_meta("wood", true)  # dam timbers can catch fire (v0.040)
			b.set_meta("hardness", 2)
			_register_rebuild(b, bp, Vector3(0.8, 0.82, 0.55), wood.darkened(row * 0.08))
			dam_total += 1
	for k in [-3.4, 3.4]:  # support posts on both banks
		var post := _block(dam_pos + dam_side * k + Vector3(0, 0.9, 0),
			Vector3(0.55, 3.4, 0.55), wood.darkened(0.25), 2.5)
		post.set_meta("dam", true)
		post.set_meta("wood", true)
		_register_rebuild(post, post.position, Vector3(0.55, 3.4, 0.55), wood.darkened(0.25))
		dam_total += 1
	_sign("ダム\n壊すと決壊して濁流！", dam_pos - dam_side * 4.6 + Vector3(0, 2.2, 0),
		atan2(dam_side.x, dam_side.z))
	# dam-lake sign on the upstream bank: this water can be taken out
	var lake_rp := river_point_at(dam_lake_s1 - 3.0)
	var lake_pos: Vector3 = lake_rp["pos"]
	var lake_dir: Vector2 = lake_rp["dir"]
	var lake_side := Vector3(-lake_dir.y, 0, lake_dir.x)
	var sign_pos := lake_pos + lake_side * 4.4
	_sign("ダム湖 約20,000L\nB／ポンプで抜くと決壊が弱まる",
		Vector3(sign_pos.x, height_at(sign_pos.x, sign_pos.z) + 1.7, sign_pos.z),
		atan2(-lake_side.x, -lake_side.z), 0.5)
	# flood wave front, hidden until the dam breaks
	surge_wave = MeshInstance3D.new()
	var wave_mesh := SphereMesh.new()
	wave_mesh.radius = 1.0
	wave_mesh.height = 2.0
	wave_mesh.radial_segments = 12
	wave_mesh.rings = 8
	surge_wave.mesh = wave_mesh
	surge_wave.scale = Vector3(2.3, 1.15, 1.6)
	surge_wave.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var wave_mat := _mat()
	wave_mat.albedo_color = Color(0.75, 0.88, 0.98, 0.92)
	wave_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	surge_wave.material_override = wave_mat
	surge_wave.visible = false
	add_child(surge_wave)

func _update_foam(delta: float) -> void:
	if foam_mm == null:
		return
	var total := river_length()
	var speed := 3.2 + rain_level * 2.4 + (7.0 if surge_time > 0.0 else 0.0)
	for i in foam_s.size():
		foam_s[i] = fmod(float(foam_s[i]) + delta * speed, total)
		var rp := river_point_at(float(foam_s[i]))
		var pos: Vector3 = rp["pos"]
		var dir: Vector2 = rp["dir"]
		var side := Vector3(-dir.y, 0, dir.x)
		var p := pos + side * float(foam_lat[i]) + Vector3(0, 0.06 + rain_level * 0.35, 0)
		var foam_scale := Vector3(0.42, 0.14, 0.85)
		if float(foam_s[i]) >= dam_lake_s0 and float(foam_s[i]) <= dam_lake_s1:
			# foam rides the dam lake's real surface; a drained lake
			# bed has no foam floating over it (v0.050)
			if dam_lake.is_empty() or float(dam_lake["volume"]) < 200.0:
				foam_scale = Vector3.ZERO
			elif dam_lake_mi:
				p.y = pos.y + dam_lake_mi.position.y + 0.06
		var basis := Basis(Vector3.UP, atan2(dir.x, dir.y)).scaled(foam_scale)
		foam_mm.set_instance_transform(i, Transform3D(basis, p))

func _dam_lake_full() -> float:
	# channel area held by the dam x full depth, in litres
	return DAM_LAKE_LEN * 3.7 * DAM_LAKE_DEPTH * 1000.0

func _trigger_surge() -> void:
	if surge_time > 0.0:
		return
	# the flood is the dam lake itself letting go (v0.050): how much
	# water is actually behind the dam decides how hard it hits.
	# Pump the lake dry first and breaking the dam does almost
	# nothing; fill it past full and the surge runs longer.
	var frac := 1.0
	if not dam_lake.is_empty():
		frac = float(dam_lake["volume"]) / _dam_lake_full()
	destroyed += 10
	if frac < 0.15:
		_show_notice("ダム湖が空っぽで、壊しても濁流にならない…")
		_update_hud()
		return
	surge_time = 7.0 * clampf(frac, 0.0, 1.6)
	surge_s = river_info(Vector2(-42, 13))["s"]
	surge_wave.visible = true
	money += 3000
	if not dam_lake.is_empty():
		_pool_take(dam_lake, float(dam_lake["volume"]) * 0.85)
	_show_notice("決壊！ダム湖の水が濁流になって下流へ！")
	_update_hud()

# ---------- destructible houses (stacked rigid blocks) ----------
func _block(pos: Vector3, size: Vector3, color: Color, mass := 2.0) -> RigidBody3D:
	var body := RigidBody3D.new()
	body.collision_mask = 3  # blocks + terrain layer
	body.position = pos
	body.mass = mass
	body.freeze = true  # stands until smashed
	# v0.158: high friction, no bounce, damped - when a neighbour
	# block is removed the rest settle in place instead of
	# scattering, and the player can stand on them
	body.physics_material_override = PhysicsMaterial.new()
	body.physics_material_override.friction = 1.0
	body.physics_material_override.bounce = 0.0
	body.linear_damp = 0.4
	body.angular_damp = 1.2
	var col := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = size
	col.shape = shape
	body.add_child(col)
	var mesh := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = size
	mesh.mesh = box
	var mat := _mat()
	mat.albedo_color = color
	mat.roughness = 0.85
	mesh.material_override = mat
	if pos.y < -2.0:
		mesh.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	body.add_child(mesh)
	body.set_meta("destructible", true)
	body.set_meta("hardness", 2)
	add_child(body)
	return body

func _register_rebuild(body: RigidBody3D, pos: Vector3, size: Vector3, color: Color) -> void:
	# remember a part's exact place so a villager can put it back
	# after it is smashed or burned through (v0.045 houses; v0.052
	# dam timbers and gas-station pumps/cans too, with their roles)
	var kind := "house"
	if body.has_meta("dam"): kind = "dam"
	elif body.has_meta("pump"): kind = "pump"
	elif body.has_meta("jerrycan"): kind = "jerrycan"
	elif body.has_meta("streetlamp"): kind = "streetlamp"
	elif body.has_meta("mortar"): kind = "mortar"
	elif body.has_meta("plaza_tree"): kind = "plaza_tree"
	body.set_meta("rebuild", {"pos": pos, "size": size, "color": color,
		"hardness": int(body.get_meta("hardness", 2)),
		"wood": body.has_meta("wood"), "kind": kind,
		"rot_y": body.rotation.y,
		"lamp": int(body.get_meta("streetlamp", -1)),
		"mortar": int(body.get_meta("mortar", -1)),
		"tilt": body.rotation.z,
		"value": int(body.get_meta("value", 45))})

func _house(cx: float, cz: float, wall: Color, roof: Color) -> void:
	var gy := height_at(cx, cz)
	var w := 6.0
	var d := 5.0
	var h := 3.2
	# stone foundation skirt, half-buried, so the house sits on the
	# ground instead of looking like it floats above the grass
	var stone := Color(0.45, 0.44, 0.42)
	for i in 7:
		var fx := cx - w / 2 - 0.25 + i * 1.08
		var f1 := _block(Vector3(fx, gy + 0.12, cz - d / 2 - 0.15), Vector3(1.05, 0.75, 0.7), stone, 3.0)
		_register_rebuild(f1, f1.position, Vector3(1.05, 0.75, 0.7), stone)
		var f2 := _block(Vector3(fx, gy + 0.12, cz + d / 2 + 0.15), Vector3(1.05, 0.75, 0.7), stone, 3.0)
		_register_rebuild(f2, f2.position, Vector3(1.05, 0.75, 0.7), stone)
	for i in 5:
		var fz := cz - d / 2 + 0.55 + i * 1.0
		var f3 := _block(Vector3(cx - w / 2 - 0.15, gy + 0.12, fz), Vector3(0.7, 0.75, 1.05), stone, 3.0)
		_register_rebuild(f3, f3.position, Vector3(0.7, 0.75, 1.05), stone)
		var f4 := _block(Vector3(cx + w / 2 + 0.15, gy + 0.12, fz), Vector3(0.7, 0.75, 1.05), stone, 3.0)
		_register_rebuild(f4, f4.position, Vector3(0.7, 0.75, 1.05), stone)
	# walls as stacked block rows; window blocks (dark glass) on both
	# long faces so the house reads as a house from the spawn side too
	var glass := Color(0.16, 0.3, 0.45)
	for row in 6:
		var y := gy + 0.3 + row * 0.53
		for i in 12:
			var x := cx - w / 2 + 0.25 + i * 0.5
			var is_window := row in [2, 3] and (i in [2, 3, 8, 9])
			if not (row < 4 and i in [5, 6]):
				var bf := _block(Vector3(x, y, cz - d / 2), Vector3(0.48, 0.5, 0.4),
					glass if is_window else wall, 0.6)
				bf.set_meta("hardness", 1)
				if not is_window:
					bf.set_meta("wood", true)  # wooden walls burn (v0.040)
				_register_rebuild(bf, bf.position, Vector3(0.48, 0.5, 0.4),
					glass if is_window else wall)
			var bb := _block(Vector3(x, y, cz + d / 2), Vector3(0.48, 0.5, 0.4),
				glass if is_window else wall, 0.6)
			bb.set_meta("hardness", 1)
			if not is_window:
				bb.set_meta("wood", true)
			_register_rebuild(bb, bb.position, Vector3(0.48, 0.5, 0.4),
				glass if is_window else wall)
		for i in 10:
			var z := cz - d / 2 + 0.25 + i * 0.5
			var bl := _block(Vector3(cx - w / 2, y, z), Vector3(0.4, 0.5, 0.48), wall, 0.6)
			bl.set_meta("hardness", 1)
			bl.set_meta("wood", true)
			_register_rebuild(bl, bl.position, Vector3(0.4, 0.5, 0.48), wall)
			var br := _block(Vector3(cx + w / 2, y, z), Vector3(0.4, 0.5, 0.48), wall, 0.6)
			br.set_meta("hardness", 1)
			br.set_meta("wood", true)
			_register_rebuild(br, br.position, Vector3(0.4, 0.5, 0.48), wall)
	# roof slabs
	for i in 4:
		var t := float(i) / 3.0
		var y := gy + h + 0.3 + t * 1.5
		var inset := t * 2.2
		for seg in 6:
			var sx := cx - w / 2 + 0.5 + seg * 1.05
			var r1 := _block(Vector3(sx, y, cz - d / 2 + inset), Vector3(1.0, 0.32, 1.6), roof, 0.7)
			r1.set_meta("hardness", 1)
			r1.set_meta("wood", true)  # roof timbers burn first (v0.040)
			_register_rebuild(r1, r1.position, Vector3(1.0, 0.32, 1.6), roof)
			var r2 := _block(Vector3(sx, y, cz + d / 2 - inset), Vector3(1.0, 0.32, 1.6), roof, 0.7)
			r2.set_meta("hardness", 1)
			r2.set_meta("wood", true)
			_register_rebuild(r2, r2.position, Vector3(1.0, 0.32, 1.6), roof)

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
		b.set_meta("hardness", 1)


# ---------- bulldozer (first vehicle) ----------
func _build_bulldozer() -> void:
	# parked in the village, in sight of spawn. Yellow tracked vehicle:
	# tracks with road wheels, hood, cab with glass, exhaust, and a wide
	# front blade. The blade is the weapon: driving into a house breaks
	# the actual wall/foundation blocks (power 5), it does not fake it.
	dozer = Node3D.new()
	var start := Vector3(14.0, 0, 20.0)  # vehicle lot (v0.105)
	start.y = height_at(start.x, start.z) + 0.05
	dozer.position = start
	dozer.rotation.y = dozer_yaw
	add_child(dozer)
	var yellow := Color(0.95, 0.72, 0.12)
	var dark := Color(0.16, 0.16, 0.18)
	var steel := Color(0.55, 0.58, 0.62)
	var glass := Color(0.35, 0.6, 0.8, 0.16)
	var unit_box := BoxMesh.new()
	unit_box.size = Vector3.ONE
	var wheel := CylinderMesh.new()
	wheel.top_radius = 0.5
	wheel.bottom_radius = 0.5
	wheel.height = 1.0
	wheel.radial_segments = 14
	for side in [-1.0, 1.0]:
		# track belt + road wheels + drive sprocket
		_part(dozer, unit_box, Vector3(side * 0.95, 0.42, 0), dark,
			Vector3(0.62, 0.84, 3.4))
		for i in 4:
			var w := _part(dozer, wheel, Vector3(side * 1.28, 0.42, -1.25 + i * 0.83),
				Color(0.32, 0.33, 0.36), Vector3(0.55, 0.18, 0.55))
			w.rotation.z = PI / 2.0
		# fender over the track
		_part(dozer, unit_box, Vector3(side * 0.95, 0.95, 0), yellow,
			Vector3(0.78, 0.14, 3.5))
		# blade push arm
		var arm := _part(dozer, unit_box, Vector3(side * 1.05, 0.62, -2.0), yellow,
			Vector3(0.18, 0.3, 1.7))
		arm.rotation.x = 0.1
		dozer_arms.append(arm)
	# chassis + hood + grille + headlights
	_part(dozer, unit_box, Vector3(0, 1.05, 0.15), yellow, Vector3(1.7, 0.55, 3.1))
	_part(dozer, unit_box, Vector3(0, 1.55, -0.95), yellow, Vector3(1.45, 0.6, 1.5))
	_part(dozer, unit_box, Vector3(0, 1.5, -1.72), dark, Vector3(1.2, 0.5, 0.1))
	for side in [-1.0, 1.0]:
		_part(dozer, unit_box, Vector3(side * 0.55, 1.78, -1.72),
			Color(1.0, 0.95, 0.7), Vector3(0.3, 0.22, 0.1))
	# exhaust stack with dark tip
	var stack := _part(dozer, wheel, Vector3(0.5, 2.25, -0.55), steel,
		Vector3(0.16, 0.85, 0.16))
	_part(dozer, unit_box, Vector3(0.5, 2.72, -0.55), dark, Vector3(0.2, 0.12, 0.2))
	# cab: corner posts, roof, glass all round, seat + levers inside
	for sx in [-1.0, 1.0]:
		for sz in [-1.0, 1.0]:
			_part(dozer, unit_box, Vector3(sx * 0.78, 2.0, 0.85 + sz * 0.72), yellow,
				Vector3(0.14, 1.5, 0.14))
	_part(dozer, unit_box, Vector3(0, 2.82, 0.85), yellow, Vector3(1.85, 0.16, 1.75))
	_part(dozer, unit_box, Vector3(0, 2.15, 0.16), glass, Vector3(1.45, 1.1, 0.06))
	_part(dozer, unit_box, Vector3(0, 2.15, 1.54), glass, Vector3(1.45, 1.1, 0.06))
	for side in [-1.0, 1.0]:
		_part(dozer, unit_box, Vector3(side * 0.8, 2.15, 0.85), glass,
			Vector3(0.06, 1.1, 1.35))
	_part(dozer, unit_box, Vector3(0, 1.55, 1.1), dark, Vector3(0.85, 0.35, 0.8))
	_part(dozer, unit_box, Vector3(0, 2.0, 1.42), dark, Vector3(0.85, 0.8, 0.18))
	# wide front blade, slightly tilted, with a steel cutting edge
	dozer_blade = _part(dozer, unit_box, Vector3(0, 0.72, -2.85), yellow,
		Vector3(3.6, 1.25, 0.18))
	dozer_blade.rotation.x = -0.28
	dozer_edge = _part(dozer, unit_box, Vector3(0, 0.16, -3.02), steel,
		Vector3(3.6, 0.22, 0.3))
	dozer_edge.rotation.x = -0.28
	# sign board facing spawn
	var gy := height_at(14.0, 23.6)
	_static_box(Vector3(14.0, gy + 0.5, 23.6), Vector3(0.14, 1.0, 0.14),
		Color(0.4, 0.3, 0.2))
	_static_box(Vector3(14.0, gy + 1.35, 23.6), Vector3(2.7, 0.85, 0.12),
		Color(0.35, 0.25, 0.16))
	_sign("乗り物置き場\nブルドーザー ¥30,000 そばでF：買って乗る", Vector3(14.0, gy + 1.35, 23.66), 0.0, 0.55)

func _build_tank() -> void:
	# second vehicle (v0.062): olive tracked tank parked west of spawn.
	# Hull steers with A/D like the dozer, but the turret follows the
	# player's aim and a tap/click fires a real shell that flies, drops
	# a little, and explodes where it lands (power 6, radius 2.6 m).
	tank = Node3D.new()
	var start := Vector3(-22.0, 0, 34.0)  # south lot (v0.105)
	start.y = height_at(start.x, start.z) + 0.05
	tank.position = start
	tank.rotation.y = tank_yaw
	add_child(tank)
	var olive := Color(0.32, 0.38, 0.22)
	var olive_dark := Color(0.24, 0.29, 0.17)
	var dark := Color(0.15, 0.15, 0.16)
	var steel := Color(0.45, 0.47, 0.48)
	var unit_box := BoxMesh.new()
	unit_box.size = Vector3.ONE
	var wheel := CylinderMesh.new()
	wheel.top_radius = 0.5
	wheel.bottom_radius = 0.5
	wheel.height = 1.0
	wheel.radial_segments = 14
	for side in [-1.0, 1.0]:
		_part(tank, unit_box, Vector3(side * 1.05, 0.45, 0), dark,
			Vector3(0.7, 0.9, 4.4))
		for i in 5:
			var w := _part(tank, wheel, Vector3(side * 1.42, 0.45, -1.7 + i * 0.85),
				olive_dark, Vector3(0.62, 0.18, 0.62))
			w.rotation.z = PI / 2.0
		_part(tank, unit_box, Vector3(side * 1.05, 0.98, 0), olive_dark,
			Vector3(0.85, 0.14, 4.5))
	# hull with a sloped glacis plate at the front (-Z)
	_part(tank, unit_box, Vector3(0, 1.1, 0.25), olive, Vector3(2.1, 0.75, 4.1))
	var glacis := _part(tank, unit_box, Vector3(0, 1.02, -1.95), olive,
		Vector3(2.1, 0.18, 1.15))
	glacis.rotation.x = 0.62
	for side in [-1.0, 1.0]:
		_part(tank, unit_box, Vector3(side * 0.72, 1.32, -2.18),
			Color(1.0, 0.95, 0.7), Vector3(0.34, 0.22, 0.1))
	# turret: separate node so it can track the aim over the hull
	tank_turret = Node3D.new()
	tank_turret.position = Vector3(0, 1.48, 0.35)
	tank.add_child(tank_turret)
	_part(tank_turret, unit_box, Vector3(0, 0.38, 0.15), olive,
		Vector3(1.7, 0.76, 2.3))
	var cheek := _part(tank_turret, unit_box, Vector3(0, 0.34, -1.05), olive_dark,
		Vector3(1.45, 0.62, 0.5))
	cheek.rotation.x = 0.35
	var hatch := _part(tank_turret, wheel, Vector3(-0.42, 0.82, 0.35),
		olive_dark, Vector3(0.62, 0.14, 0.62))
	_part(tank_turret, unit_box, Vector3(0.45, 0.86, -0.25), steel,
		Vector3(0.34, 0.2, 0.5))
	# cannon: mantlet + long barrel pointing -Z, muzzle brake at the tip
	_part(tank_turret, unit_box, Vector3(0, 0.42, -1.32), olive_dark,
		Vector3(0.62, 0.55, 0.4))
	var barrel := _part(tank_turret, wheel, Vector3(0, 0.46, -3.05), steel,
		Vector3(0.2, 3.3, 0.2))
	barrel.rotation.x = PI / 2.0
	var brake := _part(tank_turret, wheel, Vector3(0, 0.46, -4.55), dark,
		Vector3(0.34, 0.55, 0.34))
	brake.rotation.x = PI / 2.0
	# antenna with a little red pennant, so it reads from spawn
	_part(tank, unit_box, Vector3(0.85, 2.6, 1.95), dark, Vector3(0.05, 2.3, 0.05))
	_part(tank, unit_box, Vector3(1.12, 3.62, 1.95), Color(0.85, 0.2, 0.18),
		Vector3(0.55, 0.3, 0.05))
	# sign board facing spawn
	var gy := height_at(-22.0, 30.2)
	_static_box(Vector3(-22.0, gy + 0.5, 30.2), Vector3(0.14, 1.0, 0.14),
		Color(0.4, 0.3, 0.2))
	_static_box(Vector3(-22.0, gy + 1.35, 30.2), Vector3(2.9, 0.85, 0.12),
		Color(0.3, 0.34, 0.2))
	_sign("戦車 ¥80,000\nそばでF：買って乗る タップで主砲", Vector3(-22.0, gy + 1.35, 30.26), 0.0, 0.5)


func _build_airship() -> void:
	# third vehicle (v0.075): a striped airship moored east of the
	# village. It really flies: buoyancy lift (Space / lift buttons),
	# propeller thrust, slow steering, fuel burn, and bombs that fall
	# under gravity and explode where they land. An empty tank means
	# it sinks back to the ground - it cannot hover forever for free.
	airship = Node3D.new()
	var start := Vector3(AIRSHIP_HOME.x, 0, AIRSHIP_HOME.y)
	start.y = height_at(start.x, start.z) + 1.15
	airship.position = start
	airship.rotation.y = airship_yaw
	add_child(airship)
	var cream := Color(0.95, 0.88, 0.72)
	var red := Color(0.78, 0.22, 0.18)
	var wood := Color(0.5, 0.36, 0.22)
	var dark := Color(0.16, 0.16, 0.18)
	var glass := Color(0.4, 0.65, 0.85, 0.35)
	var unit_box := BoxMesh.new()
	unit_box.size = Vector3.ONE
	# envelope: overlapping ellipsoid segments, alternating stripes,
	# tapering toward nose (-Z) and tail (+Z)
	var seg := SphereMesh.new()
	seg.radius = 1.0
	seg.height = 2.0
	seg.radial_segments = 18
	seg.rings = 12
	var profile := [0.45, 0.82, 1.0, 1.0, 0.82, 0.45]
	for i in profile.size():
		var r: float = profile[i] * 2.05
		_part(airship, seg, Vector3(0, 4.35, -4.4 + i * 1.78),
			red if i % 2 == 0 else cream, Vector3(r, r, 1.55))
	# nose cap + tail fins (cruciform)
	_part(airship, seg, Vector3(0, 4.35, -5.55), red, Vector3(0.5, 0.5, 0.8))
	_part(airship, unit_box, Vector3(0, 5.55, 5.15), red, Vector3(0.14, 2.3, 1.7))
	_part(airship, unit_box, Vector3(0, 3.15, 5.15), red, Vector3(0.14, 2.3, 1.7))
	_part(airship, unit_box, Vector3(-1.15, 4.35, 5.15), red, Vector3(2.3, 0.14, 1.7))
	_part(airship, unit_box, Vector3(1.15, 4.35, 5.15), red, Vector3(2.3, 0.14, 1.7))
	# rigging struts from envelope down to the gondola
	for sx in [-0.85, 0.85]:
		for sz in [-1.7, 1.7]:
			var strut := _part(airship, unit_box, Vector3(sx, 2.45, sz),
				dark, Vector3(0.09, 2.1, 0.09))
			strut.rotation.z = -sx * 0.42
	# gondola: hull, glass cabin, roof, skids, bomb rack underneath
	_part(airship, unit_box, Vector3(0, 0.75, 0), wood, Vector3(1.9, 1.1, 4.4))
	_part(airship, unit_box, Vector3(0, 1.42, -0.5), glass, Vector3(1.7, 0.65, 2.6))
	_part(airship, unit_box, Vector3(0, 1.86, -0.5), red, Vector3(2.0, 0.18, 3.0))
	var bow := _part(airship, unit_box, Vector3(0, 0.85, -2.45), wood,
		Vector3(1.5, 0.9, 0.9))
	bow.rotation.x = 0.5
	for sx in [-0.75, 0.75]:
		_part(airship, unit_box, Vector3(sx, 0.08, 0), dark,
			Vector3(0.16, 0.16, 4.6))
		for sz in [-1.6, 1.6]:
			_part(airship, unit_box, Vector3(sx, 0.32, sz), dark,
				Vector3(0.1, 0.5, 0.1))
	for i in 3:
		_part(airship, seg, Vector3(0, 0.02, -1.1 + i * 1.1), dark,
			Vector3(0.34, 0.42, 0.34))
	# rear propeller on its own node so it can spin
	airship_prop = Node3D.new()
	airship_prop.position = Vector3(0, 0.95, 2.75)
	airship.add_child(airship_prop)
	_part(airship_prop, unit_box, Vector3(0, 0.85, 0), wood, Vector3(0.34, 1.7, 0.08))
	_part(airship_prop, unit_box, Vector3(0, -0.85, 0), wood, Vector3(0.34, 1.7, 0.08))
	_part(airship_prop, seg, Vector3.ZERO, red, Vector3(0.3, 0.3, 0.3))
	# mooring mast + sign facing spawn
	var mx := AIRSHIP_HOME.x - 2.4  # mast right at the nose
	var mz := AIRSHIP_HOME.y - 6.6
	var gy := height_at(mx, mz)
	_static_box(Vector3(mx, gy + 2.4, mz), Vector3(0.32, 4.8, 0.32),
		Color(0.42, 0.44, 0.47))
	_static_box(Vector3(mx, gy + 4.95, mz), Vector3(0.9, 0.3, 0.9), red)
	_static_box(Vector3(mx, gy + 0.5, mz + 1.7), Vector3(0.14, 1.0, 0.14),
		Color(0.4, 0.3, 0.2))
	_static_box(Vector3(mx, gy + 1.4, mz + 1.7), Vector3(3.4, 0.95, 0.12),
		Color(0.45, 0.2, 0.16))
	_sign("飛行船 ¥120,000\nそばでF：買って乗る Space上昇 C降下 タップで爆弾",
		Vector3(mx, gy + 1.4, mz + 1.78), 0.0, 0.5)

func _build_gas_station() -> void:
	# small village gas station: concrete pad, canopy on four posts,
	# two destructible pumps (break both and refuelling stops), price
	# sign. Park the bulldozer beside a pump and stop to refuel.
	var cx := PUMP_POS.x
	var cz := PUMP_POS.y
	var gy := height_at(cx, cz)
	var white := Color(0.93, 0.93, 0.9)
	var red := Color(0.8, 0.16, 0.14)
	_static_box(Vector3(cx, gy - 0.22, cz), Vector3(8.0, 0.7, 6.5),
		Color(0.62, 0.62, 0.6))  # thick pad: skirt stays buried on the slope
	for sx in [-1.0, 1.0]:
		for sz in [-1.0, 1.0]:
			_static_box(Vector3(cx + sx * 3.4, gy + 1.9, cz + sz * 2.6),
				Vector3(0.28, 3.8, 0.28), white)
	_static_box(Vector3(cx, gy + 3.95, cz), Vector3(8.4, 0.3, 6.9), white)
	_static_box(Vector3(cx, gy + 3.68, cz), Vector3(8.5, 0.28, 7.0), red)
	for i in 2:
		var px := cx - 1.6 + i * 3.2
		var pump := _block(Vector3(px, gy + 0.85, cz),
			Vector3(0.75, 1.5, 0.55), white, 1.2)
		pump.set_meta("hardness", 2)
		pump.set_meta("value", 200)
		pump.set_meta("pump", true)  # breaking it starts a fire (v0.040)
		_register_rebuild(pump, pump.position, Vector3(0.75, 1.5, 0.55), white)
		fuel_pumps.append(pump)
		_static_box(Vector3(px, gy + 1.72, cz), Vector3(0.85, 0.24, 0.62), red)
		_static_box(Vector3(px, gy + 1.15, cz + 0.3), Vector3(0.5, 0.42, 0.06),
			Color(0.12, 0.2, 0.3))
		_static_box(Vector3(px + 0.45, gy + 0.8, cz), Vector3(0.12, 0.9, 0.12),
			Color(0.15, 0.15, 0.16))
	# red jerrycans for sale: buy with G, carry on foot, pour into the
	# dozer with G beside it (fuel-empty rescue)
	for i in 3:
		var kx := cx - 3.5 + i * 0.78
		var kz := cz + 3.1
		var can := _block(Vector3(kx, gy + 0.52, kz), Vector3(0.64, 0.95, 0.3), red, 0.8)
		can.set_meta("hardness", 2)
		can.set_meta("value", 100)
		can.set_meta("jerrycan", true)  # flammable: fire reaches it (v0.040)
		_register_rebuild(can, can.position, Vector3(0.64, 0.95, 0.3), red)
		for part in [[Vector3(0, 0.56, 0), Vector3(0.52, 0.14, 0.2), Color(0.55, 0.1, 0.09)],
				[Vector3(0, 0.08, 0.17), Vector3(0.38, 0.38, 0.04), Color(0.95, 0.85, 0.3)]]:
			var pm := MeshInstance3D.new()
			var pb := BoxMesh.new()
			pb.size = part[1]
			pm.mesh = pb
			pm.position = part[0]
			var pmat2 := _mat()
			pmat2.albedo_color = part[2]
			pm.material_override = pmat2
			can.add_child(pm)
	_sign("携行缶20L ¥500\nGで買う", Vector3(cx - 2.7, gy + 1.6, cz + 3.25), 0.0, 0.42)
	# price sign on a pole, facing spawn (south)
	_static_box(Vector3(cx - 4.6, gy + 2.2, cz + 3.4), Vector3(0.18, 4.4, 0.18),
		Color(0.4, 0.42, 0.45))
	_static_box(Vector3(cx - 4.6, gy + 4.6, cz + 3.4), Vector3(3.4, 1.15, 0.14),
		red)
	_sign("給油所 ¥30/L\n止まると給油",
		Vector3(cx - 4.6, gy + 4.6, cz + 3.5), 0.0, 0.5)

func _pump_alive() -> bool:
	for pump in fuel_pumps:
		if is_instance_valid(pump):
			return true
	return false


# ---------- bounded water & bucket (v0.046) ----------
# A pool is a bounded body of water with a real volume in litres.
# Surface height = bottom + volume / (area * 1000). Scooping removes
# exactly the litres carried; pouring adds exactly those litres, so a
# pond drops, a dug hole fills, and only that body changes. The sea
# and the flowing river are unbounded: scooping there fills the bucket
# without lowering them, pouring there just returns the water.
func _pool_depth(pool: Dictionary) -> float:
	var area := PI * float(pool["radius"]) * float(pool["radius"])
	if pool.has("rect"):
		var r: Vector2 = pool["rect"]
		area = r.x * r.y
	return float(pool["volume"]) / (area * 1000.0)

func _pool_surface_y(pool: Dictionary) -> float:
	return float(pool["bottom_y"]) + _pool_depth(pool)

func _refresh_pool(pool: Dictionary) -> void:
	var mi: MeshInstance3D = pool["mi"]
	if pool.has("ribbon"):
		# dam lake (v0.050): the surface is the channel ribbon itself,
		# sunk below its full profile by exactly the missing depth
		mi.visible = float(pool["volume"]) > 0.5
		# visual surface sinks the full channel depth (bed is 0.95
		# under the full profile) as the volume fraction falls, so a
		# nearly drained lake shows its bed instead of a floating sheet
		var frac := clampf(float(pool["volume"]) / _dam_lake_full(), 0.0, 1.0)
		mi.position.y = -(1.0 - frac) * 0.9
		# under 20% full the bed treasure stands dry and the fish are
		# stranded flopping on it (v0.052); refilling hides them again
		var exposed := float(pool["volume"]) < _dam_lake_full() * 0.2
		if exposed != dam_bed_exposed:
			dam_bed_exposed = exposed
			for f in dam_bed_fish:
				(f["root"] as Node3D).visible = exposed
			if exposed and not dam_bed_fish.is_empty():
				_show_notice("ダム湖の底が見えた！沈んだ宝箱と取り残された魚がいる")
		return
	var depth := _pool_depth(pool)
	mi.visible = float(pool["volume"]) > 0.5
	if pool.has("rect"):
		var r: Vector2 = pool["rect"]
		mi.scale = Vector3(r.x, maxf(depth, 0.01), r.y)
	else:
		mi.scale = Vector3(float(pool["radius"]), maxf(depth, 0.01), float(pool["radius"]))
	var c: Vector2 = pool["center"]
	mi.position = Vector3(c.x, float(pool["bottom_y"]) + depth * 0.5, c.y)

func _make_pool(center: Vector2, radius: float, bottom_y: float,
		volume: float, pool_name: String) -> Dictionary:
	var mi := MeshInstance3D.new()
	var cyl := CylinderMesh.new()
	cyl.top_radius = 1.0
	cyl.bottom_radius = 1.0
	cyl.height = 1.0
	cyl.radial_segments = 28
	mi.mesh = cyl
	var mat := _mat()
	mat.albedo_color = Color(0.1, 0.48, 0.88, 0.8)
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED
	mat.roughness = 0.12
	mi.material_override = mat
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(mi)
	var pool := {"center": center, "radius": radius, "bottom_y": bottom_y,
		"volume": volume, "mi": mi, "name": pool_name}
	pools.append(pool)
	_refresh_pool(pool)
	return pool

func _build_pond() -> void:
	var bottom := height_at(POND_POS.x, POND_POS.y) + 0.03
	var radius := 1.35
	var volume := PI * radius * radius * 0.5 * 1000.0  # 0.5 m deep
	_make_pool(POND_POS, radius, bottom, volume, "村の池")
	# rim stones + a gauge pole, so a falling waterline is readable
	var stone := Color(0.42, 0.42, 0.45)
	for i in 14:
		var ang := TAU * float(i) / 14.0
		var sx := POND_POS.x + cos(ang) * 1.62
		var sz := POND_POS.y + sin(ang) * 1.62
		_static_box(Vector3(sx, height_at(sx, sz) + 0.16, sz),
			Vector3(0.55, 0.34, 0.45), stone.darkened(0.05 * (i % 3)))
	var gx := POND_POS.x + 1.15
	var gz := POND_POS.y + 0.95
	_static_box(Vector3(gx, bottom + 0.45, gz), Vector3(0.09, 1.1, 0.09),
		Color(0.9, 0.88, 0.82))
	for k in 5:
		_static_box(Vector3(gx, bottom + 0.1 + k * 0.2, gz + 0.06),
			Vector3(0.16, 0.035, 0.03), Color(0.15, 0.15, 0.18))
	_sign("村の池\nB：バケツで汲む／注ぐ", Vector3(POND_POS.x - 0.4,
		height_at(POND_POS.x - 0.4, POND_POS.y - 2.3) + 1.4, POND_POS.y - 2.3), 0.0, 0.5)

func _build_dam_lake() -> void:
	# the water held behind the dam is a bounded body like the pond
	# (v0.050), only bigger: ~20,000L over a 12m channel reach.
	# Bucket/pump take real litres out and the ribbon surface sinks;
	# the river refills it slowly (DAM_LAKE_INFLOW), so the pump
	# (400L/s) wins but a bucket alone barely dents it.
	var mid := river_point_at((dam_lake_s0 + dam_lake_s1) * 0.5)
	var mid_pos: Vector3 = mid["pos"]
	var area := DAM_LAKE_LEN * 3.7
	dam_lake = {"center": Vector2(mid_pos.x, mid_pos.z),
		"radius": sqrt(area / PI),
		"bottom_y": mid_pos.y - DAM_LAKE_DEPTH,
		"volume": _dam_lake_full(), "mi": dam_lake_mi,
		"name": "ダム湖", "ribbon": true}
	pools.append(dam_lake)
	_refresh_pool(dam_lake)
	# sunken treasure on the channel bed (v0.052): bed is water_y-0.95,
	# so the chest lid sits just under the full surface. Drain the lake
	# with bucket/pump (or break the dam) and it stands dry and reachable;
	# three fish are left flopping on the exposed bed.
	var chest_rp := river_point_at(dam_lake_s1 - 4.0)
	var chest_pos: Vector3 = chest_rp["pos"]
	var chest_dir: Vector2 = chest_rp["dir"]
	var bed_y := chest_pos.y - 0.95
	dam_chest = _block(Vector3(chest_pos.x, bed_y + 0.3, chest_pos.z),
		Vector3(1.5, 0.6, 1.0), Color(0.5, 0.32, 0.16), 2.0)
	dam_chest.rotation.y = atan2(chest_dir.x, chest_dir.y)
	dam_chest.set_meta("value", 15000)
	dam_chest.set_meta("frag_color", Color(0.98, 0.82, 0.3))
	var dam_lid := _block(Vector3(chest_pos.x, bed_y + 0.72, chest_pos.z),
		Vector3(1.55, 0.28, 1.05), Color(0.95, 0.78, 0.25), 1.2)
	dam_lid.rotation.y = atan2(chest_dir.x, chest_dir.y)
	dam_lid.set_meta("value", 4000)
	chest_count += 1
	var ore_rp := river_point_at(dam_lake_s1 - 7.5)
	var ore_pos: Vector3 = ore_rp["pos"]
	_ore(Vector3(ore_pos.x + 0.8, ore_pos.y - 0.95 + 0.45, ore_pos.z), "gold")
	_ore(Vector3(ore_pos.x - 0.9, ore_pos.y - 0.95 + 0.45, ore_pos.z + 1.4), "diamond")
	for i in 3:
		var frp := river_point_at(dam_lake_s1 - 2.5 - float(i) * 2.2)
		var fpos: Vector3 = frp["pos"]
		var fdir: Vector2 = frp["dir"]
		var fside := Vector3(-fdir.y, 0, fdir.x)
		var fish_root := Node3D.new()
		fish_root.position = fpos + fside * (0.7 if i % 2 == 0 else -0.8) \
			+ Vector3(0, -0.95 + 0.16, 0)
		fish_root.rotation.y = atan2(fdir.x, fdir.y) + 0.6 * float(i)
		var body := MeshInstance3D.new()
		var bm := SphereMesh.new()
		bm.radius = 0.32
		bm.height = 0.64
		bm.radial_segments = 10
		bm.rings = 6
		body.mesh = bm
		body.scale = Vector3(0.7, 0.85, 1.9)
		var fmat := _mat()
		fmat.albedo_color = Color(0.98, 0.55, 0.15)  # orange: readable on the bed
		body.material_override = fmat
		body.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		fish_root.add_child(body)
		var tail := MeshInstance3D.new()
		var tm := SphereMesh.new()
		tm.radius = 0.26
		tm.height = 0.52
		tm.radial_segments = 8
		tm.rings = 5
		tail.mesh = tm
		tail.scale = Vector3(0.18, 1.0, 0.8)
		tail.position = Vector3(0, 0.05, -0.55)
		tail.material_override = fmat
		tail.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		fish_root.add_child(tail)
		fish_root.visible = false  # swimming under the surface for now
		add_child(fish_root)
		dam_bed_fish.append({"root": fish_root, "base_y": fish_root.position.y,
			"phase": float(i) * 2.1})

func _pool_at(p: Vector2, slack := 0.0, y := 1e9,
		include_empty := false) -> Dictionary:
	for pool in pools:
		if not (include_empty or float(pool["volume"]) > 0.5):
			continue
		if absf(y - _pool_surface_y(pool)) >= 4.0:
			continue
		if pool.has("ribbon"):
			# dam lake is a channel reach, not a disc (v0.050)
			var ri := river_info(p)
			if ri["dist"] < 2.2 + slack and float(ri["s"]) >= dam_lake_s0 - 0.5 \
					and float(ri["s"]) <= dam_lake_s1 + 0.5:
				return pool
		elif pool.has("rect"):
			var c: Vector2 = pool["center"]
			var r: Vector2 = pool["rect"]
			if absf(p.x - c.x) <= r.x * 0.5 + slack \
					and absf(p.y - c.y) <= r.y * 0.5 + slack:
				return pool
		elif p.distance_to(pool["center"]) <= float(pool["radius"]) + slack:
			return pool
	return {}

func _pool_add(pool: Dictionary, litres: float) -> void:
	pool["volume"] = float(pool["volume"]) + litres
	if pool.has("ribbon"):
		# dam lake banks hold 1.6x full; past that it spills downstream
		pool["volume"] = minf(float(pool["volume"]), _dam_lake_full() * 1.6)
		_refresh_pool(pool)
		return
	if pool.has("rect"):
		# trench banks hold 1.25 m of water; past that it spills away
		var r: Vector2 = pool["rect"]
		pool["volume"] = minf(float(pool["volume"]), r.x * r.y * 1.25 * 1000.0)
		_refresh_pool(pool)
		return
	# deeper than the rim allows: the water spreads wider instead of
	# standing in a tower (area grows, depth stays at the rim)
	if _pool_depth(pool) > 0.55 and float(pool["radius"]) < 6.0:
		pool["radius"] = minf(6.0, sqrt(float(pool["volume"]) / (PI * 0.55 * 1000.0)))
	_refresh_pool(pool)

func _pool_take(pool: Dictionary, litres: float) -> float:
	var taken := minf(litres, float(pool["volume"]))
	pool["volume"] = float(pool["volume"]) - taken
	_refresh_pool(pool)
	if float(pool["volume"]) <= 0.5:
		pool["volume"] = 0.0
		(pool["mi"] as MeshInstance3D).visible = false
	return taken

func _original_height_at(x: float, z: float) -> float:
	if original_heights.is_empty():
		return height_at(x, z)
	var fx := clampf((x / WORLD + 0.5) * GRID, 0.0, GRID - 0.001)
	var fz := clampf((z / WORLD + 0.5) * GRID, 0.0, GRID - 0.001)
	var ix := int(fx)
	var iz := int(fz)
	var tx := fx - ix
	var tz := fz - iz
	var a := original_heights[iz * (GRID + 1) + ix]
	var b := original_heights[iz * (GRID + 1) + ix + 1]
	var c := original_heights[(iz + 1) * (GRID + 1) + ix]
	var d := original_heights[(iz + 1) * (GRID + 1) + ix + 1]
	return lerpf(lerpf(a, b, tx), lerpf(c, d, tx), tz)

func _channel_water_arrives(dest: Dictionary, source_center: Vector2,
		source_radius: float) -> void:
	# v0.059: water arriving through a dug channel is real water where
	# it lands: it puts out fires at the outlet / new pool edge, and
	# once the pool holds enough, a fish from the source water swims
	# down the channel and lives in the new pool instead.
	var dc: Vector2 = dest["center"]
	var at := Vector3(dc.x, _pool_surface_y(dest), dc.y)
	var doused := _douse_at(at, float(dest["radius"]) + 2.2)
	if doused > 0:
		channel_doused += doused
		_show_notice("水路の水が火を消した！")
	if float(dest["volume"]) < 80.0 or fish_migrate_cooldown > 0.0:
		return
	for f in fish:
		var c: Vector3 = f["center"]
		if Vector2(c.x, c.z).distance_to(source_center) <= source_radius + 0.6 \
				and Vector2(c.x, c.z).distance_to(dc) > float(dest["radius"]):
			f["center"] = Vector3(dc.x, _pool_surface_y(dest) - 0.08, dc.y)
			f["radius"] = minf(0.75, float(dest["radius"]) * 0.7)
			fish_migrated += 1
			fish_migrate_cooldown = 4.0
			_show_notice("魚が水路を泳いでため水へ移った！")
			break

func _update_channel_flow(delta: float) -> void:
	# sand-play river making (v0.054): dig a channel through a pool's
	# rim down below its surface and real litres flow out along it,
	# pooling in the dug ground beyond. Volume is conserved exactly:
	# what leaves the source arrives in the channel pool, and that
	# pool can itself leak further downhill, so a dug river lengthens.
	# Undug ground never leaks: both the sill and the outlet must be
	# dug below the original terrain, so inland water still only
	# exists where a real source feeds it.
	channel_timer += delta
	if channel_timer < 0.25:
		return
	var dt := channel_timer
	channel_timer = 0.0
	fish_migrate_cooldown = maxf(0.0, fish_migrate_cooldown - dt)
	for pool in pools:
		if pool.has("stream"):
			(pool["stream"] as MeshInstance3D).visible = false
	for pool in pools.duplicate():
		if float(pool["volume"]) < 20.0:
			continue
		if float(pool["bottom_y"]) < -2.0:
			continue  # underground lake: no terrain channel yet
		var surface := _pool_surface_y(pool)
		var center: Vector2 = pool["center"]
		var radius := float(pool["radius"])
		var best_out := Vector2.ZERO
		var best_sill := 1e9
		var best_out_h := 1e9
		var anchor := center  # point inside the source, for the stream
		var area := PI * radius * radius
		var rate := 140.0  # litres/s through a dug channel
		if pool.has("ribbon"):
			# dam lake (v0.055): sample both banks along the held
			# reach; dig through either bank below the lake surface
			# and the lake itself drains into the channel, on top of
			# the river's 60L/s inflow, so a dug outlet wins slowly
			area = DAM_LAKE_LEN * 3.7
			rate = 260.0
			var frac := clampf(float(pool["volume"]) / _dam_lake_full(),
				0.0, 1.0)
			for k in 9:
				var s_pos := lerpf(dam_lake_s0 + 1.0, dam_lake_s1 - 1.0,
					float(k) / 8.0)
				var rp := river_point_at(s_pos)
				var rpos: Vector3 = rp["pos"]
				var rdir: Vector2 = rp["dir"]
				var local_surface := rpos.y \
					- (1.0 - frac) * DAM_LAKE_DEPTH
				for side_sign in [-1.0, 1.0]:
					var side: Vector2 = Vector2(-rdir.y, rdir.x) * side_sign
					var c2 := Vector2(rpos.x, rpos.z)
					var sill_p: Vector2 = c2 + side * 3.2
					var out_p: Vector2 = c2 + side * 4.6
					var sill_h := height_at(sill_p.x, sill_p.y)
					var out_h := height_at(out_p.x, out_p.y)
					if sill_h >= local_surface - 0.06 \
							or out_h >= local_surface - 0.08:
						continue
					if sill_h > _original_height_at(sill_p.x, sill_p.y) - 0.12:
						continue  # bank not dug through here
					if out_h > _original_height_at(out_p.x, out_p.y) - 0.15:
						continue  # outlet not dug ground
					if out_h < best_out_h:
						best_out_h = out_h
						best_sill = sill_h
						best_out = out_p
						surface = local_surface
						anchor = c2 + side * 1.3
		else:
			for i in 24:
				var ang := TAU * float(i) / 24.0
				var dir := Vector2(cos(ang), sin(ang))
				var sill_p := center + dir * (radius + 0.45)
				var out_p := center + dir * (radius + 1.5)
				var sill_h := height_at(sill_p.x, sill_p.y)
				var out_h := height_at(out_p.x, out_p.y)
				if sill_h >= surface - 0.06 or out_h >= surface - 0.08:
					continue
				if sill_h > _original_height_at(sill_p.x, sill_p.y) - 0.12:
					continue  # rim not dug through here
				if out_h > _original_height_at(out_p.x, out_p.y) - 0.15:
					continue  # outlet not dug ground
				if out_h < best_out_h:
					best_out_h = out_h
					best_sill = sill_h
					best_out = out_p
					anchor = center + dir * (radius - 0.2)
		if best_out_h > 1e8:
			continue
		var dest := _pool_at(best_out, 0.0, surface, true)
		if dest == pool:
			continue
		if dest.is_empty():
			if pools.size() >= 48:
				continue
			dest = _make_pool(best_out, 0.9, best_out_h + 0.02, 0.0,
				"水路のため水")
		elif float(dest["volume"]) > 0.5 \
				and _pool_surface_y(dest) >= surface - 0.02:
			continue  # levels equalised: flow stops until dug deeper
		var litres := minf(rate * dt, float(pool["volume"]))
		litres = minf(litres, maxf(0.0, surface - best_sill) * area * 1000.0)
		if litres < 0.5:
			continue
		var taken := _pool_take(pool, litres)
		_pool_add(dest, taken)
		# visible stream surface along the dug sill while it flows,
		# otherwise the channel water hides under the terrain mesh
		if not pool.has("stream"):
			var smi := MeshInstance3D.new()
			var sbox := BoxMesh.new()
			sbox.size = Vector3(0.6, 0.07, 1.0)
			smi.mesh = sbox
			var smat := _mat()
			smat.albedo_color = Color(0.25, 0.65, 0.95, 0.9)
			smat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			smat.emission_enabled = true
			smat.emission = Color(0.1, 0.35, 0.6)
			smi.material_override = smat
			smi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			add_child(smi)
			pool["stream"] = smi
		var stream: MeshInstance3D = pool["stream"]
		var from_p := anchor
		var mid_p := (from_p + best_out) * 0.5
		stream.position = Vector3(mid_p.x, minf(surface, best_sill + 0.18), mid_p.y)
		stream.rotation.y = atan2(best_out.x - from_p.x, best_out.y - from_p.y)
		stream.scale = Vector3(1.0, 1.0, from_p.distance_to(best_out) + 0.6)
		stream.visible = true
		channel_flow_total += taken
		if not channel_notice_shown:
			channel_notice_shown = true
			_show_notice("ダム湖の水が溝に流れ出した！掘り進めると川になる"
				if pool.has("ribbon")
				else "溝に水が流れ出した！掘り進めると川になる")
		_channel_water_arrives(dest, center, radius)

	# river diversion (v0.056): dig through the bank of the flowing
	# river itself (outside the dam-lake reach, which drains as a
	# bounded body above) and part of the current runs out along the
	# dug channel into the ground beyond. The river is unbounded like
	# bucket-scooping from it, so its level does not drop; the dug
	# pool fills with real litres until its surface reaches the
	# river's, then the flow stops until dug deeper or onward.
	if river_stream:
		river_stream.visible = false
	var total_len := river_length()
	var r_best_out := Vector2.ZERO
	var r_best_sill := 1e9
	var r_best_out_h := 1e9
	var r_surface := 0.0
	var r_anchor := Vector2.ZERO
	var s_pos := 4.0
	while s_pos < total_len - 4.0:
		if s_pos > dam_lake_s0 - 2.0 and s_pos < dam_lake_s1 + 2.0:
			s_pos += 1.0
			continue  # dam-lake reach handled as a bounded pool
		var rp2 := river_point_at(s_pos)
		var rpos2: Vector3 = rp2["pos"]
		var rdir2: Vector2 = rp2["dir"]
		for side_sign in [-1.0, 1.0]:
			var side2: Vector2 = Vector2(-rdir2.y, rdir2.x) * side_sign
			var c3 := Vector2(rpos2.x, rpos2.z)
			var sill_p2: Vector2 = c3 + side2 * 3.2
			var out_p2: Vector2 = c3 + side2 * 4.6
			var sill_h2 := height_at(sill_p2.x, sill_p2.y)
			var out_h2 := height_at(out_p2.x, out_p2.y)
			if sill_h2 >= rpos2.y - 0.06 or out_h2 >= rpos2.y - 0.08:
				continue
			if sill_h2 > _original_height_at(sill_p2.x, sill_p2.y) - 0.12:
				continue  # bank not dug through here
			if out_h2 > _original_height_at(out_p2.x, out_p2.y) - 0.15:
				continue  # outlet not dug ground
			if out_h2 < r_best_out_h:
				r_best_out_h = out_h2
				r_best_sill = sill_h2
				r_best_out = out_p2
				r_surface = rpos2.y
				r_anchor = c3 + side2 * 1.3
		s_pos += 1.0
	if r_best_out_h < 1e8:
		var r_dest := _pool_at(r_best_out, 0.0, r_surface, true)
		if not r_dest.is_empty() and r_dest.has("ribbon"):
			r_dest = {}
		if r_dest.is_empty() and pools.size() < 48:
			r_dest = _make_pool(r_best_out, 0.9, r_best_out_h + 0.02, 0.0,
				"水路のため水")
		if not r_dest.is_empty() and not (float(r_dest["volume"]) > 0.5
				and _pool_surface_y(r_dest) >= r_surface - 0.02):
			var r_litres := 180.0 * dt
			_pool_add(r_dest, r_litres)
			river_divert_total += r_litres
			channel_flow_total += r_litres
			if not river_stream:
				river_stream = MeshInstance3D.new()
				var rbox := BoxMesh.new()
				rbox.size = Vector3(0.6, 0.07, 1.0)
				river_stream.mesh = rbox
				var rmat := _mat()
				rmat.albedo_color = Color(0.25, 0.65, 0.95, 0.9)
				rmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
				rmat.emission_enabled = true
				rmat.emission = Color(0.1, 0.35, 0.6)
				river_stream.material_override = rmat
				river_stream.cast_shadow = \
					GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
				add_child(river_stream)
			var r_mid := (r_anchor + r_best_out) * 0.5
			river_stream.position = Vector3(r_mid.x,
				minf(r_surface, r_best_sill + 0.18), r_mid.y)
			river_stream.rotation.y = atan2(r_best_out.x - r_anchor.x,
				r_best_out.y - r_anchor.y)
			river_stream.scale = Vector3(1.0, 1.0,
				r_anchor.distance_to(r_best_out) + 0.6)
			river_stream.visible = true
			if not river_notice_shown:
				river_notice_shown = true
				channel_notice_shown = true  # onward leaks: same river
				_show_notice("川の水を溝へ引いた！掘り進めると用水路になる")
			_channel_water_arrives(r_dest, r_anchor, 5.0)


func _carve_disc(px: float, pz: float, floor_y: float, r: float) -> void:
	var cell := WORLD / GRID
	var min_ix := clampi(int(floor((px - r) / cell) + GRID / 2.0), 0, GRID)
	var max_ix := clampi(int(ceil((px + r) / cell) + GRID / 2.0), 0, GRID)
	var min_iz := clampi(int(floor((pz - r) / cell) + GRID / 2.0), 0, GRID)
	var max_iz := clampi(int(ceil((pz + r) / cell) + GRID / 2.0), 0, GRID)
	for iz in range(min_iz, max_iz + 1):
		for ix in range(min_ix, max_ix + 1):
			var x := (float(ix) / GRID - 0.5) * WORLD
			var z := (float(iz) / GRID - 0.5) * WORLD
			if Vector2(x - px, z - pz).length() < r:
				var idx := iz * (GRID + 1) + ix
				heights[idx] = minf(heights[idx], floor_y)

func _dev_carve_channel() -> void:
	# dev helper for the channel selftest/shot: cut a real channel
	# east out of the village pond, below its surface
	var surface := _pool_surface_y(pools[0])
	for step in 7:
		var px := POND_POS.x + 1.3 + float(step) * 0.7
		for dz in [-0.5, 0.0, 0.5]:
			_carve_disc(px, POND_POS.y + dz,
				surface - 0.5 - float(step) * 0.03, 0.45)
	_rebuild_terrain_region(Vector3(POND_POS.x + 3.4, surface,
		POND_POS.y), 4.0)

func _dev_carve_dam_channel() -> Dictionary:
	# dev helper for the dam-lake channel selftest/shot: cut through
	# the lower bank of the dam lake, below its surface, downhill
	var rp := river_point_at(dam_lake_s1 - 3.0)
	var rpos: Vector3 = rp["pos"]
	var rdir: Vector2 = rp["dir"]
	var c2 := Vector2(rpos.x, rpos.z)
	var best_side := Vector2(-rdir.y, rdir.x)
	var best_h := 1e9
	for side_sign in [-1.0, 1.0]:
		var side: Vector2 = Vector2(-rdir.y, rdir.x) * side_sign
		var probe: Vector2 = c2 + side * 4.5
		var h := _original_height_at(probe.x, probe.y)
		if h < best_h:
			best_h = h
			best_side = side
	for step in 9:
		var lat := 1.6 + float(step) * 0.55
		for along in [-0.6, 0.0, 0.6]:
			var p: Vector2 = c2 + best_side * lat + rdir * along
			_carve_disc(p.x, p.y, rpos.y - 0.55 - float(step) * 0.04, 0.45)
	_rebuild_terrain_region(Vector3(c2.x, rpos.y, c2.y), 7.0)
	return {"center": c2, "side": best_side, "dir": rdir,
		"out": c2 + best_side * 4.6, "surface": rpos.y}

func _dev_carve_river_channel() -> Dictionary:
	# dev helper for the river-diversion selftest/shot: cut through
	# the lower bank downstream of the dam, below the river surface
	var rp := river_point_at(dam_lake_s1 + 16.0)
	var rpos: Vector3 = rp["pos"]
	var rdir: Vector2 = rp["dir"]
	var c2 := Vector2(rpos.x, rpos.z)
	var best_side := Vector2(-rdir.y, rdir.x)
	var best_h := 1e9
	for side_sign in [-1.0, 1.0]:
		var side: Vector2 = Vector2(-rdir.y, rdir.x) * side_sign
		var probe: Vector2 = c2 + side * 4.5
		var h := _original_height_at(probe.x, probe.y)
		if h < best_h:
			best_h = h
			best_side = side
	for step in 9:
		var lat := 1.6 + float(step) * 0.55
		for along in [-1.4, -0.7, 0.0, 0.7, 1.4]:
			var p: Vector2 = c2 + best_side * lat + rdir * along
			_carve_disc(p.x, p.y, rpos.y - 0.55 - float(step) * 0.04, 0.45)
	_rebuild_terrain_region(Vector3(c2.x, rpos.y, c2.y), 7.0)
	return {"center": c2, "side": best_side, "dir": rdir,
		"out": c2 + best_side * 4.6, "surface": rpos.y}


func _is_unbounded_water(p: Vector3) -> bool:
	# sea or flowing river: scooping/pouring there moves no waterline
	if p.y < SEA_Y + 0.6 and height_at(p.x, p.z) < SEA_Y - 0.05 \
			and Vector2(p.x, p.z).length() > 50.0:
		return true
	var ri := river_info(Vector2(p.x, p.z))
	return ri["dist"] < 2.0 and p.y < float(ri["water_y"]) + 0.6

func _release_bucket_fish(at: Vector3, surface_y: float) -> void:
	# the rescued fish goes back to swimming for real (v0.053): same
	# circular-swim mob as the sea fish, centred where it was poured
	var node := _fish(Color(0.98, 0.55, 0.15))
	node.position = Vector3(at.x + 0.75, surface_y - 0.08, at.z)
	add_child(node)
	fish.append({"node": node,
		"center": Vector3(at.x, surface_y - 0.08, at.z),
		"radius": 0.75, "phase": rng.randf_range(0, TAU),
		"speed": 0.9})
	bucket_fish = false
	fish_rescued += 1

func _use_water_tool() -> void:
	# v0.084: bucket and pump are not two selectable tools. The pump is
	# bought at the shop and REPLACES the bucket in the one water slot.
	if riding_dozer or riding_tank or riding_airship:
		return
	if pump_owned:
		_use_pump()
	elif _near_pump_sale():
		_use_pump()  # at the shop counter this press buys the upgrade
	else:
		_use_bucket()

func _near_pump_sale() -> bool:
	return player != null and Vector2(player.position.x,
		player.position.z).distance_to(POND_POS + Vector2(2.6, -1.6)) < 4.0

func _use_bucket() -> void:
	if riding_dozer or riding_tank:
		return
	var from := camera.global_position
	var dir := -camera.global_transform.basis.z
	var space := get_world_3d().direct_space_state
	var query := PhysicsRayQueryParameters3D.create(from, from + dir * 9.0)
	query.exclude = [player.get_rid()]
	var hit := space.intersect_ray(query)
	var target: Vector3 = hit["position"] if hit else from + dir * 4.5
	_use_bucket_at(target)

func _use_bucket_at(target: Vector3) -> void:
	swing_t = 0.0
	# stranded fish on the drained dam-lake bed (v0.053): a full bucket
	# scoops one up alive; an empty bucket gets told to fetch water
	if dam_bed_exposed and not bucket_fish:
		for i in dam_bed_fish.size():
			var froot: Node3D = dam_bed_fish[i]["root"]
			if froot.visible and target.distance_to(froot.position) < 2.6:
				if bucket_litres < BUCKET_MAX - 0.01:
					_show_notice("魚を救うには水入りのバケツが要る（先に水を汲んで）")
				else:
					froot.visible = false
					dam_bed_fish.remove_at(i)
					bucket_fish = true
					_show_notice("取り残された魚をバケツに入れた！池・川へ注いで戻そう（残り%d匹）" % dam_bed_fish.size())
				if bucket_fish_view:
					bucket_fish_view.visible = bucket_fish
				_update_hud()
				return
	if bucket_litres < BUCKET_MAX - 0.01:
		# scoop: bounded pool first (its level really drops), then sea/river
		var pool := _pool_at(Vector2(target.x, target.z), 0.7, target.y)
		if pool.is_empty() and player:
			pool = _pool_at(Vector2(player.position.x, player.position.z), 2.2, player.position.y)
		if not pool.is_empty():
			var got := _pool_take(pool, BUCKET_MAX - bucket_litres)
			bucket_litres += got
			_show_notice("%sから%dL汲んだ（残り約%dL・水位%.2fm）" % [
				pool["name"], int(got), int(pool["volume"]), _pool_depth(pool)])
		elif _is_unbounded_water(target) or (player and _in_water(player.position)):
			bucket_litres = BUCKET_MAX
			_show_notice("バケツ満タン%dL（海・川は汲んでも減らない）" % int(BUCKET_MAX))
		else:
			_show_notice("水のそばでB：池・川・海からバケツで汲める")
	else:
		# pour: into a pool it rises by exactly the bucket volume; onto
		# dry ground / into a dug hole it stays there as a new pool
		var litres := bucket_litres
		var pool := _pool_at(Vector2(target.x, target.z), 0.9, target.y, true)
		if bucket_fish and _fire_near(target, 3.5):
			_show_notice("バケツに魚がいる！火ではなく池・川へ注いで戻そう")
			_update_hud()
			return
		if _douse_at(target, 3.5) > 0:
			# a bucket of water on the flames beats filling a pool
			bucket_litres = 0.0
			_show_notice("バケツの水で火を消した！（湯気が上がる）")
		elif not pool.is_empty():
			_pool_add(pool, litres)
			bucket_litres = 0.0
			if bucket_fish:
				_release_bucket_fish(target, _pool_surface_y(pool))
				_show_notice("魚を%sに戻した！泳ぎ出した（救出%d匹）" % [pool["name"], fish_rescued])
			else:
				_show_notice("%sに%dL注いだ（約%dL・水位%.2fm）" % [
					pool["name"], int(litres), int(pool["volume"]), _pool_depth(pool)])
		elif _is_unbounded_water(target):
			bucket_litres = 0.0
			if bucket_fish:
				_release_bucket_fish(target, target.y + 0.3)
				_show_notice("魚を海・川に戻した！泳ぎ出した（救出%d匹）" % fish_rescued)
			else:
				_show_notice("海・川へ%dL戻した" % int(litres))
		else:
			var bottom := height_at(target.x, target.z) + 0.02
			if target.y < bottom:
				bottom = target.y + 0.02
			var made := _make_pool(Vector2(target.x, target.z), 1.1,
				bottom, 0.0, "ため水")
			_pool_add(made, litres)
			bucket_litres = 0.0
			if bucket_fish:
				_release_bucket_fish(target, _pool_surface_y(made))
				_show_notice("ため水に魚を放した！泳ぎ出した（救出%d匹）" % fish_rescued)
			else:
				_show_notice("穴に%dL注いだ。水がたまった（水位%.2fm）" % [
					int(litres), _pool_depth(made)])
	if bucket_water_view:
		bucket_water_view.visible = bucket_litres > 0.5
	if bucket_fish_view:
		bucket_fish_view.visible = bucket_fish
	_update_hud()

# ---------- portable pump (v0.047): the bucket's big brother ----------
# Buy it beside the pond, then P at the water you want to drain sets
# the intake, P at where it should go sets the outlet and starts it.
# It moves PUMP_RATE litres a second, volume conserved exactly like
# the bucket: a bounded source drops by what the destination gains,
# sea/river ends are unbounded, and a dry outlet becomes a new pool
# that fills up. P again stops it. Empty source stops it by itself.
func _build_pump_sale() -> void:
	var px := POND_POS.x + 2.6
	var pz := POND_POS.y - 1.6
	var gy := height_at(px, pz)
	_static_box(Vector3(px, gy + 0.32, pz), Vector3(0.95, 0.64, 0.7),
		Color(0.85, 0.3, 0.12))
	_static_box(Vector3(px, gy + 0.78, pz), Vector3(0.6, 0.3, 0.5),
		Color(0.2, 0.2, 0.24))
	_static_box(Vector3(px - 0.75, gy + 0.16, pz + 0.3), Vector3(0.9, 0.3, 0.3),
		Color(0.12, 0.35, 0.75))
	_sign("ポンプ ¥8,000\nバケツのアップグレード（入れ替え）", Vector3(px,
		gy + 1.55, pz - 0.6), 0.0, 0.42)

# ---------- rubble bag & buy-back yard (v0.057) ----------
func _build_rubble_shop() -> void:
	# open steel container by spawn: bring a full bag here and press V
	# to sell; press V with an empty bag to buy the next, bigger bag
	var cx := RUBBLE_SHOP_POS.x
	var cz := RUBBLE_SHOP_POS.y
	var gy := height_at(cx, cz)
	var teal := Color(0.12, 0.45, 0.42)
	_static_box(Vector3(cx, gy + 0.06, cz), Vector3(3.6, 0.12, 2.2),
		Color(0.55, 0.54, 0.5))
	_static_box(Vector3(cx, gy + 0.75, cz - 0.95), Vector3(3.4, 1.5, 0.12), teal)
	for side in [-1.0, 1.0]:
		_static_box(Vector3(cx + side * 1.64, gy + 0.75, cz),
			Vector3(0.12, 1.5, 2.0), teal)
	_static_box(Vector3(cx, gy + 0.32, cz + 0.95), Vector3(3.4, 0.64, 0.12),
		teal.darkened(0.15))
	# a heap of bought rubble already in the container
	var heap := BoxMesh.new()
	heap.size = Vector3.ONE
	for i in 16:
		var chunk := _part(self, heap, Vector3(cx + rng.randf_range(-1.25, 1.25),
			gy + 0.42 + rng.randf_range(0.0, 0.5),
			cz + rng.randf_range(-0.55, 0.55)),
			Color(0.52, 0.46, 0.4).darkened(rng.randf_range(0.0, 0.35)),
			Vector3(rng.randf_range(0.35, 0.8), rng.randf_range(0.25, 0.55),
				rng.randf_range(0.35, 0.8)))
		chunk.rotation = Vector3(rng.randf_range(-0.5, 0.5),
			rng.randf_range(0, TAU), rng.randf_range(-0.5, 0.5))
	# next bags for sale, lined up beside the container
	var sack_colors := [Color(0.55, 0.75, 0.95), Color(0.45, 0.75, 0.45),
		Color(0.85, 0.35, 0.3), Color(0.9, 0.9, 0.86),
		Color(0.95, 0.55, 0.15), Color(0.65, 0.4, 0.9)]
	var sack_mesh := SphereMesh.new()
	sack_mesh.radius = 0.5
	sack_mesh.height = 1.0
	sack_mesh.radial_segments = 10
	sack_mesh.rings = 6
	for i in sack_colors.size():
		var sx := cx - 2.25
		var sz := cz - 0.9 + float(i) * 0.62
		_part(self, sack_mesh, Vector3(sx, height_at(sx, sz) + 0.3, sz),
			sack_colors[i], Vector3(0.55, 0.62 + float(i) * 0.16, 0.55))
	# container ribs + corner posts so it reads as a steel container
	for i in 7:
		_static_box(Vector3(cx - 1.5 + float(i) * 0.5, gy + 0.75, cz - 1.04),
			Vector3(0.14, 1.5, 0.08), teal.darkened(0.18))
	# weighbridge scale in front: flat plate + dial post
	_static_box(Vector3(cx + 0.4, gy + 0.09, cz + 2.2),
		Vector3(2.2, 0.18, 1.6), Color(0.62, 0.62, 0.6))
	_static_box(Vector3(cx + 1.9, gy + 0.8, cz + 2.2),
		Vector3(0.14, 1.6, 0.14), Color(0.35, 0.35, 0.38))
	_static_box(Vector3(cx + 1.9, gy + 1.75, cz + 2.2),
		Vector3(0.62, 0.5, 0.14), Color(0.92, 0.9, 0.82))
	# big name board above, live price board below it
	for side in [-1.0, 1.0]:
		_static_box(Vector3(cx + side * 2.0, gy + 1.9, cz + 0.95),
			Vector3(0.14, 2.0, 0.14), Color(0.4, 0.3, 0.2))
	_static_box(Vector3(cx, gy + 2.95, cz + 0.95),
		Vector3(4.6, 1.0, 0.12), Color(0.1, 0.4, 0.38))
	_sign("瓦礫買取・袋", Vector3(cx, gy + 2.95, cz + 1.03), 0.0, 0.85)
	_static_box(Vector3(cx, gy + 1.95, cz + 0.95),
		Vector3(4.4, 0.95, 0.12), Color(0.35, 0.25, 0.16))
	market_sign_labels = _sign(_market_sign_text(),
		Vector3(cx, gy + 1.95, cz + 1.02), 0.0, 0.4)

func _waterwheel_flow() -> float:
	# downstream flow strength at the wheel (v0.063): a full dam lake
	# spills a steady current, a drained lake leaves only a trickle,
	# rain swells it and a dam-break surge spins the wheel hard.
	# Filling the lake past full (bucket/pump) speeds it up too.
	var frac := 1.0
	if not dam_lake.is_empty():
		frac = float(dam_lake["volume"]) / _dam_lake_full()
	var flow := 0.18 + 0.82 * clampf(frac, 0.0, 1.5)
	flow += rain_level * 0.7
	if surge_time > 0.0:
		flow += 2.2
	return flow

func _build_waterwheel() -> void:
	# waterwheel mill on the east bank below the dam (v0.063): the
	# paddles dip into the real river current, so the wheel turns as
	# fast as the water actually flows and mills flour while it turns.
	var rp := river_point_at(dam_lake_s1 + 9.0)
	var centre: Vector3 = rp["pos"]
	var dir: Vector2 = rp["dir"]
	var side := Vector3(-dir.y, 0, dir.x)
	if side.x < 0.0:
		side = -side  # east bank, toward the village
	var yaw_river := atan2(dir.x, dir.y)
	waterwheel_pos = centre + side * 1.55 + Vector3(0, 1.55, 0)
	var wood := Color(0.5, 0.35, 0.2)
	var wood_dark := wood.darkened(0.3)
	# support posts in the water and on the bank, axle between them
	for off in [0.55, 2.55]:
		var post_pos: Vector3 = centre + side * off
		var base_y := minf(height_at(post_pos.x, post_pos.z), centre.y - 0.7)
		var post := _static_box(Vector3(post_pos.x,
			(base_y + waterwheel_pos.y) * 0.5, post_pos.z),
			Vector3(0.32, waterwheel_pos.y - base_y + 0.5, 0.32), wood_dark)
		post.rotation.y = yaw_river
	var axle := MeshInstance3D.new()
	var axle_mesh := CylinderMesh.new()
	axle_mesh.top_radius = 0.16
	axle_mesh.bottom_radius = 0.16
	axle_mesh.height = 2.6
	axle_mesh.radial_segments = 10
	axle.mesh = axle_mesh
	var axle_mat := _mat()
	axle_mat.albedo_color = wood_dark
	axle.material_override = axle_mat
	axle.position = waterwheel_pos
	axle.rotation = Vector3(0, yaw_river, PI / 2.0)
	add_child(axle)
	# the wheel itself: two rims, spokes and 12 paddles, one Node3D
	# whose local X is the axle; rotating it about X turns the wheel
	waterwheel = Node3D.new()
	waterwheel.position = waterwheel_pos
	waterwheel.rotation.y = yaw_river + PI / 2.0
	add_child(waterwheel)
	var rim_mesh := TorusMesh.new()
	rim_mesh.inner_radius = 1.95
	rim_mesh.outer_radius = 2.2
	rim_mesh.rings = 20
	rim_mesh.ring_segments = 8
	for xo in [-0.42, 0.42]:
		var rim := _part(waterwheel, rim_mesh, Vector3(xo, 0, 0), wood)
		rim.rotation.y = PI / 2.0
	var spoke_mesh := BoxMesh.new()
	spoke_mesh.size = Vector3(0.14, 4.1, 0.14)
	for k in 6:
		var spoke := _part(waterwheel, spoke_mesh, Vector3.ZERO, wood_dark)
		spoke.rotation.x = float(k) * PI / 6.0
	var paddle_mesh := BoxMesh.new()
	paddle_mesh.size = Vector3(0.95, 0.62, 0.1)
	for k in 12:
		var ang := float(k) * TAU / 12.0
		var paddle := _part(waterwheel, paddle_mesh,
			Vector3(0, cos(ang) * 2.05, sin(ang) * 2.05),
			wood.darkened(0.12 if k % 2 == 0 else 0.0))
		paddle.rotation.x = -ang
	# mill hut on the bank: stone base, wooden walls (destructible,
	# flammable, villagers rebuild), pitched roof, flour sacks
	var hut := centre + side * 6.4
	waterwheel_hut_pos = Vector3(hut.x, height_at(hut.x, hut.z), hut.z)
	var gy := waterwheel_hut_pos.y
	var base := _static_box(Vector3(hut.x, gy - 0.25, hut.z),
		Vector3(4.6, 1.1, 4.2), Color(0.55, 0.53, 0.5))
	base.rotation.y = yaw_river
	var wall_c := Color(0.78, 0.68, 0.52)
	for row in 3:
		for k in 4:
			var along := (float(k) - 1.5) * 1.08
			for sgn in [-1.0, 1.0]:
				var wp: Vector3 = hut + side * (sgn * 2.05) \
					+ Vector3(dir.x, 0, dir.y) * along
				var b := _block(Vector3(wp.x, gy + 0.75 + row * 0.92, wp.z),
					Vector3(1.05, 0.9, 0.28), wall_c.darkened(row * 0.06), 1.6)
				b.rotation.y = yaw_river + PI / 2.0
				b.set_meta("wood", true)
				b.set_meta("hardness", 2)
				_register_rebuild(b, b.position, Vector3(1.05, 0.9, 0.28),
					wall_c.darkened(row * 0.06))
	for row in 3:
		for k in 4:
			var across := (float(k) - 1.5) * 1.08
			for sgn in [-1.0, 1.0]:
				if sgn > 0.0 and row < 2 and k in [1, 2]:
					continue  # doorway on the downstream end
				var ep: Vector3 = hut + Vector3(dir.x, 0, dir.y) * (sgn * 2.05) \
					+ side * across
				var eb := _block(Vector3(ep.x, gy + 0.75 + row * 0.92, ep.z),
					Vector3(1.05, 0.9, 0.28), wall_c.darkened(0.04 + row * 0.06), 1.6)
				eb.rotation.y = yaw_river
				eb.set_meta("wood", true)
				eb.set_meta("hardness", 2)
				_register_rebuild(eb, eb.position, Vector3(1.05, 0.9, 0.28),
					wall_c.darkened(0.04 + row * 0.06))
	var roof_root := Node3D.new()
	roof_root.position = Vector3(hut.x, 0, hut.z)
	roof_root.rotation.y = yaw_river
	add_child(roof_root)
	for sgn in [-1.0, 1.0]:
		var slab := MeshInstance3D.new()
		var slab_mesh := BoxMesh.new()
		slab_mesh.size = Vector3(3.1, 0.16, 4.9)
		slab.mesh = slab_mesh
		var slab_mat := _mat()
		slab_mat.albedo_color = Color(0.62, 0.3, 0.22)
		slab.material_override = slab_mat
		slab.position = Vector3(sgn * 1.15, gy + 3.55, 0)
		slab.rotation.z = sgn * 0.62
		roof_root.add_child(slab)
	# flour sacks by the hut door, shown as the flour piles up
	var sack_mesh := SphereMesh.new()
	sack_mesh.radius = 0.5
	sack_mesh.height = 1.0
	sack_mesh.radial_segments = 10
	sack_mesh.rings = 6
	for i in 6:
		var sp: Vector3 = hut + Vector3(dir.x, 0, dir.y) * 3.1 \
			+ side * (float(i % 3) - 1.0) * 0.85
		var sack := _part(self, sack_mesh,
			Vector3(sp.x, height_at(sp.x, sp.z) + 0.27 + float(i / 3) * 0.48, sp.z),
			Color(0.92, 0.88, 0.78), Vector3(0.88, 0.52, 0.88))
		sack.visible = false
		flour_sacks.append(sack)
	var sign_pos: Vector3 = hut + Vector3(dir.x, 0, dir.y) * 3.6 - side * 2.4
	waterwheel_sign_labels = _sign(_waterwheel_sign_text(),
		Vector3(sign_pos.x, height_at(sign_pos.x, sign_pos.z) + 1.8, sign_pos.z),
		atan2(dir.x, dir.y), 0.42)

func _waterwheel_sign_text() -> String:
	var state := "製粉中"
	if lamp_level > 0.5:
		state = "製粉中・村の電灯点灯"
	elif waterwheel_speed < 0.25:
		state = "水が少なくて止まりかけ"
	elif surge_time > 0.0:
		state = "濁流で大回転！"
	return "水車小屋 %s\n小麦粉 %.0fkg（%dkgで¥%d、近づくと売れる）" % [
		state, flour_kg, int(FLOUR_SACK_KG), FLOUR_SACK_YEN]

func _update_waterwheel(delta: float) -> void:
	if waterwheel == null:
		return
	# inertia: the wheel spins up and coasts down, it does not jump
	var target := _waterwheel_flow() * 0.85
	waterwheel_speed = lerpf(waterwheel_speed, target,
		clampf(delta * 0.55, 0.0, 1.0))
	waterwheel_angle += waterwheel_speed * delta
	waterwheel.rotation.x = waterwheel_angle
	# milling: flour only while the wheel really turns
	if waterwheel_speed > 0.2:
		flour_kg = minf(flour_kg + waterwheel_speed * 0.55 * delta, 60.0)
	for i in flour_sacks.size():
		(flour_sacks[i] as MeshInstance3D).visible = \
			flour_kg >= float(i + 1) * FLOUR_SACK_KG
	# walk up to the hut and the sacks sell themselves
	if flour_kg >= FLOUR_SACK_KG and player \
			and player.position.distance_to(waterwheel_hut_pos) < 5.0:
		var sacks := int(flour_kg / FLOUR_SACK_KG)
		flour_kg -= float(sacks) * FLOUR_SACK_KG
		money += sacks * FLOUR_SACK_YEN
		flour_sold_yen += sacks * FLOUR_SACK_YEN
		_show_notice("水車小屋の小麦粉%d袋が売れた ¥%d" % [
			sacks, sacks * FLOUR_SACK_YEN])
		_update_hud()
	waterwheel_sign_timer -= delta
	if waterwheel_sign_timer <= 0.0:
		waterwheel_sign_timer = 1.0
		for label in waterwheel_sign_labels:
			(label as Label3D).text = _waterwheel_sign_text()
	_update_streetlamps(delta)


func _build_streetlamps() -> void:
	# village street lamps (v0.064): the waterwheel is the village
	# generator. At night the lamps burn as bright as the wheel
	# turns; drain the dam lake and they gutter and go out, refill
	# it (or wait for rain / a surge) and the village lights again.
	lamp_bulb_mat = _mat()
	lamp_bulb_mat.albedo_color = Color(0.75, 0.78, 0.8)
	lamp_bulb_mat.emission_enabled = true
	lamp_bulb_mat.emission = Color(1.0, 0.82, 0.5)
	lamp_bulb_mat.emission_energy_multiplier = 0.05
	var pole_mesh := CylinderMesh.new()
	lamp_pole_mesh = pole_mesh
	pole_mesh.top_radius = 0.07
	pole_mesh.bottom_radius = 0.1
	pole_mesh.height = 3.4
	pole_mesh.radial_segments = 8
	var lamp_xz := [Vector2(-6.0, 20.0), Vector2(6.0, 20.0),
		Vector2(-16.0, 10.0), Vector2(18.0, 18.0),
		Vector2(-5.0, -13.0), Vector2(15.0, -6.0)]
	for xz in lamp_xz:
		_add_streetlamp(xz)

func _add_streetlamp(xz: Vector2) -> void:
	# one lamp: breakable pole block + cap + bulb + real light.
	# Used for the first six and for fund-built extras (v0.068).
	var dark := Color(0.16, 0.2, 0.22)
	var cap_mesh := CylinderMesh.new()
	cap_mesh.top_radius = 0.05
	cap_mesh.bottom_radius = 0.42
	cap_mesh.height = 0.3
	cap_mesh.radial_segments = 10
	var bulb_mesh := SphereMesh.new()
	bulb_mesh.radius = 0.24
	bulb_mesh.height = 0.48
	bulb_mesh.radial_segments = 12
	bulb_mesh.rings = 8
	var li := streetlamps.size()
	var gy := height_at(xz.x, xz.y)
	var pole := _block(Vector3(xz.x, gy + 1.7, xz.y),
		Vector3(0.24, 3.4, 0.24), dark, 2.0)
	pole.set_meta("hardness", 3)
	pole.set_meta("value", 150)
	pole.set_meta("streetlamp", li)
	var pole_mi := pole.get_child(1) as MeshInstance3D
	pole_mi.mesh = lamp_pole_mesh
	pole_mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
	_register_rebuild(pole, pole.position,
		Vector3(0.24, 3.4, 0.24), dark)
	var cap := _part(self, cap_mesh, Vector3(xz.x, gy + 3.62, xz.y), dark)
	var bulb := MeshInstance3D.new()
	bulb.mesh = bulb_mesh
	bulb.material_override = lamp_bulb_mat
	bulb.position = Vector3(xz.x, gy + 3.35, xz.y)
	bulb.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(bulb)
	var light := OmniLight3D.new()
	light.position = Vector3(xz.x, gy + 3.3, xz.y)
	light.light_color = Color(1.0, 0.82, 0.52)
	light.light_energy = 0.0
	light.omni_range = 14.0
	light.omni_attenuation = 0.85
	light.shadow_enabled = false
	add_child(light)
	streetlamps.append({"light": light, "bulb": bulb, "cap": cap,
		"alive": true, "pos": Vector3(xz.x, gy + 1.7, xz.y)})

func _lamp_power() -> float:
	# generator output: full-speed wheel = full power, a starved
	# wheel (drained lake) barely glows
	return clampf(waterwheel_speed / 0.85, 0.0, 1.0)

func _update_streetlamps(delta: float) -> void:
	if streetlamps.is_empty():
		return
	lamp_time += delta
	var night := 1.0 - day_factor(day_hour)
	var target := _lamp_power() * night
	lamp_level = lerpf(lamp_level, target, clampf(delta * 1.6, 0.0, 1.0))
	var shown := lamp_level
	# weak power at night gutters instead of burning steady
	if night > 0.5 and _lamp_power() > 0.03 and _lamp_power() < 0.45:
		shown *= 0.72 + 0.28 * sin(lamp_time * 23.0) \
			* sin(lamp_time * 7.3)
	for lamp in streetlamps:
		(lamp["light"] as OmniLight3D).light_energy = \
			3.4 * shown if bool(lamp.get("alive", true)) else 0.0
	if lamp_bulb_mat:
		lamp_bulb_mat.emission_energy_multiplier = 0.05 + 2.4 * shown
		lamp_bulb_mat.albedo_color = Color(0.75, 0.78, 0.8).lerp(
			Color(1.0, 0.88, 0.6), shown)
	if lamp_level > 0.55 and not lamp_lit:
		lamp_lit = true
		_show_notice("水車の電気で村の電灯がついた")
	elif lamp_level < 0.2 and lamp_lit and night > 0.5:
		lamp_lit = false
		_show_notice("水車が弱って村の電灯が消えた…水を戻そう")
	_update_night_market(delta)
	_update_fireworks(delta)


func _restore_streetlamp(li: int) -> void:
	# a villager put the pole back: bulb and cap return, light relights
	if li < 0 or li >= streetlamps.size():
		return
	var lamp: Dictionary = streetlamps[li]
	lamp["alive"] = true
	(lamp["bulb"] as MeshInstance3D).visible = true
	(lamp["cap"] as MeshInstance3D).visible = true
	_show_notice("村人が街灯を建て直した。夜の村がまた明るい")


func _add_market_stall(xz: Vector2, canopy_c: Color) -> void:
	# v0.140: a plain pavilion - posts, a plain roof, lanterns and
	# a real breakable counter. No name, no price, no goods: it is
	# background, and nothing about it asks to be bought.
	var gy := height_at(xz.x, xz.y)
	var root := Node3D.new()
	root.position = Vector3(xz.x, gy, xz.y)
	add_child(root)
	# counter is a real breakable wooden block; villagers rebuild it
	var counter := _block(Vector3(xz.x, gy + 0.55, xz.y),
		Vector3(2.6, 1.1, 1.0), Color(0.62, 0.42, 0.24), 1.5)
	counter.set_meta("hardness", 2)
	counter.set_meta("value", 80)
	counter.set_meta("wood", true)
	_register_rebuild(counter, counter.position,
		Vector3(2.6, 1.1, 1.0), Color(0.62, 0.42, 0.24))
	# four posts and a slanted striped canopy
	var post := CylinderMesh.new()
	post.top_radius = 0.05
	post.bottom_radius = 0.05
	post.height = 2.5
	for sx in [-1.25, 1.25]:
		for sz in [-0.55, 0.55]:
			_part(root, post, Vector3(sx, 1.25, sz), Color(0.45, 0.3, 0.16))
	var canopy := BoxMesh.new()
	canopy.size = Vector3(3.0, 0.12, 1.7)
	var canopy_mi := _part(root, canopy, Vector3(0, 2.55, 0), canopy_c)
	canopy_mi.rotation_degrees.x = -14.0
	canopy_mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
	# paper lanterns under the roof edge
	var lantern := SphereMesh.new()
	lantern.radius = 0.19
	lantern.height = 0.42
	lantern.radial_segments = 10
	lantern.rings = 6
	for lx in [-1.0, 0.0, 1.0]:
		var lm := MeshInstance3D.new()
		lm.mesh = lantern
		lm.material_override = market_lantern_mat
		lm.position = Vector3(lx, 2.18, 0.72)
		lm.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		root.add_child(lm)
	market_stalls.append({"pos": Vector3(xz.x, gy, xz.y)})


# ---------- town districts, ruins & building plots (v0.105) ----------
func _road(a: Vector2, b: Vector2, width := 2.2) -> void:
	# dirt road segments hugging the ground, plaza to each district
	var seg := BoxMesh.new()
	seg.size = Vector3.ONE
	var length := a.distance_to(b)
	var steps := maxi(1, int(length / 1.6))
	var yaw_r := atan2(b.x - a.x, b.y - a.y)
	for i in steps:
		var t := (float(i) + 0.5) / float(steps)
		var px := lerpf(a.x, b.x, t)
		var pz := lerpf(a.y, b.y, t)
		var m := _part(self, seg, Vector3(px, height_at(px, pz) + 0.028, pz),
			Color(0.55, 0.45, 0.32).darkened(0.06 * float(i % 2)),
			Vector3(width, 0.05, length / float(steps) + 0.15))
		m.rotation.y = yaw_r
		m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF

func _district_sign(text: String, xz: Vector2, board: Color) -> void:
	var gy := height_at(xz.x, xz.y)
	for sx in [-1.5, 1.5]:
		_static_box(Vector3(xz.x + sx, gy + 1.1, xz.y),
			Vector3(0.16, 2.2, 0.16), Color(0.4, 0.3, 0.2))
	_static_box(Vector3(xz.x, gy + 2.35, xz.y), Vector3(3.6, 1.15, 0.14), board)
	_sign(text, Vector3(xz.x, gy + 2.35, xz.y + 0.09), 0.0, 0.62)

func _build_town() -> void:
	# open plaza in front of spawn: gravel disc, roads to districts,
	# one signpost. First sight = plaza, sheep, ruins, road, houses.
	# no plaza disc: a mesh sheet would hide spoon dents dug in it
	_road(Vector2(0, 27), Vector2(0, -4))            # north: houses/plots
	_road(Vector2(0, 20), Vector2(-17, 12))          # west: market/pond
	_road(Vector2(-13, 15), Vector2(-16, 24))        # SW: rubble yard
	_road(Vector2(0, 20), Vector2(18, 16))           # east: koban/vehicles
	_road(Vector2(12, 19), Vector2(17, 28))          # SE: gas station
	_road(Vector2(0, 20), Vector2(0, 36))            # south gate plot
	_road(Vector2(-6, 8), Vector2(-19, -1))         # NW: inn plot
	_road(Vector2(10, 8), Vector2(25, 6))           # NE: warehouse plot
	_road(Vector2(0, -4), Vector2(2, -11))          # north: castle plot
	_road(Vector2(-8, 36), Vector2(-16, 36))        # SW: stone wall plot
	_road(Vector2(-24, 36), Vector2(-27, 32))        # SW: watchtower plot
	_road(Vector2(8, 39.4), Vector2(14, 42))         # SE: moat plot sign
	_road(Vector2(18, 16), Vector2(36, 14))          # east gate road (v0.117)
	_road(Vector2(17, 28), Vector2(28, 25))          # SE: equip shop (v0.166)
	# v0.181: signpost at the plaza's east edge, not in the middle
	# of the spawn view (town layout plan: plaza/road/distant town)
	var gy := height_at(7.6, 23.5)
	_static_box(Vector3(7.6, gy + 1.0, 23.5), Vector3(0.16, 2.0, 0.16),
		Color(0.42, 0.32, 0.2))
	_static_box(Vector3(7.6, gy + 1.95, 23.5), Vector3(3.2, 1.15, 0.12),
		Color(0.36, 0.26, 0.16))
	_sign("広場\n西：池・買取 東：交番・給油所\n北：家・廃墟・建築予定地",
		Vector3(7.6, gy + 1.95, 23.58), 0.0, 0.4)
	# ruins north of the plaza: broken stone walls, fallen blocks.
	# Real destructible blocks - smash them and sell the rubble.
	var stone := Color(0.5, 0.48, 0.45)
	var rx := 6.0
	var rz := 2.0
	var rgy := height_at(rx, rz)
	for i in 7:
		if i in [3]:
			continue  # collapsed gap
		var hgt := 1 + (i * 7) % 3
		for row in hgt:
			var b := _block(Vector3(rx - 3.0 + i * 1.0, rgy + 0.35 + row * 0.68,
				rz - 2.0), Vector3(0.95, 0.65, 0.5),
				stone.darkened(0.07 * row), 2.0)
			b.set_meta("hardness", 2)
			b.set_meta("value", 60)
	for i in 5:
		var hgt2 := 1 + (i * 5) % 2
		for row in hgt2:
			var b2 := _block(Vector3(rx - 3.0, rgy + 0.35 + row * 0.68,
				rz - 1.0 + i * 1.0), Vector3(0.5, 0.65, 0.95),
				stone.darkened(0.05 * row), 2.0)
			b2.set_meta("hardness", 2)
			b2.set_meta("value", 60)
	for i in 6:
		var fb := _block(Vector3(rx + rng.randf_range(-2.5, 2.5),
			height_at(rx, rz) + 0.3, rz + rng.randf_range(-1.0, 2.5)),
			Vector3(0.8, 0.55, 0.7), stone.darkened(rng.randf_range(0.0, 0.2)), 1.6)
		fb.rotation = Vector3(rng.randf_range(-0.4, 0.4),
			rng.randf_range(0, TAU), rng.randf_range(-0.4, 0.4))
		fb.set_meta("hardness", 2)
		fb.set_meta("value", 60)
	_district_sign("廃墟\n壊して瓦礫を売れる", Vector2(rx + 5.2, rz + 4.2),
		Color(0.4, 0.4, 0.42))
	# building plots: marked ground, price sign, material piles
	_add_plot(Vector2(-9, -2), "house", "新しい家", 8000,
		"住人が1人増える")
	_add_plot(Vector2(16, -3), "smithy", "鍛冶屋", 20000,
		"注文で収入が入る")
	_add_plot(Vector2(0, 36), "fence", "木の柵と門", 5000,
		"南の入口を守る（将来の襲撃対策）")
	# v0.106 town stage 2: inn / warehouse / castle long-term plot
	_add_plot(Vector2(-19, -4), "inn", "宿屋", 15000,
		"宿泊客で収入・住人が増える")
	_add_plot(Vector2(25, 4), "warehouse", "倉庫", 12000,
		"保管料の収入が入る")
	_add_plot(Vector2(2, -15), "castle", "お城", 120000,
		"天守と石垣・税収と住人（街の最終目標）")
	# v0.113 town defence stage: stone wall + watchtower plots.
	# The wall extends the south fence line westward in stone
	# (hardness 3, spoon-proof); the tower overlooks the gate.
	# Both are real blocks - breakable, sellable, rebuilt - and
	# are the defence the future monster raids will test.
	_add_plot(Vector2(-16, 36), "stonewall", "石壁", 25000,
		"南を石の壁で守る（襲撃対策・硬い）")
	_add_plot(Vector2(-27, 31), "watchtower", "見張り塔", 18000,
		"門を見張る高い塔（襲撃の早期発見）")
	# v0.115: moat in front of the fence / stone wall line.
	_add_plot(Vector2(-8, 39.4), "moat", "堀", 15000,
		"水を張って魔物を遅らせ溶かす（橋は門の前）")
	# v0.117: east fence - goblins run in from the east past the
	# moat's open end, so the town gets an east line too: a long
	# wooden fence at x=36 (z -2..30) with a gate in the middle.
	_add_plot(Vector2(36, 14), "eastfence", "東の木の柵と門", 7000,
		"東から来るゴブリンを塞ぐ（門は真ん中）")
	# v0.124: east stone wall - upgrade line just outside the wooden
	# east fence (x=37.4, z -2..30, gate gap kept). Real stone blocks
	# (hardness 3): goblins must club through stone, which holds far
	# longer than wood. Works with or without the wooden fence.
	_add_plot(Vector2(37.4, 14), "eastwall", "東の石壁", 30000,
		"東を石の壁で守る（ゴブリン対策・硬い）")
	# v0.133: north fence - raids now also come from the north
	# (2 slimes), so the town gets a north line too: a long wooden
	# fence at z=-24 (x -16..16) with a gate in the middle, north
	# of the castle plot. Same real blocks / gate door as south.
	_add_plot(Vector2(0, -24), "northfence", "北の木の柵と門", 7000,
		"北から来る魔物を塞ぐ（門は真ん中）")
	# v0.162 scenery stage 1 (user: the village looks rough):
	# the spawn plaza itself is a purchasable upgrade - paving,
	# flower beds, benches, street trees, low fence. Sign stands
	# on the east edge so the spawn view stays open.
	_add_plot(Vector2(0, 17.5), "plaza", "広場の景観整備", 8000,
		"石畳・花壇・ベンチ・街路樹")
	# v0.163 scenery stage 2: east road becomes a shopping street
	_add_plot(Vector2(9.5, 17.9), "street", "商店街の景観整備", 10000,
		"石畳の道・花壇・ベンチ・街路樹")
	# v0.164 scenery stage 3: west road paving + hedges + lamps
	_add_plot(Vector2(-9.0, 16.0), "westroad", "西の道の景観整備", 11000,
		"石畳・生け垣・花壇・街灯3本")
	# v0.166 equipment shop in the SE machine district: sells the
	# defence robot's nozzle / tank / armour upgrades once built
	_add_plot(GUARD_EQUIP_POS, "equipshop", "装備屋", 18000,
		"防衛ロボットの装備を買える")
	# v0.167 scenery stage 4: north road paving + hedges + lamps
	_add_plot(Vector2(0.0, 4.0), "northroad", "北の道の景観整備", 12000,
		"石畳・生け垣・花壇・街灯3本")
	# v0.171 scenery stage 5: hill garden east of the houses
	_add_plot(Vector2(21.0, -13.0), "gardens", "小高い丘の庭", 13000,
		"段々の丘・石段・花壇・野菜畝・頂上のベンチ")
	# v0.175 scenery stage 6: south road paving + hedges + lamps
	_add_plot(Vector2(0.0, 29.5), "southroad", "南の道の景観整備", 14000,
		"石畳・生け垣・花壇・街灯3本")
	# v0.176 scenery stage 7: east gate road paving + lamps
	_add_plot(Vector2(27.0, 15.0), "eastgate", "東門の道の景観整備", 15000,
		"石畳・生け垣・花壇・街灯3本")
	# v0.178 scenery stage 8: north gate road paving + lamps
	_add_plot(Vector2(16.0, -20.9), "northgate", "北門の道の景観整備", 16000,
		"石畳・生け垣・花壇・街灯3本")
	# v0.178 scenery stage 9: housing lane paving + lamps
	_add_plot(Vector2(-13.0, 4.5), "houselane", "住宅街の景観整備", 17000,
		"石畳・生け垣・花壇・街灯3本")
	# v0.179 scenery stage 10: pond shore ring + lamps
	_add_plot(POND_POS, "pondside", "池のほとりの景観整備", 18000,
		"池を囲む石畳・ベンチ・花壇・街灯3本")

func _plot_specs(kind: String, c: Vector2) -> Array:
	# [pos, size, color, hardness, wood] in build order; revealed
	# in thirds as the villager works (foundation -> walls -> roof)
	var specs: Array = []
	var gy := height_at(c.x, c.y)
	if kind == "plaza":
		# v0.162 scenery: stage 1 checkerboard stone paving with a
		# terracotta border (real slabs the player walks on and can
		# break), stage 2 flower beds + benches, stage 3 planter
		# street trees (canopy rides on the trunk block) + a low
		# south fence with the road gap kept open.
		var pave_a := Color(0.71, 0.69, 0.65)
		var pave_b := Color(0.6, 0.61, 0.6)
		var border := Color(0.56, 0.39, 0.33)
		for ix in 7:
			for iz in 6:
				var px := c.x - 6.0 + float(ix) * 2.0
				var pz := c.y - 5.0 + float(iz) * 2.0
				var edge := ix in [0, 6] or iz in [0, 5]
				var col := border if edge else (pave_a if (ix + iz) % 2 == 0 else pave_b)
				specs.append([Vector3(px, height_at(px, pz) + 0.07, pz),
					Vector3(1.92, 0.14, 1.92), col, 2, false])
		var stone_e := Color(0.55, 0.52, 0.48)
		var soil := Color(0.32, 0.23, 0.15)
		var flower_cols := [Color(0.9, 0.35, 0.45), Color(0.95, 0.75, 0.25),
			Color(0.85, 0.3, 0.3), Color(0.92, 0.9, 0.85),
			Color(0.65, 0.45, 0.85), Color(0.95, 0.55, 0.3)]
		var fi := 0
		for bed in [Vector2(-4.5, 13.6), Vector2(4.5, 13.6),
				Vector2(-4.5, 21.4), Vector2(4.5, 21.4)]:
			var bgy := height_at(bed.x, bed.y)
			for sz in [-0.62, 0.62]:
				specs.append([Vector3(bed.x, bgy + 0.32, bed.y + sz),
					Vector3(3.0, 0.5, 0.24), stone_e, 2, false])
			for sx in [-1.5, 1.5]:
				specs.append([Vector3(bed.x + sx, bgy + 0.32, bed.y),
					Vector3(0.24, 0.5, 1.45), stone_e, 2, false])
			specs.append([Vector3(bed.x, bgy + 0.42, bed.y),
				Vector3(2.8, 0.3, 1.05), soil, 1, false])
			for fx in 6:
				var fz: float = bed.y + (0.24 if fx % 2 == 0 else -0.24)
				specs.append([Vector3(bed.x - 1.15 + float(fx) * 0.46,
					bgy + 0.62, fz), Vector3(0.36, 0.2, 0.36),
					Color(0.3, 0.52, 0.28), 1, true])
				specs.append([Vector3(bed.x - 1.15 + float(fx) * 0.46,
					bgy + 0.82, fz), Vector3(0.22, 0.22, 0.22),
					flower_cols[fi % flower_cols.size()], 1, true])
				fi += 1
		var bench_w := Color(0.58, 0.42, 0.25)
		for side in [-1.0, 1.0]:
			var bx: float = c.x + float(side) * 3.4
			var bgy2 := height_at(bx, c.y)
			specs.append([Vector3(bx, bgy2 + 0.52, c.y),
				Vector3(0.55, 0.12, 1.9), bench_w, 1, true])
			specs.append([Vector3(bx + side * 0.3, bgy2 + 0.95, c.y),
				Vector3(0.1, 0.75, 1.9), bench_w.darkened(0.12), 1, true])
			for lz in [-0.75, 0.75]:
				specs.append([Vector3(bx, bgy2 + 0.26, c.y + lz),
					Vector3(0.45, 0.52, 0.14), stone_e, 2, false])
		for tree_at in [Vector2(-7.6, 13.6), Vector2(7.6, 13.6),
				Vector2(-7.6, 21.4), Vector2(7.6, 21.4)]:
			var tgy := height_at(tree_at.x, tree_at.y)
			for sz in [-0.75, 0.75]:
				specs.append([Vector3(tree_at.x, tgy + 0.3, tree_at.y + sz),
					Vector3(1.7, 0.6, 0.24), stone_e, 2, false])
			for sx in [-0.75, 0.75]:
				specs.append([Vector3(tree_at.x + sx, tgy + 0.3, tree_at.y),
					Vector3(0.24, 0.6, 1.7), stone_e, 2, false])
			specs.append([Vector3(tree_at.x, tgy + 0.45, tree_at.y),
				Vector3(1.35, 0.35, 1.35), soil, 1, false])
			# trunk carries the canopy (6th spec field); breaking it
			# drops the whole tree, rebuild brings the canopy back
			specs.append([Vector3(tree_at.x, tgy + 1.7, tree_at.y),
				Vector3(0.42, 2.6, 0.42), Color(0.45, 0.32, 0.2),
				2, true, "plaza_tree"])
		var fence_w := Color(0.6, 0.45, 0.28)
		for fx2 in [-6.0, -4.0, -2.2, 2.2, 4.0, 6.0]:
			specs.append([Vector3(c.x + fx2, height_at(c.x + fx2, 23.6) + 0.45, 23.6),
				Vector3(0.16, 0.9, 0.16), fence_w, 1, true])
		for seg_x in [-4.1, 4.1]:
			for ry in [0.42, 0.78]:
				specs.append([Vector3(c.x + seg_x, height_at(c.x + seg_x, 23.6) + ry, 23.6),
					Vector3(3.9, 0.1, 0.08), fence_w.darkened(0.08), 1, true])
		return specs
	if kind == "street":
		# v0.163: paving follows the east road (0,20)->(18,16);
		# specs carry a 6th numeric field = rot_y so slabs, beds
		# and benches sit square to the road, not to the world.
		var a := Vector2(2.0, 19.56)
		var b := Vector2(17.0, 16.22)
		var dir := (b - a).normalized()
		var perp := Vector2(-dir.y, dir.x)  # south side of the road
		var yaw := atan2(dir.x, dir.y)
		var pave_a2 := Color(0.72, 0.68, 0.62)
		var pave_b2 := Color(0.6, 0.6, 0.59)
		var border2 := Color(0.56, 0.39, 0.33)
		for i in 11:
			var base := a + dir * (float(i) * 1.5)
			for k in [-1.55, 0.0, 1.55]:
				var pp: Vector2 = base + perp * float(k)
				var col2 := pave_b2.darkened(0.08) if float(k) != 0.0 else \
					(border2 if i % 4 == 2 else \
					(pave_a2 if i % 2 == 0 else pave_b2))
				specs.append([Vector3(pp.x, height_at(pp.x, pp.y) + 0.07, pp.y),
					Vector3(1.46, 0.14, 1.46), col2, 2, false, yaw])
		var stone_s := Color(0.55, 0.52, 0.48)
		var soil_s := Color(0.32, 0.23, 0.15)
		var flower_s := [Color(0.9, 0.35, 0.45), Color(0.95, 0.75, 0.25),
			Color(0.85, 0.3, 0.3), Color(0.65, 0.45, 0.85)]
		var fi2 := 0
		for along in [2.2, 7.5, 12.8]:
			var bed2: Vector2 = a + dir * float(along) + perp * 3.1
			var bgy3 := height_at(bed2.x, bed2.y)
			for sz2 in [-0.62, 0.62]:
				var ep: Vector2 = bed2 + perp * float(sz2)
				specs.append([Vector3(ep.x, bgy3 + 0.32, ep.y),
					Vector3(3.0, 0.5, 0.24), stone_s, 2, false, yaw])
			for sx2 in [-1.5, 1.5]:
				var ep2: Vector2 = bed2 + dir * float(sx2)
				specs.append([Vector3(ep2.x, bgy3 + 0.32, ep2.y),
					Vector3(0.24, 0.5, 1.45), stone_s, 2, false, yaw])
			specs.append([Vector3(bed2.x, bgy3 + 0.42, bed2.y),
				Vector3(2.8, 0.3, 1.05), soil_s, 1, false, yaw])
			for fx3 in 6:
				var fp: Vector2 = bed2 + dir * (-1.15 + float(fx3) * 0.46) \
					+ perp * (0.24 if fx3 % 2 == 0 else -0.24)
				specs.append([Vector3(fp.x, bgy3 + 0.62, fp.y),
					Vector3(0.36, 0.2, 0.36), Color(0.3, 0.52, 0.28),
					1, true, yaw])
				specs.append([Vector3(fp.x, bgy3 + 0.82, fp.y),
					Vector3(0.22, 0.22, 0.22),
					flower_s[fi2 % flower_s.size()], 1, true, yaw])
				fi2 += 1
		var bench_s := Color(0.58, 0.42, 0.25)
		for along2 in [4.8, 10.2]:
			var bp2: Vector2 = a + dir * float(along2) + perp * 3.0
			var pgy := height_at(bp2.x, bp2.y)
			specs.append([Vector3(bp2.x, pgy + 0.52, bp2.y),
				Vector3(1.9, 0.12, 0.55), bench_s, 1, true, yaw])
			var back_p: Vector2 = bp2 + perp * 0.3
			specs.append([Vector3(back_p.x, pgy + 0.95, back_p.y),
				Vector3(1.9, 0.75, 0.1), bench_s.darkened(0.12),
				1, true, yaw])
			for lx2 in [-0.75, 0.75]:
				var lp: Vector2 = bp2 + dir * float(lx2)
				specs.append([Vector3(lp.x, pgy + 0.26, lp.y),
					Vector3(0.14, 0.52, 0.45), stone_s, 2, false, yaw])
		for along3 in [1.2, 5.2, 9.2, 13.2]:
			var tp3: Vector2 = a + dir * float(along3) - perp * 3.1
			var tgy2 := height_at(tp3.x, tp3.y)
			for sz3 in [-0.75, 0.75]:
				var ep3: Vector2 = tp3 + perp * float(sz3)
				specs.append([Vector3(ep3.x, tgy2 + 0.3, ep3.y),
					Vector3(1.7, 0.6, 0.24), stone_s, 2, false, yaw])
			for sx3 in [-0.75, 0.75]:
				var ep4: Vector2 = tp3 + dir * float(sx3)
				specs.append([Vector3(ep4.x, tgy2 + 0.3, ep4.y),
					Vector3(0.24, 0.6, 1.7), stone_s, 2, false, yaw])
			specs.append([Vector3(tp3.x, tgy2 + 0.45, tp3.y),
				Vector3(1.35, 0.35, 1.35), soil_s, 1, false, yaw])
			specs.append([Vector3(tp3.x, tgy2 + 1.7, tp3.y),
				Vector3(0.42, 2.6, 0.42), Color(0.45, 0.32, 0.2),
				2, true, "plaza_tree"])
		return specs
	if kind == "westroad":
		# v0.164: paving follows the west road (0,20)->(-17,12);
		# hedges on the south side, flower beds on the north,
		# benches + planter trees last. Lamps are added as real
		# streetlamps on completion (see _update_town).
		var wa := Vector2(-2.5, 18.82)
		var wb := Vector2(-16.0, 12.47)
		var wdir := (wb - wa).normalized()
		var wperp := Vector2(-wdir.y, wdir.x)  # north side
		var wyaw := atan2(wdir.x, wdir.y)
		var wpave_a := Color(0.7, 0.68, 0.64)
		var wpave_b := Color(0.58, 0.57, 0.55)
		var wborder := Color(0.5, 0.42, 0.36)
		for i in 10:
			var wbase := wa + wdir * (float(i) * 1.5)
			for k in [-1.55, 0.0, 1.55]:
				var wpp: Vector2 = wbase + wperp * float(k)
				var wcol := wpave_b.darkened(0.08) if float(k) != 0.0 else \
					(wborder if i % 4 == 2 else \
					(wpave_a if i % 2 == 0 else wpave_b))
				specs.append([Vector3(wpp.x, height_at(wpp.x, wpp.y) + 0.07, wpp.y),
					Vector3(1.46, 0.14, 1.46), wcol, 2, false, wyaw])
		var wstone := Color(0.55, 0.52, 0.48)
		var wsoil := Color(0.32, 0.23, 0.15)
		# south hedges: trimmed green blocks with gaps to step through
		for along in [1.5, 3.1, 6.3, 7.9, 11.1, 12.7]:
			var hp3: Vector2 = wa + wdir * float(along) - wperp * 2.9
			specs.append([Vector3(hp3.x, height_at(hp3.x, hp3.y) + 0.45, hp3.y),
				Vector3(1.5, 0.9, 0.8), Color(0.2, 0.4, 0.22),
				1, true, wyaw])
		var wflower := [Color(0.9, 0.35, 0.45), Color(0.95, 0.75, 0.25),
			Color(0.92, 0.9, 0.85), Color(0.65, 0.45, 0.85)]
		var wfi := 0
		for along2 in [4.7, 9.5]:
			var bed3: Vector2 = wa + wdir * float(along2) + wperp * 3.1
			var wgy := height_at(bed3.x, bed3.y)
			for sz4 in [-0.62, 0.62]:
				var wep: Vector2 = bed3 + wperp * float(sz4)
				specs.append([Vector3(wep.x, wgy + 0.32, wep.y),
					Vector3(3.0, 0.5, 0.24), wstone, 2, false, wyaw])
			for sx4 in [-1.5, 1.5]:
				var wep2: Vector2 = bed3 + wdir * float(sx4)
				specs.append([Vector3(wep2.x, wgy + 0.32, wep2.y),
					Vector3(0.24, 0.5, 1.45), wstone, 2, false, wyaw])
			specs.append([Vector3(bed3.x, wgy + 0.42, bed3.y),
				Vector3(2.8, 0.3, 1.05), wsoil, 1, false, wyaw])
			for fx4 in 6:
				var wfp: Vector2 = bed3 + wdir * (-1.15 + float(fx4) * 0.46) \
					+ wperp * (0.24 if fx4 % 2 == 0 else -0.24)
				specs.append([Vector3(wfp.x, wgy + 0.62, wfp.y),
					Vector3(0.36, 0.2, 0.36), Color(0.3, 0.52, 0.28),
					1, true, wyaw])
				specs.append([Vector3(wfp.x, wgy + 0.82, wfp.y),
					Vector3(0.22, 0.22, 0.22),
					wflower[wfi % wflower.size()], 1, true, wyaw])
				wfi += 1
		var wbench := Color(0.58, 0.42, 0.25)
		for along3 in [4.7, 9.5]:
			var bp3: Vector2 = wa + wdir * float(along3) - wperp * 3.0
			var wpgy := height_at(bp3.x, bp3.y)
			specs.append([Vector3(bp3.x, wpgy + 0.52, bp3.y),
				Vector3(1.9, 0.12, 0.55), wbench, 1, true, wyaw])
			var wback: Vector2 = bp3 - wperp * 0.3
			specs.append([Vector3(wback.x, wpgy + 0.95, wback.y),
				Vector3(1.9, 0.75, 0.1), wbench.darkened(0.12),
				1, true, wyaw])
			for lx3 in [-0.75, 0.75]:
				var wlp: Vector2 = bp3 + wdir * float(lx3)
				specs.append([Vector3(wlp.x, wpgy + 0.26, wlp.y),
					Vector3(0.14, 0.52, 0.45), wstone, 2, false, wyaw])
		for along4 in [0.6, 13.6]:
			var tp4: Vector2 = wa + wdir * float(along4) + wperp * 3.2
			var wtgy := height_at(tp4.x, tp4.y)
			for sz5 in [-0.75, 0.75]:
				var wep3: Vector2 = tp4 + wperp * float(sz5)
				specs.append([Vector3(wep3.x, wtgy + 0.3, wep3.y),
					Vector3(1.7, 0.6, 0.24), wstone, 2, false, wyaw])
			for sx5 in [-0.75, 0.75]:
				var wep4: Vector2 = tp4 + wdir * float(sx5)
				specs.append([Vector3(wep4.x, wtgy + 0.3, wep4.y),
					Vector3(0.24, 0.6, 1.7), wstone, 2, false, wyaw])
			specs.append([Vector3(tp4.x, wtgy + 0.45, tp4.y),
				Vector3(1.35, 0.35, 1.35), wsoil, 1, false, wyaw])
			specs.append([Vector3(tp4.x, wtgy + 1.7, tp4.y),
				Vector3(0.42, 2.6, 0.42), Color(0.45, 0.32, 0.2),
				2, true, "plaza_tree"])
		return specs
	if kind == "northroad":
		# v0.167: paving follows the north road (0,11)->(0,-3.5);
		# hedges west (clear of the house at (-4,10)), flower beds
		# and benches east/west, planter trees last. Lamps are
		# added as real streetlamps on completion (_update_town).
		var npave_a := Color(0.7, 0.68, 0.63)
		var npave_b := Color(0.58, 0.58, 0.56)
		var nborder := Color(0.52, 0.4, 0.34)
		for i in 10:
			var pz := 11.0 - float(i) * 1.5
			for k in [-1.55, 0.0, 1.55]:
				var ncol := npave_b.darkened(0.08) if float(k) != 0.0 else \
					(nborder if i % 4 == 2 else \
					(npave_a if i % 2 == 0 else npave_b))
				specs.append([Vector3(float(k),
					height_at(float(k), pz) + 0.07, pz),
					Vector3(1.46, 0.14, 1.46), ncol, 2, false])
		var nstone := Color(0.55, 0.52, 0.48)
		var nsoil := Color(0.32, 0.23, 0.15)
		for hz in [-2.5, -0.7, 1.1, 2.9, 4.7]:
			specs.append([Vector3(-2.75, height_at(-2.75, hz) + 0.45, hz),
				Vector3(0.8, 0.9, 1.6), Color(0.2, 0.4, 0.22), 1, true])
		for hz2 in [6.2, 8.0, 9.8]:
			specs.append([Vector3(2.75, height_at(2.75, hz2) + 0.45, hz2),
				Vector3(0.8, 0.9, 1.6), Color(0.22, 0.42, 0.24), 1, true])
		var nflower := [Color(0.9, 0.35, 0.45), Color(0.95, 0.75, 0.25),
			Color(0.92, 0.9, 0.85), Color(0.65, 0.45, 0.85)]
		var nfi := 0
		for bed4 in [Vector2(3.3, 3.6), Vector2(-3.3, -3.4)]:
			var ngy := height_at(bed4.x, bed4.y)
			for sx6 in [-0.62, 0.62]:
				specs.append([Vector3(bed4.x + sx6, ngy + 0.32, bed4.y),
					Vector3(0.24, 0.5, 3.0), nstone, 2, false])
			for sz6 in [-1.5, 1.5]:
				specs.append([Vector3(bed4.x, ngy + 0.32, bed4.y + sz6),
					Vector3(1.45, 0.5, 0.24), nstone, 2, false])
			specs.append([Vector3(bed4.x, ngy + 0.42, bed4.y),
				Vector3(1.05, 0.3, 2.8), nsoil, 1, false])
			for fz4 in 6:
				var fx5: float = bed4.x + (0.24 if fz4 % 2 == 0 else -0.24)
				var fzz: float = bed4.y - 1.15 + float(fz4) * 0.46
				specs.append([Vector3(fx5, ngy + 0.62, fzz),
					Vector3(0.36, 0.2, 0.36), Color(0.3, 0.52, 0.28),
					1, true])
				specs.append([Vector3(fx5, ngy + 0.82, fzz),
					Vector3(0.22, 0.22, 0.22),
					nflower[nfi % nflower.size()], 1, true])
				nfi += 1
		var nbench := Color(0.58, 0.42, 0.25)
		for bp4 in [Vector2(-2.9, 6.4), Vector2(2.9, 0.6)]:
			var nbgy := height_at(bp4.x, bp4.y)
			var facing := 1.0 if bp4.x < 0.0 else -1.0
			specs.append([Vector3(bp4.x, nbgy + 0.52, bp4.y),
				Vector3(0.55, 0.12, 1.9), nbench, 1, true])
			specs.append([Vector3(bp4.x - facing * 0.3, nbgy + 0.95, bp4.y),
				Vector3(0.1, 0.75, 1.9), nbench.darkened(0.12), 1, true])
			for lz4 in [-0.75, 0.75]:
				specs.append([Vector3(bp4.x, nbgy + 0.26, bp4.y + lz4),
					Vector3(0.45, 0.52, 0.14), nstone, 2, false])
		for tp5 in [Vector2(-3.1, 11.0), Vector2(3.1, -3.2)]:
			var ntgy := height_at(tp5.x, tp5.y)
			for sz7 in [-0.75, 0.75]:
				specs.append([Vector3(tp5.x, ntgy + 0.3, tp5.y + sz7),
					Vector3(1.7, 0.6, 0.24), nstone, 2, false])
			for sx7 in [-0.75, 0.75]:
				specs.append([Vector3(tp5.x + sx7, ntgy + 0.3, tp5.y),
					Vector3(0.24, 0.6, 1.7), nstone, 2, false])
			specs.append([Vector3(tp5.x, ntgy + 0.45, tp5.y),
				Vector3(1.35, 0.35, 1.35), nsoil, 1, false])
			specs.append([Vector3(tp5.x, ntgy + 1.7, tp5.y),
				Vector3(0.42, 2.6, 0.42), Color(0.45, 0.32, 0.2),
				2, true, "plaza_tree"])
		return specs
	if kind == "southroad":
		# v0.175: paving follows the south road (0,24)->(0,35);
		# hedges/beds/benches/trees stay north of the guard
		# patrol band (z~32.6-33.2) so the patrol never clips
		# through them; the last rows are plain gate threshold.
		# Lamps are added as real streetlamps on completion.
		var spave_a := Color(0.7, 0.68, 0.63)
		var spave_b := Color(0.58, 0.58, 0.56)
		var sborder := Color(0.52, 0.4, 0.34)
		for i in 8:
			var pz5 := 24.2 + float(i) * 1.5
			for k in [-1.55, 0.0, 1.55]:
				var scol := spave_b.darkened(0.08) if float(k) != 0.0 else \
					(sborder if i % 4 == 2 else \
					(spave_a if i % 2 == 0 else spave_b))
				specs.append([Vector3(float(k),
					height_at(float(k), pz5) + 0.07, pz5),
					Vector3(1.46, 0.14, 1.46), scol, 2, false])
		var sstone := Color(0.55, 0.52, 0.48)
		var ssoil := Color(0.32, 0.23, 0.15)
		for hz3 in [25.2, 27.0, 28.8]:
			specs.append([Vector3(-2.75, height_at(-2.75, hz3) + 0.45, hz3),
				Vector3(0.8, 0.9, 1.6), Color(0.2, 0.4, 0.22), 1, true])
		for hz4 in [26.1, 27.9, 29.7]:
			specs.append([Vector3(2.75, height_at(2.75, hz4) + 0.45, hz4),
				Vector3(0.8, 0.9, 1.6), Color(0.22, 0.42, 0.24), 1, true])
		var sflower := [Color(0.9, 0.35, 0.45), Color(0.95, 0.75, 0.25),
			Color(0.92, 0.9, 0.85), Color(0.65, 0.45, 0.85)]
		var sfi := 0
		for bed6 in [Vector2(-3.4, 30.6), Vector2(3.4, 25.0)]:
			var sgy3 := height_at(bed6.x, bed6.y)
			for sx8 in [-0.62, 0.62]:
				specs.append([Vector3(bed6.x + sx8, sgy3 + 0.32, bed6.y),
					Vector3(0.24, 0.5, 3.0), sstone, 2, false])
			for sz8 in [-1.5, 1.5]:
				specs.append([Vector3(bed6.x, sgy3 + 0.32, bed6.y + sz8),
					Vector3(1.45, 0.5, 0.24), sstone, 2, false])
			specs.append([Vector3(bed6.x, sgy3 + 0.42, bed6.y),
				Vector3(1.05, 0.3, 2.8), ssoil, 1, false])
			for fz5 in 6:
				var fx6: float = bed6.x + (0.24 if fz5 % 2 == 0 else -0.24)
				var fzz2: float = bed6.y - 1.15 + float(fz5) * 0.46
				specs.append([Vector3(fx6, sgy3 + 0.62, fzz2),
					Vector3(0.36, 0.2, 0.36), Color(0.3, 0.52, 0.28),
					1, true])
				specs.append([Vector3(fx6, sgy3 + 0.82, fzz2),
					Vector3(0.22, 0.22, 0.22),
					sflower[sfi % sflower.size()], 1, true])
				sfi += 1
		var sbench := Color(0.58, 0.42, 0.25)
		for bp5 in [Vector2(-3.0, 26.2), Vector2(3.0, 30.4)]:
			var sbgy := height_at(bp5.x, bp5.y)
			var sfacing := 1.0 if bp5.x < 0.0 else -1.0
			specs.append([Vector3(bp5.x, sbgy + 0.52, bp5.y),
				Vector3(0.55, 0.12, 1.9), sbench, 1, true])
			specs.append([Vector3(bp5.x - sfacing * 0.3, sbgy + 0.95, bp5.y),
				Vector3(0.1, 0.75, 1.9), sbench.darkened(0.12), 1, true])
			for lz5 in [-0.75, 0.75]:
				specs.append([Vector3(bp5.x, sbgy + 0.26, bp5.y + lz5),
					Vector3(0.45, 0.52, 0.14), sstone, 2, false])
		for tp6 in [Vector2(-3.2, 24.6), Vector2(3.2, 28.6)]:
			var stgy := height_at(tp6.x, tp6.y)
			for sz9 in [-0.75, 0.75]:
				specs.append([Vector3(tp6.x, stgy + 0.3, tp6.y + sz9),
					Vector3(1.7, 0.6, 0.24), sstone, 2, false])
			for sx9 in [-0.75, 0.75]:
				specs.append([Vector3(tp6.x + sx9, stgy + 0.3, tp6.y),
					Vector3(0.24, 0.6, 1.7), sstone, 2, false])
			specs.append([Vector3(tp6.x, stgy + 0.45, tp6.y),
				Vector3(1.35, 0.35, 1.35), ssoil, 1, false])
			specs.append([Vector3(tp6.x, stgy + 1.7, tp6.y),
				Vector3(0.42, 2.6, 0.42), Color(0.45, 0.32, 0.2),
				2, true, "plaza_tree"])
		return specs
	if kind == "eastgate":
		# v0.176: paving follows the east gate road
		# (18,16)->(36,14); tall pieces keep off the guard
		# route corridor x~32.5 and the gate threshold.
		# Lamps are added as real streetlamps on completion.
		var ea := Vector2(19.0, 15.89)
		var eb := Vector2(35.0, 14.11)
		var edir := (eb - ea).normalized()
		var eperp := Vector2(-edir.y, edir.x)  # south side
		var eyaw := atan2(edir.x, edir.y)
		var epave_a := Color(0.7, 0.68, 0.63)
		var epave_b := Color(0.58, 0.58, 0.56)
		var eborder := Color(0.52, 0.4, 0.34)
		for i in 11:
			var ebase := ea + edir * (float(i) * 1.5)
			for k in [-1.55, 0.0, 1.55]:
				var epp: Vector2 = ebase + eperp * float(k)
				var ecol := epave_b.darkened(0.08) if float(k) != 0.0 else \
					(eborder if i % 4 == 2 else \
					(epave_a if i % 2 == 0 else epave_b))
				specs.append([Vector3(epp.x,
					height_at(epp.x, epp.y) + 0.07, epp.y),
					Vector3(1.46, 0.14, 1.46), ecol, 2, false, eyaw])
		var estone := Color(0.55, 0.52, 0.48)
		var esoil := Color(0.32, 0.23, 0.15)
		for along in [3.0, 4.6, 9.0, 10.6]:
			var ehp: Vector2 = ea + edir * float(along) + eperp * 2.9
			specs.append([Vector3(ehp.x,
				height_at(ehp.x, ehp.y) + 0.45, ehp.y),
				Vector3(1.5, 0.9, 0.8), Color(0.2, 0.4, 0.22),
				1, true, eyaw])
		var eflower := [Color(0.9, 0.35, 0.45), Color(0.95, 0.75, 0.25),
			Color(0.92, 0.9, 0.85), Color(0.65, 0.45, 0.85)]
		var efi := 0
		for along2 in [5.5, 11.0]:
			var ebed: Vector2 = ea + edir * float(along2) - eperp * 3.1
			var egy := height_at(ebed.x, ebed.y)
			for sz2 in [-0.62, 0.62]:
				var eep: Vector2 = ebed + eperp * float(sz2)
				specs.append([Vector3(eep.x, egy + 0.32, eep.y),
					Vector3(3.0, 0.5, 0.24), estone, 2, false, eyaw])
			for sx2 in [-1.5, 1.5]:
				var eep2: Vector2 = ebed + edir * float(sx2)
				specs.append([Vector3(eep2.x, egy + 0.32, eep2.y),
					Vector3(0.24, 0.5, 1.45), estone, 2, false, eyaw])
			specs.append([Vector3(ebed.x, egy + 0.42, ebed.y),
				Vector3(2.8, 0.3, 1.05), esoil, 1, false, eyaw])
			for fx3 in 6:
				var efp: Vector2 = ebed + edir * (-1.15 + float(fx3) * 0.46) \
					+ eperp * (0.24 if fx3 % 2 == 0 else -0.24)
				specs.append([Vector3(efp.x, egy + 0.62, efp.y),
					Vector3(0.36, 0.2, 0.36), Color(0.3, 0.52, 0.28),
					1, true, eyaw])
				specs.append([Vector3(efp.x, egy + 0.82, efp.y),
					Vector3(0.22, 0.22, 0.22),
					eflower[efi % eflower.size()], 1, true, eyaw])
				efi += 1
		var ebench := Color(0.58, 0.42, 0.25)
		for along3 in [6.8]:
			var ebp: Vector2 = ea + edir * float(along3) \
				+ eperp * 3.0
			var epgy := height_at(ebp.x, ebp.y)
			var eback: Vector2 = ebp + eperp * 0.3
			specs.append([Vector3(ebp.x, epgy + 0.52, ebp.y),
				Vector3(1.9, 0.12, 0.55), ebench, 1, true, eyaw])
			specs.append([Vector3(eback.x, epgy + 0.95, eback.y),
				Vector3(1.9, 0.75, 0.1), ebench.darkened(0.12),
				1, true, eyaw])
			for lx2 in [-0.75, 0.75]:
				var elp: Vector2 = ebp + edir * float(lx2)
				specs.append([Vector3(elp.x, epgy + 0.26, elp.y),
					Vector3(0.14, 0.52, 0.45), estone, 2, false, eyaw])
		for along4 in [1.5, 7.0, 11.8]:
			var etp: Vector2 = ea + edir * float(along4) - eperp * 3.1
			var etgy := height_at(etp.x, etp.y)
			for sz3 in [-0.75, 0.75]:
				var eep3: Vector2 = etp + eperp * float(sz3)
				specs.append([Vector3(eep3.x, etgy + 0.3, eep3.y),
					Vector3(1.7, 0.6, 0.24), estone, 2, false, eyaw])
			for sx3 in [-0.75, 0.75]:
				var eep4: Vector2 = etp + edir * float(sx3)
				specs.append([Vector3(eep4.x, etgy + 0.3, eep4.y),
					Vector3(0.24, 0.6, 1.7), estone, 2, false, eyaw])
			specs.append([Vector3(etp.x, etgy + 0.45, etp.y),
				Vector3(1.35, 0.35, 1.35), esoil, 1, false, eyaw])
			specs.append([Vector3(etp.x, etgy + 1.7, etp.y),
				Vector3(0.42, 2.6, 0.42), Color(0.45, 0.32, 0.2),
				2, true, "plaza_tree"])
		return specs
	if kind == "northgate":
		# v0.178: paving along the north strip inside the
		# fence (x 7..25, z~-20.9); hedges/lamps by the fence,
		# beds/bench/trees on the south edge. Tall pieces keep
		# off the guard north route band (z~-21). Lamps are
		# added as real streetlamps on completion.
		var gpave_a := Color(0.7, 0.68, 0.63)
		var gpave_b := Color(0.58, 0.58, 0.56)
		var gborder := Color(0.52, 0.4, 0.34)
		for i in 13:
			var px6 := 7.0 + float(i) * 1.5
			for k in [-1.55, 0.0, 1.55]:
				var pz6: float = c.y + float(k)
				var gcol := gpave_b.darkened(0.08) if float(k) != 0.0 else \
					(gborder if i % 4 == 2 else \
					(gpave_a if i % 2 == 0 else gpave_b))
				# thick slabs sunk into the slope: thin plates
				# floated over the steep north strip (shot check)
				specs.append([Vector3(px6,
					height_at(px6, pz6) - 0.12, pz6),
					Vector3(1.52, 0.55, 1.52), gcol, 2, false])
		var gstone2 := Color(0.55, 0.52, 0.48)
		var gsoil2 := Color(0.32, 0.23, 0.15)
		for hx2 in [8.2, 11.0, 13.8, 18.2, 21.0, 24.8]:
			specs.append([Vector3(hx2,
				height_at(hx2, -23.2) + 0.45, -23.2),
				Vector3(1.5, 0.9, 0.8), Color(0.2, 0.4, 0.22), 1, true])
		var gflower2 := [Color(0.9, 0.35, 0.45), Color(0.95, 0.75, 0.25),
			Color(0.92, 0.9, 0.85), Color(0.65, 0.45, 0.85)]
		var gfi2 := 0
		for bed7 in [Vector2(10.5, -17.9), Vector2(19.5, -17.9)]:
			var ggy2 := height_at(bed7.x, bed7.y)
			for sz10 in [-0.62, 0.62]:
				specs.append([Vector3(bed7.x, ggy2 + 0.32, bed7.y + sz10),
					Vector3(3.0, 0.5, 0.24), gstone2, 2, false])
			for sx10 in [-1.5, 1.5]:
				specs.append([Vector3(bed7.x + sx10, ggy2 + 0.32, bed7.y),
					Vector3(0.24, 0.5, 1.45), gstone2, 2, false])
			specs.append([Vector3(bed7.x, ggy2 + 0.42, bed7.y),
				Vector3(2.8, 0.3, 1.05), gsoil2, 1, false])
			for fx7 in 6:
				var fz6: float = bed7.y + (0.24 if fx7 % 2 == 0 else -0.24)
				var fx8: float = bed7.x - 1.15 + float(fx7) * 0.46
				specs.append([Vector3(fx8, ggy2 + 0.62, fz6),
					Vector3(0.36, 0.2, 0.36), Color(0.3, 0.52, 0.28),
					1, true])
				specs.append([Vector3(fx8, ggy2 + 0.82, fz6),
					Vector3(0.22, 0.22, 0.22),
					gflower2[gfi2 % gflower2.size()], 1, true])
				gfi2 += 1
		var gbench := Color(0.58, 0.42, 0.25)
		var gbgy := height_at(24.5, -18.0)
		specs.append([Vector3(24.5, gbgy + 0.52, -18.0),
			Vector3(1.9, 0.12, 0.55), gbench, 1, true])
		specs.append([Vector3(24.5, gbgy + 0.95, -17.7),
			Vector3(1.9, 0.75, 0.1), gbench.darkened(0.12), 1, true])
		for lx4 in [-0.75, 0.75]:
			specs.append([Vector3(24.5 + lx4, gbgy + 0.26, -18.0),
				Vector3(0.14, 0.52, 0.45), gstone2, 2, false])
		for tp7 in [Vector2(13.2, -18.05), Vector2(16.8, -18.05)]:
			var gtgy := height_at(tp7.x, tp7.y)
			for sz11 in [-0.75, 0.75]:
				specs.append([Vector3(tp7.x, gtgy + 0.3, tp7.y + sz11),
					Vector3(1.7, 0.6, 0.24), gstone2, 2, false])
			for sx11 in [-0.75, 0.75]:
				specs.append([Vector3(tp7.x + sx11, gtgy + 0.3, tp7.y),
					Vector3(0.24, 0.6, 1.7), gstone2, 2, false])
			specs.append([Vector3(tp7.x, gtgy + 0.45, tp7.y),
				Vector3(1.35, 0.35, 1.35), gsoil2, 1, false])
			specs.append([Vector3(tp7.x, gtgy + 1.7, tp7.y),
				Vector3(0.42, 2.6, 0.42), Color(0.45, 0.32, 0.2),
				2, true, "plaza_tree"])
		return specs
	if kind == "pondside":
		# v0.179: ring of thick slabs round the pond (r=2.6,
		# inner edge clear of the rim stones), benches south and
		# west facing the water, beds north/east, planter trees
		# NW/SE. Nothing tall on the ring, bucket reach kept.
		# Lamps are added as real streetlamps on completion.
		var ppave_a := Color(0.7, 0.68, 0.63)
		var ppave_b := Color(0.58, 0.58, 0.56)
		var pborder := Color(0.52, 0.4, 0.34)
		for i in 16:
			var ang := TAU * float(i) / 16.0
			var px8 := c.x + cos(ang) * 2.6
			var pz8 := c.y + sin(ang) * 2.6
			var pcol := pborder if i % 4 == 2 else \
				(ppave_a if i % 2 == 0 else ppave_b)
			specs.append([Vector3(px8,
				height_at(px8, pz8) - 0.12, pz8),
				Vector3(1.05, 0.55, 1.35), pcol, 2, false, -ang])
		var pstone := Color(0.55, 0.52, 0.48)
		var psoil := Color(0.32, 0.23, 0.15)
		var pbench := Color(0.58, 0.42, 0.25)
		# south bench facing north to the water
		var pbgy := height_at(c.x, c.y + 4.3)
		specs.append([Vector3(c.x, pbgy + 0.52, c.y + 4.3),
			Vector3(1.9, 0.12, 0.55), pbench, 1, true])
		specs.append([Vector3(c.x, pbgy + 0.95, c.y + 4.6),
			Vector3(1.9, 0.75, 0.1), pbench.darkened(0.12), 1, true])
		for lx6 in [-0.75, 0.75]:
			specs.append([Vector3(c.x + lx6, pbgy + 0.26, c.y + 4.3),
				Vector3(0.14, 0.52, 0.45), pstone, 2, false])
		# west bench facing east to the water
		var pwgy := height_at(c.x - 4.3, c.y)
		specs.append([Vector3(c.x - 4.3, pwgy + 0.52, c.y),
			Vector3(0.55, 0.12, 1.9), pbench, 1, true])
		specs.append([Vector3(c.x - 4.6, pwgy + 0.95, c.y),
			Vector3(0.1, 0.75, 1.9), pbench.darkened(0.12), 1, true])
		for lz6 in [-0.75, 0.75]:
			specs.append([Vector3(c.x - 4.3, pwgy + 0.26, c.y + lz6),
				Vector3(0.45, 0.52, 0.14), pstone, 2, false])
		var pflower := [Color(0.9, 0.35, 0.45), Color(0.95, 0.75, 0.25),
			Color(0.92, 0.9, 0.85), Color(0.65, 0.45, 0.85)]
		var pfi := 0
		for bed9 in [Vector2(c.x, c.y - 4.4), Vector2(c.x + 4.4, c.y)]:
			var pgy := height_at(bed9.x, bed9.y)
			for sz14 in [-0.62, 0.62]:
				specs.append([Vector3(bed9.x, pgy + 0.32, bed9.y + sz14),
					Vector3(3.0, 0.5, 0.24), pstone, 2, false])
			for sx14 in [-1.5, 1.5]:
				specs.append([Vector3(bed9.x + sx14, pgy + 0.32, bed9.y),
					Vector3(0.24, 0.5, 1.45), pstone, 2, false])
			specs.append([Vector3(bed9.x, pgy + 0.42, bed9.y),
				Vector3(2.8, 0.3, 1.05), psoil, 1, false])
			for fx11 in 6:
				var fz8: float = bed9.y + (0.24 if fx11 % 2 == 0 else -0.24)
				var fx12: float = bed9.x - 1.15 + float(fx11) * 0.46
				specs.append([Vector3(fx12, pgy + 0.62, fz8),
					Vector3(0.36, 0.2, 0.36), Color(0.3, 0.52, 0.28),
					1, true])
				specs.append([Vector3(fx12, pgy + 0.82, fz8),
					Vector3(0.22, 0.22, 0.22),
					pflower[pfi % pflower.size()], 1, true])
				pfi += 1
		for tp9 in [Vector2(c.x - 4.2, c.y - 4.2),
				Vector2(c.x + 4.2, c.y + 4.2)]:
			var ptgy := height_at(tp9.x, tp9.y)
			for sz15 in [-0.75, 0.75]:
				specs.append([Vector3(tp9.x, ptgy + 0.3, tp9.y + sz15),
					Vector3(1.7, 0.6, 0.24), pstone, 2, false])
			for sx15 in [-0.75, 0.75]:
				specs.append([Vector3(tp9.x + sx15, ptgy + 0.3, tp9.y),
					Vector3(0.24, 0.6, 1.7), pstone, 2, false])
			specs.append([Vector3(tp9.x, ptgy + 0.45, tp9.y),
				Vector3(1.35, 0.35, 1.35), psoil, 1, false])
			specs.append([Vector3(tp9.x, ptgy + 1.7, tp9.y),
				Vector3(0.42, 2.6, 0.42), Color(0.45, 0.32, 0.2),
				2, true, "plaza_tree"])
		return specs
	if kind == "houselane":
		# v0.178: paving along the housing lane (x -22..-4,
		# z~4.5) in front of the house/inn; hedges/bench south,
		# beds/trees on the house side. Lane centre tall-free.
		# Lamps are added as real streetlamps on completion.
		var hpave_a := Color(0.7, 0.68, 0.63)
		var hpave_b := Color(0.58, 0.58, 0.56)
		var hborder := Color(0.52, 0.4, 0.34)
		for i in 13:
			var px7 := -22.5 + float(i) * 1.5
			for k in [-1.55, 0.0, 1.55]:
				var pz7: float = c.y + float(k)
				var hcol := hpave_b.darkened(0.08) if float(k) != 0.0 else \
					(hborder if i % 4 == 2 else \
					(hpave_a if i % 2 == 0 else hpave_b))
				# thick slabs sunk into the slope, as northgate
				specs.append([Vector3(px7,
					height_at(px7, pz7) - 0.12, pz7),
					Vector3(1.52, 0.55, 1.52), hcol, 2, false])
		var hstone := Color(0.55, 0.52, 0.48)
		var hsoil := Color(0.32, 0.23, 0.15)
		for hx3 in [-21.0, -18.2, -12.6, -9.8]:
			specs.append([Vector3(hx3,
				height_at(hx3, 7.4) + 0.45, 7.4),
				Vector3(1.5, 0.9, 0.8), Color(0.2, 0.4, 0.22), 1, true])
		var hflower := [Color(0.9, 0.35, 0.45), Color(0.95, 0.75, 0.25),
			Color(0.92, 0.9, 0.85), Color(0.65, 0.45, 0.85)]
		var hfi := 0
		for bed8 in [Vector2(-16.5, 1.2), Vector2(-6.5, 1.2)]:
			var hgy := height_at(bed8.x, bed8.y)
			for sz12 in [-0.62, 0.62]:
				specs.append([Vector3(bed8.x, hgy + 0.32, bed8.y + sz12),
					Vector3(3.0, 0.5, 0.24), hstone, 2, false])
			for sx12 in [-1.5, 1.5]:
				specs.append([Vector3(bed8.x + sx12, hgy + 0.32, bed8.y),
					Vector3(0.24, 0.5, 1.45), hstone, 2, false])
			specs.append([Vector3(bed8.x, hgy + 0.42, bed8.y),
				Vector3(2.8, 0.3, 1.05), hsoil, 1, false])
			for fx9 in 6:
				var fz7: float = bed8.y + (0.24 if fx9 % 2 == 0 else -0.24)
				var fx10: float = bed8.x - 1.15 + float(fx9) * 0.46
				specs.append([Vector3(fx10, hgy + 0.62, fz7),
					Vector3(0.36, 0.2, 0.36), Color(0.3, 0.52, 0.28),
					1, true])
				specs.append([Vector3(fx10, hgy + 0.82, fz7),
					Vector3(0.22, 0.22, 0.22),
					hflower[hfi % hflower.size()], 1, true])
				hfi += 1
		var hbench := Color(0.58, 0.42, 0.25)
		var hbgy := height_at(-11.2, 7.5)
		specs.append([Vector3(-11.2, hbgy + 0.52, 7.5),
			Vector3(1.9, 0.12, 0.55), hbench, 1, true])
		specs.append([Vector3(-11.2, hbgy + 0.95, 7.8),
			Vector3(1.9, 0.75, 0.1), hbench.darkened(0.12), 1, true])
		for lx5 in [-0.75, 0.75]:
			specs.append([Vector3(-11.2 + lx5, hbgy + 0.26, 7.5),
				Vector3(0.14, 0.52, 0.45), hstone, 2, false])
		for tp8 in [Vector2(-20.5, 1.3), Vector2(-11.5, 1.3)]:
			var htgy := height_at(tp8.x, tp8.y)
			for sz13 in [-0.75, 0.75]:
				specs.append([Vector3(tp8.x, htgy + 0.3, tp8.y + sz13),
					Vector3(1.7, 0.6, 0.24), hstone, 2, false])
			for sx13 in [-0.75, 0.75]:
				specs.append([Vector3(tp8.x + sx13, htgy + 0.3, tp8.y),
					Vector3(0.24, 0.6, 1.7), hstone, 2, false])
			specs.append([Vector3(tp8.x, htgy + 0.45, tp8.y),
				Vector3(1.35, 0.35, 1.35), hsoil, 1, false])
			specs.append([Vector3(tp8.x, htgy + 1.7, tp8.y),
				Vector3(0.42, 2.6, 0.42), Color(0.45, 0.32, 0.2),
				2, true, "plaza_tree"])
		return specs
	if kind == "gardens":
		# v0.171: terraced mound first (soil sides, grass tops),
		# then fence/path/steps, then beds/rows/bench/tree.
		# Every block is real: breakable, sellable, rebuilt.
		var gsoil := Color(0.42, 0.31, 0.2)
		var ggrass := Color(0.34, 0.58, 0.27)
		var ggrass2 := Color(0.4, 0.64, 0.3)
		var layers := [[4.2, 2.8], [2.8, 1.4], [1.4, 1.4]]
		for li in layers.size():
			var hx: float = layers[li][0]
			var hz: float = layers[li][1]
			var gx := -hx
			while gx <= hx + 0.01:
				var gz := -hz
				while gz <= hz + 0.01:
					var corner := absf(gx) >= hx - 0.01 \
						and absf(gz) >= hz - 0.01
					# stair notch: no mound block in the centre
					# column south of the top, the staircase
					# climbs through the cut
					if absf(gx) < 0.01 and gz >= -0.01:
						gz += 1.4
						continue
					if not (li == 0 and corner):
						var wx := c.x + gx
						var wz := c.y + gz
						var top: bool = li == layers.size() - 1 \
							or absf(gx) > layers[li + 1][0] \
							or absf(gz) > layers[li + 1][1]
						specs.append([Vector3(wx,
							height_at(wx, wz) + 0.28 + float(li) * 0.55,
							wz), Vector3(1.36, 0.55, 1.36),
							(ggrass if int(gx * 10.0 + gz * 10.0) % 2 == 0
							else ggrass2) if top else gsoil,
							1, false])
					gz += 1.4
				gx += 1.4
		# picket fence round the garden, gate gap on the south
		var picket := Color(0.82, 0.74, 0.6)
		for fx in range(-8, 9):
			var px2 := c.x + float(fx) * 0.7
			for fz2 in [c.y - 4.2, c.y + 4.2]:
				if fz2 > c.y and absf(float(fx)) < 1.5:
					continue  # south gate gap
				specs.append([Vector3(px2,
					height_at(px2, fz2) + 0.42, fz2),
					Vector3(0.13, 0.85, 0.13), picket, 1, true])
		for fz3 in range(-5, 6):
			var pz2 := c.y + float(fz3) * 0.7
			for fx2 in [c.x - 5.6, c.x + 5.6]:
				specs.append([Vector3(fx2,
					height_at(fx2, pz2) + 0.42, pz2),
					Vector3(0.13, 0.85, 0.13), picket, 1, true])
		for ry in [0.3, 0.62]:
			for seg in [[-3.5, c.y - 4.2], [3.5, c.y - 4.2],
					[-3.85, c.y + 4.2], [3.85, c.y + 4.2]]:
				specs.append([Vector3(c.x + seg[0],
					height_at(c.x + seg[0], seg[1]) + ry, seg[1]),
					Vector3(4.2 if seg[1] < c.y else 3.5, 0.09, 0.07),
					picket.darkened(0.1), 1, true])
			for sx3 in [c.x - 5.6, c.x + 5.6]:
				specs.append([Vector3(sx3,
					height_at(sx3, c.y) + ry, c.y),
					Vector3(0.07, 0.09, 7.0),
					picket.darkened(0.1), 1, true])
		# stone path from the gate, then steps up the south face
		var gstone := Color(0.62, 0.6, 0.56)
		for i in 2:
			var pz3 := c.y + 4.0 - float(i) * 0.7
			specs.append([Vector3(c.x, height_at(c.x, pz3) + 0.07, pz3),
				Vector3(1.3, 0.14, 0.68), gstone, 2, false])
		# stone staircase up the south face: the ground itself
		# slopes up to the mound, so each tread rises evenly
		# from the gate path to the top, on a stone support
		var stair_base := height_at(c.x, c.y + 4.2)
		var stair_top := height_at(c.x, c.y) + 1.65
		for i in 9:
			var pz4 := c.y + 4.05 - float(i) * 0.45
			var sy := lerpf(stair_base + 0.3, stair_top - 0.12,
				float(i) / 8.0)
			var sgy2 := height_at(c.x, pz4)
			if sy - sgy2 > 0.35:
				specs.append([Vector3(c.x, (sy + sgy2) * 0.5, pz4),
					Vector3(1.3, sy - sgy2, 0.6),
					gstone.darkened(0.12), 2, false])
			specs.append([Vector3(c.x, sy, pz4),
				Vector3(1.3, 0.22, 0.62), gstone.darkened(0.04 * i),
				2, false])
		specs.append([Vector3(c.x, stair_top - 0.05, c.y - 0.35),
			Vector3(1.3, 0.22, 0.9), gstone, 2, false])
		# flower beds in the south corners
		var gflower := [Color(0.9, 0.35, 0.45), Color(0.95, 0.75, 0.25),
			Color(0.92, 0.9, 0.85), Color(0.65, 0.45, 0.85)]
		var gfi := 0
		for bed5 in [Vector2(c.x - 4.0, c.y + 3.3),
				Vector2(c.x + 4.0, c.y + 3.3)]:
			var ggy: float = height_at(bed5.x, bed5.y)
			specs.append([Vector3(bed5.x, ggy + 0.3, bed5.y),
				Vector3(2.6, 0.45, 1.1), Color(0.32, 0.23, 0.15),
				1, false])
			for fx3 in 5:
				var fxp: float = bed5.x - 1.0 + float(fx3) * 0.5
				specs.append([Vector3(fxp, ggy + 0.62, bed5.y),
					Vector3(0.34, 0.2, 0.34), Color(0.3, 0.52, 0.28),
					1, true])
				specs.append([Vector3(fxp, ggy + 0.82, bed5.y),
					Vector3(0.22, 0.22, 0.22),
					gflower[gfi % gflower.size()], 1, true])
				gfi += 1
		# vegetable rows on the east flat: soil ridges + crops
		for row_i in 3:
			var rx2 := c.x + 4.1 + float(row_i) * 0.0
			var rz2 := c.y - 2.6 + float(row_i) * 1.1
			specs.append([Vector3(rx2, height_at(rx2, rz2) + 0.22, rz2),
				Vector3(2.4, 0.4, 0.7), Color(0.36, 0.26, 0.17),
				1, false])
			for cx2 in 4:
				specs.append([Vector3(rx2 - 0.85 + float(cx2) * 0.57,
					height_at(rx2, rz2) + 0.55, rz2),
					Vector3(0.36, 0.3, 0.36),
					Color(0.42, 0.68, 0.3) if row_i != 1
					else Color(0.85, 0.5, 0.2), 1, true])
		# bench + planter tree on the top, facing the village
		var top_y := height_at(c.x, c.y) + 1.65
		var gbench := Color(0.58, 0.42, 0.25)
		specs.append([Vector3(c.x + 1.4, top_y + 0.5, c.y + 0.9),
			Vector3(1.9, 0.12, 0.55), gbench, 1, true])
		specs.append([Vector3(c.x + 1.4, top_y + 0.92, c.y + 0.6),
			Vector3(1.9, 0.7, 0.1), gbench.darkened(0.12), 1, true])
		for lx4 in [-0.75, 0.75]:
			specs.append([Vector3(c.x + 1.4 + lx4, top_y + 0.25,
				c.y + 0.9), Vector3(0.14, 0.5, 0.45),
				gstone, 2, false])
		specs.append([Vector3(c.x - 1.3, top_y + 1.3, c.y - 0.7),
			Vector3(0.42, 2.6, 0.42), Color(0.45, 0.32, 0.2),
			2, true, "plaza_tree"])
		return specs
	if kind == "moat":
		# stone edging along both banks + a wooden bridge at the
		# gate gap; the trench itself is dug and filled on completion
		var edge := Color(0.5, 0.49, 0.46)
		for i in 33:
			var x := -24.0 + float(i)
			if absf(x) < 2.2:
				continue  # bridge crossing at the gate
			for bz in [37.85, 40.95]:
				specs.append([Vector3(x, height_at(x, bz) + 0.22, bz),
					Vector3(0.95, 0.45, 0.55),
					edge.darkened(0.05 * (i % 3)), 3, false])
		var plank_c := Color(0.58, 0.42, 0.25)
		for i in 7:  # bridge planks across the moat at the gate
			specs.append([Vector3(0.0, gy + 0.32, 37.6 + float(i) * 0.62),
				Vector3(3.2, 0.16, 0.55), plank_c.darkened(0.05 * (i % 2)),
				1, true])
		for sx in [-1.7, 1.7]:
			for bz in [37.7, 41.1]:
				specs.append([Vector3(sx, gy + 0.75, bz),
					Vector3(0.24, 1.5, 0.24), plank_c.darkened(0.2), 2, true])
		return specs
	if kind == "stonewall":
		var sw_stone := Color(0.52, 0.5, 0.47)
		for row in 4:
			for i in 17:
				var x := c.x - 8.0 + float(i)
				specs.append([Vector3(x, gy + 0.38 + row * 0.72, c.y),
					Vector3(0.95, 0.7, 0.8),
					sw_stone.darkened(0.05 * row), 3, false])
		for i in 9:  # crenellations along the top
			specs.append([Vector3(c.x - 8.0 + float(i) * 2.0,
				gy + 3.55, c.y), Vector3(0.9, 0.55, 0.8),
				sw_stone.darkened(0.1), 3, false])
		for ex in [-8.0, 8.0]:  # end turrets
			for row in 6:
				specs.append([Vector3(c.x + ex, gy + 0.4 + row * 0.72, c.y),
					Vector3(1.4, 0.7, 1.4), sw_stone.darkened(0.03 * row),
					3, false])
			specs.append([Vector3(c.x + ex, gy + 5.0, c.y),
				Vector3(1.8, 0.45, 1.8), Color(0.4, 0.32, 0.4), 2, true])
		return specs
	if kind == "watchtower":
		var wt_stone := Color(0.55, 0.52, 0.48)
		var wt_wood := Color(0.58, 0.42, 0.25)
		for row in 9:  # tapered stone shaft, hollow corners
			var inset := 1.5 - float(row) * 0.05
			for sx in [-1.0, 1.0]:
				for sz in [-1.0, 1.0]:
					specs.append([Vector3(c.x + sx * inset,
						gy + 0.4 + row * 0.72, c.y + sz * inset),
						Vector3(0.95, 0.7, 0.95),
						wt_stone.darkened(0.03 * row), 3, false])
			if row % 2 == 0:  # wall panels between corners
				specs.append([Vector3(c.x, gy + 0.4 + row * 0.72, c.y - inset),
					Vector3(2.2, 0.7, 0.5), wt_stone, 3, false])
				specs.append([Vector3(c.x, gy + 0.4 + row * 0.72, c.y + inset),
					Vector3(2.2, 0.7, 0.5), wt_stone.darkened(0.05), 3, false])
		for i in 5:  # wooden lookout platform + railing
			specs.append([Vector3(c.x - 2.0 + float(i), gy + 7.05, c.y),
				Vector3(0.95, 0.28, 4.6), wt_wood, 1, true])
		for i in 5:
			var rx := c.x - 2.0 + float(i)
			for rz in [-2.15, 2.15]:
				specs.append([Vector3(rx, gy + 7.75, c.y + rz),
					Vector3(0.18, 1.1, 0.18), wt_wood.darkened(0.15), 1, true])
		for rz in [-2.15, 2.15]:
			specs.append([Vector3(c.x, gy + 8.3, c.y + rz),
				Vector3(4.6, 0.16, 0.16), wt_wood.darkened(0.2), 1, true])
		for sx in [-1.9, 1.9]:  # roof posts + pyramid-ish roof
			for sz in [-1.9, 1.9]:
				specs.append([Vector3(c.x + sx, gy + 8.6, c.y + sz),
					Vector3(0.22, 2.4, 0.22), wt_wood.darkened(0.1), 1, true])
		for i in 3:
			var t := float(i) / 2.0
			specs.append([Vector3(c.x, gy + 9.9 + t * 0.85, c.y),
				Vector3(5.2 - t * 2.6, 0.3, 5.2 - t * 2.6),
				Color(0.35, 0.42, 0.55).darkened(0.06 * i), 1, true])
		specs.append([Vector3(c.x, gy + 7.65, c.y),  # signal lantern
			Vector3(0.55, 0.6, 0.55), Color(0.98, 0.75, 0.3), 1, true])
		return specs
	if kind == "eastwall":
		var ew_stone := Color(0.52, 0.5, 0.47)
		for row in 3:
			for i in 33:
				var z := c.y - 16.0 + float(i)
				if absf(z - c.y) < 1.7:
					continue  # east gate gap, same as the fence
				specs.append([Vector3(c.x, height_at(c.x, z) + 0.38 + row * 0.72, z),
					Vector3(0.8, 0.7, 0.95),
					ew_stone.darkened(0.05 * row), 3, false])
		for i in 17:  # crenellations along the top
			var cz := c.y - 16.0 + float(i) * 2.0
			if absf(cz - c.y) < 1.7:
				continue
			specs.append([Vector3(c.x, height_at(c.x, cz) + 2.82, cz),
				Vector3(0.8, 0.55, 0.9), ew_stone.darkened(0.1), 3, false])
		for ez in [-16.0, 16.0]:  # end turrets
			for row in 5:
				specs.append([Vector3(c.x, height_at(c.x, c.y + ez) + 0.4 + row * 0.72, c.y + ez),
					Vector3(1.4, 0.7, 1.4), ew_stone.darkened(0.03 * row), 3, false])
			specs.append([Vector3(c.x, height_at(c.x, c.y + ez) + 4.25, c.y + ez),
				Vector3(1.8, 0.45, 1.8), Color(0.4, 0.32, 0.4), 2, true])
		return specs
	if kind == "eastfence":
		var ewood := Color(0.55, 0.4, 0.24)
		for i in 33:
			var z := c.y - 16.0 + float(i)
			if absf(z - c.y) < 1.6:
				continue  # east gate gap
			var pgy := height_at(c.x, z)
			specs.append([Vector3(c.x, pgy + 0.75, z),
				Vector3(0.22, 1.5, 0.22), ewood, 1, true])
			if i < 32 and absf(z + 0.5 - c.y) >= 1.6:
				for ry in [0.55, 1.15]:
					specs.append([Vector3(c.x, pgy + ry, z + 0.5),
						Vector3(0.1, 0.16, 1.0),
						ewood.darkened(0.12), 1, true])
		for gz in [-1.6, 1.6]:  # gate posts + lintel, like the south gate
			specs.append([Vector3(c.x, height_at(c.x, c.y + gz) + 1.25,
				c.y + gz), Vector3(0.34, 2.5, 0.34),
				ewood.darkened(0.2), 2, true])
		specs.append([Vector3(c.x, gy + 2.55, c.y),
			Vector3(0.3, 0.24, 3.6), ewood.darkened(0.25), 2, true])
		return specs
	if kind in ["fence", "northfence"]:
		var wood := Color(0.55, 0.4, 0.24)
		var half := 16.0 if kind == "northfence" else 8.0
		for i in int(half * 2.0) + 1:
			var x := c.x - half + float(i)
			if absf(x - c.x) < 1.6:
				continue  # gate gap
			specs.append([Vector3(x, height_at(x, c.y) + 0.75, c.y),
				Vector3(0.22, 1.5, 0.22), wood, 1, true])
			if i < int(half * 2.0) and absf(x + 0.5 - c.x) >= 1.6:
				for ry in [0.55, 1.15]:
					specs.append([Vector3(x + 0.5,
						height_at(x + 0.5, c.y) + ry, c.y),
						Vector3(1.0, 0.16, 0.1), wood.darkened(0.12), 1, true])
		for gx in [-1.6, 1.6]:
			specs.append([Vector3(c.x + gx, gy + 1.25, c.y),
				Vector3(0.34, 2.5, 0.34), wood.darkened(0.2), 2, true])
		specs.append([Vector3(c.x, gy + 2.55, c.y),
			Vector3(3.6, 0.24, 0.3), wood.darkened(0.25), 2, true])
		return specs
	var wall := Color(0.9, 0.82, 0.66)
	var roof := Color(0.35, 0.5, 0.7)
	match kind:
		"smithy": wall = Color(0.72, 0.62, 0.52); roof = Color(0.45, 0.3, 0.28)
		"inn": wall = Color(0.94, 0.78, 0.58); roof = Color(0.62, 0.3, 0.22)
		"warehouse": wall = Color(0.62, 0.52, 0.4); roof = Color(0.38, 0.42, 0.46)
		"equipshop": wall = Color(0.78, 0.8, 0.84); roof = Color(0.14, 0.32, 0.55)
	var stone := Color(0.5, 0.49, 0.46)
	for i in 6:
		var fx := c.x - 2.5 + float(i)
		specs.append([Vector3(fx, gy + 0.25, c.y - 2.0),
			Vector3(0.95, 0.5, 0.6), stone, 3, false])
		specs.append([Vector3(fx, gy + 0.25, c.y + 2.0),
			Vector3(0.95, 0.5, 0.6), stone, 3, false])
	for row in 4:
		var y := gy + 0.8 + row * 0.62
		for i in 10:
			var x := c.x - 2.25 + float(i) * 0.5
			if row < 3 and i in [4, 5]:
				continue  # door on the south face
			specs.append([Vector3(x, y, c.y + 2.0),
				Vector3(0.48, 0.6, 0.4), wall, 1, true])
			specs.append([Vector3(x, y, c.y - 2.0),
				Vector3(0.48, 0.6, 0.4), wall.darkened(0.05), 1, true])
		for i in 8:
			var z := c.y - 1.75 + float(i) * 0.5
			specs.append([Vector3(c.x - 2.5, y, z),
				Vector3(0.4, 0.6, 0.48), wall, 1, true])
			specs.append([Vector3(c.x + 2.5, y, z),
				Vector3(0.4, 0.6, 0.48), wall.darkened(0.05), 1, true])
	for i in 3:
		var t := float(i) / 2.0
		for seg in 5:
			var sx := c.x - 2.0 + float(seg)
			specs.append([Vector3(sx, gy + 3.45 + t * 0.9, c.y - 2.0 + t * 1.7),
				Vector3(0.95, 0.3, 1.5), roof, 1, true])
			specs.append([Vector3(sx, gy + 3.45 + t * 0.9, c.y + 2.0 - t * 1.7),
				Vector3(0.95, 0.3, 1.5), roof.darkened(0.08), 1, true])
	if kind == "castle":
		# stone curtain wall, corner towers, keep with tiled roof.
		# All real blocks: breakable, rubble-sellable, rebuildable.
		var cspecs: Array = []
		var cstone := Color(0.55, 0.53, 0.5)
		for row in 5:
			var cy := gy + 0.4 + row * 0.72
			for i in 12:
				var cx := c.x - 5.5 + float(i)
				if row < 4 and i in [5, 6]:
					continue  # south gate
				cspecs.append([Vector3(cx, cy, c.y + 4.0),
					Vector3(0.95, 0.7, 0.7), cstone.darkened(0.05 * row), 3, false])
				cspecs.append([Vector3(cx, cy, c.y - 4.0),
					Vector3(0.95, 0.7, 0.7), cstone.darkened(0.05 * row), 3, false])
			for i in 8:
				var cz := c.y - 3.5 + float(i)
				cspecs.append([Vector3(c.x - 5.5, cy, cz),
					Vector3(0.7, 0.7, 0.95), cstone, 3, false])
				cspecs.append([Vector3(c.x + 5.5, cy, cz),
					Vector3(0.7, 0.7, 0.95), cstone, 3, false])
		for tx in [-5.5, 5.5]:
			for tz in [-4.0, 4.0]:
				for row in 8:
					cspecs.append([Vector3(c.x + tx, gy + 0.4 + row * 0.72, c.y + tz),
						Vector3(1.3, 0.7, 1.3), cstone.darkened(0.03 * row), 3, false])
				cspecs.append([Vector3(c.x + tx, gy + 6.5, c.y + tz),
					Vector3(1.7, 0.5, 1.7), Color(0.25, 0.38, 0.5), 2, true])
		for row in 6:
			var ky := gy + 0.5 + row * 0.68
			for i in 6:
				var kx := c.x - 2.5 + float(i)
				if row < 3 and i in [2, 3]:
					continue
				cspecs.append([Vector3(kx, ky, c.y + 1.8),
					Vector3(0.95, 0.66, 0.5), Color(0.93, 0.9, 0.84), 2, false])
				cspecs.append([Vector3(kx, ky, c.y - 1.8),
					Vector3(0.95, 0.66, 0.5), Color(0.93, 0.9, 0.84), 2, false])
		for i in 3:
			var kt := float(i) / 2.0
			for seg in 7:
				var sx2 := c.x - 3.0 + float(seg)
				cspecs.append([Vector3(sx2, gy + 4.9 + kt * 1.1, c.y - 1.9 + kt * 1.8),
					Vector3(0.95, 0.32, 1.6), Color(0.25, 0.38, 0.5), 2, true])
				cspecs.append([Vector3(sx2, gy + 4.9 + kt * 1.1, c.y + 1.9 - kt * 1.8),
					Vector3(0.95, 0.32, 1.6), Color(0.25, 0.38, 0.5), 2, true])
		return cspecs
	if kind == "inn":
		for lx in [-2.2, 2.2]:  # lantern posts by the door
			specs.append([Vector3(c.x + lx, gy + 1.1, c.y + 3.1),
				Vector3(0.22, 2.2, 0.22), Color(0.42, 0.3, 0.2), 1, true])
			specs.append([Vector3(c.x + lx, gy + 2.45, c.y + 3.1),
				Vector3(0.5, 0.55, 0.5), Color(0.95, 0.72, 0.3), 1, true])
	if kind == "warehouse":
		for ci in 6:  # crates stacked out front: reads as storage
			specs.append([Vector3(c.x - 2.0 + float(ci % 3) * 1.1,
				gy + 0.5 + float(ci / 3) * 1.0, c.y + 3.3),
				Vector3(1.0, 0.95, 1.0), Color(0.66, 0.52, 0.34), 1, true])
	if kind == "equipshop":
		# goods out front read as robot equipment: spare blue
		# tanks, a nozzle rack and stacked armour plates
		for tx in [-1.9, -1.15]:
			specs.append([Vector3(c.x + tx, gy + 0.65, c.y + 3.3),
				Vector3(0.62, 1.3, 0.62), Color(0.3, 0.62, 1.0), 2, false])
			specs.append([Vector3(c.x + tx, gy + 1.42, c.y + 3.3),
				Vector3(0.3, 0.24, 0.3), Color(0.2, 0.22, 0.28), 2, false])
		for nx in [0.1, 0.55, 1.0]:
			specs.append([Vector3(c.x + nx, gy + 0.75, c.y + 3.3),
				Vector3(0.16, 1.1, 0.16), Color(0.75, 0.6, 0.25), 2, false])
		specs.append([Vector3(c.x + 0.55, gy + 1.25, c.y + 3.3),
			Vector3(1.3, 0.14, 0.3), Color(0.42, 0.3, 0.18), 1, true])
		for pi in 3:
			specs.append([Vector3(c.x + 2.0, gy + 0.28 + float(pi) * 0.34,
				c.y + 3.3), Vector3(1.1, 0.3, 0.85),
				Color(0.58, 0.62, 0.68).darkened(0.08 * pi), 3, false])
	if kind == "smithy":
		# chimney + anvil block out front: reads as a smithy
		for row in 5:
			specs.append([Vector3(c.x + 1.8, gy + 3.2 + row * 0.55, c.y - 1.2),
				Vector3(0.6, 0.55, 0.6), stone.darkened(0.15), 3, false])
		specs.append([Vector3(c.x, gy + 0.45, c.y + 3.2),
			Vector3(0.9, 0.5, 0.5), Color(0.3, 0.3, 0.34), 3, false])
	return specs

func _add_plot(c: Vector2, kind: String, plot_name: String,
		cost: int, role: String) -> void:
	var gy := height_at(c.x, c.y)
	# marked ground: pale gravel pad + corner stakes + rope line
	var pad := BoxMesh.new()
	pad.size = Vector3.ONE
	var w := 33.0 if kind in ["moat", "northfence"] else (2.4 if kind in ["eastfence", "eastwall", "eastgate"] else (17.0 if kind in ["fence", "stonewall", "street", "westroad"] else (14.0 if kind == "plaza" else (13.0 if kind == "castle" else 7.0))))
	var d := 3.2 if kind == "moat" else (34.0 if kind in ["eastfence", "eastwall", "eastgate"] else (2.4 if kind in ["fence", "stonewall"] else (11.0 if kind == "plaza" else (10.0 if kind == "castle" else (7.5 if kind in ["street", "westroad"] else 6.0)))))
	if kind == "gardens":
		w = 11.2
		d = 8.4
	if kind == "southroad":
		w = 8.0
		d = 12.0
	if kind == "eastgate":
		w = 18.0
		d = 8.0
	if kind == "northgate":
		w = 19.0
		d = 5.6
	if kind == "houselane":
		w = 19.0
		d = 5.6
	if kind == "pondside":
		w = 10.0
		d = 10.0
	if kind not in ["moat", "plaza", "street", "westroad", "northroad", "gardens", "southroad", "eastgate", "northgate", "houselane", "pondside"]:  # no sheet over roads/digging
		# no gravel pad over the moat: it would sheet over the trench
		var pm := _part(self, pad, Vector3(c.x, gy + 0.04, c.y),
			Color(0.74, 0.68, 0.55), Vector3(w, 0.08, d))
		pm.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	for sx in [-w / 2, w / 2]:
		for sz in [-d / 2, d / 2]:
			_static_box(Vector3(c.x + sx, gy + 0.45, c.y + sz),
				Vector3(0.14, 0.9, 0.14), Color(0.85, 0.5, 0.15))
	# material piles waiting beside the plot
	var pile := SphereMesh.new()
	pile.radius = 0.7
	pile.height = 0.9
	pile.radial_segments = 10
	pile.rings = 6
	if kind not in ["plaza", "street", "westroad", "northroad", "gardens", "southroad", "eastgate", "northgate", "houselane", "pondside"]:  # piles would sit on the road
		_part(self, pile, Vector3(c.x - w / 2 - 1.0, gy + 0.25, c.y + 1.0),
			Color(0.55, 0.42, 0.28), Vector3(1.3, 0.8, 1.3))
		_part(self, pile, Vector3(c.x - w / 2 - 1.0, gy + 0.25, c.y - 0.6),
			Color(0.52, 0.5, 0.47), Vector3(1.1, 0.7, 1.1))
	# east fence sign stands west of its gate, facing the village,
	# so the build button (7 m from the plot centre) is in reach
	var sign_xz := Vector2(c.x - 2.6, c.y + 3.4) if kind == "eastfence" \
		else (Vector2(c.x - 2.6, c.y - 3.4) if kind == "eastwall" \
		else (Vector2(8.8, 19.8) if kind == "plaza" \
		else (Vector2(13.5, 21.8) if kind == "street"
		else (Vector2(-9.0, 20.6) if kind == "westroad" \
		else (Vector2(2.9, 11.4) if kind == "northroad" \
		else (Vector2(17.0, -7.0) if kind == "gardens" \
		else (Vector2(-4.8, 34.8) if kind == "southroad" \
		else (Vector2(30.5, 18.6) if kind == "eastgate" \
		else (Vector2(27.8, -17.8) if kind == "northgate" \
			else (Vector2(-8.5, 8.4) if kind == "houselane" \
			else (Vector2(-25.8, 13.8) if kind == "pondside" \
		else Vector2(c.x, c.y + d / 2 + 1.6))))))))))))
	var sgy := height_at(sign_xz.x, sign_xz.y)
	_static_box(Vector3(sign_xz.x, sgy + 0.8, sign_xz.y),
		Vector3(0.16, 1.6, 0.16), Color(0.4, 0.3, 0.2))
	_static_box(Vector3(sign_xz.x, sgy + 1.9, sign_xz.y),
		Vector3(0.14, 1.35, 4.2) if kind in ["eastfence", "eastwall", "eastgate"] \
		else Vector3(4.2, 1.35, 0.14), Color(0.3, 0.42, 0.3))
	var labels := _sign("", Vector3(sign_xz.x, sgy + 1.9, sign_xz.y),
		PI / 2.0 if kind in ["eastfence", "eastwall", "eastgate"] else 0.0, 0.46, 0.10)
	# scaffold frame, shown while building
	var scaffold := Node3D.new()
	scaffold.position = Vector3(c.x, gy, c.y)
	var pole := CylinderMesh.new()
	pole.top_radius = 0.06
	pole.bottom_radius = 0.06
	pole.height = 3.6
	pole.radial_segments = 8
	var sw := w / 2 + 0.4
	var sd := d / 2 + 0.4
	for sx in [-sw, sw]:
		for sz in [-sd, sd]:
			_part(scaffold, pole, Vector3(sx, 1.8, sz), Color(0.6, 0.47, 0.3))
	var plank := BoxMesh.new()
	plank.size = Vector3.ONE
	if kind in ["eastfence", "eastwall", "eastgate"]:  # scaffold rails run along the long sides
		for sx in [-sw, sw]:
			_part(scaffold, plank, Vector3(sx, 2.2, 0),
				Color(0.66, 0.52, 0.34), Vector3(0.5, 0.1, d + 0.8))
			_part(scaffold, plank, Vector3(sx, 3.55, 0),
				Color(0.66, 0.52, 0.34), Vector3(0.5, 0.1, d + 0.8))
	else:
		for sz in [-sd, sd]:
			_part(scaffold, plank, Vector3(0, 2.2, sz), Color(0.66, 0.52, 0.34),
				Vector3(w + 0.8, 0.1, 0.5))
			_part(scaffold, plank, Vector3(0, 3.55, sz), Color(0.66, 0.52, 0.34),
				Vector3(w + 0.8, 0.1, 0.5))
	scaffold.visible = false
	add_child(scaffold)
	town_plots.append({"pos": c, "kind": kind, "name": plot_name,
		"cost": cost, "role": role, "state": 0, "stage": 0, "t": 0.0,
		"shown": 0, "specs": _plot_specs(kind, c), "sign": labels,
		"scaffold": scaffold})
	_refresh_plot_sign(town_plots.size() - 1)

func _refresh_plot_sign(i: int) -> void:
	var plot: Dictionary = town_plots[i]
	var text := ""
	match int(plot["state"]):
		0:
			text = "予定地：%s ¥%d\n近づいて建築を頼む・%s" % [
				plot["name"], int(plot["cost"]), plot["role"]]
		1:
			text = "%sを建築中… %d/3\n村人が足場で建てている" % [
				plot["name"], int(plot["stage"]) + 1]
		_:
			text = "%s（完成）\n%s・壊すこともできる" % [
				plot["name"], plot["role"]]
	for label in plot["sign"]:
		(label as Label3D).text = text

func _start_build(i: int) -> void:
	if i < 0 or i >= town_plots.size():
		return
	var plot: Dictionary = town_plots[i]
	if int(plot["state"]) != 0:
		return
	if money < int(plot["cost"]):
		_show_notice("%sの建築は¥%d。お金が足りない（¥%d）瓦礫を売ろう" % [
			plot["name"], int(plot["cost"]), money])
		return
	money -= int(plot["cost"])
	plot["state"] = 1
	plot["t"] = 0.0
	(plot["scaffold"] as Node3D).visible = true
	# nearest villager takes the job and carries planks over
	var best: Dictionary = {}
	var best_d := 1e9
	for v in villagers:
		if int(v.get("build", -1)) >= 0:
			continue  # one builder per plot; no double-booking (v0.113)
		var node: Node3D = v["node"]
		var dd := Vector2(node.position.x, node.position.z) \
			.distance_to(plot["pos"])
		if dd < best_d:
			best_d = dd
			best = v
	if not best.is_empty():
		best["build"] = i
	_show_notice("%sの建築を頼んだ ¥%d。村人が足場を組んで建て始める" % [
		plot["name"], int(plot["cost"])])
	_refresh_plot_sign(i)
	_update_hud()

func _attach_plaza_canopy(trunk: RigidBody3D) -> void:
	# v0.162 street tree: round trunk + overlapping green puffs
	# (not cubes) as children of the trunk block, so smashing the
	# trunk drops the whole tree and a villager rebuild restores it
	var cyl := CylinderMesh.new()
	cyl.top_radius = 0.16
	cyl.bottom_radius = 0.24
	cyl.height = 2.6
	cyl.radial_segments = 9
	(trunk.get_child(1) as MeshInstance3D).mesh = cyl
	var greens := [Color(0.3, 0.55, 0.28), Color(0.38, 0.62, 0.3),
		Color(0.25, 0.48, 0.26)]
	var puffs := [[Vector3(0, 2.15, 0), 1.25], [Vector3(0.75, 1.75, 0.3), 0.85],
		[Vector3(-0.7, 1.85, -0.35), 0.9], [Vector3(0.15, 1.7, 0.8), 0.8],
		[Vector3(-0.2, 1.8, -0.8), 0.78]]
	for i in puffs.size():
		var sm := SphereMesh.new()
		sm.radius = float(puffs[i][1])
		sm.height = float(puffs[i][1]) * 1.8
		sm.radial_segments = 12
		sm.rings = 8
		var mi := MeshInstance3D.new()
		mi.mesh = sm
		mi.position = puffs[i][0]
		var mat := _mat()
		mat.albedo_color = greens[i % greens.size()]
		mat.roughness = 0.95
		mi.material_override = mat
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
		trunk.add_child(mi)

func _reveal_plot_stage(i: int) -> void:
	var plot: Dictionary = town_plots[i]
	var specs: Array = plot["specs"]
	var upto := int(ceil(float(specs.size()) \
		* float(int(plot["stage"]) + 1) / 3.0))
	while int(plot["shown"]) < upto:
		var spec: Array = specs[int(plot["shown"])]
		var b := _block(spec[0], spec[1], spec[2], 1.6)
		b.set_meta("hardness", int(spec[3]))
		b.set_meta("value", 70)
		if bool(spec[4]):
			b.set_meta("wood", true)
		if spec.size() > 5 and spec[5] is float:
			b.rotation.y = float(spec[5])  # v0.163 street: square to road
		if spec.size() > 5 and spec[5] is String \
				and String(spec[5]) == "plaza_tree":
			b.set_meta("plaza_tree", true)
			_attach_plaza_canopy(b)
		_register_rebuild(b, spec[0], spec[1], spec[2])
		plot["shown"] = int(plot["shown"]) + 1

func _update_town(delta: float) -> void:
	for i in town_plots.size():
		var plot: Dictionary = town_plots[i]
		if int(plot["state"]) != 1:
			continue
		# construction only advances while its builder is on site
		var on_site := false
		for v in villagers:
			if int(v.get("build", -1)) == i:
				var node: Node3D = v["node"]
				if Vector2(node.position.x, node.position.z) \
						.distance_to(plot["pos"]) < 6.5:
					on_site = true
		if not on_site:
			continue
		plot["t"] = float(plot["t"]) + delta
		if float(plot["t"]) < 6.0:
			continue
		plot["t"] = 0.0
		_reveal_plot_stage(i)
		plot["stage"] = int(plot["stage"]) + 1
		if int(plot["stage"]) >= 3:
			plot["state"] = 2
			(plot["scaffold"] as Node3D).visible = false
			for v in villagers:
				if int(v.get("build", -1)) == i:
					v["build"] = -1
			town_built += 1
			if String(plot["kind"]) in ["house", "inn", "castle"]:
				_add_villager((plot["pos"] as Vector2) + Vector2(0, 4.5),
					Color(0.85, 0.45, 0.6))
				_show_notice("%sが完成！新しい住人が引っ越してきた（%d人）" % [
					plot["name"], villagers.size()])
			elif String(plot["kind"]) == "smithy":
				_show_notice("鍛冶屋が完成！注文の収入が入るようになる")
			elif String(plot["kind"]) == "warehouse":
				_show_notice("倉庫が完成！保管料の収入が入るようになる")
			elif String(plot["kind"]) == "stonewall":
				_show_notice("石壁が完成！南の守りが硬くなった")
			elif String(plot["kind"]) == "moat":
				_fill_moat()
				_show_notice("堀が完成！水を張った。魔物は渡る間に遅れて溶ける（汲み干すと無防備）")
			elif String(plot["kind"]) == "eastwall":
				_show_notice("東の石壁が完成！ゴブリンは石を叩き破るのに時間がかかる")
			elif String(plot["kind"]) == "eastfence":
				_make_gate_door("eastfence")
				_show_notice("東の木の柵が完成！門扉は夜閉まる。ゴブリンは叩いて破るしかない")
			elif String(plot["kind"]) == "watchtower":
				_show_notice("見張り塔が完成！門の向こうまで見渡せる")
			elif String(plot["kind"]) == "fence":
				_make_gate_door("fence")
				_show_notice("木の柵と門が完成！門扉は昼開いて夜閉まる")
			elif String(plot["kind"]) == "plaza":
				_show_notice("広場の景観整備が完成！石畳・花壇・ベンチ・街路樹で村の顔が整った")
			elif String(plot["kind"]) == "street":
				_show_notice("商店街の景観整備が完成！東の道が石畳・花壇・街路樹の通りになった")
			elif String(plot["kind"]) == "westroad":
				for lamp_xz in [Vector2(-4.3, 15.1), Vector2(-8.4, 13.2),
						Vector2(-12.4, 11.3)]:
					_add_streetlamp(lamp_xz)
				_show_notice("西の道の景観整備が完成！石畳・生け垣・花壇と街灯3本で夜も明るい")
			elif String(plot["kind"]) == "northroad":
				for lamp_xz2 in [Vector2(-2.3, 9.2), Vector2(2.3, 4.6),
						Vector2(-2.3, -0.6)]:
					_add_streetlamp(lamp_xz2)
				_show_notice("北の道の景観整備が完成！石畳・生け垣・花壇と街灯3本で家並みまで明るい")
			elif String(plot["kind"]) == "gardens":
				_add_streetlamp(Vector2(19.2, -8.2))
				_show_notice("小高い丘の庭が完成！石段を登って頂上のベンチから村を見渡せる")
			elif String(plot["kind"]) == "southroad":
				for lamp_xz3 in [Vector2(-2.3, 25.6), Vector2(2.3, 28.2),
						Vector2(-2.3, 30.9)]:
					_add_streetlamp(lamp_xz3)
				_show_notice("南の道の景観整備が完成！石畳・生け垣・花壇と街灯3本で南門まで明るい")
			elif String(plot["kind"]) == "eastgate":
				for lamp_xz4 in [Vector2(21.0, 18.2), Vector2(27.0, 11.9),
						Vector2(34.6, 11.4)]:
					_add_streetlamp(lamp_xz4)
				_show_notice("東門の道の景観整備が完成！石畳・生け垣・花壇と街灯3本で東門まで明るい")
			elif String(plot["kind"]) == "northgate":
				for lamp_xz5 in [Vector2(9.6, -23.15), Vector2(16.0, -23.15),
						Vector2(22.4, -23.15)]:
					_add_streetlamp(lamp_xz5)
				_show_notice("北門の道の景観整備が完成！石畳・生け垣・花壇と街灯3本で北門まで明るい")
			elif String(plot["kind"]) == "houselane":
				for lamp_xz6 in [Vector2(-20.0, 7.3), Vector2(-14.2, 7.3),
						Vector2(-6.8, 7.3)]:
					_add_streetlamp(lamp_xz6)
				_show_notice("住宅街の景観整備が完成！石畳・生け垣・花壇と街灯3本で家並みが明るい")
			elif String(plot["kind"]) == "pondside":
				for lamp_xz7 in [Vector2(-16.8, 15.8),
						Vector2(-23.2, 22.2), Vector2(-16.9, 22.3)]:
					_add_streetlamp(lamp_xz7)
				_show_notice("池のほとりの景観整備が完成！石畳の輪・ベンチ・花壇と街灯3本で夜の池も明るい")
			elif String(plot["kind"]) == "equipshop":
				_show_notice("装備屋が完成！防衛ロボットの高圧ノズル・大型タンク＋装甲を買える")
			elif String(plot["kind"]) == "northfence":
				_make_gate_door("northfence")
				_show_notice("北の木の柵が完成！門扉は夜閉まる。北の魔物は叩いて破るしかない")
			else:
				_show_notice("%sが完成！南の入口に門ができた" % plot["name"])
		else:
			_show_notice("%sの建築が進んだ（%d/3）" % [
				plot["name"], int(plot["stage"]) + 1])
		_refresh_plot_sign(i)
	# finished town buildings pay out while they stand (v0.106)
	var income := 0
	for plot in town_plots:
		if int(plot["state"]) != 2:
			continue
		match String(plot["kind"]):
			"smithy": income += 300
			"inn": income += 400
			"warehouse": income += 250
			"castle": income += 800
	if income > 0:
		smithy_timer -= delta
		if smithy_timer <= 0.0:
			smithy_timer = 60.0
			money += income
			_show_notice("街の収入が入った ¥%d" % income)
			_update_hud()

# ---------- moat (v0.115) ----------
func _fill_moat() -> void:
	# dig the trench in front of the south defence line and fill it
	# with a real bounded body of water (rect pool). Water exists
	# only here because villagers dug and filled it - nowhere else.
	if not moat_pool.is_empty():
		return
	var gy := height_at(-8.0, 39.4)
	var floor_y := gy - 1.55
	var cell := WORLD / GRID
	var min_ix := clampi(int(floor(-24.6 / cell) + GRID / 2.0), 0, GRID)
	var max_ix := clampi(int(ceil(8.6 / cell) + GRID / 2.0), 0, GRID)
	var min_iz := clampi(int(floor(37.6 / cell) + GRID / 2.0), 0, GRID)
	var max_iz := clampi(int(ceil(41.2 / cell) + GRID / 2.0), 0, GRID)
	for iz in range(min_iz, max_iz + 1):
		for ix in range(min_ix, max_ix + 1):
			var x := (float(ix) / GRID - 0.5) * WORLD
			var z := (float(iz) / GRID - 0.5) * WORLD
			var tx := smoothstep(24.6, 23.4, absf(x + 8.0)) \
				if x < -8.0 else smoothstep(8.6, 7.4, x)
			var tz := smoothstep(1.85, 1.15, absf(z - 39.4))
			var t := minf(tx, tz)
			if t <= 0.0:
				continue
			var idx := iz * (GRID + 1) + ix
			heights[idx] = minf(heights[idx], lerpf(heights[idx], floor_y, t))
	_rebuild_terrain_region(Vector3(-8.0, gy, 39.4), 19.0)
	var mi := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = Vector3.ONE
	mi.mesh = box
	var mat := _mat()
	mat.albedo_color = Color(0.1, 0.48, 0.88, 0.82)
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED
	mat.roughness = 0.12
	mi.material_override = mat
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(mi)
	var rect := Vector2(32.0, 2.5)
	moat_pool = {"center": Vector2(-8.0, 39.4), "radius": 16.0,
		"rect": rect, "bottom_y": floor_y,
		"volume": rect.x * rect.y * 1.05 * 1000.0, "mi": mi, "name": "堀"}
	pools.append(moat_pool)
	_refresh_pool(moat_pool)

func _in_moat_water(p: Vector2) -> bool:
	if moat_pool.is_empty() or float(moat_pool["volume"]) <= 0.5:
		return false
	if absf(p.x) < 1.7:
		return false  # the bridge crossing is dry footing
	return absf(p.x + 8.0) <= 16.0 and absf(p.y - 39.4) <= 1.25

# ---------- monster raid (v0.115) ----------
func _plot_built(kind: String) -> bool:
	for plot in town_plots:
		if String(plot["kind"]) == kind:
			return int(plot["state"]) == 2
	return false

func _gate_door(kind: String) -> Dictionary:
	for g in gate_doors:
		if String(g["kind"]) == kind:
			return g
	return {}

func _gate_closed(kind: String) -> bool:
	var g := _gate_door(kind)
	return not g.is_empty() and not bool(g["broken"]) \
		and float(g["open_frac"]) < 0.35

func _make_gate_door(kind: String) -> void:
	# double wooden doors on the existing gate posts (v0.118).
	# Each leaf is planks + crossbars + iron handle on a hinge pivot,
	# with a real collision box so a shut gate blocks the player too
	# (it opens as the player approaches - see _update_gates).
	if not _gate_door(kind).is_empty():
		return
	var south := kind in ["fence", "northfence"]  # runs along x
	var center := Vector2(0.0, 36.0) if kind == "fence" else \
		(Vector2(0.0, -24.0) if kind == "northfence" \
		else Vector2(36.0, 14.0))
	# village face: south gate faces -z, north gate +z, east -x
	var face_sign := -1.0 if kind == "fence" else 1.0
	var gy := height_at(center.x, center.y)
	var wood := Color(0.48, 0.33, 0.18)
	var pivots: Array = []
	var signs: Array = []
	for side in [-1.0, 1.0]:
		var pivot := Node3D.new()
		# hinge on the gate post; leaf reaches toward the centre
		pivot.position = Vector3(center.x + side * 1.6, gy, center.y) \
			if south else Vector3(center.x, gy, center.y + side * 1.6)
		add_child(pivot)
		var dir := Vector3(-side, 0, 0) if south else Vector3(0, 0, -side)
		for i in 3:  # vertical planks
			var plank := BoxMesh.new()
			plank.size = Vector3.ONE
			var off := dir * (0.28 + float(i) * 0.52)
			_part(pivot, plank, off + Vector3(0, 1.05, 0),
				wood.darkened(0.06 * i),
				Vector3(0.5, 2.1, 0.12) if south else Vector3(0.12, 2.1, 0.5))
		for ry in [0.45, 1.65]:  # crossbars on the village face
			var bar := BoxMesh.new()
			bar.size = Vector3.ONE
			var face := Vector3(0, 0, 0.1 * face_sign) if south else Vector3(-0.1, 0, 0)
			_part(pivot, bar, dir * 0.8 + face + Vector3(0, ry, 0),
				wood.darkened(0.22),
				Vector3(1.55, 0.24, 0.08) if south else Vector3(0.08, 0.24, 1.55))
		var handle := BoxMesh.new()  # iron ring handle near the centre
		handle.size = Vector3.ONE
		var hface := Vector3(0, 0, 0.16 * face_sign) if south else Vector3(-0.16, 0, 0)
		_part(pivot, handle, dir * 1.42 + hface + Vector3(0, 1.05, 0),
			Color(0.18, 0.18, 0.2), Vector3(0.16, 0.3, 0.06) \
			if south else Vector3(0.06, 0.3, 0.16))
		var body := StaticBody3D.new()  # shut door is solid
		var col := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = Vector3(1.6, 2.1, 0.18) if south \
			else Vector3(0.18, 2.1, 1.6)
		col.shape = shape
		col.position = dir * 0.8 + Vector3(0, 1.05, 0)
		body.add_child(col)
		pivot.add_child(body)
		pivots.append(pivot)
		# swing inward (toward the village) when opening
		signs.append((-side if kind == "fence" else side) if south else side)
	gate_doors.append({"kind": kind, "center": center,
		"pivots": pivots, "signs": signs, "open_frac": 1.0,
		"hp": 12, "broken": false, "repair_t": 0.0})

func _update_gates(delta: float) -> void:
	# day: open. night: shut - unless the player is right there,
	# then the doors swing for them (and shut behind them).
	var day := day_hour >= 6.5 and day_hour < 18.5
	if day:
		gate_night_announced = false
	for g in gate_doors:
		if bool(g["broken"]):
			g["repair_t"] = float(g["repair_t"]) - delta
			if float(g["repair_t"]) <= 0.0:
				g["broken"] = false
				g["hp"] = 12
				for pivot in g["pivots"]:
					(pivot as Node3D).visible = true
				_show_notice("村人が門扉を直した！夜はまた閉まる")
			continue
		var center: Vector2 = g["center"]
		var near_player := player != null and Vector2(
			player.position.x, player.position.z).distance_to(center) < 3.4 \
			and absf(player.position.y - height_at(center.x, center.y)) < 3.0
		var target := 1.0 if (day or near_player) else 0.0
		var frac: float = move_toward(float(g["open_frac"]), target,
			delta * 0.9)
		g["open_frac"] = frac
		for i in 2:
			(g["pivots"][i] as Node3D).rotation.y = \
				float(g["signs"][i]) * frac * 1.85
	if not day and not gate_doors.is_empty() \
			and not gate_night_announced:
		var all_shut := true
		for g in gate_doors:
			if not bool(g["broken"]) and float(g["open_frac"]) > 0.1:
				all_shut = false
		if all_shut:
			gate_night_announced = true
			_show_notice("夜だ。村の門扉が閉まった（近づけば開く）")

func _defence_at(x: float) -> String:
	# what stands on the south defence line (z=36) at this x.
	# The gate gap is open by day; at night the shut door (v0.118)
	# blocks it and monsters have to bite through the wood.
	if absf(x) < 1.7 and _plot_built("fence") and _gate_closed("fence"):
		return "gate"
	if x >= -24.0 and x < -8.0 and _plot_built("stonewall"):
		return "stonewall"
	if x >= -8.0 and x <= 8.0 and absf(x) >= 1.7 \
			and _plot_built("fence"):
		return "fence"
	return ""

func _east_defence_at(z: float) -> String:
	# what stands on the east line (x=36, z -2..30) at this z.
	# The gate gap is open by day, shut door at night (v0.118).
	if absf(z - 14.0) < 1.7 and _plot_built("eastfence") \
			and _gate_closed("eastfence"):
		return "gate"
	if z >= -2.0 and z <= 30.0 and absf(z - 14.0) >= 1.7:
		if _plot_built("eastwall"):
			return "eastwall"
		if _plot_built("eastfence"):
			return "eastfence"
	return ""

func _north_defence_at(x: float) -> String:
	# what stands on the north line (z=-24, x -16..16) at this x.
	if absf(x) < 1.7 and _plot_built("northfence") \
			and _gate_closed("northfence"):
		return "gate"
	if x >= -16.0 and x <= 16.0 and absf(x) >= 1.7 \
			and _plot_built("northfence"):
		return "northfence"
	return ""

func _spawn_monster(xz: Vector2, kind := "slime",
		from := "south") -> void:
	var node := Node3D.new()
	if kind == "goblin":
		# v0.116: goblins run in from the east, past the moat's open
		# end. Faster and tougher than slimes, club in hand, and the
		# moat water does not dissolve them - they just wade it.
		var skin := Color(0.35, 0.62, 0.28)
		var tunic := Color(0.45, 0.3, 0.16)
		var leg := BoxMesh.new()
		leg.size = Vector3(0.2, 0.55, 0.24)
		for sx in [-0.16, 0.16]:
			_part(node, leg, Vector3(sx, 0.28, 0), skin)
		var torso := BoxMesh.new()
		torso.size = Vector3(0.62, 0.7, 0.4)
		_part(node, torso, Vector3(0, 0.9, 0), tunic)
		var belt := BoxMesh.new()
		belt.size = Vector3(0.66, 0.14, 0.44)
		_part(node, belt, Vector3(0, 0.62, 0), Color(0.25, 0.16, 0.08))
		var arm := BoxMesh.new()
		arm.size = Vector3(0.18, 0.62, 0.2)
		var la := _part(node, arm, Vector3(-0.42, 0.95, 0), skin)
		la.rotation.z = 0.35
		var ra := _part(node, arm, Vector3(0.42, 1.0, -0.05), skin)
		ra.rotation.z = -0.9
		ra.rotation.x = -0.4
		var club := CylinderMesh.new()
		club.top_radius = 0.13
		club.bottom_radius = 0.05
		club.height = 0.85
		club.radial_segments = 8
		var cm := _part(node, club, Vector3(0.72, 1.45, -0.25),
			Color(0.5, 0.36, 0.2))
		cm.rotation.z = -0.5
		cm.rotation.x = 0.35
		var head := SphereMesh.new()
		head.radius = 0.34
		head.height = 0.64
		head.radial_segments = 12
		head.rings = 8
		_part(node, head, Vector3(0, 1.58, 0), skin, Vector3(1.0, 0.95, 0.95))
		for sx in [-1.0, 1.0]:  # long pointed ears
			var ear := CylinderMesh.new()
			ear.top_radius = 0.0
			ear.bottom_radius = 0.09
			ear.height = 0.55
			ear.radial_segments = 7
			var em := _part(node, ear, Vector3(sx * 0.48, 1.68, 0), skin)
			em.rotation.z = sx * 1.85
		var nose := CylinderMesh.new()
		nose.top_radius = 0.02
		nose.bottom_radius = 0.07
		nose.height = 0.3
		nose.radial_segments = 7
		var nm := _part(node, nose, Vector3(0, 1.52, -0.4), skin)
		nm.rotation.x = -PI / 2.0
		var geye := SphereMesh.new()
		geye.radius = 0.07
		geye.height = 0.14
		geye.radial_segments = 8
		geye.rings = 6
		for sx in [-0.14, 0.14]:
			_part(node, geye, Vector3(sx, 1.66, -0.3), Color(0.9, 0.2, 0.12))
		var gmouth := BoxMesh.new()
		gmouth.size = Vector3.ONE
		_part(node, gmouth, Vector3(0, 1.36, -0.3),
			Color(0.2, 0.1, 0.08), Vector3(0.26, 0.06, 0.05))
		node.position = Vector3(xz.x, height_at(xz.x, xz.y), xz.y)
		add_child(node)
		monsters.append({"node": node, "hp": 9, "kind": "goblin",
			"from": from,
			"phase": rng.randf_range(0, TAU), "attack_t": 0.0,
			"vel": Vector3.ZERO, "bite_t": 0.0, "wet_t": 0.0})
		return
	var body_mesh := SphereMesh.new()
	body_mesh.radius = 0.62
	body_mesh.height = 1.1
	body_mesh.radial_segments = 14
	body_mesh.rings = 9
	var gel := Color(0.25, 0.85, 0.4, 0.88)
	_part(node, body_mesh, Vector3(0, 0.52, 0), gel,
		Vector3(1.0, 0.88, 1.0))
	var core_mesh := SphereMesh.new()
	core_mesh.radius = 0.3
	core_mesh.height = 0.55
	core_mesh.radial_segments = 10
	core_mesh.rings = 7
	_part(node, core_mesh, Vector3(0, 0.45, 0.05),
		Color(0.1, 0.5, 0.22))
	var eye_mesh := SphereMesh.new()
	eye_mesh.radius = 0.11
	eye_mesh.height = 0.22
	eye_mesh.radial_segments = 10
	eye_mesh.rings = 7
	for sx in [-0.24, 0.24]:
		_part(node, eye_mesh, Vector3(sx, 0.72, -0.52),
			Color(1.0, 0.85, 0.25))
		_part(node, eye_mesh, Vector3(sx, 0.72, -0.6),
			Color(0.08, 0.06, 0.1), Vector3(0.55, 0.8, 0.4))
	var mouth := BoxMesh.new()
	mouth.size = Vector3.ONE
	_part(node, mouth, Vector3(0, 0.38, -0.58),
		Color(0.1, 0.3, 0.14), Vector3(0.34, 0.07, 0.06))
	for sx in [-0.3, 0.3]:  # little horns: reads as a monster
		var horn := CylinderMesh.new()
		horn.top_radius = 0.0
		horn.bottom_radius = 0.09
		horn.height = 0.34
		horn.radial_segments = 8
		var hm := _part(node, horn, Vector3(sx, 1.12, 0),
			Color(0.92, 0.88, 0.75))
		hm.rotation.z = -sx * 0.7
	node.position = Vector3(xz.x, height_at(xz.x, xz.y), xz.y)
	add_child(node)
	monsters.append({"node": node, "hp": 6, "kind": "slime",
		"from": from,
		"phase": rng.randf_range(0, TAU),
		"attack_t": 0.0, "vel": Vector3.ZERO, "bite_t": 0.0, "wet_t": 0.0})

func _start_raid(count := 3, goblins := 2, north := 2) -> void:
	raid_active = true
	raid_night_done = true
	raid_warned_early = _plot_built("watchtower")
	for i in count:
		_spawn_monster(Vector2(-14.0 + float(i) * 9.5, 47.0 + float(i % 2) * 2.0))
	for i in goblins:  # east flank, past the moat's open end (v0.116)
		_spawn_monster(Vector2(52.0 + float(i) * 3.0, 8.0 + float(i) * 11.0),
			"goblin", "east")
	for i in north:  # v0.133: north flank, past the castle plot
		_spawn_monster(Vector2(-8.0 + float(i) * 16.0,
			-36.0 - float(i % 2) * 2.0), "slime", "north")
	if raid_warned_early:
		_show_notice("見張り塔が発見！南からスライム%d体、東からゴブリン%d体、北からスライム%d体が来る" % [count, goblins, north])
		for v in villagers:
			v["flee"] = 3.0
			v["flee_dir"] = PI * 0.5  # scatter east, away from both lines
	else:
		_show_notice("南と東と北で物音がする…何か近づいてくる")

func _monster_bite(m: Dictionary) -> void:
	# v0.118: at a shut gate the monster bites the door itself.
	# 12 bites break it (wood fragments fly); villagers rebuild it.
	var bnode: Node3D = m["node"]
	var gate_kind := ""
	if bnode.position.z > 35.0 and absf(bnode.position.x) < 1.9 \
			and _gate_closed("fence"):
		gate_kind = "fence"
	elif bnode.position.x > 35.0 and absf(bnode.position.z - 14.0) < 1.9 \
			and _gate_closed("eastfence"):
		gate_kind = "eastfence"
	elif bnode.position.z < -23.0 and absf(bnode.position.x) < 1.9 \
			and _gate_closed("northfence"):
		gate_kind = "northfence"
	if gate_kind != "":
		var g := _gate_door(gate_kind)
		g["hp"] = int(g["hp"]) - 1
		_play_sfx("crack", 0.9)
		var gc: Vector2 = g["center"]
		for k in 3:
			_spawn_fragment(Vector3(gc.x, bnode.position.y + 1.0, gc.y),
				Color(0.48, 0.33, 0.18),
				Vector3(rng.randf_range(-1.5, 1.5),
					rng.randf_range(1.0, 2.5),
					rng.randf_range(-1.5, 1.5)))
		if int(g["hp"]) <= 0:
			g["broken"] = true
			g["repair_t"] = 90.0
			g["open_frac"] = 1.0
			for pivot in g["pivots"]:
				(pivot as Node3D).visible = false
			defence_broken += 1
			_show_notice("魔物が門扉を破った！村人が直すまで門は開いたまま")
		else:
			_show_notice("魔物が門扉を叩いている！（あと%d回で破れる）" % int(g["hp"]))
		return
	# bite the nearest defence block on the line; wood gives way
	# after a few bites, stone holds much longer. Broken blocks
	# fracture into sellable rubble and villagers rebuild them.
	var node: Node3D = m["node"]
	var east_line := node.position.x > 34.0 \
		and _east_defence_at(node.position.z) != ""
	var north_line := node.position.z < -22.0 \
		and _north_defence_at(node.position.x) != ""
	var center := Vector3(37.4 if _plot_built("eastwall") else 36.0,
		node.position.y + 0.8, node.position.z) if east_line else \
		(Vector3(node.position.x, node.position.y + 0.8, -24.0) \
		if north_line else \
		Vector3(node.position.x, node.position.y + 0.8, 36.0))
	var space := get_world_3d().direct_space_state
	var query := PhysicsShapeQueryParameters3D.new()
	var sphere := SphereShape3D.new()
	sphere.radius = 2.4
	query.collision_mask = 1
	query.shape = sphere
	query.transform = Transform3D(Basis.IDENTITY, center)
	var best: RigidBody3D = null
	var best_d := 1e9
	for r in space.intersect_shape(query, 48):
		var body: Object = r["collider"]
		if body is RigidBody3D and not body.is_queued_for_deletion() \
				and body.has_meta("destructible") \
				and (absf(body.global_position.x - 36.7) < 1.6 \
				if east_line else \
				(absf(body.global_position.z + 24.0) < 1.2 \
				if north_line else \
				absf(body.global_position.z - 36.0) < 1.2)):
			var d: float = body.global_position.distance_to(center)
			if d < best_d:
				best_d = d
				best = body
	if best == null:
		return
	var left := int(best.get_meta("monster_hp",
		int(best.get_meta("hardness", 2)) * 3)) - 1
	best.set_meta("monster_hp", left)
	_play_sfx("crack", 0.8)
	if left > 0:
		return
	if best.has_meta("rebuild"):
		var spec: Dictionary = (best.get_meta("rebuild") as Dictionary).duplicate()
		spec["wait"] = 20.0
		rebuild_queue.append(spec)
	var rate := 3.0 if best.has_meta("wood") else 4.0
	_fracture_block(best, center, rate, 10.0,
		"木" if best.has_meta("wood") else "石")
	best.queue_free()
	defence_broken += 1
	_show_notice("魔物が防壁を破った！そこから入ってくる")

func _damage_monsters_at(center: Vector3, radius: float, power: int) -> void:
	for i in range(monsters.size() - 1, -1, -1):
		var m: Dictionary = monsters[i]
		var node: Node3D = m["node"]
		if node.position.distance_to(center) > radius + 1.4:
			continue
		m["hp"] = int(m["hp"]) - maxi(1, power)
		var away := node.position - center
		away.y = 0.0
		m["vel"] = away.normalized() * 5.0 + Vector3.UP * 3.5
		_play_sfx("crack", 1.5)
		if int(m["hp"]) > 0:
			_show_notice("魔物に当たった！あと%d回くらい" % int(m["hp"]))
			continue
		var is_gob := String(m.get("kind", "slime")) == "goblin"
		for k in 6:
			_spawn_fragment(node.position + Vector3(0, 0.6, 0),
				Color(0.35, 0.62, 0.28) if is_gob else Color(0.25, 0.85, 0.4),
				Vector3(rng.randf_range(-2.5, 2.5), rng.randf_range(2.5, 5.0),
					rng.randf_range(-2.5, 2.5)))
		node.queue_free()
		monsters.remove_at(i)
		monsters_defeated += 1
		var reward := 250 if is_gob else 150
		money += reward
		if monsters.is_empty() and raid_active:
			raid_active = false
			money += 300
			_show_notice("襲撃を退けた！報酬¥300。村は守られた")
		else:
			_show_notice("%sを倒した！¥%d" % ["ゴブリン" if is_gob else "魔物", reward])
		_update_hud()

func _update_monsters(delta: float) -> void:
	var night := day_hour >= 19.6 or day_hour < 4.5
	if day_hour >= 7.0 and day_hour < 18.0:
		raid_night_done = false
	if night and not raid_night_done and monsters.is_empty():
		_start_raid(3)
	if monsters.is_empty():
		return
	var dawn := day_hour >= 5.5 and day_hour < 12.0
	for i in range(monsters.size() - 1, -1, -1):
		var m: Dictionary = monsters[i]
		var node: Node3D = m["node"]
		var is_gob := String(m.get("kind", "slime")) == "goblin"
		m["phase"] = float(m["phase"]) + delta * (9.0 if is_gob else 6.0)
		var hop := absf(sin(float(m["phase"])))
		if is_gob:  # running bob, no gel squash
			node.scale = Vector3.ONE
			node.rotation.z = sin(float(m["phase"])) * 0.07
		else:
			node.scale = Vector3(1.0 + hop * 0.12, 1.0 - hop * 0.18, 1.0 + hop * 0.12)
		var vel: Vector3 = m["vel"]
		if vel.length() > 0.5:  # knocked back by a hit
			vel.y -= 22.0 * delta
			node.position += vel * delta
			var gy0 := height_at(node.position.x, node.position.z)
			if node.position.y <= gy0:
				node.position.y = gy0
				vel = Vector3.ZERO
			m["vel"] = vel
			continue
		if dawn:  # morning: flee the way they came (S/E/N)
			if is_gob:
				node.position.x += delta * 3.6
				node.rotation.y = -PI / 2.0
			elif String(m.get("from", "south")) == "north":
				node.position.z -= delta * 3.2
				node.rotation.y = 0.0
			else:
				node.position.z += delta * 3.2
				node.rotation.y = PI
			node.position.y = height_at(node.position.x, node.position.z) + hop * 0.35
			if node.position.z > 56.0 or node.position.x > 62.0 \
					or node.position.z < -48.0:
				node.queue_free()
				monsters.remove_at(i)
				if monsters.is_empty():
					raid_active = false
					_show_notice("朝だ。魔物は来た方へ逃げていった")
			continue
		# target: nearest villager once inside, else the plaza
		var target := Vector2(0.0, 14.0)
		if node.position.z < 35.0 and node.position.z > -23.0 \
				and node.position.x < 35.0:
			var best_d := 30.0
			for v in villagers:
				var vn: Node3D = v["node"]
				var dd := Vector2(vn.position.x, vn.position.z) \
					.distance_to(Vector2(node.position.x, node.position.z))
				if dd < best_d:
					best_d = dd
					target = Vector2(vn.position.x, vn.position.z)
		# v0.174: a monster that reaches the defence robot
		# mauls it instead of running past (a wreck is ignored)
		if guard_owned and guard != null \
				and guard_state != "broken" \
				and guard_state != "repairing" \
				and Vector2(guard.position.x, guard.position.z) \
					.distance_to(Vector2(node.position.x, \
						node.position.z)) < 7.0:
			target = Vector2(guard.position.x, guard.position.z)
		var to := target - Vector2(node.position.x, node.position.z)
		var dist := to.length()
		m["attack_t"] = maxf(0.0, float(m["attack_t"]) - delta)
		m["bite_t"] = maxf(0.0, float(m["bite_t"]) - delta)
		# villagers run from a monster that got close
		for v in villagers:
			var vn2: Node3D = v["node"]
			var away2 := Vector2(vn2.position.x - node.position.x,
				vn2.position.z - node.position.z)
			if away2.length() < 9.0 and float(v["flee"]) <= 0.0:
				v["flee"] = 2.6
				v["flee_dir"] = atan2(away2.x, away2.y)
		var in_moat := _in_moat_water(Vector2(node.position.x, node.position.z))
		if in_moat and not is_gob:  # goblins wade, they do not dissolve
			# wading the moat: sunk to the waterline, a third of the
			# speed, and the water slowly dissolves the slime
			m["wet_t"] = float(m.get("wet_t", 0.0)) + delta
			if float(m["wet_t"]) >= 5.0:
				m["wet_t"] = 0.0
				m["hp"] = int(m["hp"]) - 1
				for k in 4:
					_spawn_fragment(node.position + Vector3(0, 0.5, 0),
						Color(0.25, 0.85, 0.4),
						Vector3(rng.randf_range(-1.5, 1.5),
							rng.randf_range(1.0, 2.5),
							rng.randf_range(-1.5, 1.5)))
				if int(m["hp"]) <= 0:
					node.queue_free()
					monsters.remove_at(i)
					monsters_defeated += 1
					monsters_dissolved += 1
					money += 150
					if monsters.is_empty() and raid_active:
						raid_active = false
						money += 300
						_show_notice("襲撃を退けた！報酬¥300。堀が魔物を溶かした")
					else:
						_show_notice("魔物が堀の水で溶けた！¥150")
					_update_hud()
					continue
				_show_notice("魔物が堀の水で溶けかけている（あと%d）" % int(m["hp"]))
		else:
			m["wet_t"] = 0.0
		if dist > 1.3:
			var speed := (0.85 if is_gob else 0.5) if in_moat \
				else (2.35 if is_gob else 1.7)
			var step := to.normalized() * delta * speed
			var next := Vector2(node.position.x, node.position.z) + step
			if node.position.z > 36.6 and next.y < 37.0 \
					and _defence_at(next.x) != "":
				# held by the fence / stone wall: bite through it
				node.position.z = maxf(node.position.z, 37.0)
				if float(m["bite_t"]) <= 0.0:
					m["bite_t"] = 1.4
					_monster_bite(m)
			elif node.position.z < -24.6 and next.y > -25.0 \
					and _north_defence_at(next.x) != "":
				# held by the north fence (v0.133): bite through it
				node.position.z = minf(node.position.z, -25.0)
				node.position.x = next.x
				if float(m["bite_t"]) <= 0.0:
					m["bite_t"] = 1.4
					_monster_bite(m)
			elif node.position.x > 36.6 and next.x < 37.0 \
					and _east_defence_at(next.y) != "":
				# held by the east fence (v0.117): club / bite through it
				node.position.x = maxf(node.position.x, 37.0)
				node.position.z = next.y
				if float(m["bite_t"]) <= 0.0:
					m["bite_t"] = 1.4
					_monster_bite(m)
			else:
				node.position.x = next.x
				node.position.z = next.y
			node.rotation.y = atan2(to.x, to.y) + PI
		if in_moat and is_gob:
			node.position.y = maxf(height_at(node.position.x, node.position.z),
				_pool_surface_y(moat_pool) - 0.75)
		elif in_moat:
			node.position.y = _pool_surface_y(moat_pool) - 0.42 + hop * 0.08
		else:
			node.position.y = height_at(node.position.x, node.position.z) \
				+ hop * (0.08 if is_gob else 0.35)
		# v0.174: maul the guard when in reach of it
		if float(m["attack_t"]) <= 0.0 and guard_owned \
				and guard != null and guard_state != "broken" \
				and guard_state != "repairing" \
				and node.position.distance_to(guard.position) < 2.4:
			m["attack_t"] = 1.4
			_damage_guard(14.0 if is_gob else 9.0, is_gob)
		# touch attacks: player takes damage, villagers just flee
		elif float(m["attack_t"]) <= 0.0 and player \
				and node.position.distance_to(player.position) < 1.7:
			m["attack_t"] = 1.2
			hp = maxf(1.0, hp - (10.0 if is_gob else 6.0))
			var push := (player.position - node.position)
			push.y = 0.0
			player.velocity += push.normalized() * 6.0 + Vector3.UP * 3.0
			_show_notice("%sに%s！HP%d。道具で叩いて倒そう" % ["ゴブリン" if is_gob else "魔物", "こん棒で殴られた" if is_gob else "ぶつかられた", int(hp)])
			_update_hud()


func _build_night_market() -> void:
	# west pavilions (v0.140): three textless shelters. When the
	# waterwheel lamps burn at night their lanterns glow and
	# villagers gather under them; starve the wheel or smash the
	# lamps and the village goes dark and stays home.
	market_lantern_mat = _mat()
	market_lantern_mat.albedo_color = Color(0.9, 0.55, 0.3)
	market_lantern_mat.emission_enabled = true
	market_lantern_mat.emission = Color(1.0, 0.55, 0.2)
	market_lantern_mat.emission_energy_multiplier = 0.05
	var canopies := [Color(0.55, 0.35, 0.25), Color(0.4, 0.45, 0.5), Color(0.45, 0.5, 0.4)]
	for i in MARKET_SPOTS.size():
		_add_market_stall(MARKET_SPOTS[i], canopies[i])
	# firework mortars behind the stalls (v0.067): five tilted
	# launch tubes on a sand mound, used while the festival runs.
	# v0.069: the tubes are real breakable blocks (hardness 3, so
	# the spoon cannot do it); smash them all and the fireworks
	# stop until villagers rebuild the tubes.
	var mound_y := height_at(-25.0, 6.0)  # behind market (v0.105)
	var sand := SphereMesh.new()
	sand.radius = 2.6
	sand.height = 1.1
	sand.radial_segments = 14
	sand.rings = 7
	_part(self, sand, Vector3(-25.0, mound_y + 0.1, 6.0), Color(0.76, 0.66, 0.45))
	var tube := CylinderMesh.new()
	mortar_tube_mesh = tube
	tube.top_radius = 0.16
	tube.bottom_radius = 0.2
	tube.height = 1.1
	tube.radial_segments = 10
	for tx in [-26.8, -25.9, -25.0, -24.1, -23.2]:
		var mi := firework_mortars.size()
		var mpos := Vector3(tx, height_at(tx, 6.0) + 0.75, 6.0)
		var tube_body := _block(mpos, Vector3(0.4, 1.1, 0.4),
			Color(0.3, 0.3, 0.34), 2.0)
		tube_body.set_meta("hardness", 3)
		tube_body.set_meta("value", 200)
		tube_body.set_meta("mortar", mi)
		tube_body.rotation_degrees.z = tx * 4.0
		var tube_mi := tube_body.get_child(1) as MeshInstance3D
		tube_mi.mesh = tube
		tube_mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
		_register_rebuild(tube_body, mpos, Vector3(0.4, 1.1, 0.4),
			Color(0.3, 0.3, 0.34))
		firework_mortars.append({"pos": mpos,
			"tilt": tube_body.rotation.z, "alive": true})
	_sign("花火\n夜に電灯がつけば上がる\n筒を壊すと止まる",
		Vector3(-21.6, height_at(-21.6, 7.5) + 1.5, 7.5), 0.0, 0.55)
	fund_sign_labels = _sign(_fund_sign_text(),
		Vector3(-12.5, height_at(-12.5, 10.5) + 1.7, 10.5), 0.0, 0.45)
	firework_flash = OmniLight3D.new()
	firework_flash.light_energy = 0.0
	firework_flash.omni_range = 55.0
	firework_flash.shadow_enabled = false
	add_child(firework_flash)

func _fund_sign_text() -> String:
	if fund_lamps_built < FUND_LAMP_SPOTS.size():
		return "発展基金 ¥%d/%d\n輸出1個で¥500・街灯が増える" % [
			village_fund, FUND_LAMP_COST]
	if fund_houses_built < FUND_HOUSE_PLOTS.size():
		return "発展基金 ¥%d/%d\n輸出1個で¥500・新しい家が建つ" % [
			village_fund, FUND_HOUSE_COST]
	return "発展基金 ¥%d\n村は発展しきった！" % village_fund

func _fund_add(amount: int) -> void:
	# export takings (v0.140) go into the village fund; every
	# ¥3,000 the villagers put up another street lamp
	# (a real breakable, rebuildable lamp like the first six)
	village_fund += amount
	while village_fund >= FUND_LAMP_COST \
			and fund_lamps_built < FUND_LAMP_SPOTS.size():
		village_fund -= FUND_LAMP_COST
		_add_streetlamp(FUND_LAMP_SPOTS[fund_lamps_built])
		fund_lamps_built += 1
		_show_notice("発展基金で村に新しい街灯が立った！（%d本目）" \
			% streetlamps.size())
	# once every lamp spot is lit, a bigger fund builds a whole new
	# house on an empty plot and a new villager moves in (v0.071);
	# the house is the same breakable, burnable, rebuildable blocks
	while village_fund >= FUND_HOUSE_COST \
			and fund_lamps_built >= FUND_LAMP_SPOTS.size() \
			and fund_houses_built < FUND_HOUSE_PLOTS.size():
		village_fund -= FUND_HOUSE_COST
		var plot: Vector2 = FUND_HOUSE_PLOTS[fund_houses_built]
		_house(plot.x, plot.y, FUND_HOUSE_WALLS[fund_houses_built],
			FUND_HOUSE_ROOFS[fund_houses_built])
		_add_villager(plot + Vector2(0.0, 4.5),
			FUND_VILLAGER_SHIRTS[fund_houses_built])
		fund_houses_built += 1
		_show_notice("発展基金で新しい家が建った！住人%d人" % villagers.size())
	for label in fund_sign_labels:
		(label as Label3D).text = _fund_sign_text()

func _update_night_market(delta: float) -> void:
	if market_stalls.is_empty():
		return
	var night := 1.0 - day_factor(day_hour)
	var alive := 0
	for lamp in streetlamps:
		if bool(lamp.get("alive", true)):
			alive += 1
	var open_now := night > 0.5 and lamp_level > 0.45 and alive >= 3
	if open_now and not market_active:
		market_active = true
		_show_notice("夜の電灯がついて提灯が灯った。村人が集まってくる")
	elif not open_now and market_active:
		market_active = false
		_show_notice("電灯が消えて提灯も消えた…村人は家にこもる")
	if market_lantern_mat:
		market_lantern_mat.emission_energy_multiplier = \
			0.05 + (2.3 * lamp_level if market_active else 0.0)
func _mortars_alive() -> int:
	var n := 0
	for m in firework_mortars:
		if bool(m.get("alive", true)):
			n += 1
	return n

func _restore_mortar(mi: int) -> void:
	# a villager put the launch tube back: fireworks can resume
	if mi < 0 or mi >= firework_mortars.size():
		return
	firework_mortars[mi]["alive"] = true
	_show_notice("村人が花火の筒を建て直した")

func _launch_firework() -> void:
	# rockets leave from a surviving tube (v0.069); with every
	# tube smashed nothing launches, festival or not
	var alive: Array = []
	for m in firework_mortars:
		if bool(m.get("alive", true)):
			alive.append(m)
	if alive.is_empty():
		return
	var tube_pos: Vector3 = alive[rng.randi() % alive.size()]["pos"]
	var start := tube_pos + Vector3(0, 0.65, 0)
	var col: Color = FIREWORK_COLORS[fireworks_launched % FIREWORK_COLORS.size()]
	var mesh := SphereMesh.new()
	mesh.radius = 0.16
	mesh.height = 0.32
	mesh.radial_segments = 8
	mesh.rings = 5
	var mat := _mat()
	mat.albedo_color = col
	mat.emission_enabled = true
	mat.emission = col
	mat.emission_energy_multiplier = 3.0
	var node := MeshInstance3D.new()
	node.mesh = mesh
	node.material_override = mat
	node.position = start
	node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(node)
	firework_rockets.append({"node": node,
		"vel": Vector3(rng.randf_range(-1.2, 1.2), rng.randf_range(17.0, 21.0),
			rng.randf_range(-0.8, 0.8)),
		"t": 0.0, "fuse": rng.randf_range(1.35, 1.7), "color": col,
		"big": fireworks_launched % 5 == 4})
	fireworks_launched += 1
	_play_sfx("launch", 1.15 if start.y > 0.0 else 1.0)

func _burst_firework(pos: Vector3, col: Color, big: bool) -> void:
	fireworks_burst += 1
	_play_sfx("burst", 0.8 if big else 1.0)
	var count := 90 if big else 56
	var speed := 10.5 if big else 7.5
	var mesh := SphereMesh.new()
	mesh.radius = 0.21
	mesh.height = 0.42
	mesh.radial_segments = 6
	mesh.rings = 4
	var mat := _mat()
	mat.albedo_color = col
	mat.emission_enabled = true
	mat.emission = col
	mat.emission_energy_multiplier = 2.6
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	for i in count:
		# even-ish sphere of directions, slight random jitter
		var y := 1.0 - 2.0 * (float(i) + 0.5) / float(count)
		var r := sqrt(maxf(0.0, 1.0 - y * y))
		var th := float(i) * 2.39996
		var dir := Vector3(cos(th) * r, y, sin(th) * r)
		var node := MeshInstance3D.new()
		node.mesh = mesh
		node.material_override = mat
		node.position = pos
		node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(node)
		firework_sparks.append({"node": node,
			"vel": dir * speed * rng.randf_range(0.82, 1.05),
			"t": 0.0, "life": rng.randf_range(1.5, 2.3)})
	if firework_flash:
		firework_flash.position = pos
		firework_flash.light_color = col
		firework_flash.light_energy = 2.2
		firework_flash_t = 0.45

func _update_fireworks(delta: float) -> void:
	# fireworks (v0.067): rockets rise from the mortars behind
	# the pavilions while the lanterns are lit, burst into
	# sparks that arc out, slow, and fall under gravity. Closing
	# the lights going out stops new launches; airborne ones finish.
	if market_active:
		firework_timer -= delta
		if firework_timer <= 0.0:
			firework_timer = rng.randf_range(2.0, 3.6)
			_launch_firework()
	for i in range(firework_rockets.size() - 1, -1, -1):
		var rk: Dictionary = firework_rockets[i]
		rk["t"] = float(rk["t"]) + delta
		var vel: Vector3 = rk["vel"]
		vel.y -= 6.5 * delta
		rk["vel"] = vel
		var node: MeshInstance3D = rk["node"]
		node.position += vel * delta
		if float(rk["t"]) >= float(rk["fuse"]):
			_burst_firework(node.position, rk["color"], bool(rk["big"]))
			node.queue_free()
			firework_rockets.remove_at(i)
	for i in range(firework_sparks.size() - 1, -1, -1):
		var sp: Dictionary = firework_sparks[i]
		sp["t"] = float(sp["t"]) + delta
		var vel2: Vector3 = sp["vel"]
		vel2 *= maxf(0.0, 1.0 - 0.85 * delta)  # air drag
		vel2.y -= 4.2 * delta                  # sparks rain down
		sp["vel"] = vel2
		var node2: MeshInstance3D = sp["node"]
		node2.position += vel2 * delta
		var left := 1.0 - float(sp["t"]) / float(sp["life"])
		node2.scale = Vector3.ONE * clampf(left, 0.05, 1.0)
		if left <= 0.0:
			node2.queue_free()
			firework_sparks.remove_at(i)
	if firework_flash and firework_flash_t > 0.0:
		firework_flash_t -= delta
		firework_flash.light_energy = 2.2 * clampf(firework_flash_t / 0.45, 0.0, 1.0)

func _build_bag_view() -> void:
	# v0.092: the bag is held by its knot in your hand (hotbar slot
	# 1); the brown fill inside grows as rubble is sucked in, so
	# fullness reads at a glance
	var root := Node3D.new()
	bag_root = root
	root.position = Vector3(0.42, -0.48, -0.95)
	root.rotation_degrees = Vector3(10, -10, 6)
	root.scale = Vector3.ONE * 0.6
	camera.add_child(root)
	bag_body_mat = _mat()
	bag_body_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	bag_body_mat.emission_enabled = true
	bag_body_mat.emission_energy_multiplier = 0.12
	var body := MeshInstance3D.new()
	var bs := SphereMesh.new()
	bs.radius = 0.19
	bs.height = 0.38
	bs.radial_segments = 14
	bs.rings = 9
	body.mesh = bs
	body.material_override = bag_body_mat
	body.scale = Vector3(1.0, 1.18, 0.82)
	body.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	root.add_child(body)
	var knot := MeshInstance3D.new()
	var kc := CylinderMesh.new()
	kc.top_radius = 0.035
	kc.bottom_radius = 0.07
	kc.height = 0.14
	kc.radial_segments = 8
	knot.mesh = kc
	knot.material_override = bag_body_mat
	knot.position.y = 0.27
	knot.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	root.add_child(knot)
	bag_fill_view = MeshInstance3D.new()
	var fs := SphereMesh.new()
	fs.radius = 0.16
	fs.height = 0.32
	fs.radial_segments = 12
	fs.rings = 8
	bag_fill_view.mesh = fs
	var fmat := _mat()
	fmat.albedo_color = Color(0.45, 0.36, 0.27)
	fmat.roughness = 1.0
	bag_fill_view.material_override = fmat
	bag_fill_view.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	root.add_child(bag_fill_view)
	_build_hand(root, Vector3(0, 0.32, 0))
	_refresh_bag_view()

func _refresh_bag_view() -> void:
	if bag_body_mat:
		var colors := [Color(0.96, 0.97, 0.98, 0.5), Color(0.55, 0.75, 0.95, 0.8),
			Color(0.45, 0.75, 0.45, 0.95), Color(0.85, 0.35, 0.3, 0.95),
			Color(0.9, 0.9, 0.86, 0.95), Color(0.95, 0.55, 0.15, 0.95),
			Color(0.65, 0.4, 0.9, 0.95)]
		bag_body_mat.albedo_color = colors[bag_level]
		bag_body_mat.emission = colors[bag_level]
	if bag_fill_view:
		var cap: float = BAGS[bag_level]["cap"]
		var ratio := clampf(bag_kg / cap, 0.0, 1.0)
		# v0.092: even one spoonful (~1.6kg of 40kg) must show
		bag_fill_view.visible = ratio > 0.001
		var s := 0.56 + 0.44 * ratio
		bag_fill_view.scale = Vector3(s, s * (0.5 + 0.6 * ratio), s * 0.78)
		bag_fill_view.position.y = -0.14 + 0.1 * ratio
		if bag_root:
			# a heavy bag sags and tilts in your hand (v0.060)
			bag_root.position.y = -0.48 - 0.1 * ratio
			bag_root.rotation_degrees = Vector3(10, -10, 6 + 14.0 * ratio)

func _bag_mouth() -> Vector3:
	# where the carried bag's mouth is: front-right, waist height
	var fwd := Vector3(-sin(yaw), 0, -cos(yaw))
	var right := Vector3(cos(yaw), 0, -sin(yaw))
	return player.position + fwd * 0.45 + right * 0.35 \
		+ Vector3(0, 0.95, 0)

func _release_sucked_pieces() -> void:
	# pieces mid-suction get their physics back (bag full / riding)
	for piece in fragments:
		if is_instance_valid(piece) and piece.has_meta("sucking"):
			piece.remove_meta("sucking")
			piece.gravity_scale = 1.0
			piece.collision_mask = 3

func _update_rubble_bag(delta: float) -> void:
	# The bag sits in the hotbar, so landed pieces within its reach
	# are sucked into the bag mouth and swallowed; a full bag pulls
	# nothing, so the rest stays piled where it fell. v0.092: once a
	# piece is in reach it homes in for certain (no gravity, no
	# ground friction to fight) - the old gentle velocity lerp plus
	# a 2.4 m reach meant a normal dig 2.6 m ahead never filled it.
	if bag_popup_timer > 0.0:
		bag_popup_timer -= delta
		if bag_popup_timer <= 0.0 and bag_popup_label:
			bag_popup_label.visible = false
			bag_popup_kg = 0.0
	if riding_dozer or riding_tank or riding_airship or player == null:
		_release_sucked_pieces()
		return
	var bag: Dictionary = BAGS[bag_level]
	var cap: float = bag["cap"]
	if bag_kg >= cap - 0.01:
		_release_sucked_pieces()
		return
	var mouth := _bag_mouth()
	var reach: float = bag["range"]
	var speed: float = bag["speed"]
	var now := Engine.get_physics_frames()
	for piece in fragments.duplicate():
		if not is_instance_valid(piece) or not piece.has_meta("rubble_kg"):
			continue
		# let fresh fracture fly and land before the bag grabs it
		if now - int(piece.get_meta("rubble_born_frame", 0)) < 27:
			continue
		if piece.has_meta("robot_claim"):
			continue  # v0.161: the robot is fetching this one
		var to_mouth: Vector3 = mouth - piece.global_position
		var dist := to_mouth.length()
		if dist > reach:
			continue
		var kg: float = piece.get_meta("rubble_kg")
		if dist < 0.85:
			# v0.160: a piece bigger than the space left is split -
			# what fits goes in, the rest stays as a smaller piece.
			# Skipping it left the bag stuck just under cap forever
			# (never "full", guide never fired) in real play.
			var take_kg: float = minf(kg, cap - bag_kg)
			if take_kg <= 0.01:
				continue
			var split_piece := take_kg < kg - 0.001
			var yen_total := int(piece.get_meta("rubble_yen", 1))
			var yen := yen_total
			if take_kg < kg - 0.001:
				yen = int(round(float(yen_total) * take_kg / kg))
				var left_kg := kg - take_kg
				piece.set_meta("rubble_kg", left_kg)
				piece.set_meta("rubble_yen", maxi(0, yen_total - yen))
				piece.scale *= pow(left_kg / kg, 1.0 / 3.0)
				piece.remove_meta("sucking")
				piece.gravity_scale = 1.0
				piece.collision_mask = 1
				piece.linear_velocity = (piece.global_position - mouth) \
					.normalized() * 1.2 + Vector3.UP * 0.8
			bag_kg += take_kg
			kg = take_kg
			bag_value += yen
			var mat_name: String = piece.get_meta("rubble_material", "石")
			var entry: Dictionary = bag_contents.get(mat_name,
				{"kg": 0.0, "yen": 0})
			entry["kg"] = float(entry["kg"]) + kg
			entry["yen"] = int(entry["yen"]) + yen
			bag_contents[mat_name] = entry
			rubble_collected += 1
			if not split_piece:
				fragments.erase(piece)
				piece.queue_free()
			_refresh_bag_view()
			bag_popup_kg += kg
			bag_popup_timer = 1.4
			if bag_popup_label:
				bag_popup_label.text = "+%.1fkg 袋へ（%.1f/%.0fkg）" % \
					[bag_popup_kg, bag_kg, cap]
				bag_popup_label.visible = true
			if bag_kg >= cap - 0.01:
				_show_notice("袋がいっぱい！（%.1fkg・今売れば¥%d）村の瓦礫買取所でVを押して売ろう"
					% [bag_kg, _bag_payout()])
			_update_hud()
		else:
			piece.freeze = false
			piece.sleeping = false
			if not piece.has_meta("sucking"):
				piece.set_meta("sucking", true)
				piece.gravity_scale = 0.0
				piece.collision_mask = 0
			var pull_speed := speed * (1.7 - dist / reach)
			piece.linear_velocity = to_mouth.normalized() * pull_speed
			piece.angular_velocity *= 0.85

func _market_mult(mat_name: String) -> float:
	# each material drifts on its own phase: 0.75x .. 1.25x base price
	var idx := RUBBLE_MATERIALS.find(mat_name)
	return 1.0 + 0.25 * sin(market_phase + float(maxi(idx, 0)) * 1.7)

func _market_best() -> Dictionary:
	# v0.062: which material is dearest now, and which peaks next
	var best_name := ""
	var best_mult := 0.0
	var next_name := ""
	var next_secs := 1e9
	for i in RUBBLE_MATERIALS.size():
		var mat_name: String = RUBBLE_MATERIALS[i]
		var mult := _market_mult(mat_name)
		if mult > best_mult:
			best_mult = mult
			best_name = mat_name
		var to_peak := fposmod(PI / 2.0 - (market_phase + float(i) * 1.7), TAU)
		var secs := to_peak / (TAU / 240.0)
		if secs > 3.0 and secs < next_secs:
			next_secs = secs
			next_name = mat_name
	return {"best": best_name, "mult": best_mult,
		"next": next_name, "next_secs": next_secs}

func _market_sign_text() -> String:
	var info := _market_best()
	var parts: Array = []
	for mat_name in RUBBLE_MATERIALS:
		var mult := _market_mult(mat_name)
		var arrow := "↑" if mult > 1.05 else ("↓" if mult < 0.95 else "→")
		parts.append("%s%.2f倍%s" % [mat_name, mult, arrow])
	var tail := ""
	if float(info["mult"]) >= 1.15:
		tail = "高値：%s！狙って掘って売ろう" % info["best"]
	else:
		var secs := int(info["next_secs"])
		tail = "次の高値：%s（約%d分%02d秒後）" % [info["next"], secs / 60, secs % 60]
	return "瓦礫買取所 V：売る／空なら袋を買う\n今日の相場 %s %s\n%s %s\n%s" % [
		parts[0], parts[1], parts[2], parts[3], tail]

func _update_market_sign(delta: float) -> void:
	market_sign_timer -= delta
	if market_sign_timer > 0.0:
		return
	market_sign_timer = 1.0
	var text := _market_sign_text()
	for label in market_sign_labels:
		if is_instance_valid(label):
			label.text = text
	var info := _market_best()
	if float(info["mult"]) >= 1.18:
		if market_rumor_material != String(info["best"]):
			market_rumor_material = String(info["best"])
			_show_notice("村の噂：%sが高値（%.2f倍）！掘り時・売り時" % [
				info["best"], info["mult"]])
	elif float(info["mult"]) < 1.10:
		market_rumor_material = ""

func _bag_payout() -> int:
	if bag_contents.is_empty():
		return bag_value
	var total := 0
	for mat_name in bag_contents:
		total += int(round(float(bag_contents[mat_name]["yen"])
			* _market_mult(mat_name)))
	return total

func _bag_breakdown_text() -> String:
	# "土12↑ 木3→" (kg, arrow is market) - arrow is today's market for that material
	var parts: Array = []
	for mat_name in RUBBLE_MATERIALS:
		if bag_contents.has(mat_name):
			var mult := _market_mult(mat_name)
			var arrow := "↑" if mult > 1.05 else ("↓" if mult < 0.95 else "→")
			parts.append("%s%.0f%s" % [mat_name,
				float(bag_contents[mat_name]["kg"]), arrow])
	return " ".join(parts)

func _bag_load_factor() -> float:
	# v0.060: rubble has real weight. A full found plastic bag slows
	# walking by 35%; bigger bags carry the same fill ratio lighter
	# (wheels / suction), so upgrading also buys back your speed.
	var bag: Dictionary = BAGS[bag_level]
	var ratio := clampf(bag_kg / float(bag["cap"]), 0.0, 1.0)
	return 1.0 - float(bag["load"]) * ratio

func _clear_bag() -> void:
	bag_kg = 0.0
	bag_value = 0
	bag_contents.clear()

func _use_bag() -> void:
	if riding_dozer or riding_tank or player == null:
		return
	var near := Vector2(player.position.x, player.position.z) \
		.distance_to(RUBBLE_SHOP_POS) < 5.0
	var bag: Dictionary = BAGS[bag_level]
	if not near:
		_show_notice("%s %.0f/%.0fkg（今売れば¥%d %s）。壊した破片は近づくと吸い込まれる。売るのは村の瓦礫買取所でV"
			% [bag["name"], bag_kg, bag["cap"], _bag_payout(),
			_bag_breakdown_text()])
		return
	if bag_kg > 0.05:
		var payout := _bag_payout()
		var breakdown := _bag_breakdown_text()
		money += payout
		rubble_sold_yen += payout
		_show_notice("瓦礫%.0fkg（%s）を売って¥%d！袋は空になった"
			% [bag_kg, breakdown, payout])
		_clear_bag()
		_refresh_bag_view()
	elif bag_level + 1 < BAGS.size():
		var next_bag: Dictionary = BAGS[bag_level + 1]
		if money < int(next_bag["cost"]):
			_show_notice("次の袋「%s」は¥%d（容量%.0fkg・吸引%.1fm）。あと¥%d、瓦礫を売って稼ごう"
				% [next_bag["name"], next_bag["cost"], next_bag["cap"],
				next_bag["range"], int(next_bag["cost"]) - money])
		else:
			money -= int(next_bag["cost"])
			bag_level += 1
			_refresh_bag_view()
			_show_notice("「%s」を買った！容量%.0fkg・吸引範囲%.1fm"
				% [next_bag["name"], next_bag["cap"], next_bag["range"]])
	else:
		_show_notice("袋は最高級「%s」。瓦礫を詰めて売ろう" % bag["name"])
	_update_hud()


# ---------- helper robot (v0.161, user proposal + price plan) ----------
# Mid-game partner bought at the buy-back yard for ¥12,000. It
# drives on its tracks to nearby rubble, picks pieces into its
# 600 kg hopper with its arm, hauls a full load back to the yard
# dock, dumps and sells it (money + popup), charges there, then
# goes out again. Modes collect / follow / wait cycle from a
# context button that only shows beside it. A soil-only load
# pays ~¥1,200, so about ten trips to break even; it is slower
# than the player on foot and does not replace the early bag
# trips. It steers around walls, steep steps, holes and water
# with simple heading tries - no pathfinding, no wall clipping
# through buildings, no sinking in the pond or sea.
func _robot_mode_jp() -> String:
	match robot_mode:
		"follow": return "ついてくる"
		"wait": return "待つ"
		_: return "集める"

func _robot_state_jp() -> String:
	match robot_state:
		"display": return "販売中"
		"seek": return "瓦礫を探し中"
		"pickup": return "拾い中"
		"to_yard": return "買取所へ運搬中"
		"dumping": return "売却中"
		"charging": return "充電中"
		"follow": return "ついてくる"
		"wait": return "待機中"
		"idle": return "待機中"
		"dead": return "電池切れ"
		_: return robot_state

func _refresh_robot_label() -> void:
	if robot_label == null:
		return
	if not robot_owned:
		robot_label.text = "お手伝いロボット ¥12,000\n容量600kg・集めて売ってくる"
	else:
		robot_label.text = "ロボット%s %s %.0f/%.0fkg\n電池%d%%・%s" % [
			"ドローン型" if robot_level >= 2 else ("改良型" if robot_level >= 1 else ""),
			_robot_mode_jp(), robot_kg, _robot_cap(),
			int(round(robot_battery)), _robot_state_jp()]

func _build_robot() -> void:
	var home := ROBOT_HOME
	var gy := height_at(home.x, home.y)
	# charging dock: pad with orange edge stripes, charger post
	# with a plug, and the price board. This is a real purchasable
	# machine, so its name/price text is allowed (v0.140 rule).
	_static_box(Vector3(home.x, gy + 0.05, home.y),
		Vector3(2.1, 0.1, 2.5), Color(0.32, 0.34, 0.38))
	var unit := BoxMesh.new()
	unit.size = Vector3.ONE
	for side in [-1.0, 1.0]:
		_part(self, unit, Vector3(home.x + side * 0.98, gy + 0.11, home.y),
			Color(0.95, 0.55, 0.12), Vector3(0.12, 0.03, 2.5))
	var post := Vector2(home.x - 1.35, home.y - 0.85)
	var pgy := height_at(post.x, post.y)
	_static_box(Vector3(post.x, pgy + 0.55, post.y),
		Vector3(0.16, 1.1, 0.16), Color(0.35, 0.37, 0.4))
	_static_box(Vector3(post.x, pgy + 1.25, post.y),
		Vector3(0.55, 0.5, 0.3), Color(0.12, 0.45, 0.42))
	_part(self, unit, Vector3(post.x + 0.12, pgy + 1.25, post.y + 0.18),
		Color(0.2, 0.95, 0.55), Vector3(0.1, 0.1, 0.04))
	var cable := _part(self, unit,
		Vector3(post.x + 0.55, pgy + 0.75, post.y + 0.45),
		Color(0.12, 0.12, 0.14), Vector3(0.07, 0.07, 1.35))
	cable.rotation = Vector3(0.65, -0.7, 0.0)
	var sign_at := Vector2(home.x + 0.15, home.y - 1.8)
	var sgy := height_at(sign_at.x, sign_at.y)
	for side in [-1.0, 1.0]:
		_static_box(Vector3(sign_at.x + side * 1.05, sgy + 0.7, sign_at.y),
			Vector3(0.12, 1.4, 0.12), Color(0.4, 0.3, 0.2))
	_static_box(Vector3(sign_at.x, sgy + 1.55, sign_at.y),
		Vector3(2.5, 1.1, 0.1), Color(0.1, 0.4, 0.38))
	_sign("お手伝いロボット ¥12,000\n容量600kg・集めて売ってくる\n改良¥9,000→1200kg・太陽光",
		Vector3(sign_at.x, sgy + 1.55, sign_at.y + 0.06), 0.0, 0.42)
	# the machine itself: tracked base, cream torso with a face
	# screen, arms with claws, suction funnel at the front (-z)
	# and an open hopper at the rear where collected rubble piles
	# up where you can see it. Front is -z like the vehicles.
	robot = Node3D.new()
	robot.position = Vector3(home.x, gy + 0.12, home.y)
	robot_yaw = -PI / 2.0  # face east, toward arriving players
	robot.rotation.y = robot_yaw
	add_child(robot)
	robot_body = Node3D.new()
	robot.add_child(robot_body)
	var cream := Color(0.93, 0.9, 0.82)
	var orange := Color(0.95, 0.55, 0.12)
	var teal := Color(0.12, 0.5, 0.47)
	var dark := Color(0.16, 0.17, 0.2)
	var steel := Color(0.58, 0.6, 0.64)
	var wheel_mesh := CylinderMesh.new()
	wheel_mesh.top_radius = 0.5
	wheel_mesh.bottom_radius = 0.5
	wheel_mesh.height = 1.0
	wheel_mesh.radial_segments = 14
	for side in [-1.0, 1.0]:
		# track belt + tread pads + road wheels with hubs
		_part(robot_body, unit, Vector3(side * 0.47, 0.24, 0.0),
			dark, Vector3(0.34, 0.44, 1.55))
		for i in 6:
			_part(robot_body, unit,
				Vector3(side * 0.47, 0.475, -0.65 + float(i) * 0.26),
				Color(0.3, 0.31, 0.34), Vector3(0.38, 0.05, 0.18))
		for i in 3:
			var w := _part(robot_body, wheel_mesh,
				Vector3(side * 0.66, 0.24, -0.52 + float(i) * 0.52),
				steel, Vector3(0.42, 0.1, 0.42))
			w.rotation.z = PI / 2.0
			robot_wheels.append(w)
			var hub := _part(robot_body, wheel_mesh,
				Vector3(side * 0.72, 0.24, -0.52 + float(i) * 0.52),
				orange, Vector3(0.16, 0.06, 0.16))
			hub.rotation.z = PI / 2.0
			robot_wheels.append(hub)
		_part(robot_body, unit, Vector3(side * 0.47, 0.52, 0.0),
			teal, Vector3(0.42, 0.1, 1.6))
	# chassis + belly plate
	_part(robot_body, unit, Vector3(0, 0.62, 0.0),
		teal.darkened(0.12), Vector3(1.02, 0.24, 1.42))
	_part(robot_body, unit, Vector3(0, 0.5, -0.62),
		dark, Vector3(0.8, 0.16, 0.2))
	# suction funnel low at the front: tapered cone, torus rim,
	# dark throat so it reads as an intake, not a solid disc
	var funnel_mesh := CylinderMesh.new()
	funnel_mesh.top_radius = 0.16
	funnel_mesh.bottom_radius = 0.34
	funnel_mesh.height = 0.38
	funnel_mesh.radial_segments = 14
	var funnel := _part(robot_body, funnel_mesh, Vector3(0, 0.34, -0.82),
		dark)
	funnel.rotation.x = -PI / 2.0
	var rim_mesh := TorusMesh.new()
	rim_mesh.inner_radius = 0.27
	rim_mesh.outer_radius = 0.37
	rim_mesh.rings = 14
	rim_mesh.ring_segments = 8
	var rim := _part(robot_body, rim_mesh, Vector3(0, 0.34, -1.0),
		orange)
	_part(robot_body, wheel_mesh, Vector3(0, 0.34, -0.99),
		Color(0.05, 0.06, 0.08), Vector3(0.5, 0.04, 0.5)).rotation.x = PI / 2.0
	# torso with face screen, glowing eyes, mouth line, vents
	_part(robot_body, unit, Vector3(0, 1.08, -0.34),
		cream, Vector3(0.82, 0.68, 0.58))
	_part(robot_body, unit, Vector3(0, 0.82, -0.34),
		orange, Vector3(0.86, 0.14, 0.62))
	robot_head = Node3D.new()
	robot_head.position = Vector3(0, 1.16, -0.34)
	robot_body.add_child(robot_head)
	_part(robot_head, unit, Vector3(0, 0.02, -0.3),
		Color(0.08, 0.12, 0.18), Vector3(0.64, 0.44, 0.06))
	robot_eye_mat = _mat()
	robot_eye_mat.albedo_color = Color(0.35, 0.95, 1.0)
	robot_eye_mat.emission_enabled = true
	robot_eye_mat.emission = Color(0.35, 0.95, 1.0)
	robot_eye_mat.emission_energy_multiplier = 1.8
	for side in [-1.0, 1.0]:
		var eye := MeshInstance3D.new()
		eye.mesh = unit
		eye.position = Vector3(side * 0.16, 0.08, -0.345)
		eye.scale = Vector3(0.11, 0.16, 0.03)
		eye.material_override = robot_eye_mat
		eye.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		robot_head.add_child(eye)
		robot_eyes.append(eye)
		_part(robot_head, unit, Vector3(side * 0.45, 0.02, -0.1),
			teal, Vector3(0.08, 0.3, 0.3))  # ear pods
	_part(robot_head, unit, Vector3(0, -0.13, -0.345),
		Color(0.35, 0.95, 1.0), Vector3(0.24, 0.035, 0.03))
	# antenna with state lamp
	var ant := _part(robot_head, wheel_mesh, Vector3(0.24, 0.48, 0.05),
		steel, Vector3(0.045, 0.42, 0.045))
	ant.rotation.z = -0.18
	robot_lamp_mat = _mat()
	robot_lamp_mat.albedo_color = Color(1.0, 0.7, 0.2)
	robot_lamp_mat.emission_enabled = true
	robot_lamp_mat.emission = Color(1.0, 0.7, 0.2)
	robot_lamp_mat.emission_energy_multiplier = 1.6
	var lamp_mesh := SphereMesh.new()
	lamp_mesh.radius = 0.09
	lamp_mesh.height = 0.18
	lamp_mesh.radial_segments = 10
	lamp_mesh.rings = 6
	var lamp := MeshInstance3D.new()
	lamp.mesh = lamp_mesh
	lamp.position = Vector3(0.32, 0.72, 0.05)
	lamp.material_override = robot_lamp_mat
	lamp.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	robot_head.add_child(lamp)
	# chest vents + battery gauge bars on the right flank
	for i in 3:
		_part(robot_body, unit, Vector3(-0.24 + float(i) * 0.24, 0.95, -0.645),
			dark, Vector3(0.14, 0.05, 0.03))
	for i in 4:
		var bar := MeshInstance3D.new()
		bar.mesh = unit
		bar.position = Vector3(0.53, 0.78 + float(i) * 0.17, -0.34)
		bar.scale = Vector3(0.04, 0.12, 0.34)
		var bm := _mat()
		bm.albedo_color = Color(0.25, 0.9, 0.4)
		bm.emission_enabled = true
		bm.emission = Color(0.25, 0.9, 0.4)
		bm.emission_energy_multiplier = 1.2
		bar.material_override = bm
		bar.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		robot_body.add_child(bar)
		robot_batt_bars.append(bar)
	# arms: shoulder pivots, upper arm, forearm, two-prong claw.
	# The right arm does the picking and visibly reaches pieces.
	for side in [-1.0, 1.0]:
		var shoulder := Node3D.new()
		shoulder.position = Vector3(side * 0.5, 1.28, -0.34)
		robot_body.add_child(shoulder)
		var ball := _part(shoulder, lamp_mesh, Vector3.ZERO,
			orange, Vector3(1.5, 1.5, 1.5))
		ball.scale = Vector3.ONE * 1.5
		_part(shoulder, unit, Vector3(side * 0.07, -0.26, 0.0),
			cream, Vector3(0.17, 0.52, 0.2))
		_part(shoulder, unit, Vector3(side * 0.09, -0.55, -0.1),
			teal, Vector3(0.15, 0.42, 0.17)).rotation.x = 0.5
		for prong in [-1.0, 1.0]:
			var claw := _part(shoulder, unit,
				Vector3(side * 0.09 + prong * 0.07, -0.78, -0.3),
				steel, Vector3(0.05, 0.3, 0.07))
			claw.rotation.x = 0.9
		if side > 0.0:
			robot_arm_r = shoulder
		else:
			robot_arm_l = shoulder
	# open hopper at the rear; rubble heap inside grows with load
	robot_hopper = Node3D.new()
	robot_hopper.position = Vector3(0, 0.74, 0.42)
	robot_body.add_child(robot_hopper)
	_part(robot_hopper, unit, Vector3(0, 0.0, 0.0),
		orange.darkened(0.1), Vector3(0.98, 0.1, 0.85))
	_part(robot_hopper, unit, Vector3(0, 0.24, 0.4),
		orange, Vector3(0.98, 0.52, 0.08))
	_part(robot_hopper, unit, Vector3(0, 0.24, -0.4),
		orange, Vector3(0.98, 0.52, 0.08))
	for side in [-1.0, 1.0]:
		_part(robot_hopper, unit, Vector3(side * 0.47, 0.24, 0.0),
			orange, Vector3(0.08, 0.52, 0.85))
		_part(robot_hopper, unit, Vector3(side * 0.47, 0.52, 0.0),
			teal, Vector3(0.12, 0.07, 0.9))
	robot_heap = Node3D.new()
	robot_heap.position = Vector3(0, 0.14, 0)
	robot_hopper.add_child(robot_heap)
	var heap_cols := [Color(0.52, 0.42, 0.3), Color(0.6, 0.55, 0.48),
		Color(0.45, 0.36, 0.26), Color(0.55, 0.48, 0.4)]
	for i in 9:
		var chunk := _part(robot_heap, unit,
			Vector3(-0.3 + float(i % 3) * 0.3, 0.1 + float(i / 3) * 0.13,
				-0.24 + float((i * 7) % 3) * 0.24),
			heap_cols[i % heap_cols.size()],
			Vector3(0.3, 0.2, 0.3))
		chunk.rotation = Vector3(0.3 * float(i % 3), 0.7 * float(i), 0.2)
	robot_heap.visible = false
	# v0.168 upgrade parts (hidden until bought): side hopper
	# boxes widen the bin, a taller rear wall holds the bigger
	# heap, and a tilted solar panel on posts shades it. They
	# ride on the hopper so the dump tilt carries them too.
	robot_up_parts = Node3D.new()
	robot_hopper.add_child(robot_up_parts)
	for side in [-1.0, 1.0]:
		_part(robot_up_parts, unit, Vector3(side * 0.62, 0.24, 0.0),
			teal, Vector3(0.22, 0.52, 0.85))
		_part(robot_up_parts, unit, Vector3(side * 0.62, 0.52, 0.0),
			orange, Vector3(0.26, 0.07, 0.9))
		_part(robot_up_parts, unit, Vector3(side * 0.55, 0.78, 0.3),
			steel, Vector3(0.07, 0.62, 0.07))
	_part(robot_up_parts, unit, Vector3(0, 0.62, 0.44),
		orange.darkened(0.05), Vector3(1.46, 0.34, 0.08))
	var panel := Node3D.new()
	panel.position = Vector3(0, 1.12, 0.18)
	panel.rotation.x = -0.38
	robot_up_parts.add_child(panel)
	_part(panel, unit, Vector3.ZERO, Color(0.08, 0.16, 0.42),
		Vector3(1.3, 0.05, 0.78))
	for gx in [-0.43, 0.0, 0.43]:
		_part(panel, unit, Vector3(gx, 0.035, 0.0),
			Color(0.45, 0.65, 0.95), Vector3(0.03, 0.02, 0.74))
	_part(panel, unit, Vector3(0, 0.035, 0.0),
		Color(0.45, 0.65, 0.95), Vector3(1.26, 0.02, 0.03))
	robot_up_parts.visible = robot_level >= 1
	# v0.173 drone parts (hidden until bought): four diagonal
	# rotor arms with guard rings and two-blade rotors, plus a
	# belly winch cable + claw that only shows while picking.
	robot_drone_parts = Node3D.new()
	robot_body.add_child(robot_drone_parts)
	var ring_mesh := TorusMesh.new()
	ring_mesh.inner_radius = 0.42
	ring_mesh.outer_radius = 0.5
	ring_mesh.rings = 18
	ring_mesh.ring_segments = 6
	for sx in [-1.0, 1.0]:
		for sz in [-1.0, 1.0]:
			var arm := _part(robot_drone_parts, unit,
				Vector3(sx * 0.62, 1.52, sz * 0.5 - 0.05), teal,
				Vector3(0.85, 0.09, 0.13))
			arm.rotation.y = -sx * sz * 0.62
			var pod_at := Vector3(sx * 0.98, 1.58, sz * 0.78 - 0.05)
			_part(robot_drone_parts, wheel_mesh, pod_at, dark,
				Vector3(0.22, 0.18, 0.22))
			var ring := _part(robot_drone_parts, ring_mesh, pod_at, orange)
			ring.rotation.x = PI / 2.0
			var rotor := Node3D.new()
			rotor.position = pod_at + Vector3(0, 0.13, 0)
			robot_drone_parts.add_child(rotor)
			_part(rotor, unit, Vector3.ZERO, Color(0.2, 0.22, 0.26),
				Vector3(0.92, 0.025, 0.11))
			_part(rotor, unit, Vector3.ZERO, Color(0.2, 0.22, 0.26),
				Vector3(0.11, 0.025, 0.92))
			_part(rotor, wheel_mesh, Vector3.ZERO, orange,
				Vector3(0.14, 0.09, 0.14))
			robot_rotors.append(rotor)
	robot_drone_parts.visible = robot_level >= 2
	var cable_mesh := CylinderMesh.new()
	cable_mesh.top_radius = 0.022
	cable_mesh.bottom_radius = 0.022
	cable_mesh.height = 1.0
	cable_mesh.radial_segments = 6
	robot_cable = MeshInstance3D.new()
	robot_cable.mesh = cable_mesh
	robot_cable.material_override = _mat()
	(robot_cable.material_override as StandardMaterial3D).albedo_color = dark
	robot_cable.visible = false
	robot.add_child(robot_cable)
	robot_claw = MeshInstance3D.new()
	robot_claw.mesh = unit
	robot_claw.scale = Vector3(0.3, 0.1, 0.3)
	robot_claw.material_override = _mat()
	(robot_claw.material_override as StandardMaterial3D).albedo_color = orange
	robot_claw.visible = false
	robot.add_child(robot_claw)
	# overhead status: capacity / current load / battery / mode
	robot_label = Label3D.new()
	robot_label.font_size = 96
	robot_label.pixel_size = 0.0019
	robot_label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	robot_label.no_depth_test = true
	robot_label.modulate = Color(1.0, 0.95, 0.75)
	robot_label.outline_size = 16
	robot_label.outline_modulate = Color(0.08, 0.1, 0.08)
	robot_label.position = Vector3(0, 2.15, 0)
	if jp_font:
		robot_label.font = jp_font
	robot.add_child(robot_label)
	_refresh_robot_label()
	_pose_robot(0.0)

func _robot_payout() -> int:
	var total := 0
	for mat_name in robot_contents:
		total += int(round(float(robot_contents[mat_name]["yen"])
			* _market_mult(mat_name)))
	return total

func _robot_release_claim() -> void:
	if robot_target != null and is_instance_valid(robot_target) \
			and robot_target.has_meta("robot_claim"):
		robot_target.remove_meta("robot_claim")
	robot_target = null

func _robot_cap() -> float:
	return ROBOT_CAP2 if robot_level >= 1 else ROBOT_CAP

func _robot_drain_mult() -> float:
	# v0.168 solar panel: driving/pickup drain is halved
	return 0.5 if robot_level >= 1 else 1.0

func _buy_robot_upgrade() -> void:
	if not robot_owned or robot_level >= 2 or robot == null \
			or player == null:
		return
	if player.position.distance_to(robot.position) > 4.5:
		_show_notice("ロボット改良はロボットのそばで買える（大型ホッパー¥9,000／ドローン化¥16,000）")
		return
	if robot_level == 0:
		if money < ROBOT_UP_COST:
			_show_notice("ロボット改良は¥9,000（大型ホッパー1200kg＋太陽光で電池長持ち）。あと¥%d"
				% (ROBOT_UP_COST - money))
			return
		money -= ROBOT_UP_COST
		robot_level = 1
		if robot_up_parts:
			robot_up_parts.visible = true
		_show_notice("ロボット改良完了！大型ホッパーで容量1200kg、太陽光パネルで電池の減りが半分")
	else:
		if money < ROBOT_DRONE_COST:
			_show_notice("ドローン化は¥16,000（ローターで飛んで壁・水・屋根の瓦礫も回収、電池の減りは速い）。あと¥%d"
				% (ROBOT_DRONE_COST - money))
			return
		money -= ROBOT_DRONE_COST
		robot_level = 2
		if robot_drone_parts:
			robot_drone_parts.visible = true
		_show_notice("ドローン化完了！空を飛んで壁や池を越え、ケーブルで瓦礫を吊り上げる。電池の減りは速いので充電はこまめに")
	_refresh_robot_label()
	_update_hud()
	_update_context_buttons()

func _buy_robot() -> void:
	if robot_owned or robot == null or player == null:
		return
	if player.position.distance_to(robot.position) > 4.5:
		_show_notice("お手伝いロボットは瓦礫買取所の横にいる（¥12,000・容量600kg）")
		return
	if money < ROBOT_COST:
		_show_notice("お手伝いロボットは¥12,000（容量600kg・自動で集めて売る）。あと¥%d、瓦礫を売って稼ごう"
			% (ROBOT_COST - money))
		return
	money -= ROBOT_COST
	robot_owned = true
	robot_mode = "collect"
	robot_state = "seek"
	robot_battery = 100.0
	_show_notice("お手伝いロボットを買った！近くの瓦礫を集めて、満杯で買取所へ売りに行く。そばのボタンで「集める／ついてくる／待つ」切替")
	_refresh_robot_label()
	_update_hud()
	_update_context_buttons()

func _cycle_robot_mode() -> void:
	if not robot_owned:
		return
	robot_mode = "follow" if robot_mode == "collect" \
		else ("wait" if robot_mode == "follow" else "collect")
	if robot_mode != "collect":
		_robot_release_claim()
	if robot_state in ["seek", "idle", "follow", "wait"]:
		robot_state = "seek" if robot_mode == "collect" else robot_mode
	var desc := "近くの瓦礫を集めて満杯で売りに行く" if robot_mode == "collect" \
		else ("プレイヤーの後をついてくる" if robot_mode == "follow"
		else "その場で待つ")
	_show_notice("ロボット指示：%s（%s）" % [_robot_mode_jp(), desc])
	_refresh_robot_label()
	_update_context_buttons()

func _robot_ground_ok(p: Vector2) -> bool:
	var h := height_at(p.x, p.y)
	if h < SEA_Y + 0.1 and p.length() > 50.0:
		return false  # sea bed: it does not swim
	return not _in_water(Vector3(p.x, h + 0.1, p.y))

func _robot_blocked(dir: Vector2) -> bool:
	# wall / building / tree trunk ahead at body height. Terrain
	# slope is judged separately, so the rays sit above the pad.
	var space := get_world_3d().direct_space_state
	for spec in [[0.38, 0.95], [0.85, 1.3]]:
		var from := robot.position + Vector3(0, float(spec[0]), 0)
		var query := PhysicsRayQueryParameters3D.create(from,
			from + Vector3(dir.x, 0, dir.y) * float(spec[1]))
		query.collision_mask = 3  # blocks + terrain, not rubble (layer 4)
		if player != null:
			query.exclude = [player.get_rid()]
		if space.intersect_ray(query):
			return true
	return false

func _robot_is_drone() -> bool:
	return robot_level >= 2

func _robot_land(delta: float) -> void:
	# drone settles onto the ground to dump / charge / wait
	if not _robot_is_drone():
		return
	var ground_y := height_at(robot.position.x, robot.position.z) + 0.12
	robot.position.y = move_toward(robot.position.y, ground_y, delta * 2.2)

func _robot_drive(delta: float, target: Vector2,
		arrive := 0.6, speed_scale := 1.0) -> bool:
	# Drive on the ground toward target, trying detour headings
	# around walls, steep steps, hole edges and water. Returns
	# true once within arrive metres. Never floats or sinks:
	# y always settles on height_at.
	var p2 := Vector2(robot.position.x, robot.position.z)
	var to := target - p2
	var dist := to.length()
	if dist < arrive:
		robot_speed_now = 0.0
		return true
	if _robot_is_drone():
		# v0.173 flight: straight line at cruise height, over
		# walls, holes and water; faster, thirstier battery
		var fdir := to / dist
		var ffill := clampf(robot_kg / _robot_cap(), 0.0, 1.0)
		var fspeed := (4.4 - 0.9 * ffill) * speed_scale
		if dist < 2.5:
			fspeed *= clampf(dist / 2.5, 0.35, 1.0)
		var fstep := minf(fspeed * delta, dist)
		robot.position.x += fdir.x * fstep
		robot.position.z += fdir.y * fstep
		var cruise := maxf(height_at(robot.position.x,
			robot.position.z) + 3.6, SEA_Y + 3.2)
		robot.position.y = move_toward(robot.position.y, cruise,
			delta * 2.6)
		robot_yaw = lerp_angle(robot_yaw, atan2(-fdir.x, -fdir.y),
			clampf(delta * 3.2, 0.0, 1.0))
		robot.rotation.y = robot_yaw
		robot_speed_now = fspeed
		robot_stuck_t = 0.0
		robot_battery = maxf(0.0, robot_battery
			- delta * 0.85 * _robot_drain_mult())
		return dist - fstep < arrive
	var dir := to / dist
	var cur_h := height_at(p2.x, p2.y)
	var flip := 1.0 if int(robot_stuck_t / 2.0) % 2 == 0 else -1.0
	var chosen := dir
	var chosen_ang := 0.0
	var found := false
	for ang in [0.0, 0.6, -0.6, 1.2, -1.2, 1.9, -1.9, 2.6, -2.6]:
		var cand := dir.rotated(float(ang) * flip)
		var ahead := p2 + cand * 1.05
		if not _robot_ground_ok(ahead):
			continue
		var ah := height_at(ahead.x, ahead.y)
		if ah - cur_h > 0.55:
			continue  # step / bank too tall for tracks
		if cur_h - ah > 0.95:
			continue  # hole or cliff edge: stop, do not drop in
		if _robot_blocked(cand):
			continue
		chosen = cand
		chosen_ang = float(ang)
		found = true
		break
	if not found:
		robot_speed_now = 0.0
		robot_stuck_t += delta
		return false
	robot_stuck_t = maxf(0.0, robot_stuck_t - delta * 2.0)
	var fill := clampf(robot_kg / _robot_cap(), 0.0, 1.0)
	var speed := (2.6 - 0.5 * fill) * speed_scale
	if dist < 1.8 and chosen_ang == 0.0:
		speed *= clampf(dist / 1.8, 0.35, 1.0)
	var step := minf(speed * delta, dist if chosen_ang == 0.0 else speed * delta)
	robot.position.x += chosen.x * step
	robot.position.z += chosen.y * step
	var ground_y := height_at(robot.position.x, robot.position.z) + 0.03
	robot.position.y = move_toward(robot.position.y, ground_y, delta * 3.5)
	var want_yaw := atan2(-chosen.x, -chosen.y)
	robot_yaw = lerp_angle(robot_yaw, want_yaw,
		clampf(delta * 3.2, 0.0, 1.0))
	robot.rotation.y = robot_yaw
	for w in robot_wheels:
		(w as MeshInstance3D).rotation.x -= step / 0.21
	robot_speed_now = speed
	robot_battery = maxf(0.0, robot_battery - delta * 0.30 * _robot_drain_mult())
	return chosen_ang == 0.0 and dist - step < arrive

func _robot_find_piece() -> RigidBody3D:
	var best: RigidBody3D = null
	var best_d := 45.0
	var now := Engine.get_physics_frames()
	var p2 := Vector2(robot.position.x, robot.position.z)
	for piece in fragments:
		if not is_instance_valid(piece) or not piece.has_meta("rubble_kg"):
			continue
		if piece.has_meta("sucking"):
			continue  # the player's bag already has it
		if now - int(piece.get_meta("rubble_born_frame", 0)) < 27:
			continue  # let it fly and land first
		if now < int(piece.get_meta("robot_skip_until", 0)):
			continue
		if piece.global_position.y < -2.0:
			continue  # surface machine; underground is the player's
		var pp := Vector2(piece.global_position.x, piece.global_position.z)
		var d := p2.distance_to(pp)
		if d >= best_d:
			continue
		if not _robot_is_drone() and not _robot_ground_ok(pp):
			continue  # in the pond / river / sea: leave it
		if piece.global_position.y - height_at(pp.x, pp.y) > \
				(7.0 if _robot_is_drone() else 2.5):
			continue  # on a roof: tracked machine cannot reach
		best = piece
		best_d = d
	return best

func _robot_take_piece(piece: RigidBody3D) -> void:
	# Split like the bag (v0.160): what fits goes in the hopper,
	# the rest stays on the ground as a smaller piece.
	var kg: float = float(piece.get_meta("rubble_kg"))
	var take_kg: float = minf(kg, _robot_cap() - robot_kg)
	if take_kg <= 0.01:
		return
	robot_pick_material = String(piece.get_meta("rubble_material", "石"))
	var yen_total := int(piece.get_meta("rubble_yen", 1))
	var yen := yen_total
	if take_kg < kg - 0.001:
		yen = int(round(float(yen_total) * take_kg / kg))
		var left_kg := kg - take_kg
		piece.set_meta("rubble_kg", left_kg)
		piece.set_meta("rubble_yen", maxi(0, yen_total - yen))
		piece.scale *= pow(left_kg / kg, 1.0 / 3.0)
		piece.remove_meta("robot_claim")
		piece.set_meta("robot_skip_until",
			Engine.get_physics_frames() + 240)
		piece.gravity_scale = 1.0
		piece.collision_mask = 3
		piece.freeze = false
		piece.sleeping = false
		var away := piece.global_position - robot.position
		away.y = 0.0
		piece.linear_velocity = away.normalized() * 1.0 + Vector3.UP * 0.7
	else:
		fragments.erase(piece)
		piece.queue_free()
	robot_kg += take_kg
	var mat_name: String = robot_pick_material
	var entry: Dictionary = robot_contents.get(mat_name,
		{"kg": 0.0, "yen": 0})
	entry["kg"] = float(entry["kg"]) + take_kg
	entry["yen"] = int(entry["yen"]) + yen
	robot_contents[mat_name] = entry
	robot_picked += 1
	robot_target = null

func _update_robot(delta: float) -> void:
	if robot == null:
		return
	robot_label_t -= delta
	if robot_label_t <= 0.0:
		robot_label_t = 0.5
		_refresh_robot_label()
	if not robot_owned:
		robot_speed_now = 0.0
		_pose_robot(delta)
		return
	# full load or low battery always wins over the mode order
	if robot_kg >= _robot_cap() - 0.01 and robot_state not in \
			["to_yard", "dumping", "charging"]:
		_robot_release_claim()
		robot_state = "to_yard"
		_show_notice("ロボット満杯（%.0fkg）！買取所へ売りに行く" % robot_kg)
	elif robot_battery <= 18.0 and robot_state not in \
			["to_yard", "dumping", "charging", "dead"]:
		_robot_release_claim()
		robot_state = "to_yard"
		if not robot_low_warned:
			robot_low_warned = true
			_show_notice("ロボット電池わずか（%d%%）、買取所へ戻って充電する"
				% int(round(robot_battery)))
	if robot_battery <= 0.0 and robot_state not in \
			["charging", "dumping"]:
		var dock_d := Vector2(robot.position.x, robot.position.z) \
			.distance_to(ROBOT_HOME)
		if dock_d > 1.2 and robot_state != "dead":
			robot_state = "dead"
			_robot_release_claim()
			_show_notice("ロボット電池切れで停止。太陽光で少し充電してから戻る")
	if robot_mode == "wait" and robot_state in ["seek", "idle"]:
		robot_state = "wait"
	elif robot_mode == "follow" and robot_state in ["seek", "idle"]:
		robot_state = "follow"
	match robot_state:
		"dead":
			robot_speed_now = 0.0
			_robot_land(delta)
			robot_battery = minf(100.0, robot_battery + delta * 1.2)
			if robot_battery >= 12.0:
				robot_state = "to_yard"
		"to_yard":
			if _robot_drive(delta, ROBOT_HOME, 0.35, 1.15):
				robot_charge_from = robot_battery
				if robot_kg > 0.05:
					robot_state = "dumping"
					robot_dump_t = 0.0
					robot_dump_kg0 = robot_kg
				else:
					robot_state = "charging"
		"dumping":
			robot_speed_now = 0.0
			_robot_land(delta)
			robot_dump_t += delta / 1.6
			robot_kg = robot_dump_kg0 * clampf(1.0 - robot_dump_t, 0.0, 1.0)
			if robot_dump_t >= 1.0:
				var payout := _robot_payout()
				var sold_kg := robot_dump_kg0
				money += payout
				rubble_sold_yen += payout
				robot_sold_yen += payout
				robot_trips += 1
				robot_kg = 0.0
				robot_contents.clear()
				_show_notice("ロボットが瓦礫%.0fkgを売って¥%d！（%d回目・合計¥%d）"
					% [sold_kg, payout, robot_trips, robot_sold_yen])
				if bag_popup_label:
					bag_popup_label.text = "ロボット売却 +¥%d" % payout
					bag_popup_label.visible = true
					bag_popup_timer = 2.2
				robot_state = "charging"
				_update_hud()
		"charging":
			robot_speed_now = 0.0
			_robot_land(delta)
			robot_battery = minf(100.0, robot_battery + delta * 9.0)
			if robot_battery >= 92.0:
				if robot_charge_from < 30.0:
					_show_notice("ロボット充電完了（%d%%）、また働く"
						% int(round(robot_battery)))
				robot_low_warned = false
				robot_state = "seek" if robot_mode == "collect" else robot_mode
		"wait":
			robot_speed_now = 0.0
			_robot_land(delta)
		"follow":
			if player != null and player.position.y > -2.0:
				var pp := Vector2(player.position.x, player.position.z)
				var d := Vector2(robot.position.x, robot.position.z) \
					.distance_to(pp)
				if d > 3.2:
					_robot_drive(delta, pp, 3.0,
						1.7 if d > 11.0 else 1.0)
				else:
					robot_speed_now = 0.0
			else:
				robot_speed_now = 0.0
		"pickup":
			robot_speed_now = 0.0
			if _robot_is_drone() and robot_target != null \
					and is_instance_valid(robot_target):
				# hover above the piece, cable does the reaching
				var hover := robot_pick_from.y + 2.1
				robot.position.y = move_toward(robot.position.y,
					hover, delta * 2.2)
			if robot_target == null or not is_instance_valid(robot_target):
				robot_target = null
				robot_state = "seek"
			else:
				robot_pick_t += delta / 0.55
				robot_battery = maxf(0.0, robot_battery - delta * 0.12 * _robot_drain_mult())
				var t := clampf(robot_pick_t, 0.0, 1.0)
				var rear := Vector3(sin(robot_yaw), 0, cos(robot_yaw))
				var mouth := robot.position + rear * 0.42 \
					+ Vector3(0, 1.25, 0)
				var pos := robot_pick_from.lerp(mouth, t)
				pos.y += sin(t * PI) * 0.45
				robot_target.global_position = pos
				robot_target.rotation.y += delta * 2.0
				if robot_pick_t >= 1.0:
					var piece := robot_target
					robot_state = "seek" if robot_mode == "collect" else robot_mode
					_robot_take_piece(piece)
		_:  # seek / idle: collect nearby rubble
			if robot_target != null and (not is_instance_valid(robot_target)
					or not robot_target.has_meta("rubble_kg")):
				robot_target = null
			if robot_target == null:
				robot_search_t -= delta
				if robot_search_t <= 0.0:
					robot_search_t = 0.4
					robot_target = _robot_find_piece()
					if robot_target != null:
						robot_target.set_meta("robot_claim", true)
						robot_stuck_t = 0.0
			if robot_target != null:
				robot_state = "seek"
				var pp := Vector2(robot_target.global_position.x,
					robot_target.global_position.z)
				var d := Vector2(robot.position.x, robot.position.z) \
					.distance_to(pp)
				if d <= 1.3:
					robot_state = "pickup"
					robot_pick_t = 0.0
					robot_pick_from = robot_target.global_position
					robot_target.freeze = false
					robot_target.sleeping = false
					robot_target.gravity_scale = 0.0
					robot_target.collision_mask = 0
					robot_target.linear_velocity = Vector3.ZERO
					robot_target.angular_velocity = Vector3.ZERO
					var want := atan2(-(pp.x - robot.position.x),
						-(pp.y - robot.position.z))
					robot_yaw = want
					robot.rotation.y = robot_yaw
				else:
					_robot_drive(delta, pp, 1.2)
					if robot_stuck_t > 4.0:
						# cannot reach it (wall/hole/water): leave
						# this piece and look for another
						robot_target.set_meta("robot_skip_until",
							Engine.get_physics_frames() + 900)
						_robot_release_claim()
						robot_stuck_t = 0.0
			else:
				# nothing nearby: stay near the player's work area
				robot_state = "idle"
				if player != null and player.position.y > -2.0:
					var pp := Vector2(player.position.x, player.position.z)
					var d := Vector2(robot.position.x, robot.position.z) \
						.distance_to(pp)
					if d > 6.0:
						_robot_drive(delta, pp, 5.0,
							1.5 if d > 14.0 else 1.0)
					else:
						robot_speed_now = 0.0
				else:
					robot_speed_now = 0.0
	_pose_robot(delta)

func _pose_robot(delta: float) -> void:
	if robot == null or robot_body == null:
		return
	var t := Time.get_ticks_msec() / 1000.0
	var moving := clampf(robot_speed_now / 2.6, 0.0, 1.0)
	# body rides the slope and bobs a little with the tracks
	var fwd := Vector2(-sin(robot_yaw), -cos(robot_yaw))
	var p2 := Vector2(robot.position.x, robot.position.z)
	var h_front := height_at(p2.x + fwd.x * 0.6, p2.y + fwd.y * 0.6)
	var h_back := height_at(p2.x - fwd.x * 0.6, p2.y - fwd.y * 0.6)
	var flying := _robot_is_drone() and robot_owned and robot_state in \
		["seek", "pickup", "to_yard", "follow", "idle"]
	if flying:
		# nose-down into the flight direction, gentle hover bob
		robot_body.rotation.x = lerpf(robot_body.rotation.x,
			-0.16 * moving, clampf(delta * 4.0 + 0.1, 0.0, 1.0))
		robot_body.position.y = sin(t * 6.0) * 0.05
	else:
		robot_body.rotation.x = clampf(
			atan2(h_front - h_back, 1.2) * 0.75, -0.4, 0.4)
		robot_body.position.y = sin(t * 11.0) * 0.018 * moving
	for ri in robot_rotors.size():
		var rotor := robot_rotors[ri] as Node3D
		if flying:
			rotor.rotation.y += delta * (38.0 if ri % 2 == 0 else -38.0)
	# winch cable from belly to the piece while picking
	var show_cable := _robot_is_drone() and robot_state == "pickup" \
		and robot_target != null and is_instance_valid(robot_target)
	if robot_cable:
		robot_cable.visible = show_cable
	if robot_claw:
		robot_claw.visible = show_cable
	if show_cable:
		var belly_y := 0.45
		var piece_y: float = robot_target.global_position.y \
			- robot.position.y
		var clen := maxf(belly_y - piece_y, 0.15)
		robot_cable.position = Vector3(0, belly_y - clen * 0.5, -0.1)
		robot_cable.scale = Vector3(1, clen, 1)
		robot_claw.position = Vector3(0, piece_y + 0.08, -0.1)
	# arms: right arm reaches for the piece while picking up,
	# both sway while driving, rest while waiting/charging
	var reach := 0.0
	if robot_state == "pickup":
		reach = sin(clampf(robot_pick_t, 0.0, 1.0) * PI)
	if robot_arm_r:
		robot_arm_r.rotation.x = reach * 1.05 \
			+ sin(t * 5.0) * 0.1 * moving + 0.08
	if robot_arm_l:
		robot_arm_l.rotation.x = -reach * 0.35 \
			+ sin(t * 5.0 + PI) * 0.1 * moving + 0.08
	# head looks at the piece / player, scans while idle
	var look_yaw := 0.0
	var look_at := Vector2.ZERO
	var has_look := false
	if robot_target != null and is_instance_valid(robot_target):
		look_at = Vector2(robot_target.global_position.x,
			robot_target.global_position.z)
		has_look = true
	elif player != null and robot.position.distance_to(player.position) < 9.0:
		look_at = Vector2(player.position.x, player.position.z)
		has_look = true
	if has_look:
		var want := atan2(-(look_at.x - robot.position.x),
			-(look_at.y - robot.position.z))
		look_yaw = clampf(wrapf(want - robot_yaw, -PI, PI), -0.75, 0.75)
	elif robot_state in ["idle", "wait", "display"]:
		look_yaw = sin(t * 0.7) * 0.45
	if robot_head:
		robot_head.rotation.y = lerpf(robot_head.rotation.y, look_yaw,
			clampf(delta * 6.0 + 0.2, 0.0, 1.0))
	# blink
	robot_blink_t += delta
	var blink := 0.12 if fmod(robot_blink_t, 3.7) < 0.13 else 1.0
	for eye in robot_eyes:
		(eye as MeshInstance3D).scale.y = 0.16 * blink
	# hopper tilts back to dump; heap grows with the load
	if robot_hopper:
		robot_hopper.rotation.x = 0.85 * sin(
			clampf(robot_dump_t, 0.0, 1.0) * PI) \
			if robot_state == "dumping" else 0.0
	if robot_heap:
		var fill := clampf(robot_kg / _robot_cap(), 0.0, 1.0)
		robot_heap.visible = robot_kg > 1.0
		robot_heap.scale = Vector3(0.55 + fill * 0.45,
			0.4 + fill * 1.5, 0.55 + fill * 0.45)
	# state lamp + battery gauge
	var lamp_col := Color(1.0, 0.7, 0.2)
	if robot_owned:
		match robot_state:
			"seek", "pickup", "idle": lamp_col = Color(0.3, 0.95, 0.45)
			"follow": lamp_col = Color(0.35, 0.85, 1.0)
			"to_yard", "dumping": lamp_col = Color(1.0, 0.55, 0.15)
			"charging": lamp_col = Color(1.0, 0.85, 0.25)
			"dead": lamp_col = Color(1.0, 0.2, 0.15)
	if robot_lamp_mat:
		robot_lamp_mat.albedo_color = lamp_col
		robot_lamp_mat.emission = lamp_col
		robot_lamp_mat.emission_energy_multiplier = \
			1.3 + sin(t * 4.0) * 0.7
	var lit := int(ceil(robot_battery / 25.0)) if robot_owned else 4
	for i in robot_batt_bars.size():
		var bm := (robot_batt_bars[i] as MeshInstance3D) \
			.material_override as StandardMaterial3D
		if bm == null:
			continue
		if i < lit:
			var c := Color(0.25, 0.9, 0.4) if robot_battery > 35.0 \
				else (Color(1.0, 0.75, 0.2) if robot_battery > 18.0
				else Color(1.0, 0.25, 0.2))
			bm.albedo_color = c
			bm.emission = c
			bm.emission_energy_multiplier = 1.2
		else:
			bm.albedo_color = Color(0.18, 0.2, 0.2)
			bm.emission = Color(0.18, 0.2, 0.2)
			bm.emission_energy_multiplier = 0.15


# ---------- defence robot (v0.165, user proposal) ----------
# South-gate guard: patrols inside the fence, water-gun pushes
# southern monsters back. Finite water/battery force dock trips.
const GUARD_WAYPOINTS := [Vector2(-6.0, 33.2), Vector2(0.0, 32.6),
	Vector2(6.0, 33.2), Vector2(0.0, 32.6)]

func _guard_state_jp() -> String:
	match guard_state:
		"display": return "販売中"
		"patrol": return "南・東・北門を巡回中" if guard_equip >= 4 else ("南門・東門を巡回中" if guard_equip >= 3 else "南門を巡回中")
		"to_dock": return "補給へ帰還中"
		"refill": return "充電・給水中"
		"broken": return "故障中！"
		"repairing": return "修理中…あと%d秒" % int(ceil(guard_repair_t))
		_: return guard_state

func _refresh_guard_label() -> void:
	if guard_label == null:
		return
	if not guard_owned:
		guard_label.text = "防衛ロボット ¥15,000\n水鉄砲で南門を守る"
	else:
		var eq := "" if guard_equip == 0 else \
			("・高圧ノズル" if guard_equip == 1 else \
			("・高圧ノズル＋大型タンク装甲" if guard_equip == 2 else \
			("・東門センサー" if guard_equip == 3 else
			"・東門＋北門センサー")))
		guard_label.text = "防衛ロボット %s%s\n耐久%d%%・水%d%%・電池%d%%%s" % [
			_guard_state_jp(), eq, int(round(guard_hp)),
			int(round(guard_water)), int(round(guard_battery)),
			"\n修理 ¥%d" % _guard_repair_cost()
				if guard_state == "broken" else ""]

func _build_guard() -> void:
	var home := GUARD_HOME
	var gy := height_at(home.x, home.y)
	_static_box(Vector3(home.x, gy + 0.05, home.y),
		Vector3(2.1, 0.1, 2.5), Color(0.3, 0.34, 0.42))
	var unit := BoxMesh.new()
	unit.size = Vector3.ONE
	for side in [-1.0, 1.0]:
		_part(self, unit, Vector3(home.x + side * 0.98, gy + 0.11, home.y),
			Color(0.25, 0.55, 0.95), Vector3(0.12, 0.03, 2.5))
	# refill post with a blue water tank + charger light
	var post := Vector2(home.x + 1.45, home.y - 0.8)
	var pgy := height_at(post.x, post.y)
	_static_box(Vector3(post.x, pgy + 0.55, post.y),
		Vector3(0.16, 1.1, 0.16), Color(0.35, 0.37, 0.42))
	var tank_mesh := CylinderMesh.new()
	tank_mesh.top_radius = 0.34
	tank_mesh.bottom_radius = 0.34
	tank_mesh.height = 0.95
	tank_mesh.radial_segments = 12
	_part(self, tank_mesh, Vector3(post.x, pgy + 1.45, post.y),
		Color(0.3, 0.65, 1.0, 0.75))
	_part(self, unit, Vector3(post.x, pgy + 1.0, post.y + 0.2),
		Color(0.2, 0.95, 0.55), Vector3(0.1, 0.1, 0.04))
	var sign_at := Vector2(home.x - 0.2, home.y - 1.9)
	var sgy := height_at(sign_at.x, sign_at.y)
	for side in [-1.0, 1.0]:
		_static_box(Vector3(sign_at.x + side * 1.05, sgy + 0.7, sign_at.y),
			Vector3(0.12, 1.4, 0.12), Color(0.4, 0.3, 0.2))
	_static_box(Vector3(sign_at.x, sgy + 1.55, sign_at.y),
		Vector3(2.5, 0.85, 0.1), Color(0.14, 0.25, 0.5))
	_sign("防衛ロボット ¥15,000\n水鉄砲で南門を守る",
		Vector3(sign_at.x, sgy + 1.55, sign_at.y + 0.06), 0.0, 0.42)
	# the machine: tracks, navy torso, front shield plate, sensor
	# head with red eye, translucent water tank on its back and a
	# nozzle arm. Front is -z like the helper robot.
	guard = Node3D.new()
	guard.position = Vector3(home.x, gy + 0.12, home.y)
	guard.rotation.y = guard_yaw
	add_child(guard)
	guard_body = Node3D.new()
	guard.add_child(guard_body)
	var navy := Color(0.16, 0.28, 0.52)
	var steel := Color(0.58, 0.62, 0.68)
	var dark := Color(0.15, 0.16, 0.2)
	var wheel_mesh := CylinderMesh.new()
	wheel_mesh.top_radius = 0.5
	wheel_mesh.bottom_radius = 0.5
	wheel_mesh.height = 1.0
	wheel_mesh.radial_segments = 14
	for side in [-1.0, 1.0]:
		_part(guard_body, unit, Vector3(side * 0.47, 0.24, 0.0),
			dark, Vector3(0.34, 0.48, 1.5))
		for wz in [-0.5, 0.0, 0.5]:
			var w := _part(guard_body, wheel_mesh,
				Vector3(side * 0.47, 0.24, wz), steel,
				Vector3(0.36, 0.42, 0.42))
			w.rotation.z = PI / 2.0
			guard_wheels.append(w)
		_part(guard_body, unit, Vector3(side * 0.47, 0.52, 0.0),
			navy, Vector3(0.4, 0.1, 1.55))
	_part(guard_body, unit, Vector3(0, 0.85, 0.05),
		navy, Vector3(0.85, 0.62, 0.7))
	# front shield plate with a white stripe (reads as defence)
	_part(guard_body, unit, Vector3(0, 0.78, -0.48),
		steel, Vector3(0.82, 0.95, 0.1))
	_part(guard_body, unit, Vector3(0, 0.95, -0.54),
		Color(0.92, 0.94, 0.96), Vector3(0.82, 0.16, 0.03))
	_part(guard_body, unit, Vector3(0, 0.62, -0.54),
		Color(0.85, 0.25, 0.2), Vector3(0.82, 0.12, 0.03))
	# water tank on the back; level scales with guard_water
	var btank := CylinderMesh.new()
	btank.top_radius = 0.36
	btank.bottom_radius = 0.36
	btank.height = 1.0
	btank.radial_segments = 14
	guard_tank = _part(guard_body, btank, Vector3(0, 1.05, 0.52),
		Color(0.3, 0.65, 1.0, 0.7))
	_part(guard_body, unit, Vector3(0, 1.6, 0.52),
		dark, Vector3(0.3, 0.12, 0.3))
	# sensor head: dark visor, red eye, antenna lamp
	guard_head = Node3D.new()
	guard_head.position = Vector3(0, 1.38, -0.05)
	guard_body.add_child(guard_head)
	_part(guard_head, unit, Vector3(0, 0.05, 0),
		navy.darkened(0.15), Vector3(0.62, 0.42, 0.55))
	_part(guard_head, unit, Vector3(0, 0.08, -0.29),
		dark, Vector3(0.5, 0.2, 0.04))
	var eye_mat := _mat()
	eye_mat.albedo_color = Color(1.0, 0.25, 0.2)
	eye_mat.emission_enabled = true
	eye_mat.emission = Color(1.0, 0.25, 0.2)
	eye_mat.emission_energy_multiplier = 2.0
	var eye := MeshInstance3D.new()
	var eye_mesh := SphereMesh.new()
	eye_mesh.radius = 0.09
	eye_mesh.height = 0.18
	eye_mesh.radial_segments = 10
	eye_mesh.rings = 6
	eye.mesh = eye_mesh
	eye.position = Vector3(0, 0.08, -0.32)
	eye.material_override = eye_mat
	guard_head.add_child(eye)
	var ant := _part(guard_head, wheel_mesh, Vector3(-0.24, 0.45, 0.05),
		dark, Vector3(0.05, 0.5, 0.05))
	ant.rotation.z = 0.15
	guard_lamp_mat = _mat()
	guard_lamp_mat.albedo_color = Color(1.0, 0.3, 0.2)
	guard_lamp_mat.emission_enabled = true
	guard_lamp_mat.emission = Color(1.0, 0.3, 0.2)
	guard_lamp_mat.emission_energy_multiplier = 1.6
	var lamp := MeshInstance3D.new()
	lamp.mesh = eye_mesh
	lamp.position = Vector3(-0.32, 0.72, 0.05)
	lamp.scale = Vector3.ONE * 0.8
	lamp.material_override = guard_lamp_mat
	guard_head.add_child(lamp)
	# nozzle arm (right): shoulder, hose from tank, brass nozzle
	guard_nozzle = Node3D.new()
	guard_nozzle.position = Vector3(0.68, 1.05, -0.3)
	guard_body.add_child(guard_nozzle)
	_part(guard_nozzle, unit, Vector3(0.08, -0.1, -0.15),
		navy, Vector3(0.24, 0.5, 0.24))
	var barrel := CylinderMesh.new()
	barrel.top_radius = 0.07
	barrel.bottom_radius = 0.1
	barrel.height = 0.85
	barrel.radial_segments = 10
	var bm := _part(guard_nozzle, barrel, Vector3(0.08, 0.05, -0.55),
		Color(0.75, 0.6, 0.25))
	bm.rotation.x = PI / 2.0
	var hose := _part(guard_body, unit, Vector3(0.42, 1.25, 0.25),
		dark, Vector3(0.09, 0.09, 0.75))
	hose.rotation.x = 0.35
	# left arm carries a small round shield
	var shield := CylinderMesh.new()
	shield.top_radius = 0.42
	shield.bottom_radius = 0.42
	shield.height = 0.08
	shield.radial_segments = 16
	var sm := _part(guard_body, shield, Vector3(-0.62, 0.9, -0.3),
		steel)
	sm.rotation.x = PI / 2.0
	# v0.166 equipment, hidden until bought at the equip shop:
	# Lv1 twin brass barrels beside the stock nozzle; Lv2 side
	# tanks + armour plates on the torso and tracks
	guard_equip_parts.clear()
	for dy in [-0.16, 0.16]:
		var tb := _part(guard_nozzle, barrel,
			Vector3(0.08, 0.05 + dy, -0.62), Color(0.85, 0.68, 0.28))
		tb.rotation.x = PI / 2.0
		tb.visible = false
		guard_equip_parts.append(tb)
	for side in [-1.0, 1.0]:
		var st := _part(guard_body, btank,
			Vector3(side * 0.58, 1.0, 0.42), Color(0.3, 0.65, 1.0, 0.75),
			Vector3(0.62, 0.9, 0.62))
		st.visible = false
		guard_equip_parts.append(st)
		var ap := _part(guard_body, unit,
			Vector3(side * 0.5, 0.85, -0.1), steel,
			Vector3(0.1, 0.72, 0.9))
		ap.visible = false
		guard_equip_parts.append(ap)
	# v0.169 Lv3 east sensor: mast + dish on the head, twin
	# antennae; hidden until bought at the equip shop
	var mast := _part(guard_head, unit, Vector3(0.22, 0.55, 0.12),
		dark, Vector3(0.06, 0.62, 0.06))
	mast.visible = false
	guard_equip_parts.append(mast)
	var dish_mesh := CylinderMesh.new()
	dish_mesh.top_radius = 0.34
	dish_mesh.bottom_radius = 0.1
	dish_mesh.height = 0.16
	dish_mesh.radial_segments = 14
	var dish := _part(guard_head, dish_mesh,
		Vector3(0.22, 0.92, 0.12), Color(0.9, 0.92, 0.95))
	dish.rotation.x = -0.7
	dish.visible = false
	guard_equip_parts.append(dish)
	var sensor_eye := _part(guard_head, unit,
		Vector3(0.22, 0.92, -0.02), Color(0.3, 0.85, 1.0),
		Vector3(0.1, 0.1, 0.1))
	sensor_eye.visible = false
	guard_equip_parts.append(sensor_eye)
	# v0.172 Lv4 north sensor: second mast + dish on the left
	# side of the head, amber eye; hidden until bought
	var mast2 := _part(guard_head, unit, Vector3(-0.22, 0.55, 0.12),
		dark, Vector3(0.06, 0.62, 0.06))
	mast2.visible = false
	guard_equip_parts.append(mast2)
	var dish2 := _part(guard_head, dish_mesh,
		Vector3(-0.22, 0.92, 0.12), Color(0.9, 0.92, 0.95))
	dish2.rotation.x = -0.7
	dish2.visible = false
	guard_equip_parts.append(dish2)
	var sensor_eye2 := _part(guard_head, unit,
		Vector3(-0.22, 0.92, -0.02), Color(1.0, 0.7, 0.2),
		Vector3(0.1, 0.1, 0.1))
	sensor_eye2.visible = false
	guard_equip_parts.append(sensor_eye2)
	guard_label = Label3D.new()
	guard_label.font_size = 96
	guard_label.pixel_size = 0.0019
	guard_label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	guard_label.no_depth_test = true
	guard_label.modulate = Color(0.85, 0.92, 1.0)
	guard_label.outline_size = 16
	guard_label.outline_modulate = Color(0.06, 0.08, 0.14)
	guard_label.position = Vector3(0, 2.45, 0)
	if jp_font:
		guard_label.font = jp_font
	guard.add_child(guard_label)
	_refresh_guard_label()
	_pose_guard(0.0)

func _buy_guard() -> void:
	if guard_owned or guard == null or player == null:
		return
	if player.position.distance_to(guard.position) > 4.5:
		_show_notice("防衛ロボットは南門の内側にいる（¥15,000・水鉄砲）")
		return
	if money < GUARD_COST:
		_show_notice("防衛ロボットは¥15,000（南門を巡回して水鉄砲で魔物を押し返す）。あと¥%d" % (GUARD_COST - money))
		return
	money -= GUARD_COST
	guard_owned = true
	guard_state = "patrol"
	guard_hp = 100.0
	guard_battery = 100.0
	guard_water = 100.0
	_show_notice("防衛ロボットを買った！南門の内側を巡回し、水鉄砲で魔物を押し返す。水や電池が減るとドックへ補給に戻る")
	_refresh_guard_label()
	_update_hud()
	_update_context_buttons()

func _apply_guard_equip() -> void:
	for i in guard_equip_parts.size():
		(guard_equip_parts[i] as Node3D).visible = \
			guard_equip >= (1 if i < 2 else (2 if i < 6 else (3 if i < 9 else 4)))
	_refresh_guard_label()

func _buy_guard_equip() -> void:
	# v0.166: equipment is sold at the built equip shop, in
	# order, and only fits a guard the player actually owns
	if not _plot_built("equipshop"):
		_show_notice("装備屋はまだ建っていない（予定地で建築を頼もう ¥18,000）")
		return
	if not guard_owned:
		_show_notice("装備は防衛ロボット用。先に南門の防衛ロボットを買おう（¥15,000）")
		return
	if guard_equip >= 4:
		_show_notice("防衛ロボットの装備は最高級（北門センサーまで装備済み）")
		return
	var cost := int(GUARD_EQUIP_COSTS[guard_equip])
	var item: String = ["高圧ノズル", "大型タンク＋装甲",
		"東門センサー＋巡回拡張", "北門センサー＋巡回拡張"][guard_equip]
	if money < cost:
		_show_notice("%sは¥%d。あと¥%d" % [item, cost, cost - money])
		return
	money -= cost
	guard_equip += 1
	_apply_guard_equip()
	_show_notice("防衛ロボットに%sを付けた！%s" % [item,
		"水鉄砲が速く・強く・遠くまで届く" if guard_equip == 1
		else ("水の減りが半分になり、装甲で魔物の攻撃も半分になる"
		if guard_equip == 2 else
		("東から来るゴブリンにも駆けつけて東門を守る"
		if guard_equip == 3 else
		"北から来る魔物にも駆けつけて北門を守る"))])
	_update_hud()
	_update_context_buttons()

func _guard_repair_cost() -> int:
	# scaled to the damage, rounded up to the nearest ¥100
	if guard_hp >= 100.0:
		return 0
	return maxi(500, int(ceil((100.0 - guard_hp) / 100.0
		* float(GUARD_REPAIR_MAX) / 100.0)) * 100)

func _damage_guard(amount: float, by_goblin: bool) -> void:
	# v0.174: monster hits land on the machine itself
	if not guard_owned or guard_state == "broken" \
			or guard_state == "repairing":
		return
	if guard_equip >= 2:  # armour halves it
		amount *= 0.5
	var before := guard_hp
	guard_hp = maxf(0.0, guard_hp - amount)
	guard_hit_t = 0.35
	_spawn_motes(guard.position + Vector3(0, 1.1, 0),
		Color(1.0, 0.62, 0.15), 7, "dust", 1.6, 0.55, 0.07, 0.9)
	_play_sfx("crack", 1.35)
	if guard_hp <= 0.0:
		guard_state = "broken"
		guard_speed_now = 0.0
		_show_notice("防衛ロボットが故障した！そばで修理できる（¥%d）。門は無防備だ" % _guard_repair_cost())
	elif before > 50.0 and guard_hp <= 50.0:
		_show_notice("防衛ロボットが傷んでいる（耐久%d%%）。煙が出ている" % int(round(guard_hp)))
	elif before > 25.0 and guard_hp <= 25.0:
		_show_notice("防衛ロボットが大破寸前（耐久%d%%）！修理の準備を" % int(round(guard_hp)))
	_refresh_guard_label()

func _repair_guard() -> void:
	if not guard_owned or guard == null or player == null:
		return
	if player.position.distance_to(guard.position) > 4.5:
		_show_notice("修理は防衛ロボットのそばで（耐久%d%%・¥%d）" % [int(round(guard_hp)), _guard_repair_cost()])
		return
	if guard_state == "repairing":
		_show_notice("修理中…あと%d秒" % int(ceil(guard_repair_t)))
		return
	if guard_hp >= 100.0:
		_show_notice("防衛ロボットは無傷（耐久100%%）")
		return
	var cost := _guard_repair_cost()
	if money < cost:
		_show_notice("修理費は¥%d。あと¥%d。壊して稼ごう" % [cost, cost - money])
		return
	money -= cost
	guard_repair_from = guard_hp
	guard_repair_dur = 3.0 + (100.0 - guard_hp) / 100.0 * 5.0
	guard_repair_t = guard_repair_dur
	guard_state = "repairing"
	guard_speed_now = 0.0
	_show_notice("防衛ロボットを修理中（¥%d・約%d秒）。終わるまで門は無防備" % [cost, int(ceil(guard_repair_dur))])
	_refresh_guard_label()
	_update_hud()
	_update_context_buttons()

func _guard_blocked(dir: Vector2) -> bool:
	var space := get_world_3d().direct_space_state
	for spec in [[0.38, 0.95], [0.85, 1.3]]:
		var from := guard.position + Vector3(0, float(spec[0]), 0)
		var query := PhysicsRayQueryParameters3D.create(from,
			from + Vector3(dir.x, 0, dir.y) * float(spec[1]))
		query.collision_mask = 3
		if player != null:
			query.exclude = [player.get_rid()]
		if space.intersect_ray(query):
			return true
	return false

func _guard_drive(delta: float, target: Vector2,
		arrive := 0.6, speed := 2.4) -> bool:
	var p2 := Vector2(guard.position.x, guard.position.z)
	var to := target - p2
	var dist := to.length()
	if dist < arrive:
		guard_speed_now = 0.0
		return true
	var dir := to / dist
	var cur_h := height_at(p2.x, p2.y)
	var chosen := dir
	var found := false
	for ang in [0.0, 0.6, -0.6, 1.2, -1.2, 1.9, -1.9]:
		var cand := dir.rotated(float(ang))
		var ahead := p2 + cand * 1.05
		if not _robot_ground_ok(ahead):
			continue
		var ah := height_at(ahead.x, ahead.y)
		if ah - cur_h > 0.55 or cur_h - ah > 0.95:
			continue
		if _guard_blocked(cand):
			continue
		chosen = cand
		found = true
		break
	if not found:
		# tracked recovery: climb a steeper dug edge at half
		# speed rather than sitting in a hole forever
		for ang in [0.0, 0.6, -0.6, 1.2, -1.2, 1.9, -1.9]:
			var cand := dir.rotated(float(ang))
			var ahead := p2 + cand * 1.05
			if not _robot_ground_ok(ahead):
				continue
			var ah := height_at(ahead.x, ahead.y)
			if ah - cur_h > 1.15 or ah - cur_h < 0.4:
				continue  # only a real dug edge, never a wall
			chosen = cand
			found = true
			speed *= 0.5
			break
	if not found:
		guard_speed_now = 0.0
		return false
	var step := minf(speed * delta, dist)
	guard.position.x += chosen.x * step
	guard.position.z += chosen.y * step
	guard.position.y = move_toward(guard.position.y,
		height_at(guard.position.x, guard.position.z) + 0.03,
		delta * 3.5)
	guard_yaw = lerp_angle(guard_yaw, atan2(-chosen.x, -chosen.y),
		clampf(delta * 3.4, 0.0, 1.0))
	guard.rotation.y = guard_yaw
	for w in guard_wheels:
		(w as MeshInstance3D).rotation.x -= step / 0.21
	guard_speed_now = speed
	guard_battery = maxf(0.0, guard_battery - delta * 0.12)
	return dist - step < arrive

# v0.169 inside route to the east gate: along the south fence
# line, then north up the east side inside the east fence.
# south leg runs at z=34.5, clear of the gas-station pad and
# its jerrycan row (z<=33.3); east leg inside the east fence
const GUARD_EAST_ROUTE := [Vector2(10.0, 34.5), Vector2(17.0, 34.5),
	Vector2(24.0, 34.5),
	Vector2(32.5, 31.0), Vector2(32.5, 20.0), Vector2(32.5, 14.0)]
# v0.172 route to the north gate: east along the south fence,
# north inside the east fence, then west along the north
# strip (clear of the castle, houses and hill garden) to
# inside the north fence. The centre road is blocked by the
# north-road hedges, flower beds and the west house.
const GUARD_NORTH_ROUTE := [Vector2(10.0, 34.5), Vector2(17.0, 34.5),
	Vector2(24.0, 34.5), Vector2(32.5, 31.0), Vector2(32.5, 20.0),
	Vector2(32.5, 14.0), Vector2(32.5, 0.0), Vector2(32.5, -12.0),
	Vector2(28.0, -20.0), Vector2(18.0, -21.0), Vector2(8.0, -21.0)]

func _guard_follow_route(delta: float, route: Array,
		dest: Vector2, arrive: float, speed: float) -> bool:
	# head for the first route point not yet passed: a point
	# is passed once the guard is beyond it along the route
	var g2 := Vector2(guard.position.x, guard.position.z)
	for i in route.size():
		var pt: Vector2 = route[i]
		if g2.distance_to(pt) <= 1.1:
			continue
		if i + 1 < route.size():
			var nxt: Vector2 = route[i + 1]
			if (g2 - pt).dot(nxt - pt) > 0.0:
				continue  # already beyond this point
		return _guard_drive(delta, pt, 0.9, speed)
	return _guard_drive(delta, dest, arrive, speed)

func _guard_drive_routed(delta: float, dest: Vector2,
	arrive := 0.6, speed := 2.4) -> bool:
	# Cross-town trips follow the inside routes instead of
	# cutting through districts; short hops drive direct.
	var g2 := Vector2(guard.position.x, guard.position.z)
	var northbound := dest.y < -10.0 \
		and (g2.y > -16.0 or g2.x > 20.0)
	var southbound := g2.y < -10.0 and dest.y > -5.0
	if northbound:
		return _guard_follow_route(delta, GUARD_NORTH_ROUTE,
			dest, arrive, speed)
	if southbound:
		var nroute: Array = GUARD_NORTH_ROUTE.duplicate()
		nroute.reverse()
		return _guard_follow_route(delta, nroute, dest,
			arrive, speed)
	var eastbound := dest.x > 28.0 and g2.x < 31.0
	var westbound := dest.x < 20.0 and g2.x > 20.0
	if eastbound:
		return _guard_follow_route(delta, GUARD_EAST_ROUTE,
			dest, arrive, speed)
	if westbound:
		var route: Array = GUARD_EAST_ROUTE.duplicate()
		route.reverse()
		return _guard_follow_route(delta, route, dest,
			arrive, speed)
	return _guard_drive(delta, dest, arrive, speed)

func _guard_target() -> Dictionary:
	# nearest monster this unit answers: the south front, plus
	# east with the Lv3 sensor (v0.169) and north with Lv4
	# (v0.172). Nearest wins, so a far front can go thin.
	var best: Dictionary = {}
	var best_d := 110.0 if guard_equip >= 4 else (85.0 if guard_equip >= 3 else 20.0)
	var g2 := Vector2(guard.position.x, guard.position.z)
	for m in monsters:
		var n: Node3D = m["node"]
		var south := n.position.z >= 26.0
		var east := guard_equip >= 3 \
			and String(m.get("from", "south")) == "east"
		var north := guard_equip >= 4 \
			and String(m.get("from", "south")) == "north"
		if not south and not east and not north:
			continue
		var d := g2.distance_to(Vector2(n.position.x, n.position.z))
		if d < best_d:
			best_d = d
			best = m
	return best

func _guard_fire(m: Dictionary) -> void:
	var n: Node3D = m["node"]
	var dir := n.position - guard.position
	dir.y = 0.0
	dir = dir.normalized()
	guard_yaw = atan2(-dir.x, -dir.z)
	guard.rotation.y = guard_yaw
	guard_fire_t = 0.55 if guard_equip >= 1 else 0.9
	guard_shots += 1
	guard_water = maxf(0.0, guard_water
		- (2.0 if guard_equip >= 2 else (4.0 if guard_equip == 1 else 5.0)))
	guard_battery = maxf(0.0, guard_battery
		- (0.25 if guard_equip >= 2 else 0.4))
	var muzzle := guard.position + dir * 1.0 + Vector3(0, 1.15, 0)
	for k in (9 if guard_equip >= 1 else 5):  # spray flies to it
		_spawn_fragment(muzzle + Vector3(rng.randf_range(-0.12, 0.12),
			rng.randf_range(-0.08, 0.12), rng.randf_range(-0.12, 0.12)),
			Color(0.35, 0.7, 1.0),
			dir * rng.randf_range(6.0, 8.5) + Vector3.UP * 1.6, 0.35)
	_play_sfx("burst", 1.7)  # spray hiss
	var defeated_before := monsters_defeated
	_damage_monsters_at(n.position - dir * 0.4, 0.7,
		2 if guard_equip >= 1 else 1)
	guard_kills += monsters_defeated - defeated_before

func _update_guard(delta: float) -> void:
	if guard == null:
		return
	guard_label_t -= delta
	if guard_label_t <= 0.0:
		guard_label_t = 0.5
		_refresh_guard_label()
	guard_fire_t = maxf(0.0, guard_fire_t - delta)
	if not guard_owned:
		guard_speed_now = 0.0
		_pose_guard(delta)
		return
	guard_hit_t = maxf(0.0, guard_hit_t - delta)
	# v0.174: a hurt machine smokes; worse damage, thicker smoke
	if guard_hp < 55.0 and guard_state != "repairing":
		guard_smoke_t -= delta
		if guard_smoke_t <= 0.0:
			guard_smoke_t = 0.16 if guard_state == "broken" else 0.34
			_spawn_motes(guard.position + Vector3(
				rng.randf_range(-0.25, 0.25), 1.45,
				rng.randf_range(-0.25, 0.25)),
				Color(0.22, 0.22, 0.25),
				3 if guard_state == "broken" else 2,
				"dust", 0.55, 2.3, 0.16, 0.32)
	if guard_state == "broken":
		guard_speed_now = 0.0
		_pose_guard(delta)
		return
	if guard_state == "repairing":
		guard_speed_now = 0.0
		guard_repair_t = maxf(0.0, guard_repair_t - delta)
		var done := 1.0 - guard_repair_t / guard_repair_dur
		guard_hp = lerpf(guard_repair_from, 100.0, done)
		guard_smoke_t -= delta
		if guard_smoke_t <= 0.0:  # welding sparks
			guard_smoke_t = 0.22
			_spawn_motes(guard.position + Vector3(
				rng.randf_range(-0.4, 0.4), 0.9,
				rng.randf_range(-0.4, 0.4)),
				Color(1.0, 0.75, 0.25), 4, "dust", 1.1, 0.5, 0.06, 0.95)
		if guard_repair_t <= 0.0:
			guard_hp = 100.0
			guard_repairs += 1
			guard_state = "patrol"
			_show_notice("防衛ロボット修理完了！耐久100%%で巡回へ戻る")
			_refresh_guard_label()
			_update_context_buttons()
		_pose_guard(delta)
		return
	if guard_state == "patrol" and (guard_water <= 15.0 \
			or guard_battery <= 18.0):
		guard_state = "to_dock"
		_show_notice("防衛ロボット補給へ（水%d%%・電池%d%%）南門は少し手薄になる"
			% [int(round(guard_water)), int(round(guard_battery))])
	match guard_state:
		"to_dock":
			if _guard_drive_routed(delta, GUARD_HOME, 0.35, 2.8):
				guard_state = "refill"
		"refill":
			guard_speed_now = 0.0
			guard_battery = minf(100.0, guard_battery + delta * 9.0)
			guard_water = minf(100.0, guard_water + delta * 14.0)
			if guard_battery >= 92.0 and guard_water >= 92.0:
				guard_state = "patrol"
				_show_notice("防衛ロボット補給完了、南門の巡回へ戻る")
		"patrol":
			var m := _guard_target()
			if not m.is_empty():
				var n: Node3D = m["node"]
				var stand := Vector2(clampf(n.position.x, -9.0, 9.0),
					minf(n.position.z - 4.6, 34.4))
				if String(m.get("from", "south")) == "east" \
						and n.position.z < 26.0:
					# east front: stand inside the east fence
					stand = Vector2(minf(n.position.x - 4.6, 34.2),
						clampf(n.position.z, 0.0, 28.0))
				elif String(m.get("from", "south")) == "north" \
						and n.position.z < 0.0:
					# north front: stand inside the north fence
					stand = Vector2(clampf(n.position.x, -9.0, 9.0),
						maxf(n.position.z + 4.6, -20.2))
				var d := Vector2(guard.position.x, guard.position.z) \
					.distance_to(Vector2(n.position.x, n.position.z))
				if d > (8.6 if guard_equip >= 1 else 6.8):
					_guard_drive_routed(delta, stand, 0.5, 3.0)
				else:
					guard_speed_now = 0.0
					var dir := n.position - guard.position
					guard_yaw = lerp_angle(guard_yaw,
						atan2(-dir.x, -dir.z), clampf(delta * 6.0, 0.0, 1.0))
					guard.rotation.y = guard_yaw
				if d <= (9.5 if guard_equip >= 1 else 7.5) \
						and guard_fire_t <= 0.0 \
						and guard_water > 0.0:
					_guard_fire(m)
			else:
				if _guard_drive_routed(delta,
						GUARD_WAYPOINTS[guard_wp], 0.7, 2.4):
					guard_wp = (guard_wp + 1) % GUARD_WAYPOINTS.size()
	_pose_guard(delta)

func _pose_guard(delta: float) -> void:
	if guard == null or guard_body == null:
		return
	var t := Time.get_ticks_msec() / 1000.0
	var moving := clampf(guard_speed_now / 2.6, 0.0, 1.0)
	var fwd := Vector2(-sin(guard_yaw), -cos(guard_yaw))
	var p2 := Vector2(guard.position.x, guard.position.z)
	var h_front := height_at(p2.x + fwd.x * 0.6, p2.y + fwd.y * 0.6)
	var h_back := height_at(p2.x - fwd.x * 0.6, p2.y - fwd.y * 0.6)
	guard_body.rotation.x = clampf(
		atan2(h_front - h_back, 1.2) * 0.75, -0.4, 0.4)
	guard_body.position.y = sin(t * 11.0) * 0.018 * moving
	# v0.174: hit shake, and a broken machine slumps sideways
	guard_body.rotation.z = (0.13 if guard_state == "broken" else 0.0) \
		+ sin(t * 55.0) * 0.05 * clampf(guard_hit_t / 0.35, 0.0, 1.0)
	# nozzle kicks back right after a shot, then settles
	if guard_nozzle:
		var kick := clampf(guard_fire_t - 0.72, 0.0, 0.18) / 0.18
		guard_nozzle.position.z = -0.3 + kick * 0.14
		guard_nozzle.rotation.x = -kick * 0.12
	# tank level is the real water amount
	if guard_tank:
		var fill := clampf(guard_water / 100.0, 0.03, 1.0)
		guard_tank.scale.y = fill
		guard_tank.position.y = 0.55 + 0.5 * fill
	# head tracks a southern monster, else scans the gate
	var look_yaw := sin(t * 0.8) * 0.5
	if guard_owned:
		var m := _guard_target()
		if not m.is_empty():
			var n: Node3D = m["node"]
			var want := atan2(-(n.position.x - guard.position.x),
				-(n.position.z - guard.position.z))
			look_yaw = clampf(wrapf(want - guard_yaw, -PI, PI),
				-0.8, 0.8)
	if guard_head:
		guard_head.rotation.y = lerpf(guard_head.rotation.y, look_yaw,
			clampf(delta * 6.0 + 0.2, 0.0, 1.0))
		# head droops when broken, lifts again as repair ends
		var droop := 0.55 if guard_state == "broken" else 0.0
		guard_head.rotation.x = lerpf(guard_head.rotation.x, droop,
			clampf(delta * 4.0 + 0.15, 0.0, 1.0))
	var lamp_col := Color(1.0, 0.3, 0.2)
	if guard_owned:
		match guard_state:
			"patrol": lamp_col = Color(0.3, 0.95, 0.45) \
				if _guard_target().is_empty() else Color(1.0, 0.3, 0.2)
			"to_dock": lamp_col = Color(1.0, 0.6, 0.15)
			"refill": lamp_col = Color(1.0, 0.85, 0.25)
			"broken": lamp_col = Color(1.0, 0.15, 0.1) \
				if sin(t * 7.0) > 0.0 else Color(0.25, 0.05, 0.05)
			"repairing": lamp_col = Color(1.0, 0.7, 0.15) \
				if sin(t * 10.0) > 0.0 else Color(0.4, 0.28, 0.08)
	if guard_lamp_mat:
		guard_lamp_mat.albedo_color = lamp_col
		guard_lamp_mat.emission = lamp_col
		guard_lamp_mat.emission_energy_multiplier = \
			1.4 + sin(t * 5.0) * 0.8


func _aim_target() -> Vector3:
	var from := camera.global_position
	var dir := -camera.global_transform.basis.z
	var space := get_world_3d().direct_space_state
	var query := PhysicsRayQueryParameters3D.create(from, from + dir * 9.0)
	query.exclude = [player.get_rid()]
	var hit := space.intersect_ray(query)
	return hit["position"] if hit else from + dir * 4.5

func _use_pump() -> void:
	if riding_dozer or riding_tank:
		return
	_use_pump_at(_aim_target())

func _use_pump_at(target: Vector3) -> void:
	if not pump_owned:
		var near_sale := _near_pump_sale()
		if not near_sale:
			_show_notice("ポンプは村の池のそばで¥%d（バケツのアップグレード）" % PUMP_COST)
		elif money < PUMP_COST:
			_show_notice("ポンプは¥%d（あと¥%d）壊して稼ごう" % [PUMP_COST, PUMP_COST - money])
		else:
			money -= PUMP_COST
			pump_owned = true
			_show_notice("ポンプを買った！バケツと入れ替え。水を見てBで吸水口、行き先を見てBで放水開始（%dL/秒）" % int(PUMP_RATE))
			if bucket_root: bucket_root.visible = false  # bucket traded in
		_update_hud()
		return
	if pump_state == 2:
		_stop_pump("ポンプ停止")
		return
	if pump_state == 0:
		var pool := _pool_at(Vector2(target.x, target.z), 0.9, target.y)
		if pool.is_empty() and not _is_unbounded_water(target):
			_show_notice("吸水口は水の中に：池・川・海を見てB")
			return
		pump_source = pool
		pump_intake = target
		pump_state = 1
		_show_notice("吸水口セット（%s）。行き先を見てBで放水開始" % (
			pool["name"] if not pool.is_empty() else "海・川"))
	else:
		var pool := _pool_at(Vector2(target.x, target.z), 0.9, target.y, true)
		if not pool.is_empty() and pool == pump_source:
			_show_notice("吸水口と同じ水域には放水できない")
			return
		pump_outlet = target
		if not pool.is_empty():
			pump_dest = pool
		elif _is_unbounded_water(target):
			pump_dest = {}
		else:
			var bottom := height_at(target.x, target.z) + 0.02
			if target.y < bottom:
				bottom = target.y + 0.02
			pump_dest = _make_pool(Vector2(target.x, target.z), 1.15,
				bottom, 0.0, "ため水")
		pump_moved = 0.0
		pump_state = 2
		_build_pump_visual()
		_show_notice("ポンプ稼働！%dL/秒で移送中（Pで停止）" % int(PUMP_RATE))
	_update_hud()

func _stop_pump(why: String) -> void:
	pump_state = 0
	pump_source = {}
	pump_dest = {}
	if pump_root:
		pump_root.queue_free()
		pump_root = null
	_show_notice("%s（今回%dL移した）" % [why, int(pump_moved)])
	_update_hud()

func _update_pump(delta: float) -> void:
	if pump_state != 2:
		return
	var want := PUMP_RATE * delta
	var moved := want
	if not pump_source.is_empty():
		moved = _pool_take(pump_source, want)
	if moved <= 0.01:
		_stop_pump("吸水口の水が空になった")
		return
	if not pump_dest.is_empty():
		_pool_add(pump_dest, moved)
	if _douse_at(pump_outlet, 3.5) > 0:
		_show_notice("ポンプの放水で火を消した！")
	pump_moved += moved
	pump_total_moved += moved
	if pump_root and Engine.get_physics_frames() % 20 == 0:
		_update_hud()

func _hose_between(a: Vector3, b: Vector3, color: Color) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var cyl := CylinderMesh.new()
	cyl.top_radius = 0.09
	cyl.bottom_radius = 0.09
	cyl.height = 1.0
	cyl.radial_segments = 10
	mi.mesh = cyl
	var mat := _mat()
	mat.albedo_color = color
	mat.roughness = 0.6
	mi.material_override = mat
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var mid := (a + b) * 0.5
	mi.position = mid
	var d := b - a
	mi.scale = Vector3(1, d.length(), 1)
	if d.length() > 0.01:
		mi.transform.basis = Basis.looking_at(d.normalized(), Vector3.UP) \
			* Basis(Vector3.RIGHT, PI / 2.0)
		mi.scale = Vector3(1, d.length(), 1)
	return mi

func _build_pump_visual() -> void:
	if pump_root:
		pump_root.queue_free()
	pump_root = Node3D.new()
	add_child(pump_root)
	var mid := (pump_intake + pump_outlet) * 0.5
	mid.y = height_at(mid.x, mid.z) + 0.35
	var unit := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = Vector3(0.95, 0.64, 0.7)
	unit.mesh = box
	var umat := _mat()
	umat.albedo_color = Color(0.85, 0.3, 0.12)
	unit.material_override = umat
	unit.position = mid
	unit.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	pump_root.add_child(unit)
	# dark contact patch so the unit reads as sitting on the ground
	var patch := MeshInstance3D.new()
	var disc := CylinderMesh.new()
	disc.top_radius = 0.75
	disc.bottom_radius = 0.75
	disc.height = 0.04
	disc.radial_segments = 16
	patch.mesh = disc
	var pmat := _mat()
	pmat.albedo_color = Color(0.1, 0.12, 0.08, 0.45)
	pmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	pmat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED
	patch.material_override = pmat
	patch.position = Vector3(mid.x, height_at(mid.x, mid.z) + 0.06, mid.z)
	patch.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	pump_root.add_child(patch)
	pump_root.add_child(_hose_between(pump_intake, mid, Color(0.12, 0.35, 0.75)))
	pump_root.add_child(_hose_between(mid, pump_outlet, Color(0.2, 0.6, 0.95)))
	# outlet splash: a pale cone where the water lands
	var splash := MeshInstance3D.new()
	var cone := CylinderMesh.new()
	cone.top_radius = 0.05
	cone.bottom_radius = 0.42
	cone.height = 0.8
	cone.radial_segments = 12
	splash.mesh = cone
	var smat := _mat()
	smat.albedo_color = Color(0.75, 0.9, 1.0, 0.75)
	smat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	smat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED
	splash.material_override = smat
	splash.position = pump_outlet + Vector3(0, 0.35, 0)
	splash.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	pump_root.add_child(splash)

func _in_water(pos: Vector3) -> bool:
	# only real water: the sea where the seabed is below sea level, or
	# inside the river channel below its surface. Dry dug ground is not.
	if pos.y < SEA_Y + 0.25 and height_at(pos.x, pos.z) < SEA_Y - 0.05 \
			and Vector2(pos.x, pos.z).length() > 50.0:
		return true
	var ri := river_info(Vector2(pos.x, pos.z))
	if ri["dist"] < 2.0 and float(ri["s"]) >= dam_lake_s0 \
			and float(ri["s"]) <= dam_lake_s1 and not dam_lake.is_empty():
		# drained dam-lake bed is dry ground, not water (v0.050)
		return float(dam_lake["volume"]) > 0.5 \
			and pos.y < _pool_surface_y(dam_lake) + 0.25
	if ri["dist"] < 2.0 and pos.y < float(ri["water_y"]) + 0.25:
		return true
	var pool := _pool_at(Vector2(pos.x, pos.z), 0.0, pos.y)
	return not pool.is_empty() and pos.y < _pool_surface_y(pool) + 0.25

func _water_surface_y(pos: Vector3) -> float:
	# surface height of the real water body at this spot, or -999 dry.
	# Same sources as _in_water: sea / river / bounded pools only.
	if height_at(pos.x, pos.z) < SEA_Y - 0.05 \
			and Vector2(pos.x, pos.z).length() > 50.0:
		return SEA_Y
	var ri := river_info(Vector2(pos.x, pos.z))
	if ri["dist"] < 2.0:
		if float(ri["s"]) >= dam_lake_s0 and float(ri["s"]) <= dam_lake_s1 \
				and not dam_lake.is_empty():
			return _pool_surface_y(dam_lake) if float(dam_lake["volume"]) > 0.5 else -999.0
		return float(ri["water_y"])
	var pool := _pool_at(Vector2(pos.x, pos.z), 0.0, pos.y)
	if not pool.is_empty():
		return _pool_surface_y(pool)
	return -999.0

func _update_underwater(delta: float) -> void:
	# v0.110: being underwater is a real state, not walking on the bed.
	# Eye below a real water surface -> teal fog (in _update_darkness),
	# oxygen drains (~35 s), then drowning damage; surfacing refills.
	if not player:
		return
	var surf := _water_surface_y(player.position)
	var eye_y := player.position.y + 1.62
	eye_underwater = surf > -900.0 and eye_y < surf
	water_depth = maxf(0.0, surf - eye_y) if eye_underwater else 0.0
	if eye_underwater:
		oxygen = maxf(0.0, oxygen - delta * 100.0 / 35.0)
		if oxygen <= 0.0:
			hp -= 8.0 * delta
			if hp <= 0.0:
				hp = 100.0
				oxygen = 100.0
				money = int(money * 0.75)
				player.position = Vector3(0, height_at(0, 27) + 2.0, 27)
				player.velocity = Vector3.ZERO
				_show_notice("溺れて岸に打ち上げられた…")
		bubble_t -= delta
		if bubble_t <= 0.0:
			bubble_t = 0.18
			var bub := MeshInstance3D.new()
			var sph := SphereMesh.new()
			sph.radius = 0.045
			sph.height = 0.09
			sph.radial_segments = 8
			sph.rings = 6
			bub.mesh = sph
			var bm := _mat()
			bm.albedo_color = Color(0.85, 0.95, 1.0, 0.55)
			bm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			bub.material_override = bm
			bub.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			bub.position = player.position + Vector3(rng.randf_range(-0.25, 0.25),
				1.45, rng.randf_range(-0.25, 0.25))
			bub.set_meta("bubble", 0.0)
			add_child(bub)
			bubbles.append(bub)
	else:
		oxygen = minf(100.0, oxygen + delta * 45.0)
	for i in range(bubbles.size() - 1, -1, -1):
		var bub2: MeshInstance3D = bubbles[i]
		if not is_instance_valid(bub2):
			bubbles.remove_at(i)
			continue
		bub2.position.y += delta * 1.1
		bub2.position.x += sin(Time.get_ticks_msec() * 0.01 + float(i)) * delta * 0.15
		var age := float(bub2.get_meta("bubble")) + delta
		bub2.set_meta("bubble", age)
		if age > 1.6 or bub2.position.y > _water_surface_y(bub2.position):
			bub2.queue_free()
			bubbles.remove_at(i)

func _spawn_steam(pos: Vector3) -> void:
	# white steam where bucket/pump water hits fire: puffs rise, swell
	# and fade over ~1.6 s (updated in _update_fires)
	for i in 6:
		var mi := MeshInstance3D.new()
		var sph := SphereMesh.new()
		sph.radius = 0.32
		sph.height = 0.64
		sph.radial_segments = 10
		sph.rings = 6
		mi.mesh = sph
		var mat := _mat()
		mat.albedo_color = Color(0.95, 0.97, 1.0, 0.55)
		mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED
		mi.material_override = mat
		mi.position = pos + Vector3(rng.randf_range(-0.7, 0.7),
			rng.randf_range(0.2, 1.0), rng.randf_range(-0.7, 0.7))
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(mi)
		steam_puffs.append({"mi": mi, "t": rng.randf_range(0.0, 0.3)})

func _fire_near(pos: Vector3, radius: float) -> bool:
	for fire in fires:
		if (fire["pos"] as Vector3).distance_to(pos) <= radius:
			return true
	for b in burning:
		var body = b["body"]
		if is_instance_valid(body) and body.global_position.distance_to(pos) <= radius:
			return true
	return false

func _douse_at(pos: Vector3, radius: float) -> int:
	# bucket/pump water on a fire (v0.049): flames die, burning wood
	# stops charring (stays blackened, can burn again), a burning tree
	# is saved standing. Returns how many fires went out.
	var doused := 0
	for i in range(fires.size() - 1, -1, -1):
		if (fires[i]["pos"] as Vector3).distance_to(pos) <= radius:
			var root = fires[i]["root"]
			if is_instance_valid(root):
				root.queue_free()
			fires.remove_at(i)
			doused += 1
	for i in range(burning.size() - 1, -1, -1):
		var body = burning[i]["body"]
		if is_instance_valid(body) and body.global_position.distance_to(pos) <= radius:
			body.remove_meta("burning")
			for c in body.get_children():
				if c is MeshInstance3D and c.material_override is StandardMaterial3D:
					(c.material_override as StandardMaterial3D).emission_enabled = false
			burning.remove_at(i)
			doused += 1
	for i in range(burning_trees.size() - 1, -1, -1):
		var rec: Dictionary = burning_trees[i]["rec"]
		if (rec["pos"] as Vector3).distance_to(pos) <= radius + 2.0:
			rec["state"] = 0
			for part in rec["parts"]:
				var mm: MultiMesh = tree_mms[int(part["batch"])]
				if mm != null:
					mm.set_instance_transform(int(part["idx"]), part["xf"])
			burning_trees.remove_at(i)
			doused += 1
	if doused > 0:
		fires_doused += doused
		_spawn_steam(pos)
	return doused

func _ignite(pos: Vector3, life := 9.0, big := true) -> void:
	# real fire at a broken fuel source: emissive flame tongues, a real
	# point light, a scorched patch on the ground, and spread (below).
	# Water puts it out before it starts; concurrent fires are capped so
	# a whole burning house cannot melt the frame rate with point lights.
	if _in_water(pos) or fires.size() >= 14:
		return
	if raining and pos.y > -2.0:
		life *= 0.35  # rain beats a surface fire down fast
	fires_started += 1
	var root := Node3D.new()
	root.position = pos
	add_child(root)
	var flames: Array = []
	var n := 7 if big else 4
	for i in n:
		var f := MeshInstance3D.new()
		var cone := CylinderMesh.new()
		cone.radial_segments = 10
		var r := rng.randf_range(0.45, 0.75) if big else rng.randf_range(0.25, 0.4)
		cone.top_radius = 0.03
		cone.bottom_radius = r
		cone.height = r * 3.6
		f.mesh = cone
		var a := rng.randf_range(0, TAU)
		var d := rng.randf_range(0.0, 0.85 if big else 0.4)
		f.position = Vector3(cos(a) * d, r * 1.7, sin(a) * d)
		var fm := _mat()
		var hot := rng.randf()
		fm.albedo_color = Color(0.85, 0.16 + hot * 0.2, 0.02)
		fm.emission_enabled = true
		fm.emission = Color(0.9, 0.2 + hot * 0.2, 0.01)
		fm.emission_energy_multiplier = 0.9
		f.material_override = fm
		f.rotation = Vector3(rng.randf_range(-0.22, 0.22), 0, rng.randf_range(-0.22, 0.22))
		f.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		root.add_child(f)
		flames.append(f)
	var light := OmniLight3D.new()
	light.position.y = 1.2
	light.light_color = Color(1.0, 0.5, 0.18)
	light.light_energy = 2.6 if big else 1.6
	light.omni_range = 13.0 if big else 8.0
	light.omni_attenuation = 1.0
	root.add_child(light)
	# scorched ground stays after the flames die
	var scorch := MeshInstance3D.new()
	var disc := CylinderMesh.new()
	disc.radial_segments = 18
	disc.top_radius = 1.5 if big else 0.9
	disc.bottom_radius = disc.top_radius
	disc.height = 0.06
	scorch.mesh = disc
	scorch.position = Vector3(pos.x, height_at(pos.x, pos.z) + 0.16, pos.z)
	var smat2 := _mat()
	smat2.albedo_color = Color(0.08, 0.07, 0.06)
	scorch.material_override = smat2
	scorch.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(scorch)
	fires.append({"root": root, "light": light, "flames": flames,
		"t": 0.0, "life": life, "spread": 0.0, "pos": pos, "big": big})

func _set_burning(body: RigidBody3D) -> void:
	# a wooden block catches: it chars, glows, burns for a few seconds
	# with its own small fire, then breaks into fragments like any
	# smashed block. Falling into the river/sea puts it out instead.
	if body.has_meta("burning") or _in_water(body.global_position):
		return
	if raining and body.global_position.y > -2.0:
		return  # soaked wood does not catch
	body.set_meta("burning", true)
	for c in body.get_children():
		if c is MeshInstance3D and c.material_override is StandardMaterial3D:
			var m: StandardMaterial3D = c.material_override
			m.albedo_color = Color(0.16, 0.1, 0.07)
			m.emission_enabled = true
			m.emission = Color(0.85, 0.25, 0.03)
			m.emission_energy_multiplier = 0.7
	burning.append({"body": body, "t": 0.0})
	_ignite(body.global_position + Vector3(0, 0.25, 0), 5.0, false)
	if wood_burned == 0 and burning.size() == 1:
		_show_notice("木に火が燃え移った！燃え広がる前に水へ落とせば消える")

func _update_burning(delta: float) -> void:
	for i in range(burning.size() - 1, -1, -1):
		var entry: Dictionary = burning[i]
		var body = entry["body"]  # may already be freed by a neighbour
		if not is_instance_valid(body):
			burning.remove_at(i)
			continue
		if _in_water(body.global_position) or (raining and body.global_position.y > -2.0):
			body.remove_meta("burning")  # doused: charred but standing
			burning.remove_at(i)
			continue
		entry["t"] = float(entry["t"]) + delta
		if float(entry["t"]) >= 3.6:
			var bp: Vector3 = body.global_position
			burning.remove_at(i)
			wood_burned += 1
			_explode_blocks(bp, 0.3, 99)  # burned through: it crumbles

func _ignite_tree(rec: Dictionary, force := false) -> void:
	# a tree catches from a nearby fire (v0.042): flames in the canopy,
	# foliage burns away over ~6 s, the trunk is left as a charred stump.
	# Rain-soaked trees do not catch, same as wooden blocks.
	if int(rec["state"]) != 0 or (raining and not force):
		return
	rec["state"] = 1
	# a lightning-struck tree keeps burning through the rain (v0.043)
	burning_trees.append({"rec": rec, "t": 0.0, "struck": force})
	var pos: Vector3 = rec["pos"]
	_ignite(pos + Vector3(0, 2.6 * float(rec["trunk_h"]), 0), 8.0, true)
	if trees_burned == 0 and burning_trees.size() == 1:
		_show_notice("木に火が燃え移った！雨が降れば消える")

func _update_burning_trees(delta: float) -> void:
	for i in range(burning_trees.size() - 1, -1, -1):
		var entry: Dictionary = burning_trees[i]
		var rec: Dictionary = entry["rec"]
		if raining and not bool(entry.get("struck", false)):
			rec["state"] = 0  # doused, still standing (partly scorched)
			burning_trees.remove_at(i)
			continue
		entry["t"] = float(entry["t"]) + delta
		var k := clampf(float(entry["t"]) / 6.0, 0.0, 1.0)
		for part in rec["parts"]:
			var mm: MultiMesh = tree_mms[int(part["batch"])]
			if mm == null:
				continue
			var xf: Transform3D = part["xf"]
			if part["trunk"]:
				# trunk burns down to a stump, base stays on the ground
				var sy := lerpf(1.0, 0.22, k)
				var origin: Vector3 = xf.origin
				origin.y = (rec["pos"] as Vector3).y + 1.2 * float(rec["trunk_h"]) * sy
				mm.set_instance_transform(int(part["idx"]),
					Transform3D(xf.basis.scaled(Vector3(1, sy, 1)), origin))
			else:
				# foliage is consumed: puffs shrink toward nothing
				var s := maxf(1.0 - k * 0.97, 0.001)
				mm.set_instance_transform(int(part["idx"]),
					Transform3D(xf.basis.scaled(Vector3(s, s, s)), xf.origin))
		if k >= 1.0:
			rec["state"] = 2
			_set_trunk_body(rec, 0.22)
			trees_burned += 1
			destroyed += 1
			burning_trees.remove_at(i)
			# the stump is not the end: it sprouts again (v0.044)
			regrowing_trees.append({"rec": rec, "t": 0.0, "sprouted": false})

func _update_regrowing(delta: float) -> void:
	# forest regeneration (v0.044): a charred stump rests ~20 s, then a
	# sprout rises from it and grows back into the same tree over ~40 s.
	# Rain feeds it (2.5x). The real trunk/canopy parts scale back up
	# from the stump, so the regrown tree can burn (and regrow) again.
	for i in range(regrowing_trees.size() - 1, -1, -1):
		var entry: Dictionary = regrowing_trees[i]
		var rec: Dictionary = entry["rec"]
		entry["t"] = float(entry["t"]) + delta * (2.5 if raining else 1.0)
		var t := float(entry["t"])
		if t < 20.0:
			continue
		if not bool(entry["sprouted"]):
			entry["sprouted"] = true
			if trees_regrown == 0:
				_show_notice("焼け跡の切り株から芽が出た。雨が降ると早く育つ")
		var k := clampf((t - 20.0) / 40.0, 0.0, 1.0)
		var e := k * k * (3.0 - 2.0 * k)  # smoothstep growth
		_set_trunk_body(rec, lerpf(0.22, 1.0, e))
		var base_y := (rec["pos"] as Vector3).y
		for part in rec["parts"]:
			var mm: MultiMesh = tree_mms[int(part["batch"])]
			if mm == null:
				continue
			var xf: Transform3D = part["xf"]
			if part["trunk"]:
				var sy := lerpf(0.22, 1.0, e)
				var origin: Vector3 = xf.origin
				origin.y = base_y + 1.2 * float(rec["trunk_h"]) * sy
				mm.set_instance_transform(int(part["idx"]),
					Transform3D(xf.basis.scaled(Vector3(1, sy, 1)), origin))
			else:
				# canopy puffs start as a small sprout at stump height
				# and rise / swell back to their original places
				var sc := maxf(lerpf(0.04, 1.0, e), 0.001)
				var origin2: Vector3 = xf.origin
				origin2.y = lerpf(base_y + 0.55, xf.origin.y, e)
				mm.set_instance_transform(int(part["idx"]),
					Transform3D(xf.basis.scaled(Vector3(sc, sc, sc)), origin2))
		if k >= 1.0:
			rec["state"] = 0
			rec["hp"] = rec["max_hp"]
			_set_trunk_body(rec, 1.0)
			trees_regrown += 1
			regrowing_trees.remove_at(i)
			_show_notice("森が戻った。焼けた木がまた育った")

func _update_fires(delta: float) -> void:
	for i in range(steam_puffs.size() - 1, -1, -1):
		var puff: Dictionary = steam_puffs[i]
		puff["t"] = float(puff["t"]) + delta
		var mi: MeshInstance3D = puff["mi"]
		if float(puff["t"]) > 1.6 or not is_instance_valid(mi):
			if is_instance_valid(mi):
				mi.queue_free()
			steam_puffs.remove_at(i)
			continue
		var k := float(puff["t"]) / 1.6
		mi.position.y += delta * 1.1
		var sc := 1.0 + k * 1.8
		mi.scale = Vector3(sc, sc, sc)
		(mi.material_override as StandardMaterial3D).albedo_color.a = 0.55 * (1.0 - k)
	_update_burning(delta)
	_update_burning_trees(delta)
	_update_regrowing(delta)
	_update_tree_motion(delta)
	var tsec := Time.get_ticks_msec() / 1000.0
	for i in range(fires.size() - 1, -1, -1):
		var fire: Dictionary = fires[i]
		fire["t"] = float(fire["t"]) + delta * (3.0 if raining and (fire["pos"] as Vector3).y > -2.0 else 1.0)
		var root = fire["root"]
		if not is_instance_valid(root) or float(fire["t"]) > float(fire["life"]) \
				or _in_water(fire["pos"]):
			if is_instance_valid(root):
				root.queue_free()
			fires.remove_at(i)
			continue
		var fade := clampf((float(fire["life"]) - float(fire["t"])) / 2.0, 0.15, 1.0)
		var flames: Array = fire["flames"]
		for j in flames.size():
			var fl: MeshInstance3D = flames[j]
			var s := (1.0 + sin(tsec * 13.0 + j * 1.7) * 0.22) * fade
			fl.scale = Vector3(s, (2.0 - s) * fade + 0.2, s)
		var light: OmniLight3D = fire["light"]
		light.light_energy = (2.6 if fire["big"] else 1.6) * fade \
			* (1.0 + sin(tsec * 17.0 + i) * 0.18)
		# spread: every second, flammables nearby catch and blow.
		# The other pump and the jerrycans are within reach of a pump
		# fire, so one broken pump can take the whole station.
		fire["spread"] = float(fire["spread"]) + delta
		if float(fire["spread"]) >= 1.0 and float(fire["t"]) > 1.5 and not raining:
			fire["spread"] = 0.0
			var pos: Vector3 = fire["pos"]
			var space := get_world_3d().direct_space_state
			var q := PhysicsShapeQueryParameters3D.new()
			var sph := SphereShape3D.new()
			sph.radius = 5.2 if fire["big"] else 3.0
			q.collision_mask = 1
			q.shape = sph
			q.transform = Transform3D(Basis.IDENTITY, pos)
			var nearest_wood: RigidBody3D = null
			var nearest_d := 1e9
			for r in space.intersect_shape(q, 64):
				var body: Object = r["collider"]
				if body is RigidBody3D and (body.has_meta("pump") \
						or body.has_meta("jerrycan") or body.has_meta("barrel")):
					var bp: Vector3 = body.global_position
					_explode(bp, 3.2, 99)  # catches fire / blows via _explode_blocks
					nearest_wood = null
					break
				if body is RigidBody3D and body.has_meta("wood") \
						and not body.has_meta("burning"):
					var wd := pos.distance_to(body.global_position)
					if wd < nearest_d:
						nearest_d = wd
						nearest_wood = body
			if nearest_wood:
				_set_burning(nearest_wood)
			# trees catch too, and a burning tree's own fire can take
			# its neighbours: forest fire, one tree per spread tick
			var reach := 6.5 if fire["big"] else 4.0
			var nearest_tree: Dictionary = {}
			var nearest_td := reach
			for rec in tree_records:
				if int(rec["state"]) != 0:
					continue
				var tp: Vector3 = rec["pos"]
				var td := Vector2(tp.x - pos.x, tp.z - pos.z).length()
				if td < nearest_td:
					nearest_td = td
					nearest_tree = rec
			if not nearest_tree.is_empty():
				_ignite_tree(nearest_tree)

func _build_rain() -> void:
	# one MultiMesh of thin falling streaks around the player (v0.041)
	var drop := BoxMesh.new()
	drop.size = Vector3(0.04, 0.85, 0.04)
	rain_mm = MultiMesh.new()
	rain_mm.transform_format = MultiMesh.TRANSFORM_3D
	rain_mm.mesh = drop
	rain_mm.instance_count = 700
	var rrng := RandomNumberGenerator.new()
	rrng.seed = 20261219
	for i in 700:
		rain_drops.append(Vector3(rrng.randf_range(-19, 19),
			rrng.randf_range(0, 22), rrng.randf_range(-19, 19)))
	rain_mi = MultiMeshInstance3D.new()
	rain_mi.multimesh = rain_mm
	rain_mi.custom_aabb = AABB(Vector3(-110, -25, -110), Vector3(220, 70, 220))
	rain_mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var rmat := _mat()
	rmat.albedo_color = Color(0.8, 0.88, 1.0, 0.7)
	rmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	rmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	rain_mi.material_override = rmat
	rain_mi.visible = false
	add_child(rain_mi)

func _set_rain(on: bool) -> void:
	raining = on
	if on:
		lightning_timer = rng.randf_range(6.0, 12.0)
		_show_notice("雷雨が来た。火は消え川は増水、地面が濡れて窪みに水たまり")
	else:
		if day_factor(day_hour) > 0.4:
			rainbow_timer = 45.0  # rainbow after the storm (v0.043)
			_show_notice("雨が上がって虹が出た。地面はまだ濡れている")
		else:
			_show_notice("雨が上がった")
	_update_hud()

func _build_rainbow() -> void:
	# six translucent bands standing in the northern sky after rain
	rainbow_root = Node3D.new()
	var cols := [Color(0.95,0.25,0.2), Color(0.98,0.55,0.15), Color(0.98,0.85,0.2),
		Color(0.3,0.85,0.35), Color(0.25,0.55,0.95), Color(0.55,0.35,0.9)]
	for i in cols.size():
		var mi := MeshInstance3D.new()
		var tor := TorusMesh.new()
		tor.inner_radius = 58.0 - i * 1.6
		tor.outer_radius = 59.6 - i * 1.6
		tor.rings = 48
		tor.ring_segments = 6
		mi.mesh = tor
		mi.rotation.x = PI / 2.0  # stand the ring up, facing the village
		var m := _mat()
		var c: Color = cols[i]
		c.a = 0.0
		m.albedo_color = c
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		mi.material_override = m
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		rainbow_mats.append(m)
		rainbow_root.add_child(mi)
	rainbow_root.visible = false
	add_child(rainbow_root)

func _strike_lightning(target := Vector3(9999, 0, 9999)) -> void:
	# a bolt from the storm cloud to the ground (v0.043). Whatever it
	# hits matters: a tree catches despite the rain, a pump blows.
	if target.x > 9000.0:
		var a := rng.randf_range(0.0, TAU)
		var d := rng.randf_range(16.0, 42.0)
		target = player.position + Vector3(cos(a) * d, 0, sin(a) * d)
		target.y = height_at(target.x, target.z)
	lightning_count += 1
	if is_instance_valid(lightning_root):
		lightning_root.queue_free()
	lightning_root = Node3D.new()
	add_child(lightning_root)
	lightning_t = 0.0
	var top := target + Vector3(rng.randf_range(-4, 4), 42.0, rng.randf_range(-4, 4))
	var prev := top
	var bmat := _mat()
	bmat.albedo_color = Color(0.9, 0.95, 1.0)
	bmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	bmat.emission_enabled = true
	bmat.emission = Color(0.85, 0.9, 1.0)
	bmat.emission_energy_multiplier = 2.5
	for i in range(1, 10):
		var k := float(i) / 9.0
		var pt := top.lerp(target, k)
		if i < 9:
			pt += Vector3(rng.randf_range(-1.6, 1.6), 0, rng.randf_range(-1.6, 1.6)) * (1.0 - k)
		var seg := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = Vector3(0.32, 0.32, prev.distance_to(pt))
		seg.mesh = bm
		seg.material_override = bmat
		seg.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		lightning_root.add_child(seg)
		seg.look_at_from_position((prev + pt) * 0.5, pt, Vector3.UP)
		prev = pt
	var flash := OmniLight3D.new()
	flash.position = target + Vector3(0, 9, 0)
	flash.light_color = Color(0.85, 0.9, 1.0)
	flash.light_energy = 9.0
	flash.omni_range = 65.0
	lightning_root.add_child(flash)
	_show_notice("稲妻が落ちた！")
	# consequences at the strike point
	for pump in fuel_pumps:
		if is_instance_valid(pump) and Vector2(pump.global_position.x - target.x,
				pump.global_position.z - target.z).length() < 4.0:
			_explode(pump.global_position, 1.2, 2)  # station blows / burns
			return
	var best: Dictionary = {}
	var best_d := 4.5
	for rec in tree_records:
		if int(rec["state"]) != 0:
			continue
		var tp: Vector3 = rec["pos"]
		var td := Vector2(tp.x - target.x, tp.z - target.z).length()
		if td < best_d:
			best_d = td
			best = rec
	if not best.is_empty():
		_ignite_tree(best, true)

func _update_weather(delta: float) -> void:
	weather_timer -= delta
	if weather_timer <= 0.0:
		_set_rain(not raining)
		weather_timer = rng.randf_range(40.0, 65.0) if raining else rng.randf_range(80.0, 140.0)
	rain_level = move_toward(rain_level, 1.0 if raining else 0.0, delta * 0.25)
	# v0.139: the ground soaks while it rains and dries slowly
	# after (faster in daylight), so puddles outlast the shower
	if rain_level > 0.02:
		ground_wetness = move_toward(ground_wetness, 1.0,
			delta * 0.05 * rain_level)
	else:
		ground_wetness = move_toward(ground_wetness, 0.0,
			delta * (0.005 + 0.013 * day_factor(day_hour)))
	if terrain_mat:
		terrain_mat.set_shader_parameter("wetness", ground_wetness)
		terrain_mat.set_shader_parameter("rain_level", rain_level)
	if rain_level > 0.05:
		# rain is real volume too: each bounded pool gains by its area
		for pool in pools:
			if float(pool["volume"]) > 0.5 and float(pool["bottom_y"]) > -5.0:
				var area := PI * float(pool["radius"]) * float(pool["radius"])
				_pool_add(pool, area * 0.00015 * rain_level * delta * 1000.0)
	if raining and player != null and player.position.y > -2.0:
		lightning_timer -= delta
		if lightning_timer <= 0.0:
			_strike_lightning()
			lightning_timer = rng.randf_range(7.0, 14.0)
	lightning_t += delta
	if lightning_t > 0.35 and is_instance_valid(lightning_root):
		lightning_root.queue_free()
		lightning_root = null
	if rainbow_timer > 0.0:
		rainbow_timer -= delta
	rainbow_alpha = move_toward(rainbow_alpha,
		0.55 if rainbow_timer > 3.0 else 0.0, delta * 0.25)
	if rainbow_root:
		rainbow_root.visible = rainbow_alpha > 0.01
		if rainbow_root.visible and player != null:
			rainbow_root.position = Vector3(player.position.x, 0.0,
				player.position.z - 95.0)
			for m in rainbow_mats:
				var c: Color = m.albedo_color
				c.a = rainbow_alpha
				m.albedo_color = c
	for rmi in river_mis:
		# swollen river, same channel; the dam lake rises by volume
		# instead (rain adds litres to it like any bounded pool)
		rmi.position.y = rain_level * 0.35
	if rain_mi:
		rain_mi.visible = raining and player != null and player.position.y > -2.0
		if rain_mi.visible:
			var base := player.position
			for i in rain_drops.size():
				var d: Vector3 = rain_drops[i]
				d.y -= delta * 19.0
				d.x += delta * (1.2 + wind_dir.x * wind_strength * 3.2)  # wind slant (v0.136)
				d.z += delta * wind_dir.y * wind_strength * 3.2
				if d.y < -1.0:
					d.y = 21.0
					d.x = rng.randf_range(-19, 19)
					d.z = rng.randf_range(-19, 19)
				if d.x > 19.0:
					d.x = -19.0
				rain_drops[i] = d
				rain_mm.set_instance_transform(i, Transform3D(
					Basis(Vector3(0, 0, 1), 0.13), base + d))

func _use_jerrycan() -> void:
	if riding_dozer or riding_tank or riding_airship:
		_show_notice("携行缶は降りてから使う（G）")
		return
	if carrying_can:
		if airship and player.position.distance_to(airship.position) < 8.0 \
				and not (dozer and player.position.distance_to(dozer.position) < 5.5):
			var aadded := minf(CAN_LITRES, FUEL_MAX - airship_fuel)
			airship_fuel += aadded
			carrying_can = false
			_show_notice("携行缶から%dL注いだ（飛行船の燃料%dL）" % [int(aadded), int(airship_fuel)])
		elif tank and player.position.distance_to(tank.position) < 6.0 \
				and not (dozer and player.position.distance_to(dozer.position) < 5.5):
			var tadded := minf(CAN_LITRES, FUEL_MAX - tank_fuel)
			tank_fuel += tadded
			carrying_can = false
			_show_notice("携行缶から%dL注いだ（戦車の燃料%dL）" % [int(tadded), int(tank_fuel)])
		elif dozer and player.position.distance_to(dozer.position) < 5.5:
			var added := minf(CAN_LITRES, FUEL_MAX - fuel)
			fuel += added
			carrying_can = false
			fuel_empty_warned = false
			_show_notice("携行缶から%dL注いだ（燃料%dL）" % [int(added), int(fuel)])
		else:
			_show_notice("携行缶20L所持中：ブルドーザーのそばでGを押すと注げる")
		_update_hud()
		return
	if Vector2(player.position.x, player.position.z).distance_to(PUMP_POS) < 7.0:
		if not _pump_alive():
			_show_notice("ポンプが壊れていて携行缶も買えない…")
		elif money < CAN_COST:
			_show_notice("携行缶は¥%d（あと¥%d）" % [CAN_COST, CAN_COST - money])
		else:
			money -= CAN_COST
			carrying_can = true
			_show_notice("携行缶20Lを買った。ブルドーザーまで運んでそばでG")
	else:
		# v0.096: fuel is a real thing bought at the station, so the
		# empty slot guides you there (distance + compass) instead
		# of selling a can from thin air wherever you stand.
		var to_station := PUMP_POS - Vector2(player.position.x, player.position.z)
		_show_notice("携行缶は給油所で¥%d（%sへ約%dm先）" % [CAN_COST,
			_compass_name(to_station), int(round(to_station.length()))])
	_update_hud()

func _compass_name(d: Vector2) -> String:
	# -z is north (yaw 0 faces it), +x is east
	var ns := "北" if d.y < -0.38 * d.length() else ("南" if d.y > 0.38 * d.length() else "")
	var ew := "東" if d.x > 0.38 * d.length() else ("西" if d.x < -0.38 * d.length() else "")
	return ns + ew if ns + ew != "" else "すぐそば"

func _show_notice(text: String) -> void:
	notice = text
	notice_timer = 4.0
	_update_hud()

func _refresh_held_views() -> void:
	# v0.092 hotbar: only the selected slot is in your hand; the rest
	# sit in their square slots at the bottom of the screen
	var riding := riding_dozer or riding_tank or riding_airship
	if tool_view:
		tool_view.visible = not riding and hotbar_slot == 0
	if bag_root:
		bag_root.visible = not riding and hotbar_slot == 1
	if bucket_root:
		bucket_root.visible = not riding and hotbar_slot == 2 \
			and not pump_owned
	if pump_view:
		pump_view.visible = not riding and hotbar_slot == 2 \
			and pump_owned
	if torch_view:
		torch_view.visible = not riding and hotbar_slot == 3 and torches > 0
	if can_view:
		can_view.visible = not riding and hotbar_slot == 4 \
			and carrying_can

func _set_hand_views_visible(v: bool) -> void:
	# in a vehicle the held item would float over the chase view
	if v:
		_refresh_held_views()
	else:
		for view in [tool_view, bag_root, bucket_root, pump_view,
				torch_view, can_view]:
			if view:
				view.visible = false

func _select_hotbar(slot: int) -> void:
	hotbar_slot = clampi(slot, 0, HOTBAR_SLOTS - 1)
	_refresh_held_views()
	_refresh_hotbar()
	_update_hud()

func _toggle_dozer() -> void:
	if riding_dozer:
		riding_dozer = false
		dozer_speed = 0.0
		var side := Vector3(cos(dozer_yaw), 0, -sin(dozer_yaw))
		var exit_pos := dozer.position + side * 2.4
		player.position = Vector3(exit_pos.x, height_at(exit_pos.x, exit_pos.z) + 0.4,
			exit_pos.z)
		player.velocity = Vector3.ZERO
		_set_hand_views_visible(true)
		_show_notice("ブルドーザーから降りた")
		return
	if dozer == null or player.position.distance_to(dozer.position) > 5.5:
		_show_notice("ブルドーザーのそばでFを押すと乗れる")
		return
	if not dozer_owned:
		if money < DOZER_COST:
			_show_notice("ブルドーザーは¥%d（あと¥%d）" % [DOZER_COST, DOZER_COST - money])
			return
		money -= DOZER_COST
		dozer_owned = true
	riding_dozer = true
	yaw = dozer_yaw
	pitch = -0.3
	_set_hand_views_visible(false)
	_show_notice("ブルドーザー運転中：W/S前進・後退 A/D旋回 Q:ブレード上げ下げ Fで降りる。下ろすと家を薙ぎ倒し地面を削る、上げると速く走れる")
	_update_hud()

func _nearest_vehicle() -> Dictionary:
	# v0.084: the 乗る button exists only beside a vehicle, labelled on
	# that vehicle; 降りる exists only while riding one.
	if player == null:
		return {}
	var best := {}
	var cands := [
		{"name": "ブルドーザー", "node": dozer, "range": 5.5,
			"owned": dozer_owned, "cost": DOZER_COST},
		{"name": "戦車", "node": tank, "range": 6.0,
			"owned": tank_owned, "cost": TANK_COST},
		{"name": "飛行船", "node": airship, "range": 8.0,
			"owned": airship_owned, "cost": AIRSHIP_COST},
	]
	for c in cands:
		var n: Node3D = c["node"]
		if n == null:
			continue
		var d := player.position.distance_to(n.position)
		if d < float(c["range"]) and (best.is_empty()
				or d < float(best["dist"])):
			c["dist"] = d
			best = c
	return best

func _toggle_vehicle() -> void:
	# F / ride button: whichever vehicle you are beside (or riding)
	if riding_airship:
		_toggle_airship()
	elif riding_tank:
		_toggle_tank()
	elif riding_dozer:
		_toggle_dozer()
	elif airship and player.position.distance_to(airship.position) < 8.0:
		_toggle_airship()
	elif tank and player.position.distance_to(tank.position) < 6.0:
		_toggle_tank()
	else:
		_toggle_dozer()

func _toggle_tank() -> void:
	if riding_tank:
		riding_tank = false
		tank_speed = 0.0
		var side := Vector3(cos(tank_yaw), 0, -sin(tank_yaw))
		var exit_pos := tank.position + side * 2.8
		player.position = Vector3(exit_pos.x, height_at(exit_pos.x, exit_pos.z) + 0.4,
			exit_pos.z)
		player.velocity = Vector3.ZERO
		_set_hand_views_visible(true)
		_show_notice("戦車から降りた")
		return
	if tank == null or player.position.distance_to(tank.position) > 6.0:
		_show_notice("戦車のそばでFを押すと乗れる")
		return
	if not tank_owned:
		if money < TANK_COST:
			_show_notice("戦車は¥%d（あと¥%d）" % [TANK_COST, TANK_COST - money])
			return
		money -= TANK_COST
		tank_owned = true
	riding_tank = true
	yaw = tank_yaw
	pitch = -0.25
	_set_hand_views_visible(false)
	_show_notice("戦車運転中：W/S前進・後退 A/D旋回、照準に砲塔が追従。タップ／クリックで主砲発射 Fで降りる")
	_update_hud()

func _fire_cannon() -> void:
	if not riding_tank or cannon_cooldown > 0.0:
		return
	cannon_cooldown = 1.2
	shells_fired += 1
	var dir := -camera.global_transform.basis.z
	var muzzle: Vector3 = tank_turret.global_transform * Vector3(0, 0.46, -4.9)
	var shell := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.14
	sm.height = 0.28
	sm.radial_segments = 8
	sm.rings = 6
	shell.mesh = sm
	var smat := _mat()
	smat.albedo_color = Color(1.0, 0.55, 0.15)
	smat.emission_enabled = true
	smat.emission = Color(1.0, 0.45, 0.1)
	smat.emission_energy_multiplier = 2.0
	shell.material_override = smat
	shell.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	shell.position = muzzle
	add_child(shell)
	shells.append({"node": shell, "vel": dir * 42.0, "t": 0.0})
	tank_speed -= 1.0  # recoil shoves the hull back a little
	_spawn_steam(muzzle)
	_update_hud()

func _update_shells(delta: float) -> void:
	# shells really fly: gravity bends them, a ray each step finds the
	# first thing hit, and the explosion happens exactly there
	for i in range(shells.size() - 1, -1, -1):
		var sh: Dictionary = shells[i]
		var node: MeshInstance3D = sh["node"]
		if not is_instance_valid(node):
			shells.remove_at(i)
			continue
		var vel: Vector3 = sh["vel"]
		vel.y -= float(sh.get("grav", 3.5)) * delta
		sh["vel"] = vel
		sh["t"] = float(sh["t"]) + delta
		var from := node.position
		var to := from + vel * delta
		var space := get_world_3d().direct_space_state
		var query := PhysicsRayQueryParameters3D.create(from, to)
		query.exclude = [player.get_rid()]
		var hit := space.intersect_ray(query)
		if hit:
			_explode(hit["position"], float(sh.get("radius", 2.6)),
				int(sh.get("power", 6)))
			node.queue_free()
			shells.remove_at(i)
		elif float(sh["t"]) > 6.0 or to.y < height_at(to.x, to.z) - 0.1:
			_explode(Vector3(to.x, maxf(to.y, height_at(to.x, to.z)), to.z),
				float(sh.get("radius", 2.6)), int(sh.get("power", 6)))
			node.queue_free()
			shells.remove_at(i)
		else:
			node.position = to

func _update_tank(delta: float, throttle: float, steer: float) -> void:
	# tracked like the dozer, faster, thirstier; turret tracks the aim
	cannon_cooldown = maxf(0.0, cannon_cooldown - delta)
	if tank_fuel <= 0.0:
		throttle = 0.0
		steer = 0.0
	elif absf(throttle) > 0.01 or absf(steer) > 0.01:
		tank_fuel = maxf(0.0, tank_fuel - (0.1 + absf(tank_speed) * 0.06) * delta)
	if absf(tank_speed) < 0.6 and tank_fuel < FUEL_MAX and _pump_alive() \
			and Vector2(tank.position.x, tank.position.z).distance_to(PUMP_POS) < 6.5:
		if money > 0:
			var litres := minf(12.0 * delta, FUEL_MAX - tank_fuel)
			tank_fuel += litres
			fuel_cost_accum += litres * FUEL_PRICE
			var charge := int(fuel_cost_accum)
			if charge > 0:
				charge = mini(charge, money)
				money -= charge
				fuel_cost_accum -= charge
	tank_yaw += steer * delta * 0.7
	var target := throttle * (9.0 if throttle > 0.0 else 4.0)
	tank_speed = move_toward(tank_speed, target, delta * 6.0)
	var fwd := Vector3(-sin(tank_yaw), 0, -cos(tank_yaw))
	tank.position += fwd * tank_speed * delta
	tank.position.x = clampf(tank.position.x, -92.0, 92.0)
	tank.position.z = clampf(tank.position.z, -92.0, 92.0)
	var p := tank.position
	var h_front := height_at(p.x + fwd.x * 1.8, p.z + fwd.z * 1.8)
	var h_back := height_at(p.x - fwd.x * 1.8, p.z - fwd.z * 1.8)
	var side := Vector3(cos(tank_yaw), 0, -sin(tank_yaw))
	var h_left := height_at(p.x - side.x * 1.1, p.z - side.z * 1.1)
	var h_right := height_at(p.x + side.x * 1.1, p.z + side.z * 1.1)
	tank.position.y = maxf(height_at(p.x, p.z),
		(h_front + h_back + h_left + h_right) / 4.0) + 0.05
	tank.rotation = Vector3(
		clampf(atan2(h_back - h_front, 3.6), -0.45, 0.45), tank_yaw,
		clampf(atan2(h_left - h_right, 2.2), -0.4, 0.4))
	if tank_turret:
		tank_turret.rotation = Vector3(clampf(pitch, -0.5, 0.6) * 0.7,
			yaw - tank_yaw, 0)
	var aim_fwd := Vector3(-sin(yaw), 0, -cos(yaw))
	var seat := tank.position - aim_fwd * 7.2 + Vector3(0, 3.6, 0)
	player.position = seat
	player.velocity = Vector3.ZERO
	track_mark_dist += absf(tank_speed) * delta
	if track_mark_dist > 0.95 and absf(tank_speed) > 0.5:
		track_mark_dist = 0.0
		var mark_mesh := BoxMesh.new()
		mark_mesh.size = Vector3.ONE
		for sgn in [-1.0, 1.0]:
			var pos: Vector3 = tank.position + side * (sgn * 1.05)
			pos.y = height_at(pos.x, pos.z) + 0.025
			var mark := _part(self, mark_mesh, pos,
				Color(0.3, 0.26, 0.18), Vector3(0.62, 0.04, 0.85))
			mark.rotation.y = tank_yaw
			track_marks.append(mark)
		while track_marks.size() > 480:
			var old: Node = track_marks.pop_front()
			if is_instance_valid(old):
				old.queue_free()


func _toggle_airship() -> void:
	if riding_airship:
		var ground_y := height_at(airship.position.x, airship.position.z)
		if airship.position.y > ground_y + 4.0:
			_show_notice("高すぎて降りられない！C／降下ボタンで地面近くまで下ろそう（高度%.0fm）"
				% (airship.position.y - ground_y))
			return
		riding_airship = false
		airship_speed = 0.0
		airship_vspeed = 0.0
		var side := Vector3(cos(airship_yaw), 0, -sin(airship_yaw))
		var exit_pos := airship.position + side * 3.2
		player.position = Vector3(exit_pos.x,
			height_at(exit_pos.x, exit_pos.z) + 0.4, exit_pos.z)
		player.velocity = Vector3.ZERO
		_set_hand_views_visible(true)
		_show_notice("飛行船から降りた")
		return
	if airship == null or player.position.distance_to(airship.position) > 8.0:
		_show_notice("飛行船のそばでFを押すと乗れる")
		return
	if not airship_owned:
		if money < AIRSHIP_COST:
			_show_notice("飛行船は¥%d（あと¥%d）" % [AIRSHIP_COST, AIRSHIP_COST - money])
			return
		money -= AIRSHIP_COST
		airship_owned = true
	riding_airship = true
	yaw = airship_yaw
	pitch = -0.22
	_set_hand_views_visible(false)
	_show_notice("飛行船操縦中：W/S前進・後退 A/D旋回 Space上昇 C降下、タップ／クリックで爆弾投下 Fで降りる（低空のみ）")
	_update_hud()

func _drop_bomb() -> void:
	if not riding_airship or bomb_cooldown > 0.0:
		return
	bomb_cooldown = 1.6
	bombs_dropped += 1
	var fwd := Vector3(-sin(airship_yaw), 0, -cos(airship_yaw))
	var bomb := MeshInstance3D.new()
	var sm := SphereMesh.new()
	sm.radius = 0.34
	sm.height = 0.68
	sm.radial_segments = 12
	sm.rings = 8
	bomb.mesh = sm
	bomb.scale = Vector3(1, 1.35, 1)
	var bmat := _mat()
	bmat.albedo_color = Color(0.18, 0.18, 0.2)
	bomb.material_override = bmat
	bomb.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	bomb.position = airship.position + Vector3(0, -0.7, 0)
	add_child(bomb)
	# inherits the ship's motion, then gravity takes it (v0.075)
	shells.append({"node": bomb, "vel": fwd * airship_speed * 0.85
		+ Vector3(0, airship_vspeed - 1.0, 0), "t": 0.0,
		"radius": 3.2, "power": 6, "grav": 15.0})
	_update_hud()

func _update_airship(delta: float, throttle: float, steer: float,
		lift: float) -> void:
	# buoyant flight: lift and thrust burn fuel; empty tanks sink.
	# Altitude is absolute, floored by the real terrain under the ship
	# (plus gondola clearance) and capped well above the village.
	bomb_cooldown = maxf(0.0, bomb_cooldown - delta)
	if airship_fuel <= 0.0:
		throttle = 0.0
		lift = -0.55  # buoyancy gone: settle back to the ground
	elif absf(throttle) > 0.01 or absf(lift) > 0.01 or absf(steer) > 0.01:
		airship_fuel = maxf(0.0, airship_fuel
			- (0.05 + absf(airship_speed) * 0.03 + absf(lift) * 0.08) * delta)
	# refuel landed beside a living pump, like the other vehicles
	var ground_y := height_at(airship.position.x, airship.position.z)
	if absf(airship_speed) < 0.6 and airship.position.y < ground_y + 2.2 \
			and airship_fuel < FUEL_MAX and _pump_alive() \
			and Vector2(airship.position.x, airship.position.z).distance_to(PUMP_POS) < 9.0:
		if money > 0:
			var litres := minf(12.0 * delta, FUEL_MAX - airship_fuel)
			airship_fuel += litres
			fuel_cost_accum += litres * FUEL_PRICE
			var charge := int(fuel_cost_accum)
			if charge > 0:
				charge = mini(charge, money)
				money -= charge
				fuel_cost_accum -= charge
	airship_yaw += steer * delta * 0.38
	var target := throttle * (11.0 if throttle > 0.0 else 4.0)
	airship_speed = move_toward(airship_speed, target, delta * 3.2)
	airship_vspeed = move_toward(airship_vspeed, lift * 3.6, delta * 4.5)
	var fwd := Vector3(-sin(airship_yaw), 0, -cos(airship_yaw))
	airship.position += fwd * airship_speed * delta
	airship.position.x = clampf(airship.position.x, -92.0, 92.0)
	airship.position.z = clampf(airship.position.z, -92.0, 92.0)
	ground_y = height_at(airship.position.x, airship.position.z)
	airship.position.y = clampf(airship.position.y + airship_vspeed * delta,
		ground_y + 1.15, 58.0)
	if airship.position.y <= ground_y + 1.16 and airship_vspeed < 0.0:
		airship_vspeed = 0.0
	# gentle bank into turns and pitch with climb, like a real hull
	airship.rotation = Vector3(clampf(-airship_vspeed * 0.035, -0.14, 0.14),
		airship_yaw, clampf(steer * -0.12, -0.14, 0.14))
	if airship_prop:
		airship_prop.rotation.z += delta * (2.0 + absf(airship_speed) * 2.6
			+ absf(throttle) * 9.0)
	var aim_fwd := Vector3(-sin(yaw), 0, -cos(yaw))
	player.position = airship.position - aim_fwd * 17.5 + Vector3(0, 5.2, 0)
	player.velocity = Vector3.ZERO

func _toggle_blade() -> void:
	if not riding_dozer:
		_show_notice("ブレードの上げ下げはブルドーザー運転中にQ")
		return
	blade_down = not blade_down
	_show_notice("ブレードを下ろした：家を薙ぎ倒し、地面を削る" if blade_down
		else "ブレードを上げた：壊さず速く走れる")

func _apply_blade_lift() -> void:
	# blade, cutting edge and push arms rise together on their pivots
	var lift := blade_lift * 0.9
	if dozer_blade:
		dozer_blade.position.y = 0.72 + lift
		dozer_edge.position.y = 0.16 + lift
	for arm in dozer_arms:
		arm.position.y = 0.62 + lift * 0.55
		arm.rotation.x = 0.1 - blade_lift * 0.35

func _leave_track_marks() -> void:
	# two dark tread prints where the tracks actually rolled; they stay
	# on the ground (capped, oldest fade out of existence) so a drive
	# across the village leaves a visible trail
	var side := Vector3(cos(dozer_yaw), 0, -sin(dozer_yaw))
	var mark_mesh := BoxMesh.new()
	mark_mesh.size = Vector3.ONE
	var fwd := Vector3(-sin(dozer_yaw), 0, -cos(dozer_yaw))
	for sgn in [-1.0, 1.0]:
		for bar in [-0.32, 0.0, 0.32]:
			var pos: Vector3 = dozer.position + side * (sgn * 0.95) \
				+ fwd * bar
			pos.y = height_at(pos.x, pos.z) + 0.025
			var mark := _part(self, mark_mesh, pos,
				Color(0.34, 0.27, 0.19), Vector3(0.52, 0.04, 0.2))
			mark.rotation.y = dozer_yaw
			track_marks.append(mark)
	while track_marks.size() > 480:
		var old: Node = track_marks.pop_front()
		if is_instance_valid(old):
			old.queue_free()

func _dozer_blade_hit() -> void:
	# the blade itself breaks what it touches: wall and foundation
	# blocks fracture into fragments, barrels chain-explode, sheep fly
	var fwd := Vector3(-sin(dozer_yaw), 0, -cos(dozer_yaw))
	var center := dozer.position + fwd * 3.0 + Vector3(0, 0.8, 0)
	_explode_blocks(center, 1.8, 5)
	# lowered blade also scrapes the ground itself: a shallow pass that
	# lowers the heightfield a little and throws the scraped soil aside
	# as real chunks (only above the waterline, so the seabed stays wet)
	if center.y > SEA_Y + 0.3:
		_dozer_scrape(center)

func _dozer_scrape(center: Vector3) -> void:
	var dig_r := 1.5
	var cell := WORLD / GRID
	var changed := false
	var min_ix := clampi(int((center.x - dig_r) / cell + GRID / 2.0), 0, GRID)
	var max_ix := clampi(int((center.x + dig_r) / cell + GRID / 2.0), 0, GRID)
	var min_iz := clampi(int((center.z - dig_r) / cell + GRID / 2.0), 0, GRID)
	var max_iz := clampi(int((center.z + dig_r) / cell + GRID / 2.0), 0, GRID)
	for iz in range(min_iz, max_iz + 1):
		for ix in range(min_ix, max_ix + 1):
			var x := (float(ix) / GRID - 0.5) * WORLD
			var z := (float(iz) / GRID - 0.5) * WORLD
			var d := Vector2(x - center.x, z - center.z).length()
			if d < dig_r:
				var idx := iz * (GRID + 1) + ix
				var floor_y := center.y - 1.1  # blade cannot dig a pit trap
				if heights[idx] > floor_y:
					heights[idx] = maxf(heights[idx] - 0.16 * (1.0 - d / dig_r),
						floor_y)
					changed = true
	if changed:
		_play_sfx("dig", 0.62)  # dozer blade scraping soil (v0.085)
		_rebuild_terrain_region(center, dig_r)
		destroyed += 2
		var soil := RigidBody3D.new()
		soil.position = Vector3(center.x, center.y - 0.2, center.z)
		var scol := CollisionShape3D.new()
		var sshape := BoxShape3D.new()
		sshape.size = Vector3(1.6, 0.35, 1.6)
		scol.shape = sshape
		soil.add_child(scol)
		var smesh := MeshInstance3D.new()
		var sbox := BoxMesh.new()
		sbox.size = sshape.size
		smesh.mesh = sbox
		var smat := _mat()
		smat.albedo_color = Color(0.45, 0.36, 0.26)
		smesh.material_override = smat
		soil.add_child(smesh)
		add_child(soil)
		_fracture_block(soil, center + Vector3(0, -0.4, 0), 2.0, 7.0, "土")
		soil.queue_free()

func _update_dozer(delta: float, throttle: float, steer: float) -> void:
	# tracked vehicle: can turn in place, slower in reverse, body
	# pitches/rolls with the ground under its tracks
	# fuel: driving burns diesel (blade work burns more); an empty
	# tank means the engine is dead - no throttle, no steering
	if fuel <= 0.0:
		throttle = 0.0
		steer = 0.0
		if not fuel_empty_warned:
			fuel_empty_warned = true
			_show_notice("燃料切れ！エンジンが止まった。給油所で携行缶（G・¥500）を買って運ぼう")
	elif absf(throttle) > 0.01 or absf(steer) > 0.01:
		var burn := 0.08 + absf(dozer_speed) * 0.045
		if blade_down and dozer_speed > 1.2:
			burn += 0.12  # pushing soil and walls costs extra
		fuel = maxf(0.0, fuel - burn * delta)
	# refuel: stopped beside a living pump, fuel flows and money drains
	if absf(dozer_speed) < 0.6 and fuel < FUEL_MAX and _pump_alive() \
			and Vector2(dozer.position.x, dozer.position.z).distance_to(PUMP_POS) < 6.0:
		if money > 0:
			var litres := minf(12.0 * delta, FUEL_MAX - fuel)
			fuel += litres
			fuel_cost_accum += litres * FUEL_PRICE
			var charge := int(fuel_cost_accum)
			if charge > 0:
				charge = mini(charge, money)
				money -= charge
				fuel_cost_accum -= charge
			if fuel >= FUEL_MAX - 0.01:
				fuel_empty_warned = false
				_show_notice("満タン！燃料100L")
		elif fuel_empty_warned:
			_show_notice("給油したいがお金がない…壊して稼ごう")
	dozer_yaw += steer * delta * 0.85
	blade_lift = move_toward(blade_lift, 0.0 if blade_down else 1.0,
		delta * 1.6)
	_apply_blade_lift()
	var top := 6.0 if blade_down else 8.0  # raised blade = travel gear
	var target := throttle * (top if throttle > 0.0 else 3.0)
	dozer_speed = move_toward(dozer_speed, target, delta * 7.0)
	var fwd := Vector3(-sin(dozer_yaw), 0, -cos(dozer_yaw))
	dozer.position += fwd * dozer_speed * delta
	dozer.position.x = clampf(dozer.position.x, -92.0, 92.0)
	dozer.position.z = clampf(dozer.position.z, -92.0, 92.0)
	var p := dozer.position
	var h_front := height_at(p.x + fwd.x * 1.6, p.z + fwd.z * 1.6)
	var h_back := height_at(p.x - fwd.x * 1.6, p.z - fwd.z * 1.6)
	var side := Vector3(cos(dozer_yaw), 0, -sin(dozer_yaw))
	var h_left := height_at(p.x - side.x * 1.0, p.z - side.z * 1.0)
	var h_right := height_at(p.x + side.x * 1.0, p.z + side.z * 1.0)
	dozer.position.y = maxf(height_at(p.x, p.z),
		(h_front + h_back + h_left + h_right) / 4.0) + 0.05
	dozer.rotation = Vector3(
		clampf(atan2(h_back - h_front, 3.2), -0.45, 0.45), dozer_yaw,
		clampf(atan2(h_left - h_right, 2.0), -0.4, 0.4))
	# driver sits in the cab; camera just over the roof line
	var seat := dozer.position - fwd * 5.2 + Vector3(0, 2.7, 0)  # chase view: whole vehicle and blade in frame
	player.position = seat
	player.velocity = Vector3.ZERO
	track_mark_dist += absf(dozer_speed) * delta
	if track_mark_dist > 0.95 and absf(dozer_speed) > 0.5:
		track_mark_dist = 0.0
		_leave_track_marks()
	dozer_hit_cooldown = maxf(0.0, dozer_hit_cooldown - delta)
	if blade_down and blade_lift < 0.3 and dozer_speed > 1.2 \
			and dozer_hit_cooldown <= 0.0:
		dozer_hit_cooldown = 0.3
		_dozer_blade_hit()
	# diesel exhaust: grey puffs from the stack while the engine works,
	# rising, swelling and fading (capped, oldest removed)
	exhaust_timer -= delta
	if fuel > 0.0 and (absf(throttle) > 0.01 or absf(steer) > 0.01) \
			and exhaust_timer <= 0.0:
		exhaust_timer = 0.13
		var puff := MeshInstance3D.new()
		var sm := SphereMesh.new()
		sm.radius = 0.16
		sm.height = 0.32
		sm.radial_segments = 8
		sm.rings = 6
		puff.mesh = sm
		var pmat := _mat()
		pmat.albedo_color = Color(0.35, 0.35, 0.37, 0.55)
		pmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		puff.material_override = pmat
		puff.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		puff.position = dozer.position + Vector3(0.5, 2.85, -0.55).rotated(
			Vector3.UP, dozer_yaw)
		add_child(puff)
		exhaust_puffs.append({"node": puff, "t": 0.0})
		while exhaust_puffs.size() > 40:
			var old: Dictionary = exhaust_puffs.pop_front()
			if is_instance_valid(old["node"]):
				(old["node"] as Node).queue_free()
	for i in range(exhaust_puffs.size() - 1, -1, -1):
		var e: Dictionary = exhaust_puffs[i]
		e["t"] = float(e["t"]) + delta
		var node: MeshInstance3D = e["node"]
		if not is_instance_valid(node) or float(e["t"]) > 1.4:
			if is_instance_valid(node):
				node.queue_free()
			exhaust_puffs.remove_at(i)
			continue
		node.position.y += delta * 1.1
		var grow := 1.0 + float(e["t"]) * 1.6
		node.scale = Vector3.ONE * grow
		var m := node.material_override as StandardMaterial3D
		m.albedo_color.a = 0.55 * (1.0 - float(e["t"]) / 1.4)

# ---------- tree felling (v0.137, realism pillar) ----------
# A tap on a trunk is a chop: a pale notch of fresh wood grows in
# the bark, chips and shaken leaves fly as real rubble, and the
# whole tree rocks on a spring around its base and settles. Chop
# through the trunk and it topples away from the blow, scattering
# leaves; trunk, branches and leaf piles land as wood rubble the
# bag collects, and the stump sprouts back like a burned one.
func _set_trunk_body(rec: Dictionary, sy: float) -> void:
	var body: StaticBody3D = rec.get("body")
	var col: CollisionShape3D = rec.get("col")
	if body == null or col == null or not is_instance_valid(body):
		return
	col.scale.y = maxf(sy, 0.05)
	body.position.y = (rec["pos"] as Vector3).y \
		+ 1.2 * float(rec["trunk_h"]) * sy

func _apply_tree_lean(rec: Dictionary, axis: Vector3, angle: float) -> void:
	var rot := Basis(axis.normalized(), angle)
	var base: Vector3 = rec["pos"]
	for part in rec["parts"]:
		var mm: MultiMesh = tree_mms[int(part["batch"])]
		if mm == null:
			continue
		var xf: Transform3D = part["xf"]
		mm.set_instance_transform(int(part["idx"]), Transform3D(
			rot * xf.basis, base + rot * (xf.origin - base)))

func _wood_chip(pos: Vector3, color: Color, impulse: Vector3,
		kg: float, gravity := 1.0) -> void:
	var piece := RigidBody3D.new()
	piece.position = pos
	piece.mass = maxf(0.05, kg * 0.4)
	piece.gravity_scale = gravity
	piece.continuous_cd = 1
	piece.physics_material_override = PhysicsMaterial.new()
	piece.physics_material_override.bounce = 0.2
	piece.physics_material_override.friction = 0.95
	var size := Vector3(rng.randf_range(0.10, 0.26),
		rng.randf_range(0.05, 0.12), rng.randf_range(0.10, 0.26))
	var col := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = size
	col.shape = shape
	piece.add_child(col)
	var mesh := MeshInstance3D.new()
	var prism := PrismMesh.new()
	prism.size = size
	mesh.mesh = prism
	var mat := _mat()
	mat.albedo_color = color.darkened(rng.randf_range(0.0, 0.2))
	mat.roughness = 1.0
	mesh.material_override = mat
	piece.add_child(mesh)
	add_child(piece)
	piece.apply_central_impulse(impulse * piece.mass)
	piece.apply_torque_impulse(Vector3(rng.randf_range(-1, 1),
		rng.randf_range(-1, 1), rng.randf_range(-1, 1)) * 0.06 * piece.mass)
	piece.set_meta("rubble_kg", kg)
	piece.set_meta("rubble_yen", maxi(1, int(round(kg * 3.0))))
	piece.set_meta("rubble_material", "木")
	piece.set_meta("rubble_born_frame", Engine.get_physics_frames())
	fragments.append(piece)
	if fragments.size() > 420:
		fragments = fragments.slice(fragments.size() - 420)
	# weakref: the piece is usually collected into the bag and
	# freed long before this timer fires; capturing the node
	# itself made the lambda error on every collected piece
	var piece_ref: WeakRef = weakref(piece)
	get_tree().create_timer(rng.randf_range(24.0, 36.0)).timeout.connect(
		func() -> void:
			var p: Node = piece_ref.get_ref()
			if p != null:
				p.queue_free())

func _tree_wound(rec: Dictionary, hit_pos: Vector3) -> void:
	# the notch: pale fresh wood wedged into the bark on the side
	# the blow came from, wider and deeper with every chop
	var base: Vector3 = rec["pos"]
	var to_player := player.position - base
	to_player.y = 0.0
	if to_player.length() < 0.01:
		to_player = Vector3.FORWARD
	to_player = to_player.normalized()
	var k := 1.0 - float(rec["hp"]) / float(rec["max_hp"])
	var wound: Node3D = rec.get("wound")
	if wound == null or not is_instance_valid(wound):
		wound = Node3D.new()
		add_child(wound)
		rec["wound"] = wound
		# axe-cut V: two pale slats meeting at a dark slit, flush
		# with the bark rather than a box stuck on the trunk
		for spec in [[Color(0.86, 0.69, 0.45), 0.10, 0.55, 0.44, 0.10],
				[Color(0.82, 0.64, 0.40), -0.10, -0.55, 0.44, 0.10],
				[Color(0.40, 0.26, 0.15), 0.0, 0.08, 0.36, 0.055],
				[Color(0.90, 0.74, 0.52), 0.0, 0.0, 0.30, 0.17]]:
			var mi := MeshInstance3D.new()
			var box := BoxMesh.new()
			box.size = Vector3(float(spec[3]), float(spec[4]), 0.09)
			mi.mesh = box
			var mat := _mat()
			mat.albedo_color = spec[0]
			mat.roughness = 1.0
			mi.material_override = mat
			mi.position = Vector3(0, float(spec[1]),
				0.03 if float(spec[4]) < 0.1 else 0.0)
			mi.rotation.z = float(spec[2])
			wound.add_child(mi)
	var hy := clampf(hit_pos.y - base.y, 0.45, 1.7)
	wound.position = base + to_player * 0.23 + Vector3(0, hy, 0)
	wound.rotation.y = atan2(to_player.x, to_player.z)
	wound.scale = Vector3(0.75 + 0.55 * k, 0.75 + 0.7 * k, 1.0)

func _chop_tree(rec: Dictionary, hit_pos: Vector3, power: int,
		hit_dir: Vector3) -> void:
	if int(rec["state"]) != 0:
		return
	var base: Vector3 = rec["pos"]
	var dir_h := Vector3(hit_dir.x, 0, hit_dir.z)
	if dir_h.length() < 0.01:
		dir_h = base - player.position
		dir_h.y = 0.0
	dir_h = dir_h.normalized()
	rec["hp"] = int(rec["hp"]) - power
	_tree_wound(rec, hit_pos)
	_play_sfx("crack", clampf(1.1 - power * 0.05, 0.7, 1.1))
	# bark chips fly off the notch; shaken leaves drift down
	for i in 4 + power * 2:
		_wood_chip(hit_pos + Vector3(rng.randf_range(-0.1, 0.1),
			rng.randf_range(-0.08, 0.12), rng.randf_range(-0.1, 0.1)),
			Color(0.72, 0.55, 0.36),
			-dir_h * rng.randf_range(0.6, 1.8)
			+ Vector3(rng.randf_range(-0.8, 0.8), rng.randf_range(1.2, 2.4),
				rng.randf_range(-0.8, 0.8)), 0.35)
	var canopy_y := base.y + 3.2 * float(rec["trunk_h"])
	for i in 3 + power:
		_wood_chip(Vector3(base.x + rng.randf_range(-1.2, 1.2), canopy_y,
			base.z + rng.randf_range(-1.2, 1.2)),
			Color(0.25, 0.55, 0.23),
			Vector3(rng.randf_range(-0.7, 0.7), -0.2,
				rng.randf_range(-0.7, 0.7)), 0.2, 0.35)
	# v0.142: fine sawdust off the notch, leaf flakes out of the
	# canopy - the small fraction between the rubble chips
	_spawn_motes(hit_pos, Color(0.88, 0.74, 0.50), 6 + power * 3,
		"sawdust", 1.1, 1.1, 0.05, 0.9)
	_spawn_motes(Vector3(base.x, canopy_y - 0.9, base.z),
		Color(0.30, 0.58, 0.24), 5 + power * 2, "leaf", 1.5, 3.2, 0.17, 0.95)
	# the whole tree rocks away from the blow and settles
	rec["lean_axis"] = Vector3.UP.cross(dir_h).normalized()
	rec["lean_vel"] = float(rec["lean_vel"]) + 0.35 + power * 0.13
	if not swaying_trees.has(rec):
		swaying_trees.append(rec)
	if int(rec["hp"]) <= 0:
		rec["state"] = 3
		rec["fall_dir"] = dir_h
		rec["fall_t"] = 0.0
		rec["leaf_t"] = 0.0
		falling_trees.append(rec)
		swaying_trees.erase(rec)
		_show_notice("木が倒れる！離れろ")
	elif int(rec["hp"]) == int(rec["max_hp"]) - power:
		_show_notice("木に傷が入った。掘り続けると倒れる（あと%dくらい）"
			% int(ceil(float(rec["hp"]) / float(maxi(power, 1)))))
	elif int(rec["hp"]) <= power:
		_show_notice("木がきしんでいる…あと一押し")
	_update_hud()

func _rubble_box(pos: Vector3, size: Vector3, yaw: float, color: Color,
		yen_per_kg: float, kg_per_m3: float) -> void:
	var body := RigidBody3D.new()
	body.position = pos
	body.rotation.y = yaw
	var col := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = size
	col.shape = shape
	body.add_child(col)
	var mesh := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = size
	mesh.mesh = box
	var mat := _mat()
	mat.albedo_color = color
	mat.roughness = 1.0
	mesh.material_override = mat
	body.add_child(mesh)
	add_child(body)
	_fracture_block(body, pos + Vector3(0, -0.6, 0), yen_per_kg,
		kg_per_m3, "木")
	body.queue_free()

func _finish_fall(rec: Dictionary) -> void:
	var base: Vector3 = rec["pos"]
	var dir_h: Vector3 = rec["fall_dir"]
	var th := float(rec["trunk_h"])
	rec["state"] = 2
	rec["lean_angle"] = 0.0
	rec["lean_vel"] = 0.0
	trees_felled += 1
	destroyed += 1
	# canopy gone, trunk left as a stump (same shape as a burned one)
	for part in rec["parts"]:
		var mm: MultiMesh = tree_mms[int(part["batch"])]
		if mm == null:
			continue
		var xf: Transform3D = part["xf"]
		if part["trunk"]:
			var origin: Vector3 = xf.origin
			origin.y = base.y + 1.2 * th * 0.18
			mm.set_instance_transform(int(part["idx"]), Transform3D(
				xf.basis.scaled(Vector3(1, 0.18, 1)), origin))
		else:
			mm.set_instance_transform(int(part["idx"]), Transform3D(
				xf.basis.scaled(Vector3.ONE * 0.001), xf.origin))
	_set_trunk_body(rec, 0.18)
	var wound: Node3D = rec.get("wound")
	if wound != null and is_instance_valid(wound):
		wound.queue_free()
	rec["wound"] = null
	# the fallen tree itself becomes the rubble: trunk in three
	# lengths, two branches, leaf piles where the canopy landed
	var yaw := atan2(dir_h.x, dir_h.z)
	for seg in 3:
		var d := 0.9 + seg * 1.15 * th
		var p := base + dir_h * d
		p.y = height_at(p.x, p.z) + 0.24
		_rubble_box(p, Vector3(0.44, 0.44, 1.25 * th), yaw,
			Color(0.45, 0.32, 0.2), 3.0, 14.0)
	for side in [-1.0, 1.0]:
		var p2: Vector3 = base + dir_h * (2.6 * th) \
			+ Vector3(-dir_h.z, 0, dir_h.x) * side * 0.9
		p2.y = height_at(p2.x, p2.z) + 0.18
		_rubble_box(p2, Vector3(0.22, 0.22, 1.5), yaw + side * 0.7,
			Color(0.4, 0.29, 0.18), 3.0, 12.0)
	for i in 3:
		var p3: Vector3 = base + dir_h * (3.3 * th) + Vector3(
			rng.randf_range(-1.0, 1.0), 0, rng.randf_range(-1.0, 1.0))
		p3.y = height_at(p3.x, p3.z) + 0.2
		_rubble_box(p3, Vector3(1.5, 0.36, 1.5), rng.randf_range(0, TAU),
			Color(0.24, 0.52, 0.22), 2.0, 4.0)
	# landing thud: soil and leaf spray where the canopy hit
	var land: Vector3 = base + dir_h * (3.3 * th)
	for i in 10:
		_wood_chip(land + Vector3(rng.randf_range(-1.4, 1.4), 0.4,
			rng.randf_range(-1.4, 1.4)), Color(0.35, 0.5, 0.25),
			Vector3(rng.randf_range(-2.2, 2.2), rng.randf_range(1.0, 3.0),
				rng.randf_range(-2.2, 2.2)), 0.25, 0.6)
	# v0.142: the canopy landing throws a ring of soil dust and
	# loose leaves that drift off downwind
	_spawn_motes(land + Vector3(0, 0.35, 0), Color(0.55, 0.47, 0.34),
		26, "dust", 2.4, 2.2, 0.38, 0.18)
	_spawn_motes(land + Vector3(0, 0.8, 0), Color(0.30, 0.58, 0.24),
		16, "leaf", 2.2, 3.6, 0.18, 0.95)
	_play_sfx("boom", 1.4)
	_show_notice("木が倒れた！幹も枝も葉も瓦礫（木）になる。袋で集めよう")
	regrowing_trees.append({"rec": rec, "t": 0.0, "sprouted": false})
	_update_hud()

func _update_tree_motion(delta: float) -> void:
	# rocking after a chop: spring around the base, damped
	for i in range(swaying_trees.size() - 1, -1, -1):
		var rec: Dictionary = swaying_trees[i]
		if int(rec["state"]) != 0:
			swaying_trees.remove_at(i)
			continue
		var angle := float(rec["lean_angle"])
		var vel := float(rec["lean_vel"])
		vel += (-16.0 * angle - 1.7 * vel) * delta
		angle += vel * delta
		rec["lean_angle"] = angle
		rec["lean_vel"] = vel
		_apply_tree_lean(rec, rec["lean_axis"], angle)
		if absf(angle) < 0.0015 and absf(vel) < 0.01:
			rec["lean_angle"] = 0.0
			rec["lean_vel"] = 0.0
			_apply_tree_lean(rec, rec["lean_axis"], 0.0)
			swaying_trees.remove_at(i)
	# toppling: creaks slowly, then accelerates to the ground
	for i in range(falling_trees.size() - 1, -1, -1):
		var rec2: Dictionary = falling_trees[i]
		rec2["fall_t"] = float(rec2["fall_t"]) + delta
		var k := clampf(float(rec2["fall_t"]) / 1.8, 0.0, 1.0)
		var angle2 := 1.50 * k * k
		var axis: Vector3 = Vector3.UP.cross(rec2["fall_dir"]).normalized()
		_apply_tree_lean(rec2, axis, angle2)
		rec2["leaf_t"] = float(rec2["leaf_t"]) - delta
		if float(rec2["leaf_t"]) <= 0.0 and k < 0.95:
			rec2["leaf_t"] = 0.22
			var base: Vector3 = rec2["pos"]
			var tip: Vector3 = base + (rec2["fall_dir"] as Vector3) \
				* sin(angle2) * 3.2 * float(rec2["trunk_h"]) \
				+ Vector3(0, cos(angle2) * 3.2 * float(rec2["trunk_h"]), 0)
			for j in 3:
				_wood_chip(tip + Vector3(rng.randf_range(-1.1, 1.1),
					rng.randf_range(-0.6, 0.6),
					rng.randf_range(-1.1, 1.1)),
					Color(0.25, 0.55, 0.23),
					Vector3(rng.randf_range(-0.8, 0.8), -0.3,
						rng.randf_range(-0.8, 0.8)), 0.2, 0.35)
			_spawn_motes(tip, Color(0.30, 0.58, 0.24), 4,
				"leaf", 1.2, 3.4, 0.17, 0.95)
		if k >= 1.0:
			falling_trees.remove_at(i)
			_finish_fall(rec2)


func _build_trees() -> void:
	# Trees as MultiMesh batches: trunks in one draw, canopies as clusters
	# of overlapping puffs in three greens (fluffy, not a single lollipop
	# ball), plus dark conifers for variety. ~180 mesh draws become ~6,
	# which matters for the web build's draw-call count. A separate RNG
	# keeps the downstream vegetation/mob scatter unchanged.
	var tree_rng := RandomNumberGenerator.new()
	tree_rng.seed = 20261217
	var trunk_ts: Array = []
	var canopy_ts: Array = [[], [], []]
	var conifer_ts: Array = []
	for i in 130:
		var x := rng.randf_range(-85, 85)
		var z := rng.randf_range(-85, 85)
		if Vector2(x, z).length() < 20.0 or Vector2(x, z - 27).length() < 9.0:
			continue
		if Vector2(x, z).distance_to(SHAFT_POS) < 10.0:
			continue
		if Vector2(x, z).distance_to(PUMP_POS) < 8.0:
			continue  # no trees growing through the gas station canopy
		if river_info(Vector2(x, z))["dist"] < 3.4:
			continue  # no trees standing in the river
		var gy := height_at(x, z)
		if gy < SEA_Y + 0.6:
			continue
		var r := rng.randf_range(1.4, 2.1)
		tree_count += 1
		var trunk_h := tree_rng.randf_range(0.85, 1.3)
		var parts: Array = []
		var trunk_xf := Transform3D(
			Basis(Vector3.UP, tree_rng.randf_range(0, TAU)).scaled(
				Vector3(1, trunk_h, 1)),
			Vector3(x, gy + 1.2 * trunk_h, z))
		parts.append({"batch": 0, "idx": trunk_ts.size(), "xf": trunk_xf,
			"trunk": true})
		trunk_ts.append(trunk_xf)
		if tree_rng.randf() < 0.28:
			# conifer: three stacked cones, dark green
			for layer in 3:
				var cr := r * (1.05 - layer * 0.28)
				var cone_xf := Transform3D(
					Basis(Vector3.UP, tree_rng.randf_range(0, TAU)).scaled(
						Vector3(cr, r * 0.95, cr)),
					Vector3(x, gy + (2.1 + layer * 1.05) * trunk_h, z))
				parts.append({"batch": 4, "idx": conifer_ts.size(),
					"xf": cone_xf, "trunk": false})
				conifer_ts.append(cone_xf)
		else:
			# broadleaf: main puff plus satellite puffs around it
			var cy := gy + 3.4 * trunk_h
			var gi0 := tree_rng.randi_range(0, 2)
			var main_xf := Transform3D(
				Basis().scaled(Vector3(r, r * 0.95, r)), Vector3(x, cy, z))
			parts.append({"batch": 1 + gi0, "idx": canopy_ts[gi0].size(),
				"xf": main_xf, "trunk": false})
			canopy_ts[gi0].append(main_xf)
			for k in 3:
				var ang := tree_rng.randf_range(0, TAU)
				var pr := r * tree_rng.randf_range(0.5, 0.72)
				var gi := tree_rng.randi_range(0, 2)
				var puff_xf := Transform3D(
					Basis().scaled(Vector3(pr, pr * 0.92, pr)),
					Vector3(x + cos(ang) * r * 0.72,
						cy + tree_rng.randf_range(-0.35, 0.55),
						z + sin(ang) * r * 0.72))
				parts.append({"batch": 1 + gi, "idx": canopy_ts[gi].size(),
					"xf": puff_xf, "trunk": false})
				canopy_ts[gi].append(puff_xf)
		var max_hp := int(round(5.0 + trunk_h * 3.0))
		tree_records.append({"pos": Vector3(x, gy, z), "r": r,
			"trunk_h": trunk_h, "parts": parts, "state": 0,
			"hp": max_hp, "max_hp": max_hp, "lean_axis": Vector3.RIGHT,
			"lean_angle": 0.0, "lean_vel": 0.0, "fall_dir": Vector3.FORWARD,
			"fall_t": 0.0, "leaf_t": 0.0, "wound": null, "body": null,
			"col": null})
	var trunk_mesh := CylinderMesh.new()
	trunk_mesh.radial_segments = 8
	trunk_mesh.top_radius = 0.18
	trunk_mesh.bottom_radius = 0.28
	trunk_mesh.height = 2.4
	tree_mms = [_multimesh(trunk_mesh, Color(0.42, 0.3, 0.2), trunk_ts, true)]
	var puff_mesh := SphereMesh.new()
	puff_mesh.radial_segments = 12
	puff_mesh.rings = 8
	puff_mesh.radius = 1.0
	puff_mesh.height = 2.0
	var greens := [Color(0.18, 0.46, 0.2), Color(0.24, 0.55, 0.23),
		Color(0.33, 0.6, 0.24)]
	for gi in 3:
		tree_mms.append(_multimesh(puff_mesh, greens[gi], canopy_ts[gi], true,
			0.16, 1.0, 0.0))
	var cone_mesh := CylinderMesh.new()
	cone_mesh.radial_segments = 9
	cone_mesh.top_radius = 0.04
	cone_mesh.bottom_radius = 1.0
	cone_mesh.height = 2.0
	tree_mms.append(_multimesh(cone_mesh, Color(0.13, 0.38, 0.22), conifer_ts, true,
		0.09, 1.0, 0.0))
	# v0.137: every trunk is a real body - you bump into it, and a
	# tap that lands on it chops the tree instead of digging behind it
	for ti in tree_records.size():
		var rec: Dictionary = tree_records[ti]
		var tpos: Vector3 = rec["pos"]
		var th := float(rec["trunk_h"])
		var body := StaticBody3D.new()
		body.position = tpos + Vector3(0, 1.2 * th, 0)
		body.set_meta("tree_idx", ti)
		var col := CollisionShape3D.new()
		var shape := CylinderShape3D.new()
		shape.radius = 0.30
		shape.height = 2.4 * th
		col.shape = shape
		body.add_child(col)
		add_child(body)
		rec["body"] = body
		rec["col"] = col

# ---------- underground world (v2) ----------
## Buried cave: corridor -> cavern (ore veins, magma pool, underground lake)
## -> hall of the underground empire. Rock walls/ceilings are static; ore,
## pillars, throne, chests and bridge planks are destructible rigid blocks.
## Water exists only in the underground lake (and the sea) - it never wells
## up from dug ground. Darkness is graded by the player's depth.

func _static_box(pos: Vector3, size: Vector3, color: Color, emission := 0.0) -> StaticBody3D:
	var body := StaticBody3D.new()
	body.position = pos
	var col := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = size
	col.shape = shape
	body.add_child(col)
	var mesh := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = size
	mesh.mesh = box
	var mat := _mat()
	mat.albedo_color = color
	mat.roughness = 0.95
	if emission > 0.0:
		mat.emission_enabled = true
		mat.emission = color
		mat.emission_energy_multiplier = emission
	mesh.material_override = mat
	mesh.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	body.add_child(mesh)
	add_child(body)
	return body

func _sign(text: String, pos: Vector3, rot_y: float, scale_f := 1.0,
		offset := 0.04) -> Array:
	# two labels back to back so the text reads correctly from both sides;
	# offset must clear the board half-thickness or the far label is buried
	# inside the board (v0.175: plot signs pass a centred pos + 0.10)
	var labels: Array = []
	for flip in [0.0, PI]:
		var label := Label3D.new()
		label.text = text
		var facing := Vector3(sin(rot_y + flip), 0, cos(rot_y + flip))
		label.position = pos + facing * offset
		label.rotation.y = rot_y + flip
		label.font_size = 128
		label.pixel_size = 0.0045 * scale_f
		label.modulate = Color(1.0, 0.92, 0.75)
		label.outline_size = 12
		label.outline_modulate = Color(0.15, 0.1, 0.05)
		label.double_sided = false
		if jp_font:
			label.font = jp_font
		add_child(label)
		labels.append(label)
	return labels

# wall along z at fixed x, with an optional door gap (gz0..gz1, top at -12.5)
func _wall_x(x: float, z0: float, z1: float, ceil_y: float, gz0 := 999.0, gz1 := 999.0) -> void:
	var rock := Color(0.3, 0.29, 0.32)
	var h := ceil_y - UNDER_Y
	var cy := UNDER_Y + h / 2.0
	if gz0 > 900.0:
		_static_box(Vector3(x, cy, (z0 + z1) / 2.0), Vector3(1, h, z1 - z0), rock)
	else:
		_static_box(Vector3(x, cy, (z0 + gz0) / 2.0), Vector3(1, h, gz0 - z0), rock)
		_static_box(Vector3(x, cy, (gz1 + z1) / 2.0), Vector3(1, h, z1 - gz1), rock)
		var door_top := UNDER_Y + 3.6
		_static_box(Vector3(x, (door_top + ceil_y) / 2.0, (gz0 + gz1) / 2.0),
			Vector3(1, ceil_y - door_top, gz1 - gz0), rock)

# wall along x at fixed z, with an optional door gap (gx0..gx1)
func _wall_z(z: float, x0: float, x1: float, ceil_y: float, gx0 := 999.0, gx1 := 999.0) -> void:
	var rock := Color(0.3, 0.29, 0.32)
	var h := ceil_y - UNDER_Y
	var cy := UNDER_Y + h / 2.0
	if gx0 > 900.0:
		_static_box(Vector3((x0 + x1) / 2.0, cy, z), Vector3(x1 - x0, h, 1), rock)
	else:
		_static_box(Vector3((x0 + gx0) / 2.0, cy, z), Vector3(gx0 - x0, h, 1), rock)
		_static_box(Vector3((gx1 + x1) / 2.0, cy, z), Vector3(x1 - gx1, h, 1), rock)
		var door_top := UNDER_Y + 3.6
		_static_box(Vector3((gx0 + gx1) / 2.0, (door_top + ceil_y) / 2.0, z),
			Vector3(gx1 - gx0, ceil_y - door_top, 1), rock)

func _room(cx: float, cz: float, w: float, d: float, ceil_y: float, floor_color: Color) -> void:
	_static_box(Vector3(cx, UNDER_Y - 0.5, cz), Vector3(w + 2, 1, d + 2), floor_color)
	var ceil_body := _static_box(Vector3(cx, ceil_y + 0.5, cz), Vector3(w + 2, 1, d + 2), Color(0.24, 0.23, 0.26))
	# v0.110: digging the surface down to this ceiling breaks through
	# into the cave below; until then it is solid rock overhead.
	cave_ceilings.append({"body": ceil_body,
		"rect": Rect2(cx - w * 0.5, cz - d * 0.5, w, d),
		"ceil_y": ceil_y, "opened": false})

func _check_cave_breakthrough(center: Vector3) -> bool:
	for c in cave_ceilings:
		if c["opened"]:
			continue
		var rect: Rect2 = c["rect"]
		if rect.has_point(Vector2(center.x, center.z)) \
				and height_at(center.x, center.z) < float(c["ceil_y"]) + 1.2:
			c["opened"] = true
			(c["body"] as Node3D).queue_free()
			_drop_cave_rope(center)
			_show_notice("掘り抜けた！洞窟を発見した（松明を持って進もう。帰りはロープはしごを登る）")
			for i in 7:
				var rock := _block(Vector3(center.x + rng.randf_range(-1.2, 1.2),
					float(c["ceil_y"]) + 0.4, center.z + rng.randf_range(-1.2, 1.2)),
					Vector3(0.55, 0.45, 0.5), Color(0.38, 0.36, 0.38), 2.0)
				rock.set_meta("value", 30)
				rock.set_meta("frag_color", Color(0.42, 0.4, 0.44))
			return true
	return false

# v0.111: when you dig through into a cave, a rope ladder is dropped
# into the hole you dug (anchored on stakes at the rim), so you can
# always climb back out instead of being trapped or scrambling a slope.
func _drop_cave_rope(center: Vector3) -> void:
	var rim := -100.0
	for a in 12:
		var ang := TAU * float(a) / 12.0
		rim = maxf(rim, height_at(center.x + cos(ang) * 3.0, center.z + sin(ang) * 3.0))
	var top_y := rim + 0.25
	var bottom_y := UNDER_Y + 0.1
	var root := Node3D.new()
	root.position = Vector3(center.x, 0, center.z)
	add_child(root)
	var rope_mat := _mat()
	rope_mat.albedo_color = Color(0.62, 0.48, 0.3)
	var wood_mat := _mat()
	wood_mat.albedo_color = Color(0.45, 0.3, 0.16)
	for side in [-0.32, 0.32]:
		var rope := MeshInstance3D.new()
		var cyl := CylinderMesh.new()
		cyl.top_radius = 0.035
		cyl.bottom_radius = 0.035
		cyl.height = top_y - bottom_y
		rope.mesh = cyl
		rope.position = Vector3(side, (top_y + bottom_y) / 2.0, 0)
		rope.material_override = rope_mat
		root.add_child(rope)
		var stake := MeshInstance3D.new()
		var sbox := BoxMesh.new()
		sbox.size = Vector3(0.14, 0.9, 0.14)
		stake.mesh = sbox
		stake.position = Vector3(side, top_y + 0.15, 0)
		stake.rotation.z = side * 0.5
		stake.material_override = wood_mat
		root.add_child(stake)
	var y := bottom_y + 0.35
	while y < top_y - 0.2:
		var rung := MeshInstance3D.new()
		var rbox := BoxMesh.new()
		rbox.size = Vector3(0.78, 0.07, 0.16)
		rung.mesh = rbox
		rung.position = Vector3(0, y, 0)
		rung.material_override = wood_mat
		root.add_child(rung)
		y += 0.5
	cave_ropes.append({"pos": Vector3(center.x, top_y, center.z), "bottom_y": bottom_y, "root": root})

func _near_cave_rope() -> Dictionary:
	for r in cave_ropes:
		var rp: Vector3 = r["pos"]
		if Vector2(player.position.x - rp.x, player.position.z - rp.z).length() < 1.15 \
				and player.position.y > float(r["bottom_y"]) - 0.6 \
				and player.position.y < rp.y + 0.4:
			return r
	return {}

func _climb_velocity(up: bool, down: bool) -> float:
	if up:
		return 3.2
	if down:
		return -3.0
	return 0.0  # hang on the rope, no gravity

func _ore(pos: Vector3, kind: String) -> void:
	var kinds := {
		"iron": {"value": 300, "color": Color(0.62, 0.5, 0.42), "frag": Color(0.7, 0.45, 0.3), "em": 0.0},
		"gold": {"value": 1200, "color": Color(0.95, 0.75, 0.2), "frag": Color(0.95, 0.8, 0.3), "em": 0.35},
		"diamond": {"value": 5000, "color": Color(0.45, 0.9, 1.0), "frag": Color(0.6, 0.95, 1.0), "em": 0.9},
	}
	var data: Dictionary = kinds[kind]
	var b := _block(pos, Vector3(0.95, 0.95, 0.95), data["color"], 2.5)
	b.rotation = Vector3(rng.randf_range(-0.12, 0.12), rng.randf_range(-0.2, 0.2), rng.randf_range(-0.12, 0.12))
	b.set_meta("value", data["value"])
	b.set_meta("frag_color", data["frag"])
	b.set_meta("ore", kind)
	if data["em"] > 0.0:
		var mat: StandardMaterial3D = b.get_child(1).material_override
		mat.emission_enabled = true
		mat.emission = data["color"]
		mat.emission_energy_multiplier = data["em"]
	ore_count += 1

func _torch_at(pos: Vector3, normal := Vector3.UP) -> void:
	# pos is the mount point (floor surface or wall surface); normal is
	# the surface normal there. A wall torch leans out from the wall on
	# a bracket so the flame and its light sit clear of the geometry
	# (v0.105: before, the flame could end up inside/behind the wall
	# and only its emissive mesh showed, white on black).
	var root := Node3D.new()
	root.position = pos
	var wall := normal.y < 0.5
	if wall:
		var n := Vector3(normal.x, 0, normal.z).normalized()
		if n.length() < 0.5:
			n = Vector3(0, 0, 1)
		var y_axis := (Vector3.UP + n * 0.62).normalized()
		var x_axis := n.cross(y_axis).normalized()
		var z_axis := x_axis.cross(y_axis).normalized()
		root.transform = Transform3D(Basis(x_axis, y_axis, z_axis), pos)
		# bracket from the wall to the stick base, so it reads as mounted
		var bracket := MeshInstance3D.new()
		var bbox := BoxMesh.new()
		bbox.size = Vector3(0.09, 0.09, 0.42)
		bracket.mesh = bbox
		bracket.position = Vector3(0, 0.10, -0.16)
		var bmat := _mat()
		bmat.albedo_color = Color(0.22, 0.18, 0.15)
		bracket.material_override = bmat
		bracket.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		root.add_child(bracket)
	var stick := MeshInstance3D.new()
	var cyl := CylinderMesh.new()
	cyl.radial_segments = 12  # low-poly: web FPS fix
	cyl.top_radius = 0.045
	cyl.bottom_radius = 0.06
	cyl.height = 0.85
	stick.mesh = cyl
	stick.position.y = 0.42
	var smat := _mat()
	smat.albedo_color = Color(0.4, 0.28, 0.16)
	stick.material_override = smat
	stick.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	root.add_child(stick)
	var head := MeshInstance3D.new()
	var hcyl := CylinderMesh.new()
	hcyl.radial_segments = 10
	hcyl.top_radius = 0.085
	hcyl.bottom_radius = 0.06
	hcyl.height = 0.22
	head.mesh = hcyl
	head.position.y = 0.88
	var hmat := _mat()
	hmat.albedo_color = Color(0.16, 0.11, 0.07)
	head.material_override = hmat
	head.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	root.add_child(head)
	var flame := MeshInstance3D.new()
	var sph := SphereMesh.new()
	sph.radial_segments = 14  # low-poly: web FPS fix
	sph.rings = 10
	sph.radius = 0.11
	sph.height = 0.34
	flame.mesh = sph
	flame.position = Vector3(0, 1.08, 0)
	var fmat := _mat()
	fmat.albedo_color = Color(1.0, 0.5, 0.12)
	fmat.emission_enabled = true
	fmat.emission = Color(1.0, 0.45, 0.1)
	fmat.emission_energy_multiplier = 1.15
	flame.material_override = fmat
	flame.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	root.add_child(flame)
	var light := OmniLight3D.new()
	light.position = Vector3(0, 1.18, 0)
	light.light_color = Color(1.0, 0.6, 0.28)
	light.light_energy = TORCH_LIGHT_ENERGY
	light.omni_range = TORCH_LIGHT_RANGE
	light.omni_attenuation = 1.05
	light.shadow_enabled = false
	root.add_child(light)
	add_child(root)
	placed_torches.append({"root": root, "light": light, "flame": flame,
		"phase": rng.randf_range(0, TAU), "normal": normal})

func _update_torch_lights(force := false) -> void:
	# v0.105: keep only omni lights near the player enabled. The
	# Compatibility renderer gives each object a capped light list;
	# with ~20 pre-placed torches plus streetlamps always on, a big
	# underground wall's list filled with far lights and the torch
	# right against it never lit it (flame white, wall black).
	# Sleeping far lights also saves web GPU time. Flames stay
	# visible (emissive) so a distant torch still reads as lit.
	if not player:
		return
	var pp := player.position
	for t in placed_torches:
		var light: OmniLight3D = t["light"]
		light.visible = light.global_position.distance_to(pp) \
			<= LIGHT_CULL_DIST
	for lamp in streetlamps:
		var ll: OmniLight3D = lamp["light"]
		ll.visible = ll.global_position.distance_to(pp) <= LIGHT_CULL_DIST
	for fire in fires:
		var fl: OmniLight3D = fire["light"]
		if is_instance_valid(fl):
			fl.visible = fl.global_position.distance_to(pp) \
				<= LIGHT_CULL_DIST + 6.0

func _buy_torches() -> bool:
	# v0.095: torches are buyable from the hotbar itself. Tapping
	# the empty torch slot (or the buy button / T key) buys a pack,
	# so a phone player who runs out underground is never stuck.
	if money < TORCH_PACK_COST:
		_show_notice("松明%d本は¥%d。お金が足りない（¥%d）瓦礫を袋で売ろう" % [TORCH_PACK_COUNT, TORCH_PACK_COST, money])
		return false
	money -= TORCH_PACK_COST
	torches += TORCH_PACK_COUNT
	torches_bought += TORCH_PACK_COUNT
	_show_notice("松明%d本を¥%dで買った！（%d本）タップで設置" % [TORCH_PACK_COUNT, TORCH_PACK_COST, torches])
	_refresh_held_views()
	_update_hud()
	return true

func place_torch() -> void:
	if torches <= 0:
		_buy_torches()  # empty slot tap buys instead of doing nothing
		return
	var from := camera.global_position
	var dir := -camera.global_transform.basis.z
	var space := get_world_3d().direct_space_state
	var query := PhysicsRayQueryParameters3D.create(from, from + dir * 7.0)
	query.exclude = [player.get_rid()]
	var hit := space.intersect_ray(query)
	var pos: Vector3
	var normal := Vector3.UP
	if hit:
		# mount exactly on the tapped surface; _torch_at leans a wall
		# torch out along the normal so flame/light clear the wall
		pos = hit["position"]
		normal = hit["normal"]
		if normal.y > 0.5:
			pos.y = hit["position"].y  # floor torch stands on the floor
	else:
		pos = player.position + Vector3(-sin(yaw), 0, -cos(yaw)) * 1.2
		pos.y = height_at(pos.x, pos.z) if pos.y > -2.0 else UNDER_Y
	torches -= 1
	_torch_at(pos, normal)
	_update_torch_lights(true)
	_update_hud()

func _under_mob(pos: Vector3, body_color: Color, scale_f: float, bounds: Rect2, crown := false) -> void:
	var mob := Node3D.new()
	mob.position = pos
	var robe := MeshInstance3D.new()
	var cone := CylinderMesh.new()
	cone.radial_segments = 12  # low-poly: web FPS fix
	cone.top_radius = 0.32 * scale_f
	cone.bottom_radius = 0.55 * scale_f
	cone.height = 1.25 * scale_f
	robe.mesh = cone
	robe.position.y = 0.62 * scale_f
	var rmat := _mat()
	rmat.albedo_color = body_color
	robe.material_override = rmat
	mob.add_child(robe)
	var head := MeshInstance3D.new()
	var hs := SphereMesh.new()
	hs.radial_segments = 14  # low-poly: web FPS fix
	hs.rings = 10
	hs.radius = 0.3 * scale_f
	hs.height = 0.58 * scale_f
	head.mesh = hs
	head.position.y = 1.5 * scale_f
	var hmat := _mat()
	hmat.albedo_color = Color(0.92, 0.76, 0.62)
	head.material_override = hmat
	mob.add_child(head)
	if crown:
		var cr := MeshInstance3D.new()
		var cb := BoxMesh.new()
		cb.size = Vector3(0.55, 0.28, 0.55) * scale_f
		cr.mesh = cb
		cr.position.y = 1.88 * scale_f
		var cmat := _mat()
		cmat.albedo_color = Color(0.98, 0.8, 0.2)
		cmat.emission_enabled = true
		cmat.emission = Color(0.98, 0.8, 0.2)
		cmat.emission_energy_multiplier = 0.4
		cr.material_override = cmat
		mob.add_child(cr)
	add_child(mob)
	mobs.append({"node": mob, "dir": rng.randf_range(0, TAU),
		"timer": rng.randf_range(1, 4), "vel": Vector3.ZERO,
		"under_y": UNDER_Y, "bounds": bounds, "speed": 0.7 if crown else 1.0})

func _build_underground() -> void:
	if ResourceLoader.exists("res://fonts/NotoSansJP.ttf"):
		jp_font = load("res://fonts/NotoSansJP.ttf")
	var rock := Color(0.3, 0.29, 0.32)
	var dark_floor := Color(0.26, 0.25, 0.28)
	# v0.110: no shaft, no spiral stairs, no entrance sign. The cave
	# system below is found by digging down through the surface; the
	# ceiling of whichever room you dig into breaks open (see _room).
	# --- east chamber and corridor west ---
	_room(SHAFT_POS.x, SHAFT_POS.y, 13, 13, -10.5, dark_floor)
	_wall_x(SHAFT_POS.x - 6.5, 19.5, 32.5, -10.5, 23.5, 28.5)
	_room(13, 26, 13, 5, -11.0, dark_floor)          # corridor x 6.5..19.5
	_wall_z(23.5, 6, 20, -11.0)
	_wall_z(28.5, 6, 20, -11.0)
	_torch_at(Vector3(16, UNDER_Y, 24.2))
	_torch_at(Vector3(9, UNDER_Y, 27.8))
	for i in 4:
		_ore(Vector3(8 + i * 3.4, UNDER_Y + 1.2, 24.1), "iron")
	# --- main cavern ---
	_room(-8, 26, 28, 20, -7.0, dark_floor)          # x -22..6, z 16..36
	_wall_x(6, 16, 36, -7.0, 23.5, 28.5)
	_wall_x(-22, 16, 36, -7.0, 23.5, 28.5)
	# north wall: a 6 m section is real diggable rock (not static wall).
	# Spoon / child shovel cannot break it; an iron shovel (power 3) can,
	# fracturing the rock blocks themselves and opening a hidden pocket.
	_wall_z(16, -22, 6, -7.0, -14.0, -8.0)
	_wall_z(36, -22, 6, -7.0)
	for ix in 6:
		for iy in 3:
			var shade := 0.30 + 0.035 * float((ix + iy * 2) % 3)
			var rock_block := _block(
				Vector3(-13.5 + float(ix), UNDER_Y + 0.5 + float(iy), 16.0),
				Vector3(0.98, 0.98, 1.0), Color(shade, shade * 0.96, shade * 1.08), 3.0)
			rock_block.set_meta("hardness", 3)
			rock_block.set_meta("value", 80)
			rock_block.set_meta("frag_color", Color(0.42, 0.4, 0.44))
			rock_block.set_meta("diggable_rock", true)
			diggable_rock_count += 1
	_sign("ひび割れた岩壁\n鉄のシャベルで掘れる",
		Vector3(-11, UNDER_Y + 4.0, 16.8), 0.0, 0.42)
	# hidden pocket behind the rock face: only reachable by digging through
	_room(-11, 11.5, 10, 7, -11.0, dark_floor)       # x -16..-6, z 8..15
	# second, harder face in the pocket's north wall: an iron shovel
	# (power 3) cannot break it, a hammer (power 4) can
	_wall_z(8, -16, -6, -11.0, -13.0, -9.0)
	for ix in 4:
		for iy in 3:
			var shade2 := 0.24 + 0.03 * float((ix + iy) % 3)
			var hard_block := _block(
				Vector3(-12.5 + float(ix), UNDER_Y + 0.5 + float(iy), 8.0),
				Vector3(0.98, 0.98, 1.0), Color(shade2, shade2, shade2 * 1.25), 3.5)
			hard_block.set_meta("hardness", 4)
			hard_block.set_meta("value", 150)
			hard_block.set_meta("frag_color", Color(0.36, 0.36, 0.46))
			hard_block.set_meta("diggable_rock", true)
			diggable_rock_count += 1
	_sign("硬い岩壁\nハンマーで掘れる",
		Vector3(-11, UNDER_Y + 4.2, 8.8), 0.0, 0.42)
	# underground waterway behind the hard face: water only in its
	# channel, stepping stones across, richer ore on the far wall
	_room(-11, 3.5, 10, 7, -11.0, dark_floor)        # x -16..-6, z 0..7
	_wall_z(0, -16, -6, -11.0)
	_wall_x(-16, 0, 8, -11.0)
	_wall_x(-6, 0, 8, -11.0)
	var channel := MeshInstance3D.new()
	var cplane := PlaneMesh.new()
	cplane.size = Vector2(3.2, 6.4)
	channel.mesh = cplane
	channel.position = Vector3(-11, UNDER_Y + 0.12, 3.6)
	var cmat2 := _mat()
	cmat2.albedo_color = Color(0.08, 0.35, 0.75, 0.82)
	cmat2.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	cmat2.roughness = 0.12
	cmat2.metallic = 0.3
	cmat2.emission_enabled = true
	cmat2.emission = Color(0.05, 0.2, 0.45)
	cmat2.emission_energy_multiplier = 0.55
	channel.material_override = cmat2
	add_child(channel)
	for i in 4:
		var stone := _block(Vector3(-11.0 + (0.7 if i % 2 == 0 else -0.7),
			UNDER_Y + 0.28, 5.6 - float(i) * 1.5),
			Vector3(1.1, 0.5, 1.1), Color(0.62, 0.61, 0.64), 1.5)
		stone.set_meta("value", 20)
	_ore(Vector3(-14.5, UNDER_Y + 0.9, 1.0), "diamond")
	_ore(Vector3(-11, UNDER_Y + 0.9, 0.9), "gold")
	_ore(Vector3(-7.5, UNDER_Y + 0.9, 1.0), "diamond")
	_torch_at(Vector3(-14.5, UNDER_Y, 3.0))
	_torch_at(Vector3(-7.5, UNDER_Y, 5.5))
	_torch_at(Vector3(-7, UNDER_Y, 1.5))
	_wall_x(-16, 8, 16, -11.0)
	_wall_x(-6, 8, 16, -11.0)
	_ore(Vector3(-14.5, UNDER_Y + 0.9, 9.2), "gold")
	_ore(Vector3(-11, UNDER_Y + 0.9, 9.0), "diamond")
	_ore(Vector3(-7.5, UNDER_Y + 0.9, 9.2), "gold")
	_torch_at(Vector3(-15, UNDER_Y, 10))
	# stalactites / stalagmites / crystals
	for i in 26:
		var x := rng.randf_range(-21, 5)
		var z := rng.randf_range(17, 35)
		var cone := MeshInstance3D.new()
		var cm := CylinderMesh.new()
		cm.radial_segments = 12  # low-poly: web FPS fix
		cm.top_radius = rng.randf_range(0.3, 0.55)
		cm.bottom_radius = 0.02
		cm.height = rng.randf_range(1.6, 3.6)
		cone.mesh = cm
		cone.position = Vector3(x, -7.0 - cm.height / 2.0 + 0.4, z)
		var cmat := _mat()
		cmat.albedo_color = Color(0.38, 0.37, 0.42)
		cone.material_override = cmat
		add_child(cone)
	for i in 12:
		var x := rng.randf_range(-21, 5)
		var z := 17.5 if i % 2 == 0 else 34.5
		var cone := MeshInstance3D.new()
		var cm := CylinderMesh.new()
		cm.radial_segments = 12  # low-poly: web FPS fix
		cm.top_radius = 0.02
		cm.bottom_radius = rng.randf_range(0.35, 0.6)
		cm.height = rng.randf_range(1.0, 2.4)
		cone.mesh = cm
		cone.position = Vector3(x, UNDER_Y + cm.height / 2.0, z)
		var cmat := _mat()
		cmat.albedo_color = Color(0.4, 0.39, 0.44)
		cone.material_override = cmat
		add_child(cone)
	for p in [Vector2(-20.5, 17.5), Vector2(4.5, 34.5), Vector2(-20.5, 34.5)]:
		for i in 4:
			var cry := MeshInstance3D.new()
			var prism := PrismMesh.new()
			prism.size = Vector3(0.35, rng.randf_range(0.9, 1.8), 0.35)
			cry.mesh = prism
			cry.position = Vector3(p.x + rng.randf_range(-0.5, 0.5),
				UNDER_Y + prism.size.y / 2.0, p.y + rng.randf_range(-0.5, 0.5))
			cry.rotation.z = rng.randf_range(-0.35, 0.35)
			var kmat := _mat()
			kmat.albedo_color = Color(0.65, 0.45, 1.0)
			kmat.emission_enabled = true
			kmat.emission = Color(0.6, 0.4, 1.0)
			kmat.emission_energy_multiplier = 0.8
			cry.material_override = kmat
			add_child(cry)
	# ore veins on cavern walls (deeper = richer)
	for i in 7:
		_ore(Vector3(-20 + i * 4.0, UNDER_Y + rng.randf_range(0.8, 3.2), 16.9),
			"gold" if i % 3 == 1 else "iron")
	for i in 7:
		_ore(Vector3(-20 + i * 4.0, UNDER_Y + rng.randf_range(0.8, 3.2), 35.1),
			"gold" if i % 3 == 2 else "iron")
	for i in 4:
		_ore(Vector3(-21.1, UNDER_Y + 1.0 + i * 1.1, 19.0 + i * 4.5),
			"diamond" if i % 2 == 0 else "gold")
	for i in 3:
		_ore(Vector3(5.1, UNDER_Y + 1.2 + i * 1.2, 19.0 + i * 6.0), "iron")
	# magma pool (damage + launch) with a destructible plank bridge
	_static_box(Vector3(MAGMA_RECT.get_center().x, UNDER_Y - 0.15, MAGMA_RECT.get_center().y),
		Vector3(MAGMA_RECT.size.x, 0.3, MAGMA_RECT.size.y), Color(0.92, 0.26, 0.03), 0.85)
	var magma_light := OmniLight3D.new()
	magma_light.position = Vector3(MAGMA_RECT.get_center().x, UNDER_Y + 2.2, MAGMA_RECT.get_center().y)
	magma_light.light_color = Color(1.0, 0.42, 0.12)
	magma_light.light_energy = 1.6
	magma_light.omni_range = 14.0
	add_child(magma_light)
	for i in 4:
		var plank := _block(Vector3(-10, UNDER_Y + 0.55, 29.6 + i * 1.7),
			Vector3(1.6, 0.22, 1.7), Color(0.55, 0.4, 0.24), 0.8)
		plank.set_meta("value", 10)
	# underground lake (v0.049): a bounded body like the village pond,
	# volume in litres. Bucket/pump really lower it; drain it and the
	# chest and ore on its bed stand dry and reachable. Pouring back
	# into the empty basin refills the same lake.
	var lake_r := 2.6
	_make_pool(Vector2(2.2, 20.0), lake_r, UNDER_Y + 0.02,
		PI * lake_r * lake_r * 0.42 * 1000.0, "地下湖")
	var lchest := _block(Vector3(2.2, UNDER_Y + 0.3, 20.0),
		Vector3(1.5, 0.6, 1.0), Color(0.5, 0.32, 0.16), 2.0)
	lchest.set_meta("value", 10000)
	lchest.set_meta("frag_color", Color(0.98, 0.82, 0.3))
	var llid := _block(Vector3(2.2, UNDER_Y + 0.75, 20.0),
		Vector3(1.55, 0.3, 1.05), Color(0.95, 0.78, 0.25), 1.2)
	llid.set_meta("value", 3000)
	chest_count += 1
	_ore(Vector3(0.6, UNDER_Y + 0.45, 18.8), "diamond")
	_ore(Vector3(3.9, UNDER_Y + 0.45, 21.2), "gold")
	_sign("地下湖\nポンプで干上がらせると底の宝", Vector3(2.2,
		UNDER_Y + 2.6, 16.9), 0.0, 0.42)
	_torch_at(Vector3(4.8, UNDER_Y, 17.6))
	_torch_at(Vector3(-20.8, UNDER_Y, 26))
	_torch_at(Vector3(-8, UNDER_Y, 17.6))
	_torch_at(Vector3(-8, UNDER_Y, 34.4))
	_torch_at(Vector3(4.8, UNDER_Y, 34.4))
	_sign("大洞窟\n金・ダイヤの鉱脈あり", Vector3(5.2, UNDER_Y + 4.6, 26), -PI / 2.0)
	# --- corridor to the empire ---
	_room(-24, 26, 4, 5, -11.0, dark_floor)
	_wall_z(23.5, -26, -22, -11.0)
	_wall_z(28.5, -26, -22, -11.0)
	_torch_at(Vector3(-24, UNDER_Y, 24.2))
	# --- hall of the underground empire ---
	_room(-39, 26, 26, 22, -4.0, Color(0.34, 0.3, 0.36))  # x -52..-26, z 15..37
	_wall_x(-26, 15, 37, -4.0, 23.5, 28.5)
	# west wall behind the throne: a 5 m section is bedrock-hard rock
	# (hardness 6). A hammer cannot break it; dynamite (power 6) can,
	# fracturing the rock itself and opening the imperial treasury.
	_wall_x(-52, 15, 37, -4.0, 23.5, 28.5)
	for iz in 5:
		for iy in 3:
			var shade3 := 0.2 + 0.025 * float((iz + iy * 2) % 3)
			var vault_block := _block(
				Vector3(-52.0, UNDER_Y + 0.5 + float(iy), 24.0 + float(iz)),
				Vector3(1.0, 0.98, 0.98), Color(shade3, shade3 * 0.92, shade3 * 1.3), 4.0)
			vault_block.set_meta("hardness", 6)
			vault_block.set_meta("value", 300)
			vault_block.set_meta("frag_color", Color(0.34, 0.32, 0.48))
			vault_block.set_meta("diggable_rock", true)
			diggable_rock_count += 1
	_sign("玉座の裏の岩盤\nダイナマイトで掘れる",
		Vector3(-49.8, UNDER_Y + 4.6, 21.8), PI / 2.0, 0.42)
	# imperial treasury behind the bedrock face
	_room(-57, 26, 8, 10, -11.0, Color(0.36, 0.32, 0.3))  # x -61..-53, z 21..31
	_wall_x(-61, 21, 31, -11.0)
	_wall_z(21, -61, -52, -11.0)
	_wall_z(31, -61, -52, -11.0)
	for p in [Vector2(-59.5, 23), Vector2(-59.5, 29)]:
		var vchest := _block(Vector3(p.x, UNDER_Y + 0.45, p.y), Vector3(1.5, 0.9, 1.0),
			Color(0.5, 0.32, 0.16), 2.0)
		vchest.set_meta("value", 12000)
		vchest.set_meta("frag_color", Color(0.98, 0.82, 0.3))
		var vlid := _block(Vector3(p.x, UNDER_Y + 1.1, p.y), Vector3(1.55, 0.4, 1.05),
			Color(0.95, 0.78, 0.25), 1.2)
		vlid.set_meta("value", 4000)
		chest_count += 1
	_ore(Vector3(-58.5, UNDER_Y + 0.9, 26), "diamond")
	_ore(Vector3(-57.5, UNDER_Y + 0.9, 24.5), "gold")
	_ore(Vector3(-57.5, UNDER_Y + 0.9, 27.5), "gold")
	_ore(Vector3(-59.8, UNDER_Y + 0.9, 26), "diamond")
	_torch_at(Vector3(-59, UNDER_Y, 22.2))
	_torch_at(Vector3(-59, UNDER_Y, 29.8))
	_torch_at(Vector3(-55.5, UNDER_Y, 22.5))
	_torch_at(Vector3(-55.5, UNDER_Y, 29.5))
	_wall_z(15, -52, -26, -4.0)
	_wall_z(37, -52, -26, -4.0)
	var marble := Color(0.88, 0.86, 0.82)
	for px in [-47.0, -39.0, -31.0]:
		for pz in [19.0, 33.0]:
			for row in 8:
				_block(Vector3(px, UNDER_Y + 0.6 + row * 1.18, pz),
					Vector3(1.35, 1.15, 1.35), marble, 3.0)
			var cap := _block(Vector3(px, UNDER_Y + 10.2, pz),
				Vector3(1.8, 0.6, 1.8), Color(0.95, 0.78, 0.25), 2.0)
			cap.set_meta("value", 600)
			_torch_at(Vector3(px + 1.1, UNDER_Y, pz))
	# throne (destructible, valuable)
	_block(Vector3(-50.5, UNDER_Y + 0.5, 26), Vector3(2.2, 1.0, 3.2), marble, 3.0)
	var seat := _block(Vector3(-50.5, UNDER_Y + 1.35, 26), Vector3(1.8, 0.7, 2.2),
		Color(0.75, 0.15, 0.2), 1.5)
	seat.set_meta("value", 2000)
	for row in 5:
		var back := _block(Vector3(-51.4, UNDER_Y + 1.2 + row * 1.15, 26),
			Vector3(0.6, 1.12, 2.6), Color(0.95, 0.78, 0.25), 2.0)
		back.set_meta("value", 1500)
	# treasure chests
	for p in [Vector2(-50, 19), Vector2(-50, 33), Vector2(-28.5, 17.5), Vector2(-28.5, 34.5)]:
		var chest := _block(Vector3(p.x, UNDER_Y + 0.45, p.y), Vector3(1.5, 0.9, 1.0),
			Color(0.5, 0.32, 0.16), 2.0)
		chest.set_meta("value", 8000)
		chest.set_meta("frag_color", Color(0.98, 0.82, 0.3))
		var lid := _block(Vector3(p.x, UNDER_Y + 1.1, p.y), Vector3(1.55, 0.4, 1.05),
			Color(0.95, 0.78, 0.25), 1.2)
		lid.set_meta("value", 3000)
		chest_count += 1
	# banners
	for pz in [15.7, 36.3]:
		for px in [-46.0, -39.0, -32.0]:
			_static_box(Vector3(px, UNDER_Y + 6.5, pz), Vector3(2.2, 5.5, 0.15),
				Color(0.62, 0.12, 0.18))
			_static_box(Vector3(px, UNDER_Y + 7.4, pz + (0.12 if pz < 26 else -0.12)),
				Vector3(0.9, 0.9, 0.1), Color(0.95, 0.78, 0.25), 0.25)
	# diamond veins behind the throne
	for i in 3:
		_ore(Vector3(-51.1, UNDER_Y + 1.2 + i * 1.3, 21.5 + i * 4.5), "diamond")
	# emperor and guards
	_under_mob(Vector3(-48.6, UNDER_Y, 26), Color(0.42, 0.2, 0.62), 1.55,
		Rect2(-50, 22, 6, 8), true)
	for p in [Vector2(-44, 21), Vector2(-44, 31), Vector2(-34, 21), Vector2(-34, 31)]:
		_under_mob(Vector3(p.x, UNDER_Y, p.y), Color(0.25, 0.3, 0.55), 1.0,
			Rect2(-50, 17, 22, 18))

func darkness_at(y: float) -> float:
	# graded by place/depth: daylight at the surface and shaft mouth,
	# near-black only deep underground. Sky and far view stay bright.
	return clampf((1.0 - y) / 9.0, 0.0, 1.0)

func _update_darkness(delta: float) -> void:
	var target := darkness_at(player.position.y)
	darkness = lerpf(darkness, target, clampf(delta * 2.5, 0.0, 1.0))
	var f := day_factor(day_hour)
	world_env.ambient_light_energy = lerpf(lerpf(0.44, 0.55, f), 0.08, darkness)
	world_env.ambient_light_color = Color(0.35, 0.45, 0.7).lerp(
		Color(0.75, 0.85, 0.95), f)
	world_env.background_color = _sky_color(day_hour).lerp(
		Color(0.45, 0.5, 0.58), rain_level * 0.6).lerp(
		Color(0.02, 0.02, 0.04), darkness)
	world_env.fog_light_color = Color(0.75, 0.85, 0.95).lerp(Color(0.05, 0.05, 0.08), darkness)
	world_env.fog_density = lerpf(0.0035, 0.012, darkness)
	# v0.110: underwater the view itself changes - blue-green fog that
	# thickens and darkens with depth, so far things fade out.
	if eye_underwater:
		var deep := clampf(water_depth / 6.0, 0.0, 1.0)
		world_env.fog_enabled = true
		world_env.fog_light_color = Color(0.1, 0.38, 0.45).lerp(Color(0.01, 0.08, 0.14), deep)
		world_env.fog_density = 0.028 + water_depth * 0.010
		world_env.background_color = world_env.fog_light_color
		world_env.ambient_light_color = Color(0.35, 0.65, 0.7).lerp(Color(0.05, 0.2, 0.28), deep)
		world_env.ambient_light_energy = lerpf(0.5, 0.16, deep)
	else:
		world_env.fog_enabled = false

func _toggle_headlamp() -> void:
	if not has_headlamp:
		if money < 15000:
			return
		money -= 15000
		has_headlamp = true
		headlamp_on = true
	else:
		headlamp_on = not headlamp_on
	if headlamp:
		headlamp.visible = headlamp_on
	_update_hud()


# ---------- vegetation & ground detail ----------
func _multimesh(mesh: Mesh, color: Color, transforms: Array, shadow := false,
		wind_amp := 0.0, wind_half_h := 0.2, wind_contact := 0.0) -> MultiMesh:
	if not USE_MULTIMESH or transforms.is_empty():
		return null
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.mesh = mesh
	mm.instance_count = transforms.size()
	for i in transforms.size():
		mm.set_instance_transform(i, transforms[i])
	var mmi := MultiMeshInstance3D.new()
	mmi.multimesh = mm
	if wind_amp > 0.0:
		mmi.material_override = _wind_material(color, wind_amp,
			wind_half_h, wind_contact)
	else:
		var mat := _mat()
		mat.albedo_color = color
		mat.roughness = 1.0
		mmi.material_override = mat
	mmi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON if shadow \
		else GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(mmi)
	return mm

# ---------- living wind (v0.136, realism pillar) ----------
# One wind field for the whole island: direction veers over
# minutes, strength gusts in travelling waves and rises with rain.
# Plants bend root-fixed / tip-free in the shader; plants the
# player brushes against are pushed aside and spring back.
var _wind_shader: Shader

func _wind_material(color: Color, amp: float, half_h: float,
		contact: float) -> ShaderMaterial:
	if not _wind_shader:
		_wind_shader = Shader.new()
		_wind_shader.code = """
shader_type spatial;
render_mode diffuse_lambert_wrap, specular_disabled;
uniform vec4 albedo : source_color = vec4(1.0);
uniform vec3 wind_vec = vec3(0.5, 0.0, 0.4);
uniform vec2 wind_dir = vec2(0.8, 0.6);
uniform vec3 player_pos = vec3(0.0, -100.0, 0.0);
uniform float amp = 0.1;
uniform float half_h = 0.2;
uniform float contact = 0.0;
void vertex() {
	float flex = clamp(VERTEX.y / (2.0 * half_h) + 0.5, 0.0, 1.0);
	flex = flex * flex * (3.0 - 2.0 * flex);
	vec3 origin = MODEL_MATRIX[3].xyz;
	// gust front travels along the wind direction
	float wave = 0.55 + 0.45 * sin(TIME * 1.7
		- dot(origin.xz, wind_dir) * 0.42);
	float flutter = sin(TIME * 5.1 + origin.x * 7.3
		+ origin.z * 6.1) * 0.16;
	vec3 off = wind_vec * amp * (wave + flutter) * flex;
	float ol = length(off.xz);
	float cap = amp * 1.7;
	if (ol > cap) {
		off.xz *= cap / ol;
	}
	off.y -= length(off.xz) * 0.35 * flex;  // bent tips dip
	if (contact > 0.0 && abs(origin.y - player_pos.y) < 2.2) {
		vec2 d = origin.xz - player_pos.xz;
		float dist = length(d);
		if (dist < 0.9) {
			float push = 1.0 - dist / 0.9;
			vec2 away = dist > 0.01 ? d / dist : wind_dir;
			off.xz += away * push * push * 0.42 * contact * flex;
			off.y -= push * 0.30 * half_h * contact * flex;
		}
	}
	// world offset -> this instance's local space (undo scale)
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
	mat.shader = _wind_shader
	mat.set_shader_parameter("albedo", color)
	mat.set_shader_parameter("amp", amp)
	mat.set_shader_parameter("half_h", half_h)
	mat.set_shader_parameter("contact", contact)
	wind_mats.append(mat)
	return mat

func _update_wind(delta: float) -> void:
	wind_time += delta
	# direction veers slowly; strength gusts, rain makes it blow
	var ang := 0.65 + 0.55 * sin(wind_time * 0.021) \
		+ 0.25 * sin(wind_time * 0.0073 + 2.0)
	wind_dir = Vector2(cos(ang), sin(ang))
	wind_strength = clampf(0.62 + 0.38 * sin(wind_time * 0.13)
		+ 0.22 * sin(wind_time * 0.041 + 1.3) + rain_level * 1.15,
		0.22, 2.3)
	var wv := Vector3(wind_dir.x, 0, wind_dir.y) * wind_strength
	var pp := player.position if player else Vector3(0, -100, 0)
	for mat in wind_mats:
		(mat as ShaderMaterial).set_shader_parameter("wind_vec", wv)
		(mat as ShaderMaterial).set_shader_parameter("wind_dir", wind_dir)
		(mat as ShaderMaterial).set_shader_parameter("player_pos", pp)
	for mat in water_mats:
		(mat as ShaderMaterial).set_shader_parameter("wind_vec", wv)
		(mat as ShaderMaterial).set_shader_parameter("wind_dir", wind_dir)
		(mat as ShaderMaterial).set_shader_parameter("player_pos", pp)
		(mat as ShaderMaterial).set_shader_parameter(
			"rain_level", rain_level)

func _scatter(count: int, min_h := SEA_Y + 0.7) -> Array:
	var out: Array = []
	var tries := 0
	while out.size() < count and tries < count * 6:
		tries += 1
		var x := rng.randf_range(-88, 88)
		var z := rng.randf_range(-88, 88)
		var h := height_at(x, z)
		if h < min_h:
			continue
		if Vector2(x, z).length() < 19.0:
			continue  # keep the village ground clear
		if river_info(Vector2(x, z))["dist"] < 2.3:
			continue  # keep the river channel clear of vegetation
		if Vector2(x, z).distance_to(Vector2(0, 27)) < 3.2:
			continue  # nothing giant in the spawn foreground
		if absf(x) < 8.2 and z > 11.0 and z < 24.2:
			continue  # v0.162 plaza: no grass through the paving
		if x > 0.5 and x < 18.5 and absf(z - (20.0 - x * 0.222)) < 2.6:
			continue  # v0.163 street paving stays clear
		if x < -0.5 and x > -17.5 and absf(z - (20.0 + x * 0.471)) < 2.6:
			continue  # v0.164 west road paving stays clear
		if absf(x) < 2.6 and z > -4.6 and z < 12.2:
			continue  # v0.167 north road paving stays clear
		if x > 14.5 and x < 27.5 and z > -18.5 and z < -7.5:
			continue  # v0.171 hill garden site stays clear
		if absf(x) < 4.6 and z > 23.4 and z < 35.6:
			continue  # v0.175 south road paving stays clear
		if x > 18.5 and x < 36.5 and absf(z - (16.0 - (x - 18.0) / 9.0)) < 4.6:
			continue  # v0.176 east gate road paving stays clear
		if Vector2(x, z).distance_to(PORT_POS) < 13.0:
			continue  # keep the harbour pad clear of vegetation
		var slope := absf(height_at(x + 1.5, z) - h) + absf(height_at(x, z + 1.5) - h)
		if slope > 1.1:
			continue
		out.append(Vector3(x, h, z))
	return out

func _xform(pos: Vector3, scale_v: Vector3) -> Transform3D:
	return Transform3D(Basis(Vector3.UP, rng.randf_range(0, TAU)).scaled(scale_v), pos)

func _build_vegetation() -> void:
	# 1) grass blades: thin tapered cones in three greens
	var blade := CylinderMesh.new()
	blade.radial_segments = 12  # low-poly: web FPS fix
	blade.top_radius = 0.0
	blade.bottom_radius = 0.042
	blade.height = 0.34
	blade.radial_segments = 5
	for shade in [Color(0.2, 0.55, 0.2), Color(0.32, 0.66, 0.24),
			Color(0.45, 0.62, 0.2)]:
		var ts: Array = []
		for pos in _scatter(700):
			ts.append(_xform(pos + Vector3(0, 0.24, 0),
				Vector3(1, rng.randf_range(0.7, 1.5), 1)))
		_multimesh(blade, shade, ts, false, 0.14, 0.17, 1.0)
	# 2) tall grass / reeds near water
	var reed := CylinderMesh.new()
	reed.radial_segments = 12  # low-poly: web FPS fix
	reed.top_radius = 0.01
	reed.bottom_radius = 0.05
	reed.height = 1.3
	reed.radial_segments = 5
	var reed_ts: Array = []
	for pos in _scatter(260, SEA_Y + 0.2):
		if pos.y < SEA_Y + 2.2:
			reed_ts.append(_xform(pos + Vector3(0, 0.6, 0),
				Vector3(1, rng.randf_range(0.8, 1.4), 1)))
	_multimesh(reed, Color(0.5, 0.62, 0.3), reed_ts, false, 0.30, 0.65, 1.0)
	# 3) clover / low leafy patches: flattened spheres
	var clover := SphereMesh.new()
	clover.radial_segments = 14  # low-poly: web FPS fix
	clover.rings = 10
	clover.radius = 0.32
	clover.height = 0.5
	clover.radial_segments = 10
	clover.rings = 6
	var clover_ts: Array = []
	for pos in _scatter(320):
		clover_ts.append(_xform(pos + Vector3(0, 0.06, 0),
			Vector3(rng.randf_range(0.45, 0.85), 0.32, rng.randf_range(0.45, 0.85))))
	_multimesh(clover, Color(0.18, 0.5, 0.24), clover_ts, false, 0.02, 0.25, 0.6)
	# 4) flowers: colored heads on the grass
	var head := SphereMesh.new()
	head.radial_segments = 14  # low-poly: web FPS fix
	head.rings = 10
	head.radius = 0.07
	head.height = 0.17
	head.radial_segments = 8
	head.rings = 6
	var stem := CylinderMesh.new()
	stem.radial_segments = 12  # low-poly: web FPS fix
	stem.top_radius = 0.015
	stem.bottom_radius = 0.02
	stem.height = 0.34
	stem.radial_segments = 5
	var stem_ts: Array = []
	for fc in [Color(0.95, 0.45, 0.55), Color(0.98, 0.85, 0.3),
			Color(0.95, 0.95, 0.98), Color(0.65, 0.5, 0.9)]:
		var ts: Array = []
		for pos in _scatter(130):
			var hh := rng.randf_range(0.22, 0.36)
			ts.append(_xform(pos + Vector3(0, hh, 0), Vector3.ONE))
			stem_ts.append(_xform(pos + Vector3(0, hh * 0.5, 0),
				Vector3(1, hh / 0.34, 1)))
		_multimesh(head, fc, ts, false, 0.22, 0.085, 1.0)
	_multimesh(stem, Color(0.22, 0.5, 0.22), stem_ts, false, 0.11, 0.17, 1.0)
	# 5) ferns in shady spots: wide flattened cones
	var fern := CylinderMesh.new()
	fern.radial_segments = 12  # low-poly: web FPS fix
	fern.top_radius = 0.06
	fern.bottom_radius = 0.5
	fern.height = 0.5
	fern.radial_segments = 8
	var fern_ts: Array = []
	for pos in _scatter(150):
		if absf(pos.x) < 30.0 and pos.z > -24.0 and pos.z < 34.0:
			continue
		fern_ts.append(_xform(pos + Vector3(0, 0.22, 0),
			Vector3(rng.randf_range(0.8, 1.5), 1, rng.randf_range(0.8, 1.5))))
	_multimesh(fern, Color(0.14, 0.42, 0.26), fern_ts, false, 0.06, 0.25, 1.0)
	# 6) rocks and boulders
	var rock := SphereMesh.new()
	rock.radial_segments = 14  # low-poly: web FPS fix
	rock.rings = 10
	rock.radius = 0.5
	rock.height = 0.9
	rock.radial_segments = 7
	rock.rings = 5
	var rock_ts: Array = []
	for pos in _scatter(170, SEA_Y - 0.5):
		if absf(pos.x) < 30.0 and pos.z > -24.0 and pos.z < 34.0:
			continue
		var sc := rng.randf_range(0.35, 1.6)
		rock_ts.append(_xform(pos + Vector3(0, sc * 0.18, 0),
			Vector3(sc, sc * rng.randf_range(0.55, 0.85), sc)))
	_multimesh(rock, Color(0.48, 0.47, 0.49), rock_ts)
	# 7) puddles in low flat ground: reflective discs
	var puddle := CylinderMesh.new()
	puddle.radial_segments = 12  # low-poly: web FPS fix
	puddle.top_radius = 1.0
	puddle.bottom_radius = 1.0
	puddle.height = 0.03
	puddle.radial_segments = 20
	var puddle_ts: Array = []
	for pos in _scatter(90, SEA_Y + 0.3):
		if pos.y < SEA_Y + 2.6 and Vector2(pos.x, pos.z).length() > 48.0:
			var sc := rng.randf_range(0.8, 2.4)
			puddle_ts.append(_xform(pos + Vector3(0, 0.04, 0),
				Vector3(sc, 1, sc * rng.randf_range(0.6, 1.0))))
	if USE_MULTIMESH and not puddle_ts.is_empty():
		var mm := MultiMesh.new()
		mm.transform_format = MultiMesh.TRANSFORM_3D
		mm.mesh = puddle
		mm.instance_count = puddle_ts.size()
		for i in puddle_ts.size():
			mm.set_instance_transform(i, puddle_ts[i])
		var mmi := MultiMeshInstance3D.new()
		mmi.multimesh = mm
		var mat := _mat()
		mat.albedo_color = Color(0.35, 0.62, 0.9, 0.85)
		mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		mat.roughness = 0.05
		mat.metallic = 0.55
		mmi.material_override = mat
		add_child(mmi)
	# 8) mushrooms
	var cap := SphereMesh.new()
	cap.radial_segments = 14  # low-poly: web FPS fix
	cap.rings = 10
	cap.radius = 0.16
	cap.height = 0.3
	cap.radial_segments = 10
	cap.rings = 6
	var cap_ts: Array = []
	for pos in _scatter(80):
		cap_ts.append(_xform(pos + Vector3(0, 0.16, 0), Vector3(1, 0.65, 1)))
	_multimesh(cap, Color(0.85, 0.3, 0.25), cap_ts)
	# 9) village meadow: grass, clover and flowers near spawn and houses,
	# kept out of house footprints so the foreground is not bare green
	var houses := [Vector2(-10, -8), Vector2(9, -12), Vector2(-4, 10),
		Vector2(14, 6)]
	var meadow: Array = []
	var mtries := 0
	while meadow.size() < 1700 and mtries < 9000:
		mtries += 1
		var x := rng.randf_range(-24, 24)
		var z := rng.randf_range(-20, 30)
		var clear := true
		for hp2 in houses:
			if absf(x - hp2.x) < 4.2 and absf(z - hp2.y) < 3.7:
				clear = false
		if Vector2(x, z).distance_to(SHAFT_POS) < 9.0:
			clear = false
		if Vector2(x, z).distance_to(Vector2(0, 27)) < 2.8:
			clear = false  # keep the spawn foreground free of giant blobs
		if absf(x) < 8.2 and z > 11.0 and z < 24.2:
			clear = false  # v0.162 plaza paving stays clear
		if x > 0.5 and x < 18.5 and absf(z - (20.0 - x * 0.222)) < 2.6:
			clear = false  # v0.163 street paving stays clear
		if x < -0.5 and x > -17.5 and absf(z - (20.0 + x * 0.471)) < 2.6:
			clear = false  # v0.164 west road paving stays clear
		if absf(x) < 2.6 and z > -4.6 and z < 12.2:
			clear = false  # v0.167 north road paving stays clear
		if x > 14.5 and x < 27.5 and z > -18.5 and z < -7.5:
			clear = false  # v0.171 hill garden site stays clear
		if absf(x) < 4.6 and z > 23.4 and z < 35.6:
			clear = false  # v0.175 south road paving stays clear
		if x > 18.5 and x < 36.5 and absf(z - (16.0 - (x - 18.0) / 9.0)) < 4.6:
			clear = false  # v0.176 east gate road paving stays clear
		if clear:
			meadow.append(Vector3(x, height_at(x, z), z))
	var mgrass: Array = []
	var mclover: Array = []
	var mflower: Array = []
	var mstem: Array = []
	for i in meadow.size():
		var pos: Vector3 = meadow[i]
		if i % 5 == 0:
			mclover.append(_xform(pos + Vector3(0, 0.06, 0),
				Vector3(rng.randf_range(0.45, 0.8), 0.32, rng.randf_range(0.45, 0.8))))
		elif i % 9 == 0:
			var hh2 := rng.randf_range(0.24, 0.38)
			mflower.append(_xform(pos + Vector3(0, hh2, 0), Vector3.ONE))
			mstem.append(_xform(pos + Vector3(0, hh2 * 0.5, 0),
				Vector3(1, hh2 / 0.34, 1)))
		else:
			mgrass.append(_xform(pos + Vector3(0, 0.24, 0),
				Vector3(1, rng.randf_range(0.7, 1.5), 1)))
	_multimesh(blade, Color(0.26, 0.6, 0.22), mgrass, false, 0.14, 0.17, 1.0)
	_multimesh(clover, Color(0.2, 0.52, 0.26), mclover, false, 0.02, 0.25, 0.6)
	_multimesh(head, Color(0.98, 0.75, 0.35), mflower, false, 0.22, 0.085, 1.0)
	_multimesh(stem, Color(0.22, 0.5, 0.22), mstem, false, 0.11, 0.17, 1.0)


# ---------- sea life: fish and seaweed, only where the sea actually is ----------
func _fish(color: Color) -> Node3D:
	var f := Node3D.new()
	var body := SphereMesh.new()
	body.radial_segments = 14  # low-poly: web FPS fix
	body.rings = 10
	body.radius = 0.22
	body.height = 0.42
	_part(f, body, Vector3.ZERO, color, Vector3(0.55, 0.85, 1.5))
	var tail := CylinderMesh.new()
	tail.radial_segments = 12  # low-poly: web FPS fix
	tail.top_radius = 0.0
	tail.bottom_radius = 0.2
	tail.height = 0.34
	tail.radial_segments = 6
	var t := _part(f, tail, Vector3(0, 0, -0.42), color, Vector3(0.25, 1, 1))
	t.rotation.x = PI / 2.0
	for side in [-1.0, 1.0]:
		var eye := SphereMesh.new()
		eye.radial_segments = 14  # low-poly: web FPS fix
		eye.rings = 10
		eye.radius = 0.045
		eye.height = 0.09
		_part(f, eye, Vector3(side * 0.11, 0.06, 0.24), Color(0.05, 0.05, 0.08))
		var fin := SphereMesh.new()
		fin.radial_segments = 14  # low-poly: web FPS fix
		fin.rings = 10
		fin.radius = 0.12
		fin.height = 0.22
		var fn := _part(f, fin, Vector3(side * 0.16, -0.06, 0.02), color,
			Vector3(0.3, 0.7, 1.1))
		fn.rotation.z = side * 0.7
	return f

func _build_sea_life() -> void:
	# find real underwater spots: terrain below sea level, away from village
	var spots: Array = []
	var tries := 0
	while spots.size() < 60 and tries < 4000:
		tries += 1
		var x := rng.randf_range(-92, 92)
		var z := rng.randf_range(-92, 92)
		if Vector2(x, z).length() < 55.0:
			continue
		if height_at(x, z) < SEA_Y - 0.8:
			spots.append(Vector3(x, height_at(x, z), z))
	# seaweed: tall wavy blades from the seabed
	var weed := CylinderMesh.new()
	weed.radial_segments = 12  # low-poly: web FPS fix
	weed.top_radius = 0.02
	weed.bottom_radius = 0.09
	weed.height = 1.8
	weed.radial_segments = 6
	for shade in [Color(0.12, 0.5, 0.3), Color(0.2, 0.62, 0.34)]:
		var ts: Array = []
		for spot in spots:
			for k in 4:
				var pos: Vector3 = spot + Vector3(rng.randf_range(-1.6, 1.6), 0.85,
					rng.randf_range(-1.6, 1.6))
				ts.append(_xform(pos, Vector3(1, rng.randf_range(0.6, 1.3), 1)))
		_multimesh(weed, shade, ts, false, 0.20, 0.9, 0.0)
	# coral clusters
	var coral := SphereMesh.new()
	coral.radial_segments = 14  # low-poly: web FPS fix
	coral.rings = 10
	coral.radius = 0.3
	coral.height = 0.55
	coral.radial_segments = 8
	coral.rings = 6
	for cc in [Color(0.95, 0.5, 0.45), Color(0.95, 0.65, 0.35),
			Color(0.8, 0.5, 0.85)]:
		var ts: Array = []
		for spot in spots:
			if rng.randf() < 0.4:
				ts.append(_xform(spot + Vector3(rng.randf_range(-2, 2), 0.18,
					rng.randf_range(-2, 2)),
					Vector3.ONE * rng.randf_range(0.7, 1.8)))
		_multimesh(coral, cc, ts)
	# fish schools swimming in circles under the surface
	var fish_colors := [Color(0.98, 0.6, 0.2), Color(0.3, 0.65, 0.95),
		Color(0.95, 0.85, 0.3), Color(0.95, 0.5, 0.65)]
	for i in mini(36, spots.size()):
		var center: Vector3 = spots[i]
		var node := _fish(fish_colors[i % fish_colors.size()])
		add_child(node)
		fish.append({"node": node, "center": Vector3(center.x,
			SEA_Y - rng.randf_range(0.5, 1.1), center.z),
			"radius": rng.randf_range(2.5, 6.0),
			"phase": rng.randf_range(0, TAU),
			"speed": rng.randf_range(0.35, 0.7) * (1.0 if i % 2 else -1.0)})

# ---------- player ----------
func _update_fov() -> void:
	if camera == null:
		return
	var vp := get_viewport().get_visible_rect().size
	var aspect := vp.x / maxf(vp.y, 1.0)
	# portrait phones: 72deg vertical leaves only ~43deg horizontal,
	# houses fill the screen; widen so the village fits
	camera.fov = 72.0 if aspect >= 1.0 else clampf(72.0 / aspect * 0.72, 82.0, 98.0)

func _build_player() -> void:
	player = CharacterBody3D.new()
	player.collision_mask = 3  # blocks + terrain layer
	# v0.158: footing on rigid blocks / dug ground - snap down
	# one block step, accept steeper block tops as floor, and
	# keep a tighter safe margin so edges do not catch the capsule
	player.floor_snap_length = 0.5
	player.floor_max_angle = deg_to_rad(58.0)
	player.floor_block_on_wall = true
	player.safe_margin = 0.04
	player.slide_on_ceiling = false
	player.position = Vector3(0, height_at(0, 27) + 2.0, 27)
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
	_update_fov()
	camera.near = 0.1
	camera.far = 500.0  # island is 192m; tighter range, healthier WebGL depth
	camera.current = true
	player.add_child(camera)
	_build_tool_view()
	_build_bucket_view()
	_build_bag_view()
	_build_torch_view()
	_build_can_view()
	_build_pump_view()
	_refresh_held_views()
	headlamp = SpotLight3D.new()  # bought mid-game with H (¥15,000)
	headlamp.position = Vector3(0, 0.12, 0)
	headlamp.light_color = Color(1.0, 0.95, 0.85)
	headlamp.light_energy = 2.2
	headlamp.spot_range = 26.0
	headlamp.spot_angle = 34.0
	headlamp.visible = false
	camera.add_child(headlamp)
	# v0.105: a held torch really lights the wall in front of you
	held_torch_light = OmniLight3D.new()
	held_torch_light.position = Vector3(0.25, 0.1, -0.4)
	held_torch_light.light_color = Color(1.0, 0.6, 0.28)
	held_torch_light.light_energy = 1.5
	held_torch_light.omni_range = 8.0
	held_torch_light.omni_attenuation = 1.05
	held_torch_light.shadow_enabled = false
	held_torch_light.visible = false
	camera.add_child(held_torch_light)
	add_child(player)

# ---------- mobs ----------
func _part(parent: Node3D, mesh: Mesh, pos: Vector3, color: Color,
		scale_v := Vector3.ONE) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.position = pos
	mi.scale = scale_v
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	if not _part_mats.has(color):
		var mat := _mat()
		mat.albedo_color = color
		mat.roughness = 0.95
		if color.a < 1.0:
			mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		_part_mats[color] = mat
	mi.material_override = _part_mats[color]
	parent.add_child(mi)
	return mi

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
	var core := SphereMesh.new()
	core.radial_segments = 14
	core.rings = 10
	core.radius = 0.5
	core.height = 1.0
	# dark warm core: what shows between locks is shadowed roots,
	# never a bright ball surface
	_part(mob, core, centre, Color(0.72, 0.68, 0.62),
		radii * 2.0 * 0.92)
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


func _sheep() -> Dictionary:
	# chibi proportions, big glossy eyes, blush cheeks, floppy ears,
	# tiny legs with hooves; the coat is layered curl tufts (v0.134),
	# never spheres: dark roots, cream tips, irregular silhouette
	var mob := Node3D.new()
	var face_c := Color(0.45, 0.38, 0.36)
	var wool_mats := _wool_coat(mob, Vector3(0, 0.66, 0),
		Vector3(0.42, 0.38, 0.52), 1.0, rng.randf_range(0, TAU))
	# head pivot (v0.143): grazing lowers it, gaze turns it
	var head_pivot := Node3D.new()
	head_pivot.position = Vector3(0, 0.72, 0.55)
	mob.add_child(head_pivot)
	# topknot: short locks on top of the head, clear of eyes/ears
	var top_ts: Array = []
	var trng := RandomNumberGenerator.new()
	trng.seed = 4242
	for i in 26:
		var tdir := Vector3(trng.randf_range(-0.7, 0.7), 1.0,
			trng.randf_range(-0.55, 0.25)).normalized()
		var tpos := Vector3(trng.randf_range(-0.20, 0.20),
			trng.randf_range(0.22, 0.28), trng.randf_range(-0.03, 0.23))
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
	head_pivot.add_child(top_mmi)
	# soft blob shadow (parts cast no sun shadow: web FPS)
	var blob := SphereMesh.new()
	blob.radial_segments = 12
	blob.rings = 6
	blob.radius = 0.55
	blob.height = 0.1
	_part(mob, blob, Vector3(0, 0.04, 0), Color(0.08, 0.18, 0.08),
		Vector3(1.0, 0.35, 1.25))
	# big round head, low and front
	var head_sph := SphereMesh.new()
	head_sph.radial_segments = 14  # low-poly: web FPS fix
	head_sph.rings = 10
	head_sph.radius = 0.3
	head_sph.height = 0.58
	_part(head_pivot, head_sph, Vector3(0, 0, 0.17), face_c, Vector3(0.95, 0.92, 0.9))
	var ears: Array = []
	var sheep_eyes: Array = []
	for side in [-1.0, 1.0]:
		# floppy ears
		var ear := SphereMesh.new()
		ear.radial_segments = 14  # low-poly: web FPS fix
		ear.rings = 10
		ear.radius = 0.14
		ear.height = 0.27
		var e := _part(head_pivot, ear, Vector3(side * 0.32, 0.10, 0.11), face_c,
			Vector3(1.15, 0.5, 0.75))
		e.rotation.z = side * -0.85
		ears.append(e)
		# big glossy eyes with a white highlight
		var eye := SphereMesh.new()
		eye.radial_segments = 14  # low-poly: web FPS fix
		eye.rings = 10
		eye.radius = 0.075
		eye.height = 0.15
		sheep_eyes.append(_part(head_pivot, eye, Vector3(side * 0.14, 0.06, 0.42), Color(0.06, 0.05, 0.06),
			Vector3(1, 1.25, 0.55)))
		var hl := SphereMesh.new()
		hl.radial_segments = 14  # low-poly: web FPS fix
		hl.rings = 10
		hl.radius = 0.028
		hl.height = 0.055
		_part(head_pivot, hl, Vector3(side * 0.115, 0.11, 0.47), Color(1, 1, 1))
		# blush cheeks
		var cheek := SphereMesh.new()
		cheek.radial_segments = 14  # low-poly: web FPS fix
		cheek.rings = 10
		cheek.radius = 0.07
		cheek.height = 0.13
		_part(head_pivot, cheek, Vector3(side * 0.22, -0.06, 0.38),
			Color(0.98, 0.62, 0.62), Vector3(1, 0.7, 0.4))
	# tiny mouth
	var mouth := SphereMesh.new()
	mouth.radial_segments = 14  # low-poly: web FPS fix
	mouth.rings = 10
	mouth.radius = 0.035
	mouth.height = 0.07
	_part(head_pivot, mouth, Vector3(0, -0.10, 0.44), Color(0.25, 0.18, 0.18),
		Vector3(1.3, 0.6, 0.5))
	# short legs with hooves
	var legs: Array = []
	for lx in [-0.24, 0.24]:
		for lz in [-0.34, 0.34]:
			var pivot := Node3D.new()
			pivot.position = Vector3(lx, 0.42, lz)
			mob.add_child(pivot)
			var leg := CylinderMesh.new()
			leg.radial_segments = 12  # low-poly: web FPS fix
			leg.top_radius = 0.075
			leg.bottom_radius = 0.065
			leg.height = 0.4
			_part(pivot, leg, Vector3(0, -0.2, 0), face_c)
			var hoof := SphereMesh.new()
			hoof.radial_segments = 14  # low-poly: web FPS fix
			hoof.rings = 10
			hoof.radius = 0.085
			hoof.height = 0.16
			_part(pivot, hoof, Vector3(0, -0.4, 0.02), Color(0.3, 0.25, 0.24),
				Vector3(1, 0.55, 1.15))
			legs.append(pivot)
	return {"node": mob, "legs": legs, "wool_mats": wool_mats,
		"head": head_pivot, "ears": ears, "eyes": sheep_eyes}

func _build_mobs() -> void:
	# v0.181 (user report: sheep crowd the spawn): no sheep are
	# staged in front of spawn any more. The flock is split over
	# eight pasture homes away from the plaza and village streets,
	# and each sheep keeps to its home range while wandering, so
	# the spawn view stays clear and the sheep stay spread out.
	var pastures: Array = [
		[Vector2(-34.0, 48.0), 6], [Vector2(34.0, 48.0), 6],
		[Vector2(48.0, 24.0), 6], [Vector2(-36.0, 4.0), 6],
		[Vector2(44.0, -6.0), 5], [Vector2(-6.0, -42.0), 5],
		[Vector2(-28.0, 38.0), 6], [Vector2(28.0, 38.0), 5]]
	for pasture in pastures:
		var home: Vector2 = pasture[0]
		for i in int(pasture[1]):
			var ang := rng.randf_range(0.0, TAU)
			var rad := sqrt(rng.randf()) * 6.5
			var pos := home + Vector2(cos(ang), sin(ang)) * rad
			var built := _sheep()
			var mob: Node3D = built["node"]
			mob.position = Vector3(pos.x, height_at(pos.x, pos.y), pos.y)
			mob.rotation.y = rng.randf_range(0.0, TAU)
			add_child(mob)
			mobs.append({"node": mob, "legs": built["legs"],
				"wool_mats": built["wool_mats"], "head": built["head"],
				"ears": built["ears"], "eyes": built["eyes"],
				"dir": rng.randf_range(0, TAU),
				"timer": rng.randf_range(1, 4),
				"vel": Vector3.ZERO, "phase": rng.randf_range(0, TAU),
				"home": home, "home_radius": 10.0})


# ---------- police & wanted level (v0.073) ----------
func _wanted_stars() -> int:
	if crime_points >= 75.0:
		return 4
	if crime_points >= 45.0:
		return 3
	if crime_points >= 20.0:
		return 2
	if crime_points >= 6.0:
		return 1
	return 0

func _add_crime(points: float) -> void:
	var before := _wanted_stars()
	crime_points = minf(crime_points + points, 110.0)
	crime_cooldown = 0.0
	var stars := _wanted_stars()
	if stars > before:
		if stars >= 4:
			_show_notice("指名手配 ★★★★！軍隊が出動した。兵士は警察より速い")
		else:
			_show_notice("指名手配 %s！交番から警察が来る。逃げ切れば冷める" \
				% "★".repeat(stars))
		# reinforcements pour out of the koban as the stars rise
		while officers.size() < 1 + stars and officers.size() < 4:
			_add_officer(true)

func _officer(uniform := Color(0.13, 0.18, 0.38),
		helmet := false) -> Dictionary:
	# navy uniform, peaked cap with a gold badge, white belt;
	# arms pump while running, one arm up with a whistle at patrol.
	# soldiers (v0.076) reuse the body in olive with a helmet
	var node := Node3D.new()
	var navy := uniform
	var skin := Color(0.96, 0.76, 0.58)
	var legs: Array = []
	for sx in [-0.14, 0.14]:
		var hip := Node3D.new()
		hip.position = Vector3(sx, 0.78, 0)
		node.add_child(hip)
		var leg_mesh := BoxMesh.new()
		leg_mesh.size = Vector3(0.2, 0.72, 0.24)
		_part(hip, leg_mesh, Vector3(0, -0.36, 0), navy.darkened(0.25))
		var shoe := BoxMesh.new()
		shoe.size = Vector3(0.22, 0.12, 0.34)
		_part(hip, shoe, Vector3(0, -0.72, 0.05), Color(0.08, 0.08, 0.1))
		legs.append(hip)
	var torso := CapsuleMesh.new()
	torso.radius = 0.3
	torso.height = 0.95
	_part(node, torso, Vector3(0, 1.18, 0), navy)
	var belt := CylinderMesh.new()
	belt.top_radius = 0.31
	belt.bottom_radius = 0.31
	belt.height = 0.12
	_part(node, belt, Vector3(0, 0.92, 0), Color(0.95, 0.95, 0.95))
	var badge := SphereMesh.new()
	badge.radius = 0.07
	badge.height = 0.14
	_part(node, badge, Vector3(-0.16, 1.38, 0.27), Color(0.95, 0.78, 0.25))
	var arms: Array = []
	for sx in [-0.4, 0.4]:
		var shoulder := Node3D.new()
		shoulder.position = Vector3(sx, 1.48, 0)
		node.add_child(shoulder)
		var arm_mesh := CapsuleMesh.new()
		arm_mesh.radius = 0.11
		arm_mesh.height = 0.62
		_part(shoulder, arm_mesh, Vector3(0, -0.28, 0), navy.darkened(0.12))
		var hand := SphereMesh.new()
		hand.radius = 0.11
		hand.height = 0.22
		_part(shoulder, hand, Vector3(0, -0.58, 0), skin)
		arms.append(shoulder)
	var head := SphereMesh.new()
	head.radius = 0.27
	head.height = 0.54
	_part(node, head, Vector3(0, 1.88, 0), skin)
	for sx in [-0.1, 0.1]:
		var eye := SphereMesh.new()
		eye.radius = 0.04
		eye.height = 0.08
		_part(node, eye, Vector3(sx, 1.92, 0.24), Color(0.08, 0.07, 0.07))
	if helmet:
		var dome := SphereMesh.new()
		dome.radius = 0.34
		dome.height = 0.68
		_part(node, dome, Vector3(0, 2.02, 0), navy.darkened(0.15),
			Vector3(1.0, 0.72, 1.0))
		var brim := CylinderMesh.new()
		brim.top_radius = 0.38
		brim.bottom_radius = 0.38
		brim.height = 0.07
		_part(node, brim, Vector3(0, 2.0, 0), navy.darkened(0.15))
	else:
		var cap := CylinderMesh.new()
		cap.top_radius = 0.24
		cap.bottom_radius = 0.3
		cap.height = 0.2
		_part(node, cap, Vector3(0, 2.16, 0), navy)
		var peak := BoxMesh.new()
		peak.size = Vector3(0.4, 0.05, 0.3)
		_part(node, peak, Vector3(0, 2.07, 0.3), Color(0.08, 0.08, 0.12))
		_part(node, badge, Vector3(0, 2.18, 0.28), Color(0.95, 0.78, 0.25))
	return {"node": node, "legs": legs, "arms": arms}

func _add_officer(extra: bool) -> void:
	var built := _officer()
	var node: Node3D = built["node"]
	var home := KOBAN_POS + Vector2(rng.randf_range(-1.5, 1.5), 2.2)
	node.position = Vector3(home.x, height_at(home.x, home.y), home.y)
	add_child(node)
	officers.append({"node": node, "legs": built["legs"],
		"arms": built["arms"], "home": home, "extra": extra,
		"phase": rng.randf_range(0, TAU), "dir": rng.randf_range(0, TAU),
		"timer": rng.randf_range(1.0, 3.0)})

func _build_police() -> void:
	# small police box by spawn: white walls, blue roof, red lamp
	# and a sign; two officers patrol the village from here
	var gy := height_at(KOBAN_POS.x, KOBAN_POS.y)
	var wall := Color(0.92, 0.92, 0.9)
	var blue := Color(0.16, 0.28, 0.62)
	_static_box(Vector3(KOBAN_POS.x, gy + 0.15, KOBAN_POS.y),
		Vector3(3.4, 0.3, 3.0), Color(0.55, 0.55, 0.58))
	_static_box(Vector3(KOBAN_POS.x, gy + 1.55, KOBAN_POS.y - 1.35),
		Vector3(3.2, 2.8, 0.25), wall)
	_static_box(Vector3(KOBAN_POS.x - 1.55, gy + 1.55, KOBAN_POS.y),
		Vector3(0.25, 2.8, 2.7), wall)
	_static_box(Vector3(KOBAN_POS.x + 1.55, gy + 1.55, KOBAN_POS.y),
		Vector3(0.25, 2.8, 2.7), wall)
	_static_box(Vector3(KOBAN_POS.x - 1.05, gy + 1.55, KOBAN_POS.y + 1.35),
		Vector3(1.1, 2.8, 0.25), wall)
	_static_box(Vector3(KOBAN_POS.x + 1.05, gy + 1.55, KOBAN_POS.y + 1.35),
		Vector3(1.1, 2.8, 0.25), wall)
	_static_box(Vector3(KOBAN_POS.x, gy + 2.65, KOBAN_POS.y + 1.35),
		Vector3(1.0, 0.6, 0.25), wall)
	# big front window so the inside reads as an office, not a shed
	_static_box(Vector3(KOBAN_POS.x - 1.05, gy + 1.8, KOBAN_POS.y + 1.42),
		Vector3(0.9, 1.0, 0.08), Color(0.55, 0.75, 0.9), 0.35)
	var roof := _static_box(Vector3(KOBAN_POS.x, gy + 3.1, KOBAN_POS.y),
		Vector3(3.8, 0.28, 3.5), blue)
	roof.rotation.z = 0.06
	_sign("交番\n壊しすぎると警察が追ってくる",
		Vector3(KOBAN_POS.x, gy + 3.85, KOBAN_POS.y + 1.2), 0.0, 0.55)
	# red lamp on a pole by the door; flashes while you are wanted
	var pole := CylinderMesh.new()
	pole.top_radius = 0.05
	pole.bottom_radius = 0.05
	pole.height = 2.6
	_part(self, pole, Vector3(KOBAN_POS.x + 2.1, gy + 1.3,
		KOBAN_POS.y + 1.6), Color(0.3, 0.3, 0.32))
	koban_lamp_mat = _mat()
	koban_lamp_mat.albedo_color = Color(0.85, 0.15, 0.12)
	koban_lamp_mat.emission_enabled = true
	koban_lamp_mat.emission = Color(1.0, 0.2, 0.15)
	koban_lamp_mat.emission_energy_multiplier = 0.7
	var lamp := MeshInstance3D.new()
	var lamp_mesh := SphereMesh.new()
	lamp_mesh.radius = 0.22
	lamp_mesh.height = 0.44
	lamp.mesh = lamp_mesh
	lamp.material_override = koban_lamp_mat
	lamp.position = Vector3(KOBAN_POS.x + 2.1, gy + 2.75,
		KOBAN_POS.y + 1.6)
	add_child(lamp)
	koban_light = OmniLight3D.new()
	koban_light.position = lamp.position
	koban_light.light_color = Color(1.0, 0.3, 0.25)
	koban_light.light_energy = 0.0
	koban_light.omni_range = 7.0
	add_child(koban_light)
	_add_officer(false)
	_add_officer(false)
	_build_patrol_car()
	_build_army_truck()

func _build_patrol_car() -> void:
	# white body, black stripe, dark glass cabin, red light bar;
	# parked east of the koban where spawn can see it
	patrol_car = Node3D.new()
	var white := Color(0.94, 0.94, 0.95)
	var black := Color(0.1, 0.1, 0.13)
	var body := BoxMesh.new()
	body.size = Vector3(1.8, 0.62, 4.3)
	_part(patrol_car, body, Vector3(0, 0.62, 0), white)
	var stripe := BoxMesh.new()
	stripe.size = Vector3(1.84, 0.3, 4.34)
	_part(patrol_car, stripe, Vector3(0, 0.52, 0), black)
	var hood := BoxMesh.new()
	hood.size = Vector3(1.66, 0.3, 1.1)
	_part(patrol_car, hood, Vector3(0, 0.92, 1.45), white)
	var cabin := BoxMesh.new()
	cabin.size = Vector3(1.6, 0.62, 2.0)
	_part(patrol_car, cabin, Vector3(0, 1.22, -0.25),
		Color(0.16, 0.24, 0.36, 0.92))
	var roof := BoxMesh.new()
	roof.size = Vector3(1.66, 0.12, 2.1)
	_part(patrol_car, roof, Vector3(0, 1.58, -0.25), white)
	# red light bar on the roof; flashes while it is chasing
	patrol_lamp_mat = _mat()
	patrol_lamp_mat.albedo_color = Color(0.85, 0.15, 0.12)
	patrol_lamp_mat.emission_enabled = true
	patrol_lamp_mat.emission = Color(1.0, 0.2, 0.15)
	patrol_lamp_mat.emission_energy_multiplier = 0.5
	var bar := MeshInstance3D.new()
	var bar_mesh := BoxMesh.new()
	bar_mesh.size = Vector3(1.1, 0.2, 0.42)
	bar.mesh = bar_mesh
	bar.material_override = patrol_lamp_mat
	bar.position = Vector3(0, 1.74, -0.25)
	patrol_car.add_child(bar)
	patrol_light = OmniLight3D.new()
	patrol_light.position = Vector3(0, 1.95, -0.25)
	patrol_light.light_color = Color(1.0, 0.3, 0.25)
	patrol_light.light_energy = 0.0
	patrol_light.omni_range = 9.0
	patrol_car.add_child(patrol_light)
	for sx in [-0.62, 0.62]:
		var lamp := SphereMesh.new()
		lamp.radius = 0.13
		lamp.height = 0.26
		_part(patrol_car, lamp, Vector3(sx, 0.72, 2.16),
			Color(1.0, 0.92, 0.6))
		var tail := BoxMesh.new()
		tail.size = Vector3(0.34, 0.16, 0.08)
		_part(patrol_car, tail, Vector3(sx, 0.72, -2.16),
			Color(0.8, 0.16, 0.14))
	patrol_wheels.clear()
	for sx in [-0.88, 0.88]:
		for sz in [-1.45, 1.45]:
			var hub := Node3D.new()
			hub.position = Vector3(sx, 0.37, sz)
			patrol_car.add_child(hub)
			var tyre := CylinderMesh.new()
			tyre.top_radius = 0.37
			tyre.bottom_radius = 0.37
			tyre.height = 0.28
			var wheel := _part(hub, tyre, Vector3.ZERO, black)
			wheel.rotation_degrees.z = 90.0
			var cap := CylinderMesh.new()
			cap.top_radius = 0.17
			cap.bottom_radius = 0.17
			cap.height = 0.3
			var cap_mi := _part(hub, cap, Vector3.ZERO,
				Color(0.75, 0.76, 0.8))
			cap_mi.rotation_degrees.z = 90.0
			patrol_wheels.append(hub)
	patrol_yaw = 0.0
	patrol_car.position = Vector3(PATROL_HOME.x,
		height_at(PATROL_HOME.x, PATROL_HOME.y), PATROL_HOME.y)
	add_child(patrol_car)
	_sign("パトカー\n指名手配★★で出動する",
		Vector3(PATROL_HOME.x + 1.9,
			height_at(PATROL_HOME.x + 1.9, PATROL_HOME.y + 2.4) + 1.7,
			PATROL_HOME.y + 2.4), 0.0, 0.5)

func _update_patrol_car(delta: float, stars: int) -> void:
	if not patrol_car or not player:
		return
	var chasing := stars >= 2 and not police_yielding \
		and player.position.y > -2.0 \
		and not (riding_airship and airship.position.y > height_at(airship.position.x, airship.position.z) + 6.0)
	if chasing and not patrol_active:
		patrol_active = true
		patrol_warmup = 2.5
		_show_notice("パトカーが出動した！★★では走って逃げ切れない")
	if patrol_active and stars == 0:
		patrol_active = false  # heat off: drive back and park
	var target := PATROL_HOME
	var top_speed := 6.0
	if patrol_active:
		target = Vector2(player.position.x, player.position.z)
		top_speed = 10.5
		patrol_warmup = maxf(0.0, patrol_warmup - delta)
	var here := Vector2(patrol_car.position.x, patrol_car.position.z)
	var to := target - here
	var dist := to.length()
	if patrol_active and patrol_warmup <= 0.0 and dist < 2.3:
		# caught by the car: same fine as on foot, heat cleared
		var fine := mini(money, 400 * stars + 200)
		money -= fine
		police_fines += fine
		police_catches += 1
		patrol_catches += 1
		crime_points = 0.0
		patrol_active = false
		_show_notice("パトカーに捕まった！罰金¥%d。指名手配は解けた" % fine)
		_update_hud()
		return
	var want_speed := 0.0
	if patrol_active and patrol_warmup > 0.0:
		want_speed = 0.0
	elif dist > (0.4 if not patrol_active else 0.0):
		want_speed = minf(top_speed, dist * 1.4)
		if not patrol_active and dist < 2.0:
			want_speed = minf(want_speed, 2.0)
	# steer toward the target, turn rate grows with speed
	if dist > 0.3 and (patrol_active or dist > 0.4):
		var want_yaw := atan2(to.x, to.y)
		var turn := clampf(wrapf(want_yaw - patrol_yaw, -PI, PI),
			-1.7 * delta, 1.7 * delta)
		patrol_yaw = wrapf(patrol_yaw + turn, -PI, PI)
	patrol_speed = move_toward(patrol_speed, want_speed,
		delta * (5.5 if want_speed > patrol_speed else 9.0))
	if patrol_speed > 0.01:
		patrol_car.position.x += sin(patrol_yaw) * patrol_speed * delta
		patrol_car.position.z += cos(patrol_yaw) * patrol_speed * delta
		for hub in patrol_wheels:
			(hub as Node3D).rotation.x += patrol_speed * delta / 0.37
	var px := patrol_car.position.x
	var pz := patrol_car.position.z
	patrol_car.position.y = height_at(px, pz)
	# body pitch/roll from the ground under nose, tail and sides
	var fwd := Vector2(sin(patrol_yaw), cos(patrol_yaw))
	var side := Vector2(fwd.y, -fwd.x)
	var nose := height_at(px + fwd.x * 1.8, pz + fwd.y * 1.8)
	var tail_h := height_at(px - fwd.x * 1.8, pz - fwd.y * 1.8)
	var left := height_at(px + side.x * 0.9, pz + side.y * 0.9)
	var right := height_at(px - side.x * 0.9, pz - side.y * 0.9)
	patrol_car.rotation = Vector3(
		clampf(atan2(tail_h - nose, 3.6), -0.35, 0.35), patrol_yaw,
		clampf(atan2(right - left, 1.8), -0.35, 0.35))
	var flash := 0.5
	if patrol_active:
		flash = 1.8 + sin(Time.get_ticks_msec() / 1000.0 * 11.0) * 1.5
	patrol_lamp_mat.emission_energy_multiplier = flash
	patrol_light.light_energy = maxf(0.0, flash - 0.5) * 0.9

func _build_army_truck() -> void:
	# olive canvas-back truck waiting off the village edge; it only
	# rolls in at four stars, with three helmeted soldiers in the bed
	army_truck = Node3D.new()
	var olive := Color(0.32, 0.38, 0.22)
	var canvas_c := Color(0.42, 0.46, 0.3)
	var bed := BoxMesh.new()
	bed.size = Vector3(2.3, 0.5, 5.6)
	_part(army_truck, bed, Vector3(0, 0.95, -0.4), olive.darkened(0.1))
	var cab := BoxMesh.new()
	cab.size = Vector3(2.1, 1.15, 1.7)
	_part(army_truck, cab, Vector3(0, 1.55, 2.35), olive)
	var glass := BoxMesh.new()
	glass.size = Vector3(1.9, 0.55, 0.1)
	_part(army_truck, glass, Vector3(0, 1.8, 3.22),
		Color(0.16, 0.24, 0.36, 0.92))
	var hood := BoxMesh.new()
	hood.size = Vector3(2.0, 0.55, 0.9)
	_part(army_truck, hood, Vector3(0, 1.05, 3.45), olive)
	# canvas cover over the bed: half-cylinder look from a scaled sphere
	var cover := SphereMesh.new()
	cover.radius = 1.0
	cover.height = 2.0
	_part(army_truck, cover, Vector3(0, 1.25, -1.5), canvas_c,
		Vector3(1.12, 1.05, 2.15))
	var stripe := BoxMesh.new()
	stripe.size = Vector3(2.34, 0.28, 0.5)
	_part(army_truck, stripe, Vector3(0, 1.35, -3.55),
		Color(0.85, 0.8, 0.55))
	for sx in [-0.8, 0.8]:
		var lamp := SphereMesh.new()
		lamp.radius = 0.15
		lamp.height = 0.3
		_part(army_truck, lamp, Vector3(sx, 1.05, 3.92),
			Color(1.0, 0.92, 0.6))
	# amber beacon on the cab roof (v0.098): flashes while dispatched
	var beacon_base := CylinderMesh.new()
	beacon_base.top_radius = 0.16
	beacon_base.bottom_radius = 0.19
	beacon_base.height = 0.34
	_part(army_truck, beacon_base, Vector3(0, 2.28, 2.35),
		Color(0.16, 0.16, 0.18))
	var beacon_dome := SphereMesh.new()
	beacon_dome.radius = 0.19
	beacon_dome.height = 0.38
	army_beacon = _part(army_truck, beacon_dome,
		Vector3(0, 2.58, 2.35), Color(0.55, 0.32, 0.05))
	army_beacon_mat = _mat()
	army_beacon_mat.albedo_color = Color(0.85, 0.5, 0.08)
	army_beacon_mat.emission_enabled = true
	army_beacon_mat.emission = Color(1.0, 0.62, 0.1)
	army_beacon_mat.emission_energy_multiplier = 0.05
	army_beacon.material_override = army_beacon_mat
	army_wheels.clear()
	for sx in [-1.05, 1.05]:
		for sz in [-2.3, 2.6]:
			var hub := Node3D.new()
			hub.position = Vector3(sx, 0.52, sz)
			army_truck.add_child(hub)
			var tyre := CylinderMesh.new()
			tyre.top_radius = 0.52
			tyre.bottom_radius = 0.52
			tyre.height = 0.36
			var wheel := _part(hub, tyre, Vector3.ZERO,
				Color(0.1, 0.1, 0.12))
			wheel.rotation_degrees.z = 90.0
			var cap := CylinderMesh.new()
			cap.top_radius = 0.24
			cap.bottom_radius = 0.24
			cap.height = 0.38
			var cap_mi := _part(hub, cap, Vector3.ZERO, olive)
			cap_mi.rotation_degrees.z = 90.0
			army_wheels.append(hub)
	army_truck.position = Vector3(ARMY_HOME.x,
		height_at(ARMY_HOME.x, ARMY_HOME.y), ARMY_HOME.y)
	army_truck.visible = false
	add_child(army_truck)
	# the squad rides in the bed until deployment
	for i in 3:
		var built := _officer(Color(0.36, 0.42, 0.24), true)
		var node: Node3D = built["node"]
		node.position = army_truck.position + Vector3(
			-0.6 + float(i) * 0.6, 1.15, -3.3)
		node.visible = false
		add_child(node)
		soldiers.append({"node": node, "legs": built["legs"],
			"arms": built["arms"], "phase": rng.randf_range(0, TAU),
			"seat": Vector3(-0.6 + float(i) * 0.6, 1.15, -3.3)})

func _update_army(delta: float, stars: int) -> void:
	if not army_truck or not player:
		return
	var reachable := player.position.y > -2.0 and not (riding_airship \
		and airship.position.y > height_at(airship.position.x,
			airship.position.z) + 6.0)
	if stars >= 4 and reachable and not army_active:
		army_active = true
		army_deployed = false
		army_truck.visible = true
		army_truck.position = Vector3(ARMY_HOME.x,
			height_at(ARMY_HOME.x, ARMY_HOME.y), ARMY_HOME.y)
		army_yaw = atan2(player.position.x - ARMY_HOME.x,
			player.position.z - ARMY_HOME.y)
		for sd in soldiers:
			(sd["node"] as Node3D).visible = true
		_show_notice("軍用トラックが来た！兵士が降りてくる前に逃げろ")
	if army_active and stars == 0:
		army_active = false  # heat off: squad remounts, truck leaves
		army_deployed = false
	var here := Vector2(army_truck.position.x, army_truck.position.z)
	var target := ARMY_HOME
	var top_speed := 7.0
	if army_active:
		target = Vector2(player.position.x, player.position.z)
		top_speed = 11.0
	var to := target - here
	var dist := to.length()
	# deploy once the truck gets close; it then holds position
	if army_active and not army_deployed and dist < 13.0:
		army_deployed = true
		# squad jumps off the bed: start beside the truck, not
		# wherever the seat math last left them
		for idx in soldiers.size():
			var snode: Node3D = soldiers[idx]["node"]
			var off := Vector3(-2.2 + float(idx) * 2.2, 0, -3.6)
			var cs := cos(army_yaw)
			var sn := sin(army_yaw)
			snode.position = army_truck.position + Vector3(
				off.x * cs + off.z * sn, 0,
				-off.x * sn + off.z * cs)
			snode.position.y = height_at(snode.position.x,
				snode.position.z)
		_show_notice("兵士が降りた！警察より速い。捕まれば罰金¥1,800")
		_soldier_whistle()  # v0.098: leader whistles the squad forward
		soldier_whistle_timer = rng.randf_range(2.8, 4.5)
	var want_speed := 0.0
	if army_active and army_deployed:
		want_speed = 0.0
	elif dist > 0.5:
		want_speed = minf(top_speed, dist * 1.2)
	if dist > 0.5 and want_speed > 0.0:
		var want_yaw := atan2(to.x, to.y)
		var turn := clampf(wrapf(want_yaw - army_yaw, -PI, PI),
			-1.3 * delta, 1.3 * delta)
		army_yaw = wrapf(army_yaw + turn, -PI, PI)
	army_speed = move_toward(army_speed, want_speed,
		delta * (4.5 if want_speed > army_speed else 8.0))
	if army_speed > 0.01:
		army_truck.position.x += sin(army_yaw) * army_speed * delta
		army_truck.position.z += cos(army_yaw) * army_speed * delta
		for hub in army_wheels:
			(hub as Node3D).rotation.x += army_speed * delta / 0.52
	var px := army_truck.position.x
	var pz := army_truck.position.z
	army_truck.position.y = height_at(px, pz)
	var fwd := Vector2(sin(army_yaw), cos(army_yaw))
	var side := Vector2(fwd.y, -fwd.x)
	var nose := height_at(px + fwd.x * 3.0, pz + fwd.y * 3.0)
	var tail_h := height_at(px - fwd.x * 3.0, pz - fwd.y * 3.0)
	var left := height_at(px + side.x * 1.1, pz + side.y * 1.1)
	var right := height_at(px - side.x * 1.1, pz - side.y * 1.1)
	army_truck.rotation = Vector3(
		clampf(atan2(tail_h - nose, 6.0), -0.3, 0.3), army_yaw,
		clampf(atan2(right - left, 2.2), -0.3, 0.3))
	if not army_active and dist < 1.0:
		army_truck.visible = false
		for sd in soldiers:
			(sd["node"] as Node3D).visible = false
	# beacon flash (v0.098): bright pulses while dispatched, dark parked
	army_beacon_phase += delta * 7.0
	if army_beacon_mat:
		var pulse := 0.0
		if army_active:
			pulse = pow(maxf(sin(army_beacon_phase), 0.0), 3.0)
		army_beacon_mat.emission_energy_multiplier = 0.05 + 2.0 * pulse
		if army_beacon:
			var bs := 1.0 + 0.45 * pulse
			army_beacon.scale = Vector3(bs, bs, bs)
	# whistle cadence (v0.098): while deployed and chasing, the leader
	# whistles every few seconds; quiet in the bed and walking back
	soldier_whistle_flash = maxf(soldier_whistle_flash - delta, 0.0)
	if army_active and army_deployed and reachable:
		soldier_whistle_timer -= delta
		if soldier_whistle_timer <= 0.0:
			_soldier_whistle()
			soldier_whistle_timer = rng.randf_range(2.8, 4.5)
	# soldiers: ride in the bed, chase once deployed, walk back after
	for sd in soldiers:
		var node: Node3D = sd["node"]
		if not node.visible:
			continue
		var moving := false
		if army_active and army_deployed and reachable:
			var to_p := Vector2(player.position.x - node.position.x,
				player.position.z - node.position.z)
			if to_p.length() < 1.6:
				var fine := mini(money, 1800)
				money -= fine
				police_fines += fine
				police_catches += 1
				army_catches += 1
				crime_points = 0.0
				army_active = false
				army_deployed = false
				_show_notice("兵士に捕まった！罰金¥%d。指名手配は解けた" % fine)
				_update_hud()
			else:
				var step := to_p.normalized() * minf(delta * 8.3,
					to_p.length())
				node.position.x += step.x
				node.position.z += step.y
				node.rotation.y = atan2(step.x, step.y)
				node.position.y = height_at(node.position.x,
					node.position.z)
				moving = true
		elif not army_deployed:
			# seated in the bed, following the truck
			var seat: Vector3 = sd["seat"]
			var cs := cos(army_yaw)
			var sn := sin(army_yaw)
			node.position = army_truck.position + Vector3(
				seat.x * cs + seat.z * sn, seat.y,
				-seat.x * sn + seat.z * cs)
			node.rotation.y = army_yaw
		else:
			# deployed but heat is off / unreachable: walk to the truck
			var to_t := Vector2(army_truck.position.x - node.position.x,
				army_truck.position.z - node.position.z)
			if to_t.length() > 2.6:
				var step := to_t.normalized() * minf(delta * 4.0,
					to_t.length())
				node.position.x += step.x
				node.position.z += step.y
				node.rotation.y = atan2(step.x, step.y)
				node.position.y = height_at(node.position.x,
					node.position.z)
				moving = true
			else:
				army_deployed = false
		sd["phase"] = float(sd["phase"]) + delta * 12.0
		var ph: float = sd["phase"]
		var legs: Array = sd["legs"]
		var arms: Array = sd["arms"]
		if moving:
			var sw := sin(ph) * 0.8
			(legs[0] as Node3D).rotation.x = sw
			(legs[1] as Node3D).rotation.x = -sw
			(arms[0] as Node3D).rotation.x = -sw * 0.9
			(arms[1] as Node3D).rotation.x = sw * 0.9
		else:
			(legs[0] as Node3D).rotation.x = 0.0
			(legs[1] as Node3D).rotation.x = 0.0
			(arms[0] as Node3D).rotation.x = -0.15
			(arms[1] as Node3D).rotation.x = -0.15
		# v0.098: leader (first soldier) holds his right arm up to his
		# mouth while the whistle sounds
		if soldier_whistle_flash > 0.0 and sd == soldiers[0]:
			(arms[1] as Node3D).rotation.x = -2.35


func _update_police(delta: float) -> void:
	var stars := _wanted_stars()
	# lying low cools the heat: no new crime for a while, faster
	# when far from the village or hiding underground
	crime_cooldown += delta
	if crime_points > 0.0 and crime_cooldown > 6.0 and player:
		var far := player.position.y < -2.0 or Vector2(
			player.position.x, player.position.z).length() > 55.0
		var was := stars
		crime_points = maxf(0.0, crime_points
			- delta * (6.0 if far else 2.2))
		stars = _wanted_stars()
		if was > 0 and stars == 0:
			_show_notice("指名手配が解けた。警察は交番へ戻っていく")
	# red lamp flashes while wanted
	if koban_lamp_mat:
		var flash := 0.7
		if stars > 0:
			flash = 1.6 + sin(Time.get_ticks_msec() / 1000.0 * 9.0) * 1.3
		koban_lamp_mat.emission_energy_multiplier = flash
		koban_light.light_energy = maxf(0.0, flash - 0.7) * 0.8
	# v0.099: once the army is called in, the police yield - the
	# patrol car turns for the koban and officers stop chasing, so
	# only the soldiers are after you (and only their fine applies)
	var army_coming := stars >= 4 and player \
		and player.position.y > -2.0 and not (riding_airship \
		and airship.position.y > height_at(airship.position.x,
			airship.position.z) + 6.0)
	if army_coming and not police_yielding:
		police_yielding = true
		police_yields += 1
		patrol_active = false
		_show_notice("軍隊が来た！警察は下がって交番へ戻る。追うのは兵士だけだ")
	elif not army_coming:
		police_yielding = false
	_update_patrol_car(delta, stars)
	stars = _wanted_stars()  # the car may have caught you
	_update_army(delta, stars)
	stars = _wanted_stars()  # the soldiers may have caught you
	var chasing := stars > 0 and not police_yielding and player \
		and player.position.y > -2.0 \
		and not (riding_airship and airship.position.y > height_at(airship.position.x, airship.position.z) + 6.0)
	var speed := 5.4 + float(stars) * 0.7  # 6.1 / 6.8 / 7.5 m/s
	var i := officers.size() - 1
	while i >= 0:
		var o: Dictionary = officers[i]
		var node: Node3D = o["node"]
		var moving := false
		if chasing:
			var to := Vector2(player.position.x - node.position.x,
				player.position.z - node.position.z)
			if to.length() < 1.5:
				# caught: fine by stars, heat cleared, officers
				# walk back to the koban
				var fine := mini(money, 400 * stars + 200)
				money -= fine
				police_fines += fine
				police_catches += 1
				crime_points = 0.0
				stars = 0
				chasing = false
				_show_notice("警察に捕まった！罰金¥%d。指名手配は解けた" % fine)
				_update_hud()
			else:
				var step := to.normalized() * minf(delta * speed,
					to.length())
				node.position.x += step.x
				node.position.z += step.y
				node.rotation.y = atan2(step.x, step.y)
				moving = true
		if not chasing:
			# patrol around the koban; reinforcements head home
			# and stand down once the heat is off
			var home: Vector2 = o["home"]
			var to_home := home - Vector2(node.position.x,
				node.position.z)
			if bool(o["extra"]) and to_home.length() < 1.0:
				node.queue_free()
				officers.remove_at(i)
				i -= 1
				continue
			o["timer"] = float(o["timer"]) - delta
			if float(o["timer"]) <= 0.0:
				o["timer"] = rng.randf_range(2.0, 5.0)
				var back := KOBAN_POS - Vector2(node.position.x,
					node.position.z)
				o["dir"] = atan2(back.x, back.y) \
					+ rng.randf_range(-1.2, 1.2) if back.length() > 9.0 \
					else rng.randf_range(0, TAU)
			if bool(o["extra"]) or float(o["timer"]) > 1.2:
				var d: float = o["dir"]
				if bool(o["extra"]):
					d = atan2(to_home.x, to_home.y)
				var walk := 2.6 if bool(o["extra"]) else 1.3
				node.position.x += sin(d) * delta * walk
				node.position.z += cos(d) * delta * walk
				node.rotation.y = d
				moving = true
		node.position.y = height_at(node.position.x, node.position.z)
		o["phase"] = float(o["phase"]) + delta * (11.0 if chasing else 7.0)
		var ph: float = o["phase"]
		var legs: Array = o["legs"]
		var arms: Array = o["arms"]
		if moving:
			var sw := sin(ph) * (0.75 if chasing else 0.5)
			(legs[0] as Node3D).rotation.x = sw
			(legs[1] as Node3D).rotation.x = -sw
			(arms[0] as Node3D).rotation.x = -sw * 0.9
			(arms[1] as Node3D).rotation.x = sw * 0.9
		else:
			(legs[0] as Node3D).rotation.x = 0.0
			(legs[1] as Node3D).rotation.x = 0.0
			(arms[0] as Node3D).rotation.x = -0.15
			(arms[1] as Node3D).rotation.x = -0.15
		i -= 1


# ---------- lighthouse (v0.077): first giant structure ----------
func _build_lighthouse() -> void:
	# tapered octagonal tower of stacked ring segments on the NE
	# coast, red/white bands, gallery, glass lamp room and a roof.
	# Every piece is a real destructible block (hardness 3: the spoon
	# and the kids' scoop cannot touch it, the iron shovel can).
	var cx := LIGHTHOUSE_POS.x
	var cz := LIGHTHOUSE_POS.y
	var gy := height_at(cx, cz)
	var stone := Color(0.45, 0.44, 0.42)
	var red := Color(0.78, 0.16, 0.14)
	var white := Color(0.94, 0.93, 0.9)
	# stone foundation ring, half-buried so it sits on the headland
	for i in 8:
		var ang := float(i) / 8.0 * TAU
		var fp := Vector3(cx + cos(ang) * 3.6, gy + 0.1, cz + sin(ang) * 3.6)
		var fb := _block(fp, Vector3(2.9, 1.0, 1.1), stone, 6.0)
		fb.rotation.y = -ang + PI / 2.0
		fb.set_meta("hardness", 3)
		fb.set_meta("value", 120)
		fb.set_meta("lighthouse", true)
		lighthouse_bodies.append(fb)
	# tower: 10 levels of 8 segments, radius tapering 3.1 -> 1.95
	for level in 10:
		var t := float(level) / 9.0
		var r := lerpf(3.1, 1.95, t)
		var y := gy + 0.6 + level * 1.58 + 0.79
		var col := red if (level / 2) % 2 == 0 else white
		var seg_w := 2.0 * PI * r / 8.0 * 1.04
		for i in 8:
			var ang := float(i) / 8.0 * TAU
			# doorway gap at ground level facing the village (west)
			if level == 0 and i == 4:
				continue
			var bp := Vector3(cx + cos(ang) * r, y, cz + sin(ang) * r)
			var b := _block(bp, Vector3(seg_w, 1.56, 0.72), col, 5.0)
			b.rotation.y = -ang + PI / 2.0
			b.set_meta("hardness", 3)
			b.set_meta("value", 150)
			b.set_meta("lighthouse", true)
			lighthouse_bodies.append(b)
	var top_y := gy + 0.6 + 10 * 1.58
	# gallery platform: flat ring slabs wider than the tower top
	for i in 8:
		var ang := float(i) / 8.0 * TAU + PI / 8.0
		var gp := Vector3(cx + cos(ang) * 2.15, top_y + 0.16, cz + sin(ang) * 2.15)
		var g := _block(gp, Vector3(1.85, 0.32, 1.5), stone, 3.0)
		g.rotation.y = -ang + PI / 2.0
		g.set_meta("hardness", 3)
		g.set_meta("value", 120)
		g.set_meta("lighthouse", true)
		lighthouse_bodies.append(g)
	# lamp room: glass panes around the glowing lamp block itself
	var glass := Color(0.55, 0.75, 0.85)
	for i in 8:
		var ang := float(i) / 8.0 * TAU
		var pp := Vector3(cx + cos(ang) * 1.45, top_y + 1.15, cz + sin(ang) * 1.45)
		var pane := _block(pp, Vector3(1.12, 1.6, 0.18), glass, 1.0)
		pane.rotation.y = -ang + PI / 2.0
		pane.set_meta("hardness", 2)
		pane.set_meta("value", 200)
		pane.set_meta("lighthouse", true)
		lighthouse_bodies.append(pane)
	lighthouse_lamp = _block(Vector3(cx, top_y + 1.15, cz),
		Vector3(1.1, 1.3, 1.1), Color(1.0, 0.9, 0.55), 2.0)
	lighthouse_lamp.set_meta("hardness", 2)
	lighthouse_lamp.set_meta("value", 3000)
	lighthouse_lamp.set_meta("lighthouse", true)
	lighthouse_bodies.append(lighthouse_lamp)
	# the lamp block glows for real (emission follows the night)
	var lamp_mesh := lighthouse_lamp.get_child(1) as MeshInstance3D
	lighthouse_lamp_mat = _mat()
	lighthouse_lamp_mat.albedo_color = Color(1.0, 0.9, 0.55)
	lighthouse_lamp_mat.emission_enabled = true
	lighthouse_lamp_mat.emission = Color(1.0, 0.85, 0.45)
	lighthouse_lamp_mat.emission_energy_multiplier = 0.4
	lamp_mesh.material_override = lighthouse_lamp_mat
	# roof: stacked shrinking slabs to a point, red like the bands
	for i in 3:
		var rw := 3.3 - i * 0.95
		var rb := _block(Vector3(cx, top_y + 2.15 + i * 0.62, cz),
			Vector3(rw, 0.6, rw), red, 3.0)
		rb.rotation.y = PI / 4.0 if i == 1 else 0.0
		rb.set_meta("hardness", 3)
		rb.set_meta("value", 200)
		rb.set_meta("lighthouse", true)
		lighthouse_bodies.append(rb)
	lighthouse_total = lighthouse_bodies.size()
	# rotating beams: two translucent cones + real spotlights, in a
	# pivot that follows the lamp block wherever physics takes it
	lighthouse_pivot = Node3D.new()
	lighthouse_pivot.position = lighthouse_lamp.position
	add_child(lighthouse_pivot)
	lighthouse_beam_mat = StandardMaterial3D.new()
	lighthouse_beam_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	lighthouse_beam_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	lighthouse_beam_mat.albedo_color = Color(1.0, 0.92, 0.6, 0.0)
	lighthouse_beam_mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	for side in [1.0, -1.0]:
		var cone := CylinderMesh.new()
		cone.top_radius = 0.55
		cone.bottom_radius = 3.4
		cone.height = 34.0
		cone.radial_segments = 14
		var mi := MeshInstance3D.new()
		mi.mesh = cone
		mi.material_override = lighthouse_beam_mat
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		# cylinder axis is Y; lay it along +/-X, wide end outward,
		# tilted a touch down toward the sea
		mi.rotation_degrees = Vector3(0, 0, side * 93.0)
		mi.position = Vector3(side * 17.0, -0.9, 0)
		lighthouse_pivot.add_child(mi)
		var spot := SpotLight3D.new()
		spot.light_color = Color(1.0, 0.9, 0.6)
		spot.light_energy = 0.0
		spot.spot_range = 55.0
		spot.spot_angle = 9.0
		spot.rotation_degrees = Vector3(-3.0, side * 90.0, 0)
		lighthouse_pivot.add_child(spot)
		lighthouse_spots.append(spot)
	# keeper's sign on the village side
	var sy := height_at(cx - 6.5, cz)
	_static_box(Vector3(cx - 6.5, sy + 0.75, cz), Vector3(0.18, 1.5, 0.18),
		Color(0.4, 0.3, 0.2))

func _topple_lighthouse() -> void:
	# too much of the tower is gone: every remaining block unfreezes
	# and the whole structure falls as physics bodies toward the sea
	lighthouse_toppled = true
	_show_notice("灯台が倒れる！！")
	for b in lighthouse_bodies:
		if is_instance_valid(b):
			var body := b as RigidBody3D
			body.freeze = false
			var hgt := clampf((body.position.y
				- height_at(LIGHTHOUSE_POS.x, LIGHTHOUSE_POS.y)) / 18.0,
				0.0, 1.0)
			body.apply_central_impulse(Vector3(0.55, 0.0, -0.2)
				* body.mass * (0.6 + hgt * 1.6))

func _update_lighthouse(delta: float) -> void:
	if lighthouse_pivot == null:
		return
	# beams follow the lamp block; if it was smashed, the light dies
	if lighthouse_lamp == null or not is_instance_valid(lighthouse_lamp):
		lighthouse_pivot.visible = false
		return
	lighthouse_pivot.position = lighthouse_lamp.global_position
	var night := 1.0 - day_factor(day_hour)
	# a fallen lamp (toppled tower) flickers and goes out
	var lamp_h := lighthouse_lamp.global_position.y \
		- height_at(LIGHTHOUSE_POS.x, LIGHTHOUSE_POS.y)
	var alive := 1.0
	if lighthouse_toppled and lamp_h < 10.0:
		alive = 0.0
	lighthouse_angle += delta * 0.45
	lighthouse_pivot.rotation.y = lighthouse_angle
	lighthouse_beam_mat.albedo_color.a = 0.07 * night * alive
	lighthouse_lamp_mat.emission_energy_multiplier = \
		0.4 + 2.6 * night * alive
	for spot in lighthouse_spots:
		(spot as SpotLight3D).light_energy = 3.2 * night * alive


# ---------- cargo ship (v0.078): guided by the lighthouse ----------
func _ship_part(pos: Vector3, size: Vector3, color: Color,
		rot := Vector3.ZERO, emission := 0.0) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = size
	mi.mesh = box
	var mat := _mat()
	mat.albedo_color = color
	mat.roughness = 0.8
	if emission > 0.0:
		mat.emission_enabled = true
		mat.emission = color
		mat.emission_energy_multiplier = emission
	mi.material_override = mat
	mi.position = pos
	mi.rotation = rot
	ship.add_child(mi)
	return mi

func _build_ship() -> void:
	# a 17 m cargo ship: tapered hull, deck containers, white bridge,
	# funnel and mast. It sails the deep lane east of the island.
	ship = Node3D.new()
	ship.position = ship_pos
	add_child(ship)
	var hull := Color(0.45, 0.12, 0.1)
	var deck := Color(0.32, 0.3, 0.3)
	_ship_part(Vector3(0, 0.55, 0), Vector3(4.6, 2.3, 13.0), hull)
	_ship_part(Vector3(0, 0.55, -7.6), Vector3(3.3, 2.3, 3.3), hull,
		Vector3(0, PI / 4.0, 0))
	_ship_part(Vector3(0, 1.85, 0.4), Vector3(4.9, 0.35, 13.6), deck)
	_ship_part(Vector3(0, 2.25, 5.6), Vector3(4.4, 0.9, 2.6), hull)
	for sx in [-2.35, 2.35]:
		_ship_part(Vector3(sx, 2.35, -0.6), Vector3(0.16, 0.7, 12.4),
			Color(0.6, 0.16, 0.13))
	var box_cols := [Color(0.85, 0.45, 0.12), Color(0.15, 0.45, 0.7),
		Color(0.2, 0.6, 0.3), Color(0.75, 0.7, 0.2), Color(0.6, 0.25, 0.55)]
	for i in 5:
		var cz := -4.6 + float(i) * 2.05
		_ship_part(Vector3(0, 2.85, cz), Vector3(3.6, 1.65, 1.9),
			box_cols[i])
		if i % 2 == 0:
			_ship_part(Vector3(0, 4.5, cz), Vector3(3.6, 1.65, 1.9),
				box_cols[(i + 2) % 5])
	_ship_part(Vector3(0, 4.0, 5.9), Vector3(4.0, 3.4, 2.2),
		Color(0.92, 0.92, 0.9))
	_ship_part(Vector3(0, 5.15, 4.72), Vector3(3.6, 0.85, 0.12),
		Color(0.55, 0.8, 0.95), Vector3.ZERO, 1.4)
	_ship_part(Vector3(0, 6.6, 6.4), Vector3(1.5, 1.9, 1.5),
		Color(0.12, 0.12, 0.14))
	_ship_part(Vector3(0, 6.9, -6.2), Vector3(0.22, 7.6, 0.22),
		Color(0.4, 0.32, 0.22))
	_ship_part(Vector3(0, 10.55, -6.2), Vector3(0.55, 0.55, 0.55),
		Color(1.0, 0.85, 0.45), Vector3.ZERO, 2.2)
	ship_lantern = OmniLight3D.new()
	ship_lantern.position = Vector3(0, 10.6, -6.2)
	ship_lantern.light_color = Color(1.0, 0.85, 0.5)
	ship_lantern.omni_range = 18.0
	ship_lantern.light_energy = 0.0
	ship.add_child(ship_lantern)
	ship.rotation.y = ship_yaw

func _lighthouse_dark() -> bool:
	return lighthouse_toppled or lighthouse_lamp == null \
		or not is_instance_valid(lighthouse_lamp)

func _ground_ship() -> void:
	ship_grounded = true
	ship_speed = 0.0
	_show_notice("貨物船が座礁した！船底の浅瀬を掘って深くすると離礁する")
	var cols := [Color(0.85, 0.45, 0.12), Color(0.15, 0.45, 0.7),
		Color(0.2, 0.6, 0.3), Color(0.75, 0.7, 0.2)]
	for i in 8:
		var off := Vector3(rng.randf_range(-5.5, 1.5), 0.0,
			rng.randf_range(-7.0, 7.0))
		var wp := ship_pos + off
		wp.y = maxf(height_at(wp.x, wp.z), SEA_Y - 0.6) + 0.85
		var crate := _block(wp, Vector3(1.7, 1.7, 1.7), cols[i % 4], 4.0)
		crate.rotation.y = rng.randf_range(0.0, PI)
		crate.set_meta("hardness", 2)
		crate.set_meta("value", 900)
		crate.set_meta("ship_cargo", true)
		crate.freeze = false
		ship_cargo.append(crate)

func _update_ship(delta: float) -> void:
	if ship == null:
		return
	ship_time += delta
	var night := 1.0 - day_factor(day_hour)
	if ship_lantern:
		ship_lantern.light_energy = 1.6 * night
	for i in range(ship_wake.size() - 1, -1, -1):
		var w: Dictionary = ship_wake[i]
		w["t"] = float(w["t"]) + delta
		var node := w["node"] as MeshInstance3D
		if float(w["t"]) > 3.2 or not is_instance_valid(node):
			if is_instance_valid(node):
				node.queue_free()
			ship_wake.remove_at(i)
		else:
			var sc := 1.0 + float(w["t"]) * 0.55
			node.scale = Vector3(sc, 1.0, sc)
	if ship_grounded:
		# refloat (v0.086): dig the shoal out from under the hull
		# until every sample under bow/centre/stern/sides is deep
		# enough, then she rights herself and backs off stern-first
		# into the deep lane and resumes her round trip. Undug
		# shoal never frees her on its own.
		var sfwd := Vector3(sin(ship_yaw), 0, cos(ship_yaw))
		var sside := Vector3(sfwd.z, 0, -sfwd.x)
		if not ship_refloating:
			var deep := true
			for off in [sfwd * 7.0, sfwd * 3.0, Vector3.ZERO,
					-sfwd * 4.0, sside * 2.2, -sside * 2.2]:
				var sp: Vector3 = ship_pos + off
				if height_at(sp.x, sp.z) > SEA_Y - 1.6:
					deep = false
			if deep:
				ship_refloating = true
				ship_refloat_moved = 0.0
				_show_notice("船底が深くなった！貨物船が離礁していく")
		if ship_refloating:
			ship_list = maxf(ship_list - delta * 0.06, 0.0)
			var step := 1.4 * delta
			ship_pos -= sfwd * step
			ship_pos.y = SEA_Y
			ship_refloat_moved += step
			ship_speed = -1.4
			if ship_refloat_moved > 16.0 and ship_list <= 0.01:
				ship_grounded = false
				ship_refloating = false
				ship_refloats += 1
				ship_state = "sail"
				ship_leg = 0
				ship_target = Vector2(84.0, -62.0)
				_show_notice("貨物船が離礁した！航路へ戻っていく")
		else:
			ship_list = minf(ship_list + delta * 0.05, 0.32)
		ship.position = ship_pos + Vector3(0,
			sin(ship_time * 1.1) * 0.05, 0)
		ship.rotation = Vector3(0.04, ship_yaw, ship_list)
		return
	if ship_state == "docked":
		# alongside the pier (v0.079): bob at the berth while the
		# crane unloads, then head back up the lane
		ship_dock_timer -= delta
		ship_speed = 0.0
		ship.position = ship_pos + Vector3(0,
			sin(ship_time * 0.9) * 0.1, 0)
		ship.rotation = Vector3(sin(ship_time * 0.7) * 0.012,
			ship_yaw, sin(ship_time * 0.9 + 1.2) * 0.02)
		if ship_dock_timer <= 0.0:
			ship_state = "sail"
			ship_leg = 0
			ship_target = Vector2(84.0, -62.0)
			_show_notice("貨物船が出港した")
		return
	var target := ship_target
	if night > 0.5 and _lighthouse_dark():
		target = Vector2(LIGHTHOUSE_POS.x + 6.0, LIGHTHOUSE_POS.y)
	var to := target - Vector2(ship_pos.x, ship_pos.z)
	if target == ship_target:
		if ship_leg == 2 and to.length() < 2.4:
			ship_state = "docked"
			ship_dock_timer = 80.0
			ship_dock_crates = 0
			crane_phase = 0
			_show_notice("貨物船が港に着いた！クレーンが荷降ろしを始める")
			return
		if to.length() < 6.0 and ship_leg < 2:
			ship_leg += 1
			ship_target = Vector2(86.0, 38.0) if ship_leg == 1 \
				else Vector2(83.0, 12.0)
			to = ship_target - Vector2(ship_pos.x, ship_pos.z)
	# slow right down for the final approach to the berth
	ship_speed = 3.2
	if ship_leg == 2 and target == ship_target:
		ship_speed = clampf(to.length() * 0.22, 0.7, 3.2)
	var want := atan2(to.x, to.y)
	var turn := clampf(wrapf(want - ship_yaw, -PI, PI),
		-delta * 0.45, delta * 0.45)
	ship_yaw += turn
	var fwd := Vector3(sin(ship_yaw), 0, cos(ship_yaw))
	ship_pos += fwd * ship_speed * delta
	ship_pos.y = SEA_Y
	var bow := ship_pos + fwd * 8.0
	if height_at(bow.x, bow.z) > SEA_Y - 1.0 \
			and Vector2(bow.x, bow.z).length() < 92.0:
		_ground_ship()
		return
	ship.position = ship_pos + Vector3(0,
		sin(ship_time * 0.9) * 0.16, 0)
	ship.rotation = Vector3(sin(ship_time * 0.7) * 0.018, ship_yaw,
		sin(ship_time * 0.9 + 1.2) * 0.035)
	ship_wake_timer -= delta
	if ship_wake_timer <= 0.0:
		ship_wake_timer = 0.4
		var foam := MeshInstance3D.new()
		var fm := BoxMesh.new()
		fm.size = Vector3(3.6, 0.08, 2.2)
		foam.mesh = fm
		var fmat := StandardMaterial3D.new()
		fmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		fmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		fmat.albedo_color = Color(0.95, 0.98, 1.0, 0.4)
		foam.material_override = fmat
		foam.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		foam.position = ship_pos - fwd * 8.5 + Vector3(0, 0.12, 0)
		foam.rotation.y = ship_yaw
		add_child(foam)
		ship_wake.append({"node": foam, "t": 0.0})
		if ship_wake.size() > 26:
			var old: Dictionary = ship_wake[0]
			(old["node"] as MeshInstance3D).queue_free()
			ship_wake.remove_at(0)

# ---------- port & crane (v0.079): the ship docks and unloads ----------
func _port_block(pos: Vector3, size: Vector3, color: Color,
		hardness: int, value: int, wood := false) -> RigidBody3D:
	var b := _block(pos, size, color, 4.0)
	b.set_meta("hardness", hardness)
	b.set_meta("value", value)
	b.set_meta("port", true)
	if wood:
		b.set_meta("wood", true)
	port_blocks.append(b)
	return b

func _build_port() -> void:
	# concrete pier on piles reaching into deep water, a wooden
	# warehouse on the flattened harbour pad, stacked containers,
	# bollards, and an orange gantry crane whose beam cantilevers
	# out over the berth where the cargo ship ties up (x=83, z=12)
	var concrete := Color(0.55, 0.54, 0.5)
	var concrete_dark := Color(0.42, 0.41, 0.38)
	for i in 11:
		var sx := 56.8 + float(i) * 2.35
		_port_block(Vector3(sx, PORT_DECK_Y - 0.25, 12.0),
			Vector3(2.3, 0.5, 14.0), concrete, 3, 100)
	for px in [66.0, 71.0, 76.0, 79.5]:
		for pz in [6.0, 18.0]:
			var gy := height_at(px, pz)
			var top := PORT_DECK_Y - 0.5
			_port_block(Vector3(px, (top + gy - 1.0) / 2.0, pz),
				Vector3(0.65, top - gy + 1.0, 0.65),
				concrete_dark, 3, 80)
	# warehouse: wooden walls (they burn like house walls), door on
	# the pier side, two sloped roof slabs
	var wall := Color(0.62, 0.45, 0.3)
	var roof := Color(0.35, 0.38, 0.42)
	var wy := PORT_DECK_Y + 1.8
	for i in 4:
		var wz := 8.9 + float(i) * 2.1
		_port_block(Vector3(57.6, wy, wz), Vector3(0.5, 3.6, 2.05),
			wall, 2, 120, true)
		if i == 1 or i == 2:
			continue  # doorway gap facing the pier
		_port_block(Vector3(64.4, wy, wz), Vector3(0.5, 3.6, 2.05),
			wall, 2, 120, true)
	_port_block(Vector3(64.4, PORT_DECK_Y + 3.25, 12.0),
		Vector3(0.5, 0.7, 4.2), wall, 2, 120, true)
	for i in 3:
		var wx := 59.3 + float(i) * 2.15
		_port_block(Vector3(wx, wy, 7.9), Vector3(2.1, 3.6, 0.5),
			wall, 2, 120, true)
		_port_block(Vector3(wx, wy, 16.1), Vector3(2.1, 3.6, 0.5),
			wall, 2, 120, true)
	for side in [-1.0, 1.0]:
		var slab := _port_block(Vector3(61.0, PORT_DECK_Y + 4.15,
			12.0 + side * 2.05), Vector3(7.6, 0.3, 4.9), roof, 2, 150)
		slab.rotation.x = side * 0.4
	# containers already ashore + bollards along the berth edge
	var box_cols := [Color(0.85, 0.45, 0.12), Color(0.15, 0.45, 0.7),
		Color(0.2, 0.6, 0.3), Color(0.75, 0.7, 0.2)]
	_port_block(Vector3(68.0, PORT_DECK_Y + 0.8, 8.2),
		Vector3(3.4, 1.6, 1.8), box_cols[1], 2, 900)
	_port_block(Vector3(68.0, PORT_DECK_Y + 0.8, 15.8),
		Vector3(3.4, 1.6, 1.8), box_cols[2], 2, 900)
	_port_block(Vector3(68.0, PORT_DECK_Y + 2.42, 15.8),
		Vector3(3.4, 1.6, 1.8), box_cols[0], 2, 900)
	for bz in [7.0, 12.0, 17.0]:
		_port_block(Vector3(79.9, PORT_DECK_Y + 0.45, bz),
			Vector3(0.55, 0.9, 0.55), Color(0.15, 0.15, 0.17), 3, 100)
	# gantry crane: two legs on the pier, beam cantilevered over
	# the ship, trolley + cable + hook that really carry containers
	var orange := Color(0.9, 0.45, 0.1)
	var unit := BoxMesh.new()
	unit.size = Vector3.ONE
	crane_frame = Node3D.new()
	crane_frame.position = Vector3(0, 0, crane_z)
	add_child(crane_frame)
	for lx in [71.0, 78.0]:
		_part(crane_frame, unit, Vector3(lx, (PORT_DECK_Y + 13.0) / 2.0, 0),
			orange, Vector3(0.7, 13.0 - PORT_DECK_Y, 0.7))
		_part(crane_frame, unit, Vector3(lx, PORT_DECK_Y + 0.3, 0),
			Color(0.3, 0.3, 0.32), Vector3(1.6, 0.6, 1.6))
	_part(crane_frame, unit, Vector3(77.5, 13.35, 0), orange,
		Vector3(16.5, 0.8, 0.9))
	var brace := _part(crane_frame, unit, Vector3(74.5, 10.6, 0),
		orange, Vector3(8.6, 0.35, 0.35))
	brace.rotation.z = 0.62
	var cab := _part(crane_frame, unit, Vector3(79.6, 12.2, 0),
		Color(0.55, 0.8, 0.95), Vector3(1.3, 1.3, 1.3))
	cab.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
	crane_trolley = Node3D.new()
	crane_trolley.position = Vector3(crane_x, 12.85, crane_z)
	add_child(crane_trolley)
	_part(crane_trolley, unit, Vector3.ZERO, Color(0.25, 0.25, 0.28),
		Vector3(1.1, 0.55, 1.1))
	crane_hook = Node3D.new()
	crane_hook.position = Vector3(crane_x, crane_hook_y, crane_z)
	add_child(crane_hook)
	crane_cable = _part(crane_hook, unit, Vector3(0, 1.0, 0),
		Color(0.12, 0.12, 0.12), Vector3(0.09, 2.0, 0.09))
	_part(crane_hook, unit, Vector3.ZERO, Color(0.3, 0.3, 0.32),
		Vector3(1.8, 0.3, 1.0))
	crane_load = _part(crane_hook, unit, Vector3(0, -0.95, 0),
		box_cols[0], Vector3(3.4, 1.6, 1.8))
	crane_load.visible = false
	# sign at the pier root, facing the village
	_static_box(Vector3(66.2, PORT_DECK_Y + 0.75, 12.0),
		Vector3(0.18, 1.5, 0.18), Color(0.4, 0.3, 0.2))
	port_sign_labels = _sign(_port_sign_text(),
		Vector3(66.2, PORT_DECK_Y + 2.0, 12.0), -PI / 2.0, 0.95)
	_build_forklift()

func _port_sign_text() -> String:
	var both_broken := fork_broken and crane_broken
	var fork_line := "フォークリフト故障中…作業員が修理" if fork_broken \
		else "フォークリフト稼働中（壊すと止まる）"
	var crane_line := "クレーン故障中…作業員が修理" if crane_broken \
		else "クレーン稼働中（壊すと荷降ろし停止）"
	if both_broken:
		fork_line = "フォークリフト故障中…作業員1が修理"
		crane_line = "クレーン故障中…作業員2が並行修理"
	var expand_line := "倉庫拡張済み（2号棟・12個まで）" if warehouse_expanded \
			else "輸出収入¥9,000で倉庫が拡張する"
	return "港\n船が着くとクレーンが荷降ろし\n倉庫の積荷%d/%d個 輸出収入¥%d\n輸出1個で発展基金に¥500\n%s\n%s\n%s" % [warehouse_crates.size(), _warehouse_capacity(), export_income, expand_line, crane_line, fork_line]

func _update_port_sign() -> void:
	for label in port_sign_labels:
		if is_instance_valid(label):
			label.text = _port_sign_text()

func _build_forklift() -> void:
	# yellow forklift parked on the pier facing the berth (+z local
	# is forward): body, overhead guard, driver, telescopic mast
	# and two long forks that slide under a container
	forklift = Node3D.new()
	forklift.position = Vector3(69.5, PORT_DECK_Y, 12.0)
	forklift.rotation.y = PI / 2.0  # facing east, toward the ship
	add_child(forklift)
	var unit := BoxMesh.new()
	unit.size = Vector3.ONE
	var yellow := Color(0.95, 0.72, 0.1)
	var dark := Color(0.16, 0.16, 0.18)
	_part(forklift, unit, Vector3(0, 0.62, -0.25), yellow,
		Vector3(1.1, 0.7, 2.1))
	_part(forklift, unit, Vector3(0, 0.95, -1.05), yellow.darkened(0.12),
		Vector3(1.05, 0.55, 0.55))  # counterweight
	_part(forklift, unit, Vector3(0, 0.98, -0.15), dark,
		Vector3(0.62, 0.16, 0.62))  # seat
	for sx in [-0.5, 0.5]:
		for sz in [-0.85, 0.55]:
			_part(forklift, unit, Vector3(sx, 1.55, sz), dark,
				Vector3(0.09, 1.25, 0.09))  # guard posts
	_part(forklift, unit, Vector3(0, 2.2, -0.15), yellow,
		Vector3(1.12, 0.1, 1.6))  # guard roof
	# driver: torso, head, cap, arms to the wheel (own node so he
	# can climb down when the forklift breaks, v0.087)
	fork_driver = Node3D.new()
	forklift.add_child(fork_driver)
	var torso := CapsuleMesh.new()
	torso.radius = 0.26
	torso.height = 0.8
	_part(fork_driver, torso, Vector3(0, 1.35, -0.25), Color(0.2, 0.45, 0.75))
	var head := SphereMesh.new()
	head.radius = 0.23
	head.height = 0.46
	_part(fork_driver, head, Vector3(0, 1.92, -0.25), Color(0.96, 0.76, 0.58))
	_part(fork_driver, unit, Vector3(0, 2.1, -0.25), yellow,
		Vector3(0.5, 0.12, 0.5))  # hard hat
	for sx in [-0.34, 0.34]:
		var arm := _part(fork_driver, unit, Vector3(sx, 1.42, 0.08),
			Color(0.2, 0.45, 0.75), Vector3(0.13, 0.13, 0.62))
		arm.rotation.x = -0.35
	# mast rails at the front
	for sx in [-0.48, 0.48]:
		_part(forklift, unit, Vector3(sx, 1.8, 1.02), dark,
			Vector3(0.14, 3.6, 0.16))
	_part(forklift, unit, Vector3(0, 3.62, 1.02), dark,
		Vector3(1.1, 0.16, 0.16))
	# carriage + forks (rises with the load)
	fork_carriage = Node3D.new()
	fork_carriage.position = Vector3(0, 0.15, 1.14)
	forklift.add_child(fork_carriage)
	_part(fork_carriage, unit, Vector3(0, 0.55, 0), dark,
		Vector3(1.05, 1.1, 0.1))  # backrest plate
	for sx in [-0.42, 0.42]:
		_part(fork_carriage, unit, Vector3(sx, 0.02, 1.3),
			Color(0.45, 0.47, 0.5), Vector3(0.16, 0.07, 2.6))
	# wheels on pivots so they really roll
	for spec in [[-0.58, 0.72, 0.36], [0.58, 0.72, 0.36],
			[-0.56, -0.88, 0.28], [0.56, -0.88, 0.28]]:
		var pivot := Node3D.new()
		pivot.position = Vector3(spec[0], spec[2], spec[1])
		forklift.add_child(pivot)
		var tyre := CylinderMesh.new()
		tyre.top_radius = spec[2]
		tyre.bottom_radius = spec[2]
		tyre.height = 0.24
		var wheel := _part(pivot, tyre, Vector3.ZERO, dark)
		wheel.rotation.z = PI / 2.0
		fork_wheels.append([pivot, spec[2]])
	# port worker (v0.087): orange vest + yellow helmet by the
	# warehouse door; repairs the forklift when it breaks
	var built := _villager(Color(0.95, 0.5, 0.12), Color(0.98, 0.8, 0.15))
	var wnode: Node3D = built["node"]
	wnode.position = port_worker_home
	wnode.rotation.y = PI / 2.0  # facing the pier
	add_child(wnode)
	(built["plank"] as MeshInstance3D).visible = false
	port_worker = {"node": wnode, "legs": built["legs"],
		"arms": built["arms"], "phase": 0.0, "timer": 2.0,
		"dir": PI / 2.0}
	# second worker (v0.091): green vest + white helmet, waits on
	# the other side of the warehouse door; joins in only when
	# crane and forklift are broken at the same time
	var built2 := _villager(Color(0.15, 0.6, 0.35), Color(0.95, 0.95, 0.95))
	var wnode2: Node3D = built2["node"]
	wnode2.position = port_worker2_home
	wnode2.rotation.y = PI / 2.0
	add_child(wnode2)
	(built2["plank"] as MeshInstance3D).visible = false
	port_worker2 = {"node": wnode2, "legs": built2["legs"],
		"arms": built2["arms"], "phase": 1.3, "timer": 2.0,
		"dir": PI / 2.0}

func _warehouse_capacity() -> int:
	return 12 if warehouse_expanded else 6

func _maybe_expand_warehouse() -> void:
	# v0.102: export success grows the port. The annex is real
	# breakable/burnable blocks on its own concrete deck north of
	# the first warehouse, with a wide east door for the forklift.
	if warehouse_expanded or export_active or export_income < 9000:
		return
	warehouse_expanded = true
	var before := port_blocks.size()
	var concrete := Color(0.55, 0.54, 0.5)
	var wall := Color(0.55, 0.5, 0.38)
	var roof := Color(0.3, 0.42, 0.5)
	_port_block(Vector3(61.0, PORT_DECK_Y - 0.25, 4.0),
			Vector3(8.4, 0.5, 8.4), concrete, 3, 100)
	for px in [57.5, 64.5]:
		for pz in [0.5, 7.5]:
			var gy := height_at(px, pz)
			var top := PORT_DECK_Y - 0.5
			var bottom := minf(gy - 1.0, top - 0.4)
			_port_block(Vector3(px, (top + bottom) / 2.0, pz),
					Vector3(0.65, top - bottom, 0.65),
					Color(0.42, 0.41, 0.38), 3, 80)
	var wy := PORT_DECK_Y + 1.8
	for i in 4:
		var wz := 0.9 + float(i) * 2.1
		_port_block(Vector3(57.6, wy, wz), Vector3(0.5, 3.6, 2.05),
				wall, 2, 120, true)
		if i == 1 or i == 2:
			continue  # wide doorway facing the pier / forklift lane
		_port_block(Vector3(64.4, wy, wz), Vector3(0.5, 3.6, 2.05),
				wall, 2, 120, true)
	_port_block(Vector3(64.4, PORT_DECK_Y + 3.25, 4.0),
			Vector3(0.5, 0.7, 4.2), wall, 2, 120, true)
	for i in 3:
		var wx := 59.3 + float(i) * 2.15
		_port_block(Vector3(wx, wy, 0.1), Vector3(2.1, 3.6, 0.5),
				wall, 2, 120, true)
	for side in [-1.0, 1.0]:
		var slab := _port_block(Vector3(61.0, PORT_DECK_Y + 4.15,
				4.0 + side * 2.05), Vector3(7.6, 0.3, 4.9), roof, 2, 150)
		slab.rotation.x = side * 0.4
	_sign("倉庫2号棟\n積荷12個まで", Vector3(64.8, PORT_DECK_Y + 2.7, 4.0),
			-PI / 2.0, 0.8)
	warehouse_annex_blocks = port_blocks.size() - before
	_update_port_sign()
	_show_notice("輸出収入¥9,000達成！港に倉庫2号棟が建ち、積荷12個まで入るようになった")

func _warehouse_slot() -> Vector3:
	# first free slot inside the warehouse: two rows either side of
	# the door lane, stacking three high; the annex (v0.102) adds
	# two more rows. ZERO when full (6, or 12 once expanded)
	var rows := [11.0, 13.0, 3.0, 5.0] if warehouse_expanded \
			else [11.0, 13.0]
	for lvl in 3:
		for sz in rows:
			var slot := Vector3(60.8, PORT_DECK_Y + 0.8 + float(lvl) * 1.65, sz)
			var taken := false
			for c in warehouse_crates:
				if is_instance_valid(c) and (c as Node3D).position.distance_to(slot) < 1.2:
					taken = true
			if not taken:
				return slot
	return Vector3.ZERO

func _fork_forward() -> Vector3:
	return Vector3(sin(forklift.rotation.y), 0, cos(forklift.rotation.y))

func _fork_drive(delta: float, target: Vector3, reverse := false) -> bool:
	# steer toward the waypoint (or back toward it, load still in
	# front); returns true on arrival
	var to := Vector2(target.x - forklift.position.x,
		target.z - forklift.position.z)
	if to.length() < 0.35:
		return true
	var want := atan2(to.x, to.y) + (PI if reverse else 0.0)
	var diff := angle_difference(forklift.rotation.y, want)
	forklift.rotation.y = wrapf(forklift.rotation.y
		+ clampf(diff, -1.7 * delta, 1.7 * delta), -PI, PI)
	if absf(diff) > 1.15:
		return false  # turn on the spot; driving now orbits the point
	var speed := 2.2 if fork_crate else 3.1
	speed *= clampf(cos(diff), 0.25, 1.0)
	var step := _fork_forward() * speed * delta * (-1.0 if reverse else 1.0)
	if step.length() > to.length():
		step = Vector3(to.x, 0, to.y)
	forklift.position += step
	forklift.position.y = PORT_DECK_Y
	for w in fork_wheels:
		(w[0] as Node3D).rotation.x += speed * delta / float(w[1]) \
			* (-1.0 if reverse else 1.0)
	return false

func _fork_follow_route(delta: float) -> bool:
	while not fork_route.is_empty():
		if _fork_drive(delta, fork_route[0]):
			fork_route.pop_front()
		else:
			return false
	return true

func _crane_hit(center: Vector3, radius: float) -> bool:
	# distance from the blast centre to the gantry legs / beam
	var segs := [
		[Vector3(71.0, PORT_DECK_Y, crane_z), Vector3(71.0, 13.0, crane_z)],
		[Vector3(78.0, PORT_DECK_Y, crane_z), Vector3(78.0, 13.0, crane_z)],
		[Vector3(69.25, 13.35, crane_z), Vector3(85.75, 13.35, crane_z)],
	]
	for seg in segs:
		var a: Vector3 = seg[0]
		var ab: Vector3 = seg[1] - a
		var t := clampf((center - a).dot(ab) / ab.length_squared(), 0.0, 1.0)
		if center.distance_to(a + ab * t) < radius + 0.5:
			return true
	return false

func _damage_crane(amount: int, center: Vector3) -> void:
	# v0.089: real hits dent the gantry; at zero it breaks where it
	# stands - a hanging container falls to the pier as a real
	# crate (cargo is not deleted), the frame sags, smoke rises,
	# and no unloading or export moves until the worker repairs it
	if crane_frame == null or crane_broken or amount <= 0:
		return
	crane_hp -= amount
	_play_sfx("crack", 0.6)
	if crane_hp > 0:
		_show_notice("クレーンがへこんだ（あと%d発で故障）" % crane_hp)
		return
	crane_broken = true
	crane_repair_t = 8.0
	if crane_load and crane_load.visible:
		crane_load.visible = false
		# v0.091: the container falls from where it hangs, under
		# gravity, and can crush pier cargo below it on the way down
		var drop := Vector3(crane_x, crane_hook_y - 0.95, crane_z)
		var load_col := Color(0.85, 0.45, 0.12)
		if crane_load.material_override is StandardMaterial3D:
			load_col = (crane_load.material_override \
				as StandardMaterial3D).albedo_color
		var crate := _port_block(drop, Vector3(3.4, 1.6, 1.8),
			load_col, 2, 900)
		falling_loads.append({"body": crate, "vy": 0.0,
			"spin": rng.randf_range(-0.35, 0.35)})
		crate.set_meta("port_cargo", true)
		if export_active:
			crate.set_meta("export_ready", true)
		elif ship_state == "docked":
			ship_dock_crates += 1  # this crate did come off the ship
		port_crates.append(crate)
		port_unloaded += 1
	crane_phase = 0
	crane_frame.position.y = -0.15  # sagging on a bent leg
	destroyed += 1
	money += 600
	_update_port_sign()
	_update_hud()
	_show_notice("クレーンも壊れた！作業員2人が並行修理する" if fork_broken
		else "クレーンが壊れた！荷降ろしが止まり、港作業員が直しに来る")

func _damage_forklift(amount: int, center: Vector3) -> void:
	# v0.087: real hits dent the machine; at zero it breaks where it
	# stands - load set down on the pier, driver climbs off, smoke,
	# and no crate moves until the port worker repairs it
	if forklift == null or fork_broken or amount <= 0:
		return
	fork_hp -= amount
	_play_sfx("crack", 0.75)
	if fork_hp > 0:
		_show_notice("フォークリフトがへこんだ（あと%d発で故障）" % fork_hp)
		return
	fork_broken = true
	fork_repair_t = 6.0
	fork_state = "idle"
	fork_route.clear()
	if fork_crate and is_instance_valid(fork_crate):
		# the load is lowered onto the pier, not deleted: it waits
		# there (or back in the warehouse list if it came from there)
		fork_crate.position.y = PORT_DECK_Y + 0.8
		if fork_dest == "pier":
			warehouse_crates.append(fork_crate)
		else:
			port_crates.append(fork_crate)
		fork_crate = null
	if fork_driver:
		fork_driver.visible = false  # climbed down, waits by the pier
	forklift.rotation.z = 0.055  # listing on a bent axle
	fork_carriage.position.y = 0.05
	destroyed += 1
	money += 400
	_update_port_sign()
	_update_hud()
	_show_notice("フォークリフトも壊れた！作業員2人が並行修理する" if crane_broken
		else "フォークリフトが壊れた！積荷が止まり、港作業員が直しに来る")

func _animate_worker(worker: Dictionary, moving: bool, working: bool) -> void:
	var ph: float = worker["phase"]
	var legs: Array = worker["legs"]
	var arms: Array = worker["arms"]
	if moving:
		(legs[0] as Node3D).rotation.x = sin(ph * 9.0) * 0.55
		(legs[1] as Node3D).rotation.x = -sin(ph * 9.0) * 0.55
		(arms[0] as Node3D).rotation.x = -sin(ph * 9.0) * 0.4
		(arms[1] as Node3D).rotation.x = sin(ph * 9.0) * 0.4
	elif working:
		(legs[0] as Node3D).rotation.x = 0.0
		(legs[1] as Node3D).rotation.x = 0.0
		(arms[0] as Node3D).rotation.x = -0.5
		(arms[1] as Node3D).rotation.x = -1.5 + absf(sin(ph * 7.0)) * 0.9
	else:
		(legs[0] as Node3D).rotation.x = 0.0
		(legs[1] as Node3D).rotation.x = 0.0
		(arms[0] as Node3D).rotation.x = sin(ph * 1.6) * 0.08
		(arms[1] as Node3D).rotation.x = -sin(ph * 1.6) * 0.08

func _update_port_worker2(delta: float) -> void:
	# v0.091: second worker. Idle by the warehouse; only when the
	# crane AND forklift are both broken does he take the crane
	# (worker 1 takes the forklift), so both repairs run at once.
	# A single breakdown stays worker 1's job, as before
	if port_worker2.is_empty() or forklift == null:
		return
	var node: Node3D = port_worker2["node"]
	port_worker2["phase"] = float(port_worker2["phase"]) + delta
	var moving := false
	var working := false
	if crane_broken and (fork_broken or bool(port_worker2.get("engaged", false))):
		# once he has taken the crane he finishes it, even if the
		# forklift comes back first (worker 1 then waits / idles)
		port_worker2["engaged"] = true
		# stand east of the crane's far leg (worker 1's side is
		# the forklift), facing the gantry
		var stand := Vector3(72.6, PORT_DECK_Y, crane_z - 1.3)
		var to := Vector2(stand.x - node.position.x,
			stand.z - node.position.z)
		if to.length() > 0.35:
			var step := to.normalized() * minf(delta * 2.7, to.length())
			node.position.x += step.x
			node.position.z += step.y
			node.rotation.y = atan2(step.x, step.y)
			moving = true
		else:
			working = true
			node.rotation.y = atan2(71.0 - node.position.x,
				crane_z - node.position.z)
			crane_repair_t -= delta
			if crane_repair_t <= 0.0 and crane_broken:
				crane_broken = false
				crane_hp = 8
				crane_repairs += 1
				dual_repairs += 1
				port_worker2["engaged"] = false
				crane_frame.position.y = 0.0
				_update_port_sign()
				_show_notice("作業員2がクレーンを直した！並行修理で荷降ろし再開")
	else:
		port_worker2["engaged"] = false
		var to_home := Vector2(port_worker2_home.x - node.position.x,
			port_worker2_home.z - node.position.z)
		if to_home.length() > 0.4:
			var step2 := to_home.normalized() * minf(delta * 2.2, to_home.length())
			node.position.x += step2.x
			node.position.z += step2.y
			node.rotation.y = atan2(step2.x, step2.y)
			moving = true
		else:
			node.rotation.y = PI / 2.0 + sin(float(port_worker2["phase"]) * 0.4 + 1.0) * 0.35
	node.position.y = PORT_DECK_Y
	_animate_worker(port_worker2, moving, working)

func _update_port_worker(delta: float) -> void:
	# v0.087/v0.089: idle by the warehouse; when the forklift or
	# the crane breaks he walks to it (forklift first), hammers
	# for a few seconds, and the machine is whole again. When
	# both are broken, worker 2 repairs the crane in parallel
	_update_port_worker2(delta)
	if port_worker.is_empty() or forklift == null:
		return
	var node: Node3D = port_worker["node"]
	port_worker["phase"] = float(port_worker["phase"]) + delta
	var moving := false
	var working := false
	if crane_broken and not fork_broken \
			and not bool(port_worker2.get("engaged", false)):
		# stand west of the crane's near leg, facing it
		var cstand := Vector3(69.6, PORT_DECK_Y, crane_z + 1.3)
		var cto := Vector2(cstand.x - node.position.x,
			cstand.z - node.position.z)
		if cto.length() > 0.35:
			var cstep := cto.normalized() * minf(delta * 2.7, cto.length())
			node.position.x += cstep.x
			node.position.z += cstep.y
			node.rotation.y = atan2(cstep.x, cstep.y)
			moving = true
		else:
			working = true
			node.rotation.y = atan2(71.0 - node.position.x,
				crane_z - node.position.z)
			crane_repair_t -= delta
			if crane_repair_t <= 0.0:
				crane_broken = false
				crane_hp = 8
				crane_repairs += 1
				crane_frame.position.y = 0.0
				_update_port_sign()
				_show_notice("港作業員がクレーンを直した！荷降ろし再開")
	elif fork_broken:
		# stand at the machine's left side, facing it
		var side := Vector3(-_fork_forward().z, 0, _fork_forward().x)
		var stand := forklift.position + side * 1.7
		stand.y = PORT_DECK_Y
		var to := Vector2(stand.x - node.position.x,
			stand.z - node.position.z)
		if to.length() > 0.35:
			var step := to.normalized() * minf(delta * 2.7, to.length())
			node.position.x += step.x
			node.position.z += step.y
			node.rotation.y = atan2(step.x, step.y)
			moving = true
		else:
			working = true
			node.rotation.y = atan2(forklift.position.x - node.position.x,
				forklift.position.z - node.position.z)
			fork_repair_t -= delta
			if fork_repair_t <= 0.0:
				fork_broken = false
				fork_hp = 6
				fork_repairs += 1
				forklift.rotation.z = 0.0
				if fork_driver:
					fork_driver.visible = true
				_update_port_sign()
				_show_notice("港作業員がフォークリフトを直した！積荷がまた動く")
	else:
		var to_home := Vector2(port_worker_home.x - node.position.x,
			port_worker_home.z - node.position.z)
		if to_home.length() > 0.4:
			var step2 := to_home.normalized() * minf(delta * 2.2, to_home.length())
			node.position.x += step2.x
			node.position.z += step2.y
			node.rotation.y = atan2(step2.x, step2.y)
			moving = true
		else:
			node.rotation.y = PI / 2.0 + sin(float(port_worker["phase"]) * 0.4) * 0.35
	node.position.y = PORT_DECK_Y
	var ph: float = port_worker["phase"]
	var legs: Array = port_worker["legs"]
	var arms: Array = port_worker["arms"]
	if moving:
		(legs[0] as Node3D).rotation.x = sin(ph * 9.0) * 0.55
		(legs[1] as Node3D).rotation.x = -sin(ph * 9.0) * 0.55
		(arms[0] as Node3D).rotation.x = -sin(ph * 9.0) * 0.4
		(arms[1] as Node3D).rotation.x = sin(ph * 9.0) * 0.4
	elif working:
		(legs[0] as Node3D).rotation.x = 0.0
		(legs[1] as Node3D).rotation.x = 0.0
		(arms[0] as Node3D).rotation.x = -0.5
		# hammer arm swings down onto the machine
		(arms[1] as Node3D).rotation.x = -1.5 + absf(sin(ph * 7.0)) * 0.9
	else:
		(legs[0] as Node3D).rotation.x = 0.0
		(legs[1] as Node3D).rotation.x = 0.0
		(arms[0] as Node3D).rotation.x = sin(ph * 1.6) * 0.08
		(arms[1] as Node3D).rotation.x = -sin(ph * 1.6) * 0.08
	# smoke while broken: dark puffs from the engine, thinning as
	# the repair nears done (reuses the steam puff update)
	if fork_broken:
		fork_smoke_timer -= delta
		if fork_smoke_timer <= 0.0:
			fork_smoke_timer = 0.35
			var mi := MeshInstance3D.new()
			var sph := SphereMesh.new()
			sph.radius = 0.42
			sph.height = 0.84
			sph.radial_segments = 10
			sph.rings = 6
			mi.mesh = sph
			var mat := _mat()
			mat.albedo_color = Color(0.16, 0.16, 0.18, 0.6)
			mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			mat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED
			mi.material_override = mat
			mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			mi.position = forklift.position - _fork_forward() * 0.7 + Vector3(
				rng.randf_range(-0.25, 0.25), 2.35, rng.randf_range(-0.25, 0.25))
			add_child(mi)
			steam_puffs.append({"mi": mi, "t": 0.0})
	if crane_broken:
		crane_smoke_timer -= delta
		if crane_smoke_timer <= 0.0:
			crane_smoke_timer = 0.35
			var cmi := MeshInstance3D.new()
			var csph := SphereMesh.new()
			csph.radius = 0.5
			csph.height = 1.0
			csph.radial_segments = 10
			csph.rings = 6
			cmi.mesh = csph
			var cmat := _mat()
			cmat.albedo_color = Color(0.16, 0.16, 0.18, 0.6)
			cmat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			cmat.depth_draw_mode = BaseMaterial3D.DEPTH_DRAW_DISABLED
			cmi.material_override = cmat
			cmi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			cmi.position = Vector3(crane_x, 13.4, crane_z) + Vector3(
				rng.randf_range(-0.3, 0.3), 0.0, rng.randf_range(-0.3, 0.3))
			add_child(cmi)
			steam_puffs.append({"mi": cmi, "t": 0.0})

func _update_forklift(delta: float) -> void:
	if forklift == null:
		return
	_update_port_worker(delta)
	if fork_broken:
		return  # dead machine: crates wait on the pier (v0.087)
	port_crates = port_crates.filter(func(c): return is_instance_valid(c))
	var stock0 := warehouse_crates.size()
	warehouse_crates = warehouse_crates.filter(
		func(c): return is_instance_valid(c))
	if warehouse_crates.size() != stock0:
		_update_port_sign()
	if fork_crate and not is_instance_valid(fork_crate):
		# the load was smashed off the forks: go back to work
		fork_crate = null
		fork_state = "idle"
		fork_route.clear()
	match fork_state:
		"idle":
			fork_carriage.position.y = move_toward(
				fork_carriage.position.y, 0.15, 1.2 * delta)
			if export_active and not warehouse_crates.is_empty() \
					and not _export_crate_waiting():
				# haul the topmost stored crate back out to the pier
				var top: RigidBody3D = null
				for c in warehouse_crates:
					if top == null or c.position.y > top.position.y:
						top = c
				warehouse_crates.erase(top)
				_update_port_sign()
				fork_crate = top
				fork_dest = "pier"
				fork_slot = Vector3(74.5, PORT_DECK_Y + 0.8, 12.0)
				fork_carry_y = top.position.y
				fork_route = [Vector3(70.2, PORT_DECK_Y, 12.0),
					Vector3(70.2, PORT_DECK_Y, top.position.z),
					Vector3(top.position.x + 2.8, PORT_DECK_Y, top.position.z)]
				fork_state = "to_crate"
				return
			var slot := _warehouse_slot()
			if slot != Vector3.ZERO and not port_crates.is_empty() \
					and not export_active:
				# topmost crate first, so stacks come down in order
				var best: RigidBody3D = null
				for c in port_crates:
					if c.has_meta("export_ready"):
						continue
					if best == null or c.position.y > best.position.y:
						best = c
				if best == null:
					return
				fork_crate = best
				fork_dest = "warehouse"
				fork_slot = slot
				fork_carry_y = best.position.y
				fork_route = [Vector3(70.2, PORT_DECK_Y, 12.0),
					Vector3(70.2, PORT_DECK_Y, best.position.z),
					Vector3(best.position.x - 2.8, PORT_DECK_Y, best.position.z)]
				fork_state = "to_crate"
			elif forklift.position.distance_to(
					Vector3(69.5, PORT_DECK_Y, 12.0)) > 0.4:
				fork_route = [Vector3(69.5, PORT_DECK_Y, 12.0)]
				fork_state = "park"
		"park":
			if _fork_follow_route(delta):
				fork_state = "idle"
		"to_crate":
			# forks slide in just under the crate bottom
			fork_carriage.position.y = move_toward(fork_carriage.position.y,
				maxf(fork_carry_y - 0.85 - PORT_DECK_Y, 0.05), 2.0 * delta)
			if _fork_follow_route(delta):
				port_crates.erase(fork_crate)
				fork_lift_top = maxf(fork_carry_y, fork_slot.y) + 0.55
				fork_state = "lift"
		"lift":
			fork_carry_y = move_toward(fork_carry_y, fork_lift_top, 1.1 * delta)
			if absf(fork_carry_y - fork_lift_top) < 0.02:
				fork_state = "back_out"
		"back_out":
			# reverse clear of the stack, load still in front
			if _fork_drive(delta, Vector3(70.2, PORT_DECK_Y,
					forklift.position.z), true):
				if fork_dest == "pier":
					fork_route = [Vector3(70.2, PORT_DECK_Y, 12.0),
						Vector3(fork_slot.x - 2.8, PORT_DECK_Y, 12.0)]
				else:
					fork_route = [Vector3(70.2, PORT_DECK_Y, 12.0),
						Vector3(70.2, PORT_DECK_Y, fork_slot.z),
						Vector3(fork_slot.x + 2.8, PORT_DECK_Y, fork_slot.z)]
				fork_state = "to_warehouse"
		"to_warehouse":
			if _fork_follow_route(delta):
				fork_state = "lower"
		"lower":
			fork_carry_y = move_toward(fork_carry_y, fork_slot.y, 1.1 * delta)
			if absf(fork_carry_y - fork_slot.y) < 0.02:
				fork_crate.position = fork_slot
				fork_crate.rotation.y = 0.0
				if fork_dest == "pier":
					fork_crate.set_meta("export_ready", true)
					port_crates.append(fork_crate)
					_show_notice("輸出の積荷を桟橋へ運んだ（クレーンが船へ積む）")
				else:
					warehouse_crates.append(fork_crate)
					fork_delivered += 1
					_update_port_sign()
					_show_notice("フォークリフトが倉庫へ積荷を運んだ（倉庫に%d個）"
						% warehouse_crates.size())
				fork_crate = null
				fork_state = "back_warehouse"
		"back_warehouse":
			if _fork_drive(delta, Vector3(67.5, PORT_DECK_Y,
					forklift.position.z), true):
				fork_state = "idle"
	# the real container rides on the forks
	if fork_crate:
		var fwd := _fork_forward()
		fork_crate.position = forklift.position + fwd * 2.8 \
			+ Vector3(0, fork_carry_y - PORT_DECK_Y, 0)
		fork_crate.rotation.y = forklift.rotation.y - PI / 2.0
		fork_carriage.position.y = maxf(
			fork_carry_y - 0.85 - PORT_DECK_Y, 0.05)

func _crane_slot() -> Vector3:
	# where the next unloaded crate lands on the pier: two stacks
	# either side of the crane beam, growing upward
	var slot := port_unloaded % 6
	var sz := 8.6 if slot % 2 == 0 else 15.4
	var lvl := slot / 2
	return Vector3(74.5, PORT_DECK_Y + 0.8 + float(lvl) * 1.65, sz)

func _export_crate_waiting() -> bool:
	for c in port_crates:
		if is_instance_valid(c) and c.has_meta("export_ready"):
			return true
	return false

func _update_falling_loads(delta: float) -> void:
	# v0.091: gravity on a dropped crane container. It lands on the
	# pier deck (or the ship / water if it hung over them); a pier
	# crate under it is crushed first - that crate fractures into
	# its own pieces - and the container falls on through.
	for i in range(falling_loads.size() - 1, -1, -1):
		var f: Dictionary = falling_loads[i]
		var body: RigidBody3D = f["body"]
		if not is_instance_valid(body) or body.is_queued_for_deletion():
			falling_loads.remove_at(i)
			continue
		var vy: float = float(f["vy"]) - 9.8 * delta
		body.position.y += vy * delta
		body.rotation.z += float(f["spin"]) * delta
		var base_y := SEA_Y + 0.4  # water if it hung past the pier
		if body.position.x >= 55.0 and body.position.x <= 80.5 \
				and body.position.z >= 5.0 and body.position.z <= 19.0:
			base_y = PORT_DECK_Y + 0.8
		elif ship_state == "docked" and body.position.x > 80.5:
			base_y = 6.5  # on the ship's deck containers
		var victim: RigidBody3D = null
		var land_y := base_y
		for c in port_crates + warehouse_crates:
			if c == body or not is_instance_valid(c) \
					or c.is_queued_for_deletion():
				continue
			if absf(c.position.x - body.position.x) < 2.2 \
					and absf(c.position.z - body.position.z) < 1.4 \
					and c.position.y + 1.6 > land_y:
				land_y = c.position.y + 1.6
				victim = c
		if body.position.y > land_y:
			f["vy"] = vy
			continue
		body.position.y = land_y
		if victim != null and vy < -3.0:
			# the falling container crushes the cargo under it:
			# that crate itself breaks into flying pieces, then
			# the container keeps falling toward the deck
			port_crates.erase(victim)
			warehouse_crates.erase(victim)
			_fracture_block(victim, victim.position, 6.0, 10.0,
				"金属・鉱石")
			victim.queue_free()
			crane_load_crushes += 1
			destroyed += 1
			_play_sfx("boom", 0.8)
			_show_notice("落ちたコンテナが桟橋の積荷を潰した！")
			f["vy"] = vy * 0.25
			continue
		body.rotation.z = clampf(body.rotation.z, -0.06, 0.06)
		crane_load_drops += 1
		_play_sfx("crack", 0.7)
		falling_loads.remove_at(i)
		_update_port_sign()
		_update_hud()

func _update_port(delta: float) -> void:
	_update_falling_loads(delta)
	if crane_frame == null:
		return
	_maybe_expand_warehouse()
	if ship_state == "docked" and not ship_grounded \
			and not export_active \
			and warehouse_crates.size() >= _warehouse_capacity():
		export_active = true
		export_loaded = 0
		crane_phase = 0
		crane_load.visible = false
		ship_dock_timer = maxf(ship_dock_timer, 240.0)
		_show_notice("倉庫が満杯！貨物船へ輸出を始める（1個¥1,500）")
	if crane_broken and ship_state == "docked":
		ship_dock_timer = maxf(ship_dock_timer, 30.0)  # ship waits
	var exporting := not crane_broken and export_active \
			and ship_state == "docked" \
			and not ship_grounded and _export_crate_waiting()
	var working := not crane_broken and ship_state == "docked" \
		and not ship_grounded \
		and ship_dock_crates < 3 and not export_active
	var tx := 76.0
	var tz := 12.0
	var ty := 11.5
	if exporting:
		match crane_phase:
			0: tx = 74.5; tz = 12.0; ty = 11.5
			1: tx = 74.5; tz = 12.0; ty = PORT_DECK_Y + 2.55
			2: tx = 74.5; tz = 12.0; ty = 11.5
			3: tx = 83.0; tz = 12.0; ty = 11.5
			4: tx = 83.0; tz = 12.0; ty = 7.45
			5: tx = 83.0; tz = 12.0; ty = 11.5
	elif working:
		var slot := _crane_slot()
		match crane_phase:
			0:  # trolley out over the ship
				tx = 83.0; tz = 12.0; ty = 11.5
			1:  # hook down to the deck container
				tx = 83.0; tz = 12.0; ty = 7.45
			2:  # lift clear of the ship
				tx = 83.0; tz = 12.0; ty = 11.5
			3:  # travel in over the pier stack
				tx = slot.x; tz = slot.z; ty = 11.5
			4:  # lower onto the stack
				tx = slot.x; tz = slot.z; ty = slot.y + 1.75
			5:  # hook back up empty
				tx = slot.x; tz = slot.z; ty = 11.5
	var step_x := 0.0 if crane_broken else 2.4 * delta
	var step_y := 0.0 if crane_broken else 1.7 * delta
	crane_x = move_toward(crane_x, tx, step_x)
	crane_z = move_toward(crane_z, tz, step_x)
	crane_hook_y = move_toward(crane_hook_y, ty, step_y)
	if (working or exporting) and absf(crane_x - tx) < 0.05 \
			and absf(crane_z - tz) < 0.05 \
			and absf(crane_hook_y - ty) < 0.05:
		if exporting and crane_phase == 1:
			# the real warehouse crate leaves the pier on the hook
			for c in port_crates:
				if is_instance_valid(c) and c.has_meta("export_ready"):
					port_crates.erase(c)
					c.queue_free()
					break
			crane_load.visible = true
		elif exporting and crane_phase == 4:
			crane_load.visible = false
			export_loaded += 1
			export_income += 1500
			money += 1500
			# v0.082: the port pays the village too - ¥500 of each
			# exported crate goes into the development fund, so
			# shipping six crates funds a street lamp by itself
			export_fund_total += 500
			_fund_add(500)
			_update_port_sign()
			_update_hud()
			_show_notice("輸出した！¥1,500＋発展基金¥500（今回%d個・倉庫に残り%d個）"
				% [export_loaded, warehouse_crates.size()])
			if warehouse_crates.is_empty() and not _export_crate_waiting() \
					and fork_crate == null:
				export_active = false
				ship_dock_timer = minf(ship_dock_timer, 5.0)
				_show_notice("輸出完了！貨物船が出港する")
		elif crane_phase == 1:
			var cols := [Color(0.85, 0.45, 0.12), Color(0.15, 0.45, 0.7),
				Color(0.2, 0.6, 0.3), Color(0.75, 0.7, 0.2),
				Color(0.6, 0.25, 0.55)]
			var mat := _mat()
			mat.albedo_color = cols[port_unloaded % 5]
			mat.roughness = 0.8
			crane_load.material_override = mat
			crane_load.visible = true
		elif not exporting and crane_phase == 4:
			# the container becomes a real block on the pier:
			# smashable, and its rubble goes in the bag like cargo
			crane_load.visible = false
			var slot := _crane_slot()
			var cols := [Color(0.85, 0.45, 0.12), Color(0.15, 0.45, 0.7),
				Color(0.2, 0.6, 0.3), Color(0.75, 0.7, 0.2),
				Color(0.6, 0.25, 0.55)]
			var crate := _port_block(slot, Vector3(3.4, 1.6, 1.8),
				cols[port_unloaded % 5], 2, 900)
			crate.set_meta("port_cargo", true)
			port_crates.append(crate)
			port_unloaded += 1
			ship_dock_crates += 1
			_show_notice("クレーンが積荷を降ろした（%d個目）" % ship_dock_crates)
			if ship_dock_crates >= 3:
				ship_dock_timer = minf(ship_dock_timer, 5.0)
		crane_phase = (crane_phase + 1) % 6
	crane_frame.position.z = crane_z
	crane_trolley.position = Vector3(crane_x, 12.85, crane_z)
	crane_hook.position = Vector3(crane_x, crane_hook_y, crane_z)
	var cable_len := maxf(12.85 - crane_hook_y, 0.2)
	crane_cable.scale = Vector3(0.09, cable_len, 0.09)
	crane_cable.position.y = cable_len / 2.0
	_update_forklift(delta)

# ---------- villagers & rebuilding (v0.045) ----------
func _villager(shirt: Color, hat: Color) -> Dictionary:
	# a small builder: straw hat, shirt, swinging arms and legs,
	# hammer in the right hand, plank in the left while working
	var node := Node3D.new()
	var skin := Color(0.96, 0.76, 0.58)
	var legs: Array = []
	for sx in [-0.14, 0.14]:
		var hip := Node3D.new()
		hip.position = Vector3(sx, 0.78, 0)
		node.add_child(hip)
		var leg_mesh := BoxMesh.new()
		leg_mesh.size = Vector3(0.2, 0.72, 0.24)
		_part(hip, leg_mesh, Vector3(0, -0.36, 0), Color(0.32, 0.36, 0.55))
		var shoe := BoxMesh.new()
		shoe.size = Vector3(0.22, 0.12, 0.34)
		_part(hip, shoe, Vector3(0, -0.72, 0.05), Color(0.3, 0.2, 0.12))
		legs.append(hip)
	var torso := CapsuleMesh.new()
	torso.radius = 0.3
	torso.height = 0.95
	_part(node, torso, Vector3(0, 1.18, 0), shirt)
	var arms: Array = []
	for sx in [-0.4, 0.4]:
		var shoulder := Node3D.new()
		shoulder.position = Vector3(sx, 1.48, 0)
		node.add_child(shoulder)
		var arm_mesh := CapsuleMesh.new()
		arm_mesh.radius = 0.11
		arm_mesh.height = 0.62
		_part(shoulder, arm_mesh, Vector3(0, -0.28, 0), shirt.darkened(0.12))
		var hand := SphereMesh.new()
		hand.radius = 0.11
		hand.height = 0.22
		_part(shoulder, hand, Vector3(0, -0.58, 0), skin)
		arms.append(shoulder)
	# hammer in the right hand (arms[1])
	var handle := CylinderMesh.new()
	handle.top_radius = 0.035
	handle.bottom_radius = 0.035
	handle.height = 0.42
	var handle_mi := _part(arms[1], handle, Vector3(0, -0.72, 0.1), Color(0.55, 0.38, 0.2))
	handle_mi.rotation_degrees.x = 70.0
	var hammer_head := BoxMesh.new()
	hammer_head.size = Vector3(0.24, 0.13, 0.13)
	_part(arms[1], hammer_head, Vector3(0, -0.86, 0.24), Color(0.45, 0.47, 0.5))
	# plank carried in the left hand while rebuilding
	var plank := BoxMesh.new()
	plank.size = Vector3(0.14, 0.9, 0.3)
	var plank_mi := _part(arms[0], plank, Vector3(-0.08, -0.55, 0.12), Color(0.72, 0.52, 0.3))
	plank_mi.visible = false
	# head pivot (v0.143): gaze turns it, eyes blink
	var head_pivot := Node3D.new()
	head_pivot.position = Vector3(0, 1.72, 0)
	node.add_child(head_pivot)
	var head := SphereMesh.new()
	head.radius = 0.27
	head.height = 0.54
	_part(head_pivot, head, Vector3(0, 0.16, 0), skin)
	var v_eyes: Array = []
	for sx in [-0.1, 0.1]:
		var eye := SphereMesh.new()
		eye.radius = 0.04
		eye.height = 0.08
		v_eyes.append(_part(head_pivot, eye, Vector3(sx, 0.20, 0.24),
			Color(0.08, 0.07, 0.07)))
	var brim := CylinderMesh.new()
	brim.top_radius = 0.46
	brim.bottom_radius = 0.48
	brim.height = 0.06
	_part(head_pivot, brim, Vector3(0, 0.40, 0), hat)
	var crown := CylinderMesh.new()
	crown.top_radius = 0.24
	crown.bottom_radius = 0.3
	crown.height = 0.26
	_part(head_pivot, crown, Vector3(0, 0.55, 0), hat.darkened(0.08))
	# scaffold the builder stands on for high work (roof rows)
	var scaffold := Node3D.new()
	var deck := BoxMesh.new()
	deck.size = Vector3(1.5, 0.12, 0.8)
	_part(scaffold, deck, Vector3(0, -0.06, 0), Color(0.66, 0.48, 0.28))
	for sx in [-0.65, 0.65]:
		for sz in [-0.3, 0.3]:
			var pole := CylinderMesh.new()
			pole.top_radius = 0.05
			pole.bottom_radius = 0.05
			pole.height = 3.4
			_part(scaffold, pole, Vector3(sx, -1.76, sz), Color(0.5, 0.36, 0.2))
	scaffold.visible = false
	add_child(scaffold)
	return {"node": node, "legs": legs, "arms": arms, "plank": plank_mi,
		"scaffold": scaffold, "head": head_pivot, "eyes": v_eyes}

func _add_villager(home: Vector2, shirt: Color) -> void:
	var built := _villager(shirt, Color(0.92, 0.78, 0.42))
	var node: Node3D = built["node"]
	node.position = Vector3(home.x, height_at(home.x, home.y), home.y)
	add_child(node)
	villagers.append({"node": node, "legs": built["legs"], "arms": built["arms"],
		"plank": built["plank"], "scaffold": built["scaffold"],
		"head": built["head"], "eyes": built["eyes"],
		"blink_t": rng.randf_range(1.5, 4.5), "look_yaw": 0.0, "look_pitch": 0.0,
		"home": home, "target": {}, "work_t": 0.0, "phase": rng.randf_range(0, TAU),
		"dir": rng.randf_range(0, TAU), "timer": rng.randf_range(1.0, 3.0),
		"flee": 0.0, "flee_dir": 0.0, "stand": Vector3.ZERO,
		"market_spot": MARKET_SPOTS[villagers.size() % MARKET_SPOTS.size()]
			+ Vector2(0.0, 1.9)})

func _build_villagers() -> void:
	# v0.181: homes in their districts (west residential, east
	# shopping street, pond park), not clustered by the spawn plaza
	var spots := [Vector2(-15.0, -4.0), Vector2(21.0, 10.0),
		Vector2(-26.0, 13.0)]
	var shirts := [Color(0.25, 0.5, 0.8), Color(0.8, 0.35, 0.25), Color(0.3, 0.65, 0.35)]
	for i in spots.size():
		_add_villager(spots[i], shirts[i])

func _assign_rebuild_job(v: Dictionary) -> bool:
	# a fresh break stays yours for its wait (14 s for house parts);
	# once the wait runs out a villager claims the lowest ready part
	if not (v["target"] as Dictionary).is_empty() or rebuild_queue.is_empty():
		return false
	var max_wait := 0.0
	var best_i := -1
	var best_y := 1e9
	for qi in rebuild_queue.size():
		var e: Dictionary = rebuild_queue[qi]
		if float(e["wait"]) <= max_wait and (e["pos"] as Vector3).y < best_y:
			best_y = (e["pos"] as Vector3).y
			best_i = qi
	if best_i < 0:
		return false
	v["target"] = rebuild_queue[best_i]
	rebuild_queue.remove_at(best_i)
	v["work_t"] = 0.0
	var node: Node3D = v["node"]
	var tp: Vector3 = v["target"]["pos"]
	var out := Vector2(node.position.x - tp.x, node.position.z - tp.z)
	if out.length() < 0.2:
		out = Vector2(0, 1)
	out = out.normalized() * 1.15
	v["stand"] = Vector3(tp.x + out.x, 0, tp.z + out.y)
	return true

func _update_villagers(delta: float) -> void:
	# broken house parts queue up; builders take the lowest ready part
	# first (foundation, walls, then roof), walk to it, hammer a few
	# seconds on the ground or on a scaffold, and the real block is
	# back in its exact place - breakable and burnable again.
	for entry in rebuild_queue:
		entry["wait"] = maxf(0.0, float(entry["wait"]) - delta)
	for v in villagers:
		if float(v["flee"]) <= 0.0:
			_assign_rebuild_job(v)
	for v in villagers:
		var node: Node3D = v["node"]
		var scaffold: Node3D = v["scaffold"]
		var moving := false
		var working := false
		var dancing := false
		var fleeing := false
		var prev_pos := node.position  # v0.143: real speed drives gait
		if float(v["flee"]) > 0.0:
			fleeing = true
			v["flee"] = float(v["flee"]) - delta
			var fd: float = v["flee_dir"]
			node.position.x += sin(fd) * delta * 4.2
			node.position.z += cos(fd) * delta * 4.2
			node.rotation.y = fd
			moving = true
			scaffold.visible = false
			(v["plank"] as MeshInstance3D).visible = false
		else:
			_assign_rebuild_job(v)
			var target: Dictionary = v["target"]
			if not target.is_empty():
				var stand: Vector3 = v["stand"]
				var to := Vector2(stand.x - node.position.x, stand.z - node.position.z)
				if to.length() > 0.3:
					var run_speed := 2.3
					var step := to.normalized() * minf(delta * run_speed, to.length())
					node.position.x += step.x
					node.position.z += step.y
					node.rotation.y = atan2(step.x, step.y)
					moving = true
					scaffold.visible = false
					(v["plank"] as MeshInstance3D).visible = true
				else:
					working = true
					var tp2: Vector3 = target["pos"]
					node.rotation.y = atan2(tp2.x - node.position.x, tp2.z - node.position.z)
					(v["plank"] as MeshInstance3D).visible = true
					v["work_t"] = float(v["work_t"]) + delta
					if float(v["work_t"]) >= 2.2:
						var size: Vector3 = target["size"]
						var color: Color = target["color"]
						var nb := _block(tp2, size, color, 1.0)
						nb.rotation.y = float(target.get("rot_y", 0.0))
						nb.set_meta("hardness", int(target["hardness"]))
						nb.set_meta("value", int(target.get("value", 45)))
						if bool(target["wood"]):
							nb.set_meta("wood", true)
						# roles come back with the part (v0.052): a rebuilt
						# dam timber counts toward the dam again, a rebuilt
						# pump refuels (and can burn) again
						var kind := str(target.get("kind", "house"))
						if kind == "dam":
							nb.set_meta("dam", true)
							dam_broken = maxi(0, dam_broken - 1)
							if dam_broken == 0:
								_show_notice("村人がダムを建て直した。ダム湖がまたたまっていく")
						elif kind == "pump":
							nb.set_meta("pump", true)
							fuel_pumps.append(nb)
							_show_notice("村人が給油ポンプを建て直した。給油できる")
						elif kind == "jerrycan":
							nb.set_meta("jerrycan", true)
						elif kind == "streetlamp":
							var li2 := int(target.get("lamp", -1))
							nb.set_meta("streetlamp", li2)
							if lamp_pole_mesh:
								(nb.get_child(1) as MeshInstance3D).mesh = lamp_pole_mesh
							_restore_streetlamp(li2)
						elif kind == "plaza_tree":
							nb.set_meta("plaza_tree", true)
							_attach_plaza_canopy(nb)
							_show_notice("村人が街路樹を植え直した")
						elif kind == "mortar":
							var mi2 := int(target.get("mortar", -1))
							nb.set_meta("mortar", mi2)
							nb.rotation.z = float(target.get("tilt", 0.0))
							if mortar_tube_mesh:
								(nb.get_child(1) as MeshInstance3D).mesh = mortar_tube_mesh
							_restore_mortar(mi2)
						_register_rebuild(nb, tp2, size, color)
						blocks_rebuilt += 1
						if blocks_rebuilt == 1:
							_show_notice("村人が壊れた家やダムを建て直し始めた。壊し続けると追いつかない")
						v["target"] = {}
						v["work_t"] = 0.0
						scaffold.visible = false
						(v["plank"] as MeshInstance3D).visible = false
			elif int(v.get("build", -1)) >= 0:
				# town construction job (v0.105): carry planks to the
				# plot, then hammer beside the scaffold
				var bplot: Dictionary = town_plots[int(v["build"])]
				var bp: Vector2 = bplot["pos"]
				var stand2 := bp + (Vector2(-3.2, 0) \
					if String(bplot["kind"]) in ["eastfence", "eastwall"] else Vector2(0, 4.2))
				var to2 := stand2 - Vector2(node.position.x, node.position.z)
				scaffold.visible = false
				(v["plank"] as MeshInstance3D).visible = true
				if to2.length() > 0.4:
					var step4 := to2.normalized() * minf(delta * 2.6, to2.length())
					node.position.x += step4.x
					node.position.z += step4.y
					node.rotation.y = atan2(step4.x, step4.y)
					moving = true
				else:
					working = true
					node.rotation.y = atan2(bp.x - node.position.x,
						bp.y - node.position.z)
			else:
				scaffold.visible = false
				(v["plank"] as MeshInstance3D).visible = false
				var night_now := 1.0 - day_factor(day_hour) > 0.5
				if market_active:
					# lanterns lit: gather under a pavilion and dance
					var spot: Vector2 = v["market_spot"]
					var to_spot := spot - Vector2(node.position.x, node.position.z)
					if to_spot.length() > 0.35:
						var step2 := to_spot.normalized() * minf(delta * 2.0, to_spot.length())
						node.position.x += step2.x
						node.position.z += step2.y
						node.rotation.y = atan2(step2.x, step2.y)
						moving = true
					else:
						dancing = true
						node.rotation.y = PI + sin(float(v["phase"]) * 0.5) * 0.5
				elif night_now and lamp_level < 0.2:
					# dark village: stay home instead of strolling
					var home2: Vector2 = v["home"]
					var to_home := home2 - Vector2(node.position.x, node.position.z)
					if to_home.length() > 0.6:
						var step3 := to_home.normalized() * minf(delta * 1.4, to_home.length())
						node.position.x += step3.x
						node.position.z += step3.y
						node.rotation.y = atan2(step3.x, step3.y)
						moving = true
				else:
					# idle: stroll around home, pause, stroll again
					v["timer"] = float(v["timer"]) - delta
					if float(v["timer"]) <= 0.0:
						v["timer"] = rng.randf_range(2.0, 5.0)
						var home: Vector2 = v["home"]
						var back := home - Vector2(node.position.x, node.position.z)
						v["dir"] = atan2(back.x, back.y) + rng.randf_range(-1.2, 1.2) \
							if back.length() > 7.0 else rng.randf_range(0, TAU)
					if float(v["timer"]) > 1.2:
						var d: float = v["dir"]
						node.position.x += sin(d) * delta * 1.1
						node.position.z += cos(d) * delta * 1.1
						node.rotation.y = d
						moving = true
		# height: ground, or the scaffold deck for high parts
		var gy := height_at(node.position.x, node.position.z)
		if working and not (v["target"] as Dictionary).is_empty():
			var tp3: Vector3 = v["target"]["pos"]
			if tp3.y > gy + 2.3:
				var deck_y := tp3.y - 1.55
				scaffold.visible = true
				scaffold.position = Vector3(node.position.x, deck_y, node.position.z)
				scaffold.rotation.y = node.rotation.y
				node.position.y = deck_y
			else:
				scaffold.visible = false
				node.position.y = gy
		else:
			var bob := absf(sin(float(v["phase"]))) * 0.045 if moving else 0.0
			node.position.y = gy + bob \
				+ (absf(sin(float(v["phase"]) * 1.6)) * 0.22 if dancing else 0.0)
		# gait follows actual speed: stroll, haul and flee differ
		var move_speed := Vector2(node.position.x - prev_pos.x,
			node.position.z - prev_pos.z).length() / maxf(delta, 0.001)
		v["move_speed"] = move_speed
		# limbs: walk swing, hammer swing while working, arms up dancing
		v["phase"] = float(v["phase"]) + delta * (9.0 if working \
			else 3.2 + move_speed * 2.1)
		var ph: float = v["phase"]
		var legs: Array = v["legs"]
		var arms: Array = v["arms"]
		if fleeing:
			# v0.099: hands up while evacuating, legs pumping
			(arms[0] as Node3D).rotation.x = -2.6 + sin(ph) * 0.3
			(arms[1] as Node3D).rotation.x = -2.6 - sin(ph) * 0.3
			(legs[0] as Node3D).rotation.x = sin(ph) * 0.85
			(legs[1] as Node3D).rotation.x = -sin(ph) * 0.85
		elif dancing:
			(arms[0] as Node3D).rotation.x = -2.7 + sin(ph * 1.6) * 0.45
			(arms[1] as Node3D).rotation.x = -2.7 - sin(ph * 1.6) * 0.45
			(legs[0] as Node3D).rotation.x = sin(ph * 1.6) * 0.4
			(legs[1] as Node3D).rotation.x = -sin(ph * 1.6) * 0.4
		elif working:
			(arms[1] as Node3D).rotation.x = -1.5 + sin(ph) * 0.85
			(arms[0] as Node3D).rotation.x = -0.7
			(legs[0] as Node3D).rotation.x = 0.08
			(legs[1] as Node3D).rotation.x = -0.08
		elif moving:
			var sw := sin(ph) * clampf(0.34 + move_speed * 0.13, 0.4, 0.88)
			(legs[0] as Node3D).rotation.x = sw
			(legs[1] as Node3D).rotation.x = -sw
			(arms[0] as Node3D).rotation.x = -sw * 0.7
			(arms[1] as Node3D).rotation.x = sw * 0.7
		else:
			(legs[0] as Node3D).rotation.x = 0.0
			(legs[1] as Node3D).rotation.x = 0.0
			(arms[0] as Node3D).rotation.x = sin(ph * 0.4) * 0.08
			(arms[1] as Node3D).rotation.x = -sin(ph * 0.4) * 0.08
		# gaze (v0.143): head turns to the work, or to the player
		# standing nearby when idle; smooth, never snaps round
		var want_yaw := 0.0
		var want_pitch := 0.0
		if working and not (v["target"] as Dictionary).is_empty():
			var tp4: Vector3 = v["target"]["pos"]
			want_pitch = clampf((node.position.y + 1.7 - tp4.y) * 0.35,
				-0.45, 0.55)
		elif dancing:
			want_yaw = sin(ph * 0.8) * 0.5
			want_pitch = -0.22
		elif not moving and not fleeing and player:
			var to_p := player.position - node.position
			to_p.y = 0.0
			if to_p.length() < 6.5 and to_p.length() > 0.05:
				want_yaw = clampf(wrapf(atan2(to_p.x, to_p.z)
					- node.rotation.y, -PI, PI), -0.85, 0.85)
				want_pitch = -0.06
				v["looked_at_player"] = true
		var ly := lerpf(float(v.get("look_yaw", 0.0)), want_yaw,
			minf(1.0, delta * 5.0))
		var lp := lerpf(float(v.get("look_pitch", 0.0)), want_pitch,
			minf(1.0, delta * 5.0))
		v["look_yaw"] = ly
		v["look_pitch"] = lp
		if v.has("head"):
			var hp: Node3D = v["head"]
			hp.rotation.y = ly
			hp.rotation.x = lp
		# blink: lids shut for a beat every few seconds
		v["blink_t"] = float(v.get("blink_t", 3.0)) - delta
		if float(v["blink_t"]) <= 0.0:
			v["blink_t"] = rng.randf_range(2.2, 5.0)
			v["blinking"] = 0.13
		v["blinking"] = maxf(0.0, float(v.get("blinking", 0.0)) - delta)
		if v.has("eyes"):
			for eye_node in v["eyes"]:
				(eye_node as Node3D).scale.y = \
					0.12 if float(v["blinking"]) > 0.0 else 1.0

# ---------- sheep behaviour (v0.143) ----------
# Walk (diagonal trot), graze head-down, watch a close player,
# step away when crowded. Extracted from _process so the
# selftest can step it deterministically.
func _update_sheep(delta: float, tsec: float) -> void:
	for m in mobs:
		var node: Node3D = m["node"]
		var vel: Vector3 = m["vel"]
		if vel.length() > 0.5:
			vel.y -= 24.0 * delta
			node.position += vel * delta
			node.rotation.z += delta * 6.0
			var gy: float = m.get("under_y", height_at(node.position.x, node.position.z))
			if node.position.y <= gy:
				node.position.y = gy
				node.rotation.z = 0
				vel = Vector3.ZERO
			m["vel"] = vel
			_wool_sway(m, delta, node.transform.basis.inverse() * vel,
				Vector3.ZERO, 0.03 + rain_level * 0.05)
			continue
		var mode := String(m.get("mode", "walk"))
		var head: Node3D = m.get("head")
		# a close player interrupts grazing/walking: head up, watch;
		# crowding makes the sheep step away from him
		var player_dist := 99.0
		var to_player := Vector3.ZERO
		if player:
			to_player = player.position - node.position
			to_player.y = 0.0
			player_dist = to_player.length()
		if m.has("wool_mats") and player_dist < 4.0 and mode != "look" \
				and float(m.get("look_cool", 0.0)) <= 0.0:
			mode = "look"
			m["mode"] = mode
			m["timer"] = rng.randf_range(1.0, 1.8)
			m["looks"] = int(m.get("looks", 0)) + 1
		m["look_cool"] = maxf(0.0, float(m.get("look_cool", 0.0)) - delta)
		m["timer"] = float(m["timer"]) - delta
		if float(m["timer"]) <= 0.0:
			if mode == "walk" and m.has("wool_mats") and rng.randf() < 0.55:
				mode = "graze"
				m["timer"] = rng.randf_range(2.5, 5.0)
				m["grazes"] = int(m.get("grazes", 0)) + 1
			else:
				if mode == "look":
					m["look_cool"] = rng.randf_range(3.0, 6.0)
				mode = "walk"
				m["timer"] = rng.randf_range(1.5, 4.0)
				m["dir"] = rng.randf_range(0, TAU)
				# v0.181: stay in the home pasture and out of the
				# spawn plaza instead of drifting into a crowd there
				var here := Vector2(node.position.x, node.position.z)
				if m.has("home"):
					var home: Vector2 = m["home"]
					if here.distance_to(home) > float(m.get("home_radius", 10.0)):
						m["dir"] = atan2(home.x - here.x, home.y - here.y) \
							+ rng.randf_range(-0.45, 0.45)
				if here.distance_to(Vector2(0.0, 27.0)) < 16.0:
					m["dir"] = atan2(here.x, here.y - 27.0) \
						+ rng.randf_range(-0.45, 0.45)
			m["mode"] = mode
		var spd := 0.0
		if mode == "walk":
			spd = float(m.get("speed", 1.1))
			var dir: float = m["dir"]
			node.position.x += sin(dir) * delta * spd
			node.position.z += cos(dir) * delta * spd
			node.rotation.y = dir
		elif mode == "look" and player_dist < 1.6 and player_dist > 0.01:
			# crowded: shuffle away, still facing the player
			spd = 0.8
			var away := -to_player / player_dist
			node.position.x += away.x * delta * spd
			node.position.z += away.z * delta * spd
		if m.has("bounds"):
			var b: Rect2 = m["bounds"]
			node.position.x = clampf(node.position.x, b.position.x, b.position.x + b.size.x)
			node.position.z = clampf(node.position.z, b.position.y, b.position.y + b.size.y)
		# diagonal trot: opposite legs together, rate tied to speed;
		# legs settle to still while grazing or watching
		m["phase"] = float(m.get("phase", 0.0)) + delta * spd * 6.5
		var swing := sin(float(m["phase"])) * 0.55 if spd > 0.01 else 0.0
		if m.has("legs"):
			var legs: Array = m["legs"]
			for li in legs.size():
				var target_rot := swing if li == 0 or li == 3 else -swing
				var leg := legs[li] as Node3D
				leg.rotation.x = lerpf(leg.rotation.x, target_rot,
					minf(1.0, delta * 14.0))
		var ground_y: float = m.get("under_y",
			height_at(node.position.x, node.position.z))
		node.position.y = ground_y \
			+ (absf(sin(float(m["phase"]))) * 0.035 if spd > 0.01 else 0.0)
		node.rotation.z = sin(float(m["phase"])) * 0.03 if spd > 0.01 else 0.0
		# head: down nibbling while grazing, up watching the player,
		# gentle bob while walking; ears flick now and then
		if head:
			var want_pitch := 0.0
			var want_yaw := 0.0
			if mode == "graze":
				want_pitch = 0.82 + sin(tsec * 5.0
					+ float(m.get("phase", 0.0))) * 0.07
			elif mode == "look" and player_dist > 0.05:
				want_yaw = clampf(wrapf(atan2(to_player.x, to_player.z)
					- node.rotation.y, -PI, PI), -0.95, 0.95)
				want_pitch = -0.10
			elif mode == "walk":
				want_pitch = 0.12 + sin(float(m["phase"]) * 2.0) * 0.05
			head.rotation.x = lerpf(head.rotation.x, want_pitch,
				minf(1.0, delta * 4.5))
			head.rotation.y = lerpf(head.rotation.y, want_yaw,
				minf(1.0, delta * 5.0))
		m["ear_t"] = float(m.get("ear_t", rng.randf_range(2.0, 6.0))) - delta
		if float(m["ear_t"]) <= 0.0:
			m["ear_t"] = rng.randf_range(2.0, 7.0)
			m["ear_flick"] = 0.22
			m["ear_side"] = rng.randi_range(0, 1)
		m["ear_flick"] = maxf(0.0, float(m.get("ear_flick", 0.0)) - delta)
		if m.has("ears"):
			var ears: Array = m["ears"]
			for ei in ears.size():
				var side := -1.0 if ei == 0 else 1.0
				var flick := 0.0
				if float(m["ear_flick"]) > 0.0 \
						and int(m.get("ear_side", 0)) == ei:
					flick = sin(float(m["ear_flick"]) / 0.22 * PI) * 0.55
				(ears[ei] as Node3D).rotation.z = side * (-0.85 - flick)
		# blink, same rhythm as the villagers
		m["blink_t"] = float(m.get("blink_t", rng.randf_range(2.0, 5.0))) - delta
		if float(m["blink_t"]) <= 0.0:
			m["blink_t"] = rng.randf_range(2.2, 5.5)
			m["blinking"] = 0.13
		m["blinking"] = maxf(0.0, float(m.get("blinking", 0.0)) - delta)
		if m.has("eyes"):
			for eye_node in m["eyes"]:
				(eye_node as Node3D).scale.y = \
					0.12 if float(m["blinking"]) > 0.0 else 1.25
		# coat lags the walk cycle and any player bump (v0.134)
		var bounce := absf(sin(float(m.get("phase", 0.0)))) * spd
		var contact := Vector3.ZERO
		if player and player_dist > 0.01 and player_dist < 1.5:
			contact = node.transform.basis.inverse() \
				* (-to_player / player_dist) * (1.5 - player_dist) * 0.10
		_wool_sway(m, delta,
			Vector3(0, bounce * 0.55, spd), contact,
			0.012 + rain_level * 0.055
			+ 0.010 * (0.5 + 0.5 * sin(tsec * 0.6 + node.position.x * 0.05)))

# ---------- touch buttons (v0.181) ----------
# User report: the sell button did nothing on the phone. Cause:
# emulate_mouse_from_touch is off (v0.123, so a second finger cannot
# throw the view), and with it off a Button never sees a screen
# touch as a press -- mouse clicks worked, finger taps fell through
# to the dig/move handling. Every button therefore handles touch
# itself here: press on touch-down, fire pressed on touch-up inside
# the button, cancel if the finger slides off, and accept the event
# so the tap cannot also dig or move.
func _wire_touch_buttons(node: Node) -> void:
	for child in node.get_children():
		if child is Button:
			var btn := child as Button
			btn.focus_mode = Control.FOCUS_NONE
			if not btn.has_meta("touch_wired"):
				btn.set_meta("touch_wired", true)
				btn.set_meta("touch_index", -1)
				btn.gui_input.connect(_on_button_gui_input.bind(btn))
		_wire_touch_buttons(child)

func _on_button_gui_input(event: InputEvent, btn: Button) -> void:
	if event is InputEventScreenTouch:
		var touch := event as InputEventScreenTouch
		btn.accept_event()
		if touch.pressed:
			if int(btn.get_meta("touch_index", -1)) >= 0:
				return
			btn.set_meta("touch_index", touch.index)
			if not btn.disabled:
				btn.modulate = Color(0.82, 0.82, 0.82)
				btn.button_down.emit()
		else:
			if int(btn.get_meta("touch_index", -1)) != touch.index:
				return
			btn.set_meta("touch_index", -1)
			btn.modulate = Color.WHITE
			if not btn.disabled:
				btn.button_up.emit()
				if Rect2(Vector2.ZERO, btn.size).has_point(touch.position):
					btn.pressed.emit()
	elif event is InputEventScreenDrag:
		var drag := event as InputEventScreenDrag
		if int(btn.get_meta("touch_index", -1)) == drag.index:
			btn.accept_event()
			btn.modulate = Color(0.82, 0.82, 0.82) \
				if Rect2(Vector2.ZERO, btn.size).has_point(drag.position) \
				else Color.WHITE

# Dev helper: send a real tap/click through the viewport GUI at a
# button's centre (selftest scenario, v0.181). Directly calling the
# button's handler is what let the dead touch path ship.
func _test_tap_button(btn: Button, use_touch: bool) -> void:
	var center := btn.get_global_rect().get_center()
	if use_touch:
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
	else:
		var mdown := InputEventMouseButton.new()
		mdown.button_index = MOUSE_BUTTON_LEFT
		mdown.position = center
		mdown.pressed = true
		get_viewport().push_input(mdown, true)
		await get_tree().physics_frame
		await get_tree().physics_frame
		var mup := InputEventMouseButton.new()
		mup.button_index = MOUSE_BUTTON_LEFT
		mup.position = center
		mup.pressed = false
		get_viewport().push_input(mup, true)
	for i in 6:
		await get_tree().physics_frame

# ---------- HUD ----------
func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	# Japanese font (web builds cannot use device fonts -> mojibake without this)
	if jp_font == null and ResourceLoader.exists("res://fonts/NotoSansJP.ttf"):
		jp_font = load("res://fonts/NotoSansJP.ttf")
	hud_label = Label.new()
	hud_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud_label.set_anchors_preset(Control.PRESET_TOP_WIDE)
	hud_label.offset_left = 16
	hud_label.offset_right = -16
	hud_label.offset_top = 12
	hud_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	hud_label.add_theme_font_size_override("font_size", 26)
	hud_label.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.7))
	hud_label.add_theme_constant_override("shadow_offset_x", 2)
	hud_label.add_theme_constant_override("shadow_offset_y", 2)
	if jp_font: hud_label.add_theme_font_override("font", jp_font)
	layer.add_child(hud_label)
	var help := Label.new()
	help_label = help
	help.mouse_filter = Control.MOUSE_FILTER_IGNORE
	help.set_anchors_preset(Control.PRESET_TOP_WIDE)
	help.offset_left = 16
	help.offset_right = -16
	help.offset_top = 172
	help.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	help.text = "ボタン以外をタップ／クリック：その場所を掘る（長押しで掘り続ける）
左ドラッグ移動・右ドラッグ視点／ホットバーで持ち物切替（1〜5）
店に近づくと大きな売る／買うボタンが出る E装備強化 B水道具 R松明 F乗降"
	help.add_theme_font_size_override("font_size", 17)
	help.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.85))
	help.add_theme_constant_override("shadow_offset_x", 1)
	help.add_theme_constant_override("shadow_offset_y", 1)
	if jp_font: help.add_theme_font_override("font", jp_font)
	layer.add_child(help)
	debug_label = Label.new()
	debug_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	debug_label.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	debug_label.offset_left = 12
	debug_label.offset_right = -186
	debug_label.offset_top = -86
	debug_label.grow_vertical = Control.GROW_DIRECTION_BEGIN
	debug_label.offset_bottom = -86
	debug_label.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
	debug_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	debug_label.add_theme_font_size_override("font_size", 15)
	debug_label.add_theme_color_override("font_color", Color(1, 0.95, 0.6))
	debug_label.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.85))
	debug_label.add_theme_constant_override("shadow_offset_x", 1)
	debug_label.add_theme_constant_override("shadow_offset_y", 1)
	if jp_font: debug_label.add_theme_font_override("font", jp_font)
	var dbg_bg := StyleBoxFlat.new()
	dbg_bg.bg_color = Color(0, 0, 0, 0.45)
	dbg_bg.content_margin_left = 6
	dbg_bg.content_margin_right = 6
	dbg_bg.content_margin_top = 3
	dbg_bg.content_margin_bottom = 3
	debug_label.add_theme_stylebox_override("normal", dbg_bg)
	debug_label.text = "DEBUG v0.181 起動中…"
	layer.add_child(debug_label)
	# crosshair is only an aid (v0.103): tap/click anywhere digs there
	var cross := Label.new()
	cross.mouse_filter = Control.MOUSE_FILTER_IGNORE
	cross.text = "+"
	cross.set_anchors_preset(Control.PRESET_CENTER)
	cross.position = Vector2(-11, -26)
	cross.add_theme_font_size_override("font_size", 30)
	cross.add_theme_color_override("font_color", Color(1, 1, 1, 0.5))
	cross.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.8))
	cross.add_theme_constant_override("shadow_offset_x", 1)
	cross.add_theme_constant_override("shadow_offset_y", 1)
	layer.add_child(cross)
	# v0.108: spherical planet prototype scene (docs/PLANET.md)
	var planet_btn = Button.new()
	planet_btn.text = "惑星試作"
	planet_btn.custom_minimum_size = Vector2(130, 58)
	planet_btn.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	planet_btn.position = Vector2(-146, 10)
	planet_btn.pressed.connect(func() -> void:
		get_tree().change_scene_to_file("res://planet.tscn"))
	if jp_font: planet_btn.add_theme_font_override("font", jp_font)
	layer.add_child(planet_btn)
	jump_btn = Button.new()
	jump_btn.text = "ジャンプ"
	jump_btn.custom_minimum_size = Vector2(130, 64)
	jump_btn.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	jump_btn.position = Vector2(-170, -210)
	jump_btn.button_down.connect(func() -> void:
		climb_held = true
		# v0.158: buffer the press - on a rigid block is_on_floor
		# can flicker for a frame, which ate the jump entirely
		jump_buffer_t = 0.22)
	jump_btn.button_up.connect(func() -> void: climb_held = false)
	if jp_font: jump_btn.add_theme_font_override("font", jp_font)
	layer.add_child(jump_btn)
	torch_btn = Button.new()
	torch_btn.text = "松明"
	torch_btn.custom_minimum_size = Vector2(130, 64)
	torch_btn.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	torch_btn.position = Vector2(-170, -290)
	torch_btn.pressed.connect(func() -> void: place_torch())
	if jp_font: torch_btn.add_theme_font_override("font", jp_font)
	layer.add_child(torch_btn)
	ride_btn = Button.new()
	ride_btn.text = "乗る"
	ride_btn.visible = false  # only beside a vehicle / while riding
	ride_btn.custom_minimum_size = Vector2(130, 64)
	ride_btn.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	ride_btn.position = Vector2(-170, -370)
	ride_btn.pressed.connect(func() -> void: _toggle_vehicle())
	if jp_font: ride_btn.add_theme_font_override("font", jp_font)
	layer.add_child(ride_btn)
	blade_btn = Button.new()
	blade_btn.text = "ブレード↑↓"
	blade_btn.custom_minimum_size = Vector2(130, 64)
	blade_btn.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	blade_btn.position = Vector2(-170, -450)
	blade_btn.pressed.connect(func() -> void: _toggle_blade())
	if jp_font: blade_btn.add_theme_font_override("font", jp_font)
	blade_btn.visible = false
	layer.add_child(blade_btn)
	air_up_btn = Button.new()
	air_up_btn.text = "上昇↑"
	air_up_btn.custom_minimum_size = Vector2(130, 64)
	air_up_btn.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	air_up_btn.position = Vector2(-170, -450)
	air_up_btn.button_down.connect(func() -> void: air_touch_lift = 1.0)
	air_up_btn.button_up.connect(func() -> void: air_touch_lift = 0.0)
	if jp_font: air_up_btn.add_theme_font_override("font", jp_font)
	air_up_btn.visible = false
	layer.add_child(air_up_btn)
	air_down_btn = Button.new()
	air_down_btn.text = "降下↓"
	air_down_btn.custom_minimum_size = Vector2(130, 64)
	air_down_btn.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	air_down_btn.position = Vector2(-170, -530)
	air_down_btn.button_down.connect(func() -> void: air_touch_lift = -1.0)
	air_down_btn.button_up.connect(func() -> void: air_touch_lift = 0.0)
	if jp_font: air_down_btn.add_theme_font_override("font", jp_font)
	air_down_btn.visible = false
	layer.add_child(air_down_btn)
	can_btn = Button.new()
	can_btn.text = "携行缶"
	can_btn.custom_minimum_size = Vector2(130, 64)
	can_btn.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	can_btn.position = Vector2(-170, -530)
	can_btn.pressed.connect(func() -> void: _use_jerrycan())
	if jp_font: can_btn.add_theme_font_override("font", jp_font)
	can_btn.visible = false
	layer.add_child(can_btn)
	water_btn = Button.new()
	water_btn.text = "バケツ"
	water_btn.custom_minimum_size = Vector2(150, 64)
	water_btn.set_anchors_preset(Control.PRESET_CENTER_LEFT)
	water_btn.position = Vector2(12, -32)
	water_btn.pressed.connect(func() -> void: _use_water_tool())
	if jp_font: water_btn.add_theme_font_override("font", jp_font)
	layer.add_child(water_btn)
	bag_btn = Button.new()
	bag_btn.text = "袋・売る"
	bag_btn.custom_minimum_size = Vector2(130, 64)
	bag_btn.set_anchors_preset(Control.PRESET_CENTER_LEFT)
	bag_btn.position = Vector2(12, 48)
	bag_btn.visible = false  # only at the buy-back yard
	bag_btn.pressed.connect(func() -> void: _use_bag())
	if jp_font: bag_btn.add_theme_font_override("font", jp_font)
	layer.add_child(bag_btn)
	# v0.161: robot mode switch, shown only beside the robot
	robot_btn = Button.new()
	robot_btn.text = "ロボット：集める ▶"
	robot_btn.custom_minimum_size = Vector2(190, 64)
	robot_btn.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	robot_btn.position = Vector2(-230, -450)
	robot_btn.add_theme_font_size_override("font_size", 20)
	robot_btn.pressed.connect(func() -> void: _cycle_robot_mode())
	if jp_font: robot_btn.add_theme_font_override("font", jp_font)
	robot_btn.visible = false
	layer.add_child(robot_btn)
	# v0.103 (user report: no sell/buy button at shops): one big
	# button, centre-bottom above the hotbar, that appears the moment
	# you walk up to any shop/sell spot and vanishes when you leave.
	# It always says the amount: 売る ¥X / 買う (name) ¥Y.
	shop_btn = Button.new()
	shop_btn.text = "売る"
	shop_btn.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	shop_btn.grow_horizontal = Control.GROW_DIRECTION_BOTH
	shop_btn.grow_vertical = Control.GROW_DIRECTION_BEGIN
	shop_btn.offset_left = -195
	shop_btn.offset_right = 195
	shop_btn.offset_top = -178
	shop_btn.offset_bottom = -92
	shop_btn.add_theme_font_size_override("font_size", 30)
	shop_btn.add_theme_color_override("font_color", Color.WHITE)
	shop_btn_style = StyleBoxFlat.new()
	shop_btn_style.bg_color = Color(0.1, 0.55, 0.25, 0.95)
	shop_btn_style.set_border_width_all(3)
	shop_btn_style.border_color = Color.WHITE
	shop_btn_style.set_corner_radius_all(14)
	shop_btn.add_theme_stylebox_override("normal", shop_btn_style)
	shop_btn.add_theme_stylebox_override("hover", shop_btn_style)
	shop_btn.add_theme_stylebox_override("pressed", shop_btn_style)
	shop_btn.add_theme_stylebox_override("focus", shop_btn_style)
	shop_btn.pressed.connect(func() -> void: _press_shop_btn())
	if jp_font: shop_btn.add_theme_font_override("font", jp_font)
	shop_btn.visible = false
	layer.add_child(shop_btn)
	ride_prompt = Label3D.new()
	ride_prompt.text = "乗る"
	ride_prompt.font_size = 128
	ride_prompt.pixel_size = 0.0016
	ride_prompt.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	ride_prompt.no_depth_test = true
	ride_prompt.modulate = Color(1.0, 0.85, 0.25)
	ride_prompt.outline_size = 18
	ride_prompt.outline_modulate = Color(0.1, 0.08, 0.02)
	if jp_font: ride_prompt.font = jp_font
	ride_prompt.visible = false
	add_child(ride_prompt)
	# v0.123 early-game guide: one line, only while a guide is active
	guide_label = Label.new()
	guide_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	guide_label.set_anchors_preset(Control.PRESET_CENTER_TOP)
	guide_label.grow_horizontal = Control.GROW_DIRECTION_BOTH
	guide_label.offset_top = 385
	guide_label.offset_left = -260
	guide_label.offset_right = 260
	guide_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	guide_label.add_theme_font_size_override("font_size", 24)
	guide_label.add_theme_color_override("font_color", Color(1.0, 0.92, 0.4))
	guide_label.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.9))
	guide_label.add_theme_constant_override("shadow_offset_x", 2)
	guide_label.add_theme_constant_override("shadow_offset_y", 2)
	var guide_bg := StyleBoxFlat.new()
	guide_bg.bg_color = Color(0, 0, 0, 0.5)
	guide_bg.set_corner_radius_all(10)
	guide_bg.content_margin_left = 12
	guide_bg.content_margin_right = 12
	guide_bg.content_margin_top = 5
	guide_bg.content_margin_bottom = 5
	guide_label.add_theme_stylebox_override("normal", guide_bg)
	if jp_font: guide_label.add_theme_font_override("font", jp_font)
	guide_label.visible = false
	layer.add_child(guide_label)
	# hotbar (v0.092): five square slots, bottom centre, tap or 1-5
	var bar := HBoxContainer.new()
	bar.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	bar.grow_horizontal = Control.GROW_DIRECTION_BOTH
	bar.grow_vertical = Control.GROW_DIRECTION_BEGIN
	bar.offset_top = -76
	bar.offset_bottom = -8
	bar.add_theme_constant_override("separation", 4)
	layer.add_child(bar)
	for i in HOTBAR_SLOTS:
		var slot_btn := Button.new()
		slot_btn.custom_minimum_size = Vector2(58, 64)
		slot_btn.add_theme_font_size_override("font_size", 13)
		if jp_font: slot_btn.add_theme_font_override("font", jp_font)
		var idx := i
		slot_btn.pressed.connect(func() -> void: _select_hotbar(idx))
		bar.add_child(slot_btn)
		hotbar_btns.append(slot_btn)
	bag_popup_label = Label.new()
	bag_popup_label.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	bag_popup_label.grow_horizontal = Control.GROW_DIRECTION_BOTH
	bag_popup_label.grow_vertical = Control.GROW_DIRECTION_BEGIN
	bag_popup_label.offset_top = -240
	bag_popup_label.offset_bottom = -204
	bag_popup_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bag_popup_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	bag_popup_label.add_theme_font_size_override("font_size", 24)
	bag_popup_label.add_theme_color_override("font_color",
		Color(1.0, 0.9, 0.45))
	bag_popup_label.add_theme_color_override("font_shadow_color",
		Color(0, 0, 0, 0.85))
	bag_popup_label.add_theme_constant_override("shadow_offset_x", 2)
	bag_popup_label.add_theme_constant_override("shadow_offset_y", 2)
	if jp_font: bag_popup_label.add_theme_font_override("font", jp_font)
	bag_popup_label.visible = false
	layer.add_child(bag_popup_label)
	_wire_touch_buttons(layer)
	_refresh_hotbar()

func _low_fuel_nearby() -> Dictionary:
	# v0.097: an owned vehicle beside you running low on fuel, so
	# the jerrycan slot and HUD can warn/guide before it strands you
	if player == null:
		return {}
	var best := {}
	var cands := [
		{"name": "ブルドーザー", "node": dozer, "fuel": fuel,
			"owned": dozer_owned, "range": 10.0},
		{"name": "戦車", "node": tank, "fuel": tank_fuel,
			"owned": tank_owned, "range": 11.0},
		{"name": "飛行船", "node": airship, "fuel": airship_fuel,
			"owned": airship_owned, "range": 13.0},
	]
	for c in cands:
		var n: Node3D = c["node"]
		if n == null or not bool(c["owned"]) or float(c["fuel"]) >= 20.0:
			continue
		var d := player.position.distance_to(n.position)
		if d < float(c["range"]) and (best.is_empty()
				or d < float(best["dist"])):
			c["dist"] = d
			best = c
	return best

func _refresh_hotbar() -> void:
	if hotbar_btns.size() != HOTBAR_SLOTS:
		return
	# v0.093: bag slot also shows payout and the heaviest material
	var top_mat := ""
	var top_kg := 0.0
	for mat_name in bag_contents:
		var mkg := float(bag_contents[mat_name]["kg"])
		if mkg > top_kg:
			top_kg = mkg
			top_mat = String(mat_name)
	var bag_line := "%.1fkg ¥%d" % [bag_kg, _bag_payout()]
	if top_mat != "":
		bag_line += "\n%s%.1f" % [top_mat, top_kg]
	var low_fuel := _low_fuel_nearby()
	var can_text := "携行缶\n20L" if carrying_can else "携行缶\nなし\n給油所¥%d" % CAN_COST
	if not low_fuel.is_empty():
		can_text = "携行缶\n注げる!\n燃料%dL" % int(float(low_fuel["fuel"])) if carrying_can else "携行缶\nなし!\n給油所¥%d" % CAN_COST
	var texts := [
		"%s\n装備" % TOOLS[tool_level]["name"],
		"%s\n%s" % [BAGS[bag_level]["name"], bag_line],
		"ポンプ\n水道具" if pump_owned else "バケツ\n%dL" % int(bucket_litres),
		"松明\n残り%d本!" % torches if torches > 0 and torches <= 3 else ("松明\n%d本" % torches if torches > 0 else "松明\n0本\n¥%d/%d本" % [TORCH_PACK_COST, TORCH_PACK_COUNT]),
		can_text,
	]
	for i in HOTBAR_SLOTS:
		var btn: Button = hotbar_btns[i]
		btn.text = texts[i]
		var style := StyleBoxFlat.new()
		style.bg_color = Color(0.08, 0.08, 0.1, 0.62)
		var warn := (i == 3 and torches > 0 and torches <= 3) or (i == 4 and not low_fuel.is_empty())
		style.set_border_width_all(3 if i == hotbar_slot or warn else 1)
		style.border_color = Color(1.0, 0.85, 0.25) \
			if i == hotbar_slot else (Color(1.0, 0.45, 0.1) \
			if warn else Color(0.75, 0.75, 0.75, 0.8))
		style.set_corner_radius_all(4)
		btn.add_theme_stylebox_override("normal", style)
		btn.add_theme_stylebox_override("hover", style)
		btn.add_theme_stylebox_override("pressed", style)
		btn.add_theme_stylebox_override("focus", style)

func _update_context_buttons() -> void:
	# v0.084 (user correction): no button for an action that cannot be
	# used right now. Ride appears beside a vehicle (and as a floating
	# label on that vehicle), exit only while riding, the water slot
	# shows bucket OR pump, bag only at the yard, jump/torch on foot.
	if player == null:
		return
	var riding := riding_dozer or riding_tank or riding_airship
	if jump_btn:
		jump_btn.visible = not riding
	if torch_btn:
		torch_btn.visible = not riding and (torches > 0 or money >= TORCH_PACK_COST)
		torch_btn.text = "松明" if torches > 0 else "松明を買う ¥%d" % TORCH_PACK_COST
	if ride_btn:
		if riding:
			ride_btn.visible = true
			ride_btn.text = "降りる"
			if ride_prompt: ride_prompt.visible = false
		else:
			var near := _nearest_vehicle()
			ride_btn.visible = not near.is_empty()
			if not near.is_empty():
				ride_btn.text = "乗る" if bool(near["owned"]) else \
					"乗る ¥%d" % int(near["cost"])
				if ride_prompt:
					var n: Node3D = near["node"]
					ride_prompt.visible = true
					ride_prompt.text = "乗る" if bool(near["owned"]) else \
						"%s ¥%d" % [near["name"], int(near["cost"])]
					ride_prompt.position = n.position + Vector3(0, 2.9, 0)
			elif ride_prompt:
				ride_prompt.visible = false
	_refresh_held_views()
	if water_btn:
		water_btn.visible = not riding
		water_btn.text = "ポンプ" if pump_owned else "バケツ"
	if bag_btn:
		bag_btn.visible = false  # v0.103: shop_btn is the sell button
	if robot_btn:
		# v0.161: mode switch only beside the robot, never always-on
		robot_btn.visible = robot_owned and not riding and robot != null \
			and player.position.y > -2.0 \
			and player.position.distance_to(robot.position) < 6.0
		if robot_btn.visible:
			robot_btn.text = "ロボット：%s ▶" % _robot_mode_jp()
	_update_shop_button(riding)
	# jerrycan button also refreshes every frame now (it used to wait
	# for the slower HUD update, so it lagged behind walking)
	if can_btn:
		can_btn.visible = shop_action != "can" and (carrying_can or \
			(not riding and \
			(player.position.y > -2.0 and Vector2(player.position.x, player.position.z).distance_to(PUMP_POS) < 7.0 \
			or (dozer != null and player.position.distance_to(dozer.position) < 5.5) \
			or not _low_fuel_nearby().is_empty())))
		if carrying_can:
			can_btn.text = "携行缶を注ぐ" if (dozer != null and player.position.distance_to(dozer.position) < 5.5) or (tank != null and player.position.distance_to(tank.position) < 6.0) or (airship != null and player.position.distance_to(airship.position) < 8.0) else "携行缶20L"
		elif Vector2(player.position.x, player.position.z).distance_to(PUMP_POS) < 7.0:
			can_btn.text = "携行缶を買う ¥%d" % CAN_COST
		else:
			can_btn.text = "携行缶の買い方"

func _update_shop_button(riding: bool) -> void:
	# v0.103: called every physics frame while walking, so the button
	# pops in as you arrive and is gone the moment you step away -
	# never waiting on a HUD refresh. Shops cluster in the village,
	# so when two are in range the more urgent one wins: selling a
	# full bag first, then a building plot, a vehicle, the pump,
	# a jerrycan, and only then buying the next bag.
	shop_action = ""
	if shop_btn == null:
		return
	if riding or player == null or player.position.y < -2.0:
		shop_btn.visible = false  # shops are on the surface, not underground
		return
	var p2 := Vector2(player.position.x, player.position.z)
	var cands: Array = []  # [tier, dist, action, text]
	var d := p2.distance_to(RUBBLE_SHOP_POS)
	if d < 5.0:
		if bag_kg > 0.05:
			cands.append([0, d, "bag",
				"売る ¥%d（%.1fkg）" % [_bag_payout(), bag_kg]])
		elif bag_level + 1 < BAGS.size():
			# while the early guide points here, its purchase wins
			# over the robot standing beside the yard (v0.181)
			cands.append([0 if guide_kind == "bag" else 5, d, "bag",
				"買う %s ¥%d" % [
				BAGS[bag_level + 1]["name"],
				int(BAGS[bag_level + 1]["cost"])]])
		else:
			cands.append([5, d, "bag", "袋は最高級（詰めて売ろう）"])
	if d < 5.0 and tool_level == 0 and bag_level >= 1 \
			and money >= int(TOOLS[1]["cost"]):
		cands.append([0 if guide_kind == "tool" else 1, d, "tool",
			"買う %s ¥%d" % [
			TOOLS[1]["name"], int(TOOLS[1]["cost"])]])
	if not robot_owned and robot != null:
		var rd := p2.distance_to(Vector2(robot.position.x, robot.position.z))
		if rd < 3.8:
			# same tier as buying the next bag: whichever the
			# player is standing closer to wins, so the early
			# guide purchases at the container are not hijacked
			cands.append([5, rd, "robot",
				"お手伝いロボットを買う ¥%d" % ROBOT_COST
				if money >= ROBOT_COST else
				"お手伝いロボット ¥%d（あと¥%d）" % [ROBOT_COST,
					ROBOT_COST - money]])
	if robot_owned and robot_level < 2 and robot != null:
		var ud := p2.distance_to(Vector2(robot.position.x, robot.position.z))
		if ud < 3.8:
			if robot_level == 0:
				cands.append([5, ud, "robot_up",
					"ロボット改良 大型ホッパー+太陽光 ¥%d" % ROBOT_UP_COST
					if money >= ROBOT_UP_COST else
					"ロボット改良 ¥%d（あと¥%d）" % [ROBOT_UP_COST,
						ROBOT_UP_COST - money]])
			else:
				cands.append([5, ud, "robot_up",
					"ドローン化 ローターで空を飛ぶ ¥%d" % ROBOT_DRONE_COST
					if money >= ROBOT_DRONE_COST else
					"ドローン化 ¥%d（あと¥%d）" % [ROBOT_DRONE_COST,
						ROBOT_DRONE_COST - money]])
	if not guard_owned and guard != null:
		var gd := p2.distance_to(Vector2(guard.position.x, guard.position.z))
		if gd < 3.8:
			cands.append([5, gd, "guard",
				"防衛ロボットを買う ¥%d" % GUARD_COST
				if money >= GUARD_COST else
				"防衛ロボット ¥%d（あと¥%d）" % [GUARD_COST,
					GUARD_COST - money]])
	if guard_owned and guard != null and guard_state == "repairing":
		var rpd := p2.distance_to(Vector2(guard.position.x,
			guard.position.z))
		if rpd < 3.8:
			cands.append([1, rpd, "guard_repair",
				"修理中…あと%d秒（耐久%d%%）" % [
					int(ceil(guard_repair_t)),
					int(round(guard_hp))]])
	if guard_owned and guard != null and guard_hp < 100.0 \
			and guard_state != "repairing":
		var grd := p2.distance_to(Vector2(guard.position.x,
			guard.position.z))
		if grd < 3.8:
			var rcost := _guard_repair_cost()
			cands.append([1 if guard_state == "broken" else 5,
				grd, "guard_repair",
				"防衛ロボットを修理 ¥%d（耐久%d%%）" % [rcost,
					int(round(guard_hp))]
				if money >= rcost else
				"防衛ロボット修理 ¥%d（あと¥%d）" % [rcost,
					rcost - money]])
	if _plot_built("equipshop") and guard_equip < 4:
		var ed := p2.distance_to(GUARD_EQUIP_POS)
		if ed < 7.0:  # same reach as building plots
			var ecost := int(GUARD_EQUIP_COSTS[guard_equip])
			var ename: String = ["高圧ノズル", "大型タンク＋装甲",
				"東門センサー＋巡回拡張", "北門センサー＋巡回拡張"][guard_equip]
			cands.append([5, ed, "guard_equip",
				"装備を買う %s ¥%d" % [ename, ecost]
				if guard_owned and money >= ecost else
				("装備屋 %s ¥%d（先に防衛ロボット）" % [ename, ecost]
				if not guard_owned else
				"装備屋 %s ¥%d（あと¥%d）" % [ename, ecost,
					ecost - money])])
	shop_plot = -1
	for i in town_plots.size():
		var plot: Dictionary = town_plots[i]
		if int(plot["state"]) == 0:
			d = p2.distance_to(plot["pos"])
			if String(plot["kind"]) == "plaza":
				d = minf(d, p2.distance_to(Vector2(8.8, 19.8)))
			elif String(plot["kind"]) == "street":
				d = minf(d, p2.distance_to(Vector2(13.5, 21.8)))
			elif String(plot["kind"]) == "westroad":
				d = minf(d, p2.distance_to(Vector2(-9.0, 20.6)))
			elif String(plot["kind"]) == "northroad":
				d = minf(d, p2.distance_to(Vector2(2.9, 11.4)))
			elif String(plot["kind"]) == "gardens":
				d = minf(d, p2.distance_to(Vector2(17.0, -7.0)))
			elif String(plot["kind"]) == "southroad":
				# sign by the gate only: the plot centre is next
				# to spawn, a build button there would hijack it
				d = p2.distance_to(Vector2(-4.8, 34.8))
			elif String(plot["kind"]) == "eastgate":
				d = p2.distance_to(Vector2(30.5, 18.6))
			elif String(plot["kind"]) == "northgate":
				d = p2.distance_to(Vector2(27.8, -17.8))
			elif String(plot["kind"]) == "houselane":
				d = p2.distance_to(Vector2(-8.5, 8.4))
			elif String(plot["kind"]) == "pondside":
				d = p2.distance_to(Vector2(-25.8, 13.8))
			if d < 7.0:
				cands.append([1, d, "build:%d" % i,
					"建築を頼む %s ¥%d" % [plot["name"], int(plot["cost"])]])
	var near_v := _nearest_vehicle()
	if not near_v.is_empty() and not bool(near_v["owned"]):
		cands.append([2, float(near_v["dist"]), "vehicle",
			"%sを買って乗る ¥%d" % [near_v["name"], int(near_v["cost"])]])
	if not pump_owned:
		d = p2.distance_to(POND_POS + Vector2(2.6, -1.6))
		if d < 4.0:
			cands.append([3, d, "pump", "ポンプを買う ¥%d" % PUMP_COST])
	if not carrying_can:
		d = p2.distance_to(PUMP_POS)
		if d < 6.0:
			cands.append([4, d, "can", "携行缶を買う ¥%d" % CAN_COST])
	if cands.is_empty():
		shop_btn.visible = false
		return
	cands.sort_custom(func(a, b):
		return a[0] < b[0] or (a[0] == b[0] and a[1] < b[1]))
	shop_action = cands[0][2]
	if String(shop_action).begins_with("build:"):
		shop_plot = int(String(shop_action).trim_prefix("build:"))
	shop_btn.visible = true
	shop_btn.text = cands[0][3]
	shop_btn_style.bg_color = Color(0.1, 0.55, 0.25, 0.95) \
		if String(cands[0][3]).begins_with("売る") \
		else Color(0.85, 0.45, 0.08, 0.95)

func _press_shop_btn() -> void:
	if shop_action.begins_with("build:"):
		_start_build(shop_plot)
		_update_context_buttons()
		return
	match shop_action:
		"bag": _use_bag()
		"tool": _upgrade()
		"pump": _use_pump()
		"can": _use_jerrycan()
		"vehicle": _toggle_vehicle()
		"robot": _buy_robot()
		"robot_up": _buy_robot_upgrade()
		"guard": _buy_guard()
		"guard_equip": _buy_guard_equip()
		"guard_repair": _repair_guard()
	_update_context_buttons()

func _update_hud() -> void:
	_refresh_hotbar()
	var tool: Dictionary = TOOLS[tool_level]
	var next_text := ""
	if tool_level + 1 < TOOLS.size():
		next_text = "　次: %s ¥%d（E）" % [TOOLS[tool_level + 1]["name"], TOOLS[tool_level + 1]["cost"]]
	var place := "地上"
	if player and player.position.y < -2.0:
		place = "地下 %.0fm" % (-player.position.y)
	var lamp := "ヘッドランプON" if headlamp_on else ("ヘッドランプOFF" if has_headlamp else "ヘッドランプ未購入")
	hud_label.text = "¥%d　壊した数 %d　HP %d　%s\n%s%s\n松明 %d本　%s　%s" % [
		money, destroyed, int(hp), _clock_text(), tool["name"], next_text,
		torches, place, lamp]
	_update_context_buttons()
	if blade_btn:
		blade_btn.visible = riding_dozer
	if air_up_btn:
		air_up_btn.visible = riding_airship
		air_down_btn.visible = riding_airship
	# can/shop buttons refresh in _update_context_buttons (every frame)
	if not pump_owned:
		hud_label.text += "\nバケツ %d/%dL%s（Bで汲む／注ぐ）" % [int(bucket_litres), int(BUCKET_MAX), "・魚入り！" if bucket_fish else ""]
	var bag_now: Dictionary = BAGS[bag_level]
	var heavy := ""
	if _bag_load_factor() < 0.92:
		heavy = " 重い-%d%%" % int(round((1.0 - _bag_load_factor()) * 100.0))
	hud_label.text += "\n袋 %s %.1f/%.0fkg ¥%d %s%s" % [
		bag_now["name"], bag_kg, bag_now["cap"], _bag_payout(),
		_bag_breakdown_text(), heavy]
	if robot_owned:
		hud_label.text += "\nロボット%s%s %.0f/%.0fkg 電池%d%%" % [
			"ドローン型" if robot_level >= 2 else ("改良型" if robot_level >= 1 else ""),
			_robot_mode_jp(), robot_kg, _robot_cap(),
			int(round(robot_battery))]
	if guard_owned:
		hud_label.text += "\n防衛ロボット %s 耐久%d%% 水%d%% 電池%d%%" % [
			_guard_state_jp(), int(round(guard_hp)),
			int(round(guard_water)), int(round(guard_battery))]
	if eye_underwater or oxygen < 99.0:
		var bars := int(round(oxygen / 10.0))
		hud_label.text += "\n酸素 %s%s %d%%（Space浮上・C潜行）" % [
			"●".repeat(bars), "○".repeat(10 - bars), int(oxygen)]
	if flour_kg >= FLOUR_SACK_KG:
		hud_label.text += "\n水車小屋に小麦粉%.0fkg（近づくと売れる）" % flour_kg
	if pump_owned:
		var pstate := "B：吸水口をセット" if pump_state == 0 else (
			"B：放水口をセット" if pump_state == 1 else
			"稼働中 %dL移送（Bで停止）" % int(pump_moved))
		hud_label.text += "\nポンプ %s" % pstate
	if carrying_can:
		hud_label.text += "\n携行缶20L所持：ブルドーザーのそばでGで注ぐ" 
	var low_fuel := _low_fuel_nearby()
	if not low_fuel.is_empty() and not riding_dozer and not riding_tank and not riding_airship:
		if carrying_can:
			hud_label.text += "\n%sの燃料残り%dL！携行缶スロットで注げる" % [low_fuel["name"], int(float(low_fuel["fuel"]))]
		else:
			var to_station := PUMP_POS - Vector2(player.position.x, player.position.z)
			hud_label.text += "\n%sの燃料残り%dL！給油所（%sへ約%dm）で携行缶¥%dを買って注ごう" % [low_fuel["name"], int(float(low_fuel["fuel"])), _compass_name(to_station), int(round(to_station.length())), CAN_COST]
	if riding_airship:
		hud_label.text += "\n飛行船操縦中 %.1fm/s 高度%.0fm 爆弾%s 燃料%dL（Space上昇 C降下 タップで爆弾）" % [airship_speed, airship.position.y - height_at(airship.position.x, airship.position.z), "装填中" if bomb_cooldown > 0.0 else "投下可", int(airship_fuel)]
	if riding_tank:
		hud_label.text += "\n戦車運転中 %.1fm/s 主砲%s 燃料%dL（タップで発射）" % [tank_speed, "装填中" if cannon_cooldown > 0.0 else "発射可", int(tank_fuel)]
	if riding_dozer:
		var fuel_warn := ""
		if fuel <= 0.0:
			fuel_warn = " 燃料切れ！"
		elif fuel < 20.0:
			fuel_warn = " 燃料わずか！給油所へ"
		hud_label.text += "\nブルドーザー運転中 %.1fm/s ブレード%s（Q） 燃料%dL%s" % [dozer_speed, "下" if blade_down else "上", int(fuel), fuel_warn]
	if _wanted_stars() > 0:
		hud_label.text += "\n指名手配 %s %s逃げ切れば冷める" % \
			["★".repeat(_wanted_stars()),
			"軍隊が追ってくる！" if _wanted_stars() >= 4 \
			else "警察が追ってくる！"]
	if notice_timer > 0.0 and notice != "":
		hud_label.text += "\n" + notice
	if help_label:
		# help sits below however many HUD lines are showing (driving and
		# notice lines used to overlap it)
		help_label.offset_top = 28.0 + (hud_label.text.count("\n") + 1) * 46.0
		# on phone widths the long help wraps down over the left-side
		# bucket/pump buttons; indent it past them there (v0.052)
		help_label.offset_left = 154.0 if DisplayServer.window_get_size().x < 620 else 16.0

# ---------- destruction ----------
# ---------- airborne fines (v0.142) ----------
# Dust, sawdust and leaf flakes: the fine fraction of broken
# material. Each mote is a real little body in the air with its
# own velocity - drag slows it, gravity (or near-none, for dust)
# pulls it, and the same wind field that bends the grass
# (v0.136) carries it downwind. Leaves flutter and sway as they
# fall. Capped so a collapsing house cannot flood the scene.
func _dust_color(mat: String) -> Color:
	match mat:
		"sand": return Color(0.87, 0.78, 0.58)
		"rock": return Color(0.62, 0.62, 0.64)
		"snow": return Color(0.96, 0.97, 1.0)
		"mud": return Color(0.36, 0.28, 0.20)
		"grass": return Color(0.52, 0.48, 0.32)
		_: return Color(0.62, 0.52, 0.38)  # dirt

func _spawn_motes(pos: Vector3, color: Color, count: int,
		kind: String, speed: float, life: float, size: float,
		alpha: float) -> void:
	if count <= 0:
		return
	if mote_mesh_dust == null:
		mote_mesh_dust = SphereMesh.new()
		mote_mesh_dust.radius = 0.5
		mote_mesh_dust.height = 1.0
		mote_mesh_dust.radial_segments = 8
		mote_mesh_dust.rings = 4
		mote_mesh_flake = BoxMesh.new()
		mote_mesh_flake.size = Vector3(1.0, 0.07, 0.68)
	for i in count:
		var node := MeshInstance3D.new()
		node.mesh = mote_mesh_dust if kind == "dust" else mote_mesh_flake
		var mat := _mat()
		var c := color
		c = c.lightened(rng.randf_range(0.0, 0.12)) if rng.randf() < 0.5 \
			else c.darkened(rng.randf_range(0.0, 0.12))
		c.a = alpha
		mat.albedo_color = c
		mat.roughness = 1.0
		if alpha < 0.99:
			mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED \
				if kind == "dust" else BaseMaterial3D.SHADING_MODE_PER_PIXEL
		node.material_override = mat
		node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		var spread := 0.35 if kind != "leaf" else 1.1
		node.position = pos + Vector3(rng.randf_range(-spread, spread),
			rng.randf_range(-0.08, 0.22), rng.randf_range(-spread, spread))
		node.rotation = Vector3(rng.randf_range(0, TAU),
			rng.randf_range(0, TAU), rng.randf_range(0, TAU))
		var sc := size * rng.randf_range(0.7, 1.45)
		node.scale = Vector3(sc, sc * (0.62 if kind == "dust" else 1.0), sc)
		add_child(node)
		var ang := rng.randf_range(0, TAU)
		var vel := Vector3(cos(ang), 0, sin(ang)) \
			* speed * rng.randf_range(0.25, 1.0)
		vel.y = rng.randf_range(0.25, 1.0) * speed * 0.55
		if kind == "leaf":
			vel.y = rng.randf_range(-0.25, 0.35)
		motes.append({"node": node, "vel": vel, "age": 0.0,
			"life": life * rng.randf_range(0.7, 1.3), "kind": kind,
			"size": sc, "alpha": alpha,
			"spin": Vector3(rng.randf_range(-3, 3), rng.randf_range(-3, 3),
				rng.randf_range(-3, 3)),
			"phase": rng.randf_range(0, TAU)})
		mote_counts[kind] = int(mote_counts.get(kind, 0)) + 1
	while motes.size() > 300:
		var old: Dictionary = motes.pop_front()
		if is_instance_valid(old["node"]):
			(old["node"] as Node).queue_free()

func _update_motes(delta: float) -> void:
	var wind_v := Vector3(wind_dir.x, 0, wind_dir.y) * wind_strength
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
		var vel: Vector3 = m["vel"]
		match str(m["kind"]):
			"dust":
				# drag to a near stop, then drift with the wind
				# and settle slowly; the puff expands as it thins
				vel = vel.lerp(wind_v * 0.85, clampf(delta * 1.6, 0, 1))
				vel.y = move_toward(vel.y, -0.06, delta * 0.55)
				var grow := float(m["size"]) * (1.0 + k * 1.9)
				node.scale = Vector3(grow, grow * 0.62, grow)
			"sawdust":
				vel.y -= 3.4 * delta
				vel.x = move_toward(vel.x, wind_v.x * 0.5, delta * 1.2)
				vel.z = move_toward(vel.z, wind_v.z * 0.5, delta * 1.2)
			"leaf":
				# a leaf falls at its own slow rate, swaying side
				# to side and riding the wind like the grass bends
				var ph := float(m["phase"]) + float(m["age"]) * 5.2
				vel.y = move_toward(vel.y, -0.55, delta * 2.2)
				vel.x = move_toward(vel.x,
					wind_v.x * 0.9 + sin(ph) * 0.55, delta * 2.6)
				vel.z = move_toward(vel.z,
					wind_v.z * 0.9 + cos(ph * 0.83) * 0.55, delta * 2.6)
		m["vel"] = vel
		node.position += vel * delta
		var spin: Vector3 = m["spin"]
		node.rotation += spin * delta * (0.35 if str(m["kind"]) == "dust" else 1.0)
		# fade in fast, out slow - no popping at either end
		var fade := clampf(k / 0.12, 0.0, 1.0) * (1.0 - smoothstep(0.55, 1.0, k))
		var mat := node.material_override as StandardMaterial3D
		if mat != null and mat.transparency == BaseMaterial3D.TRANSPARENCY_ALPHA:
			var c := mat.albedo_color
			c.a = float(m["alpha"]) * fade
			mat.albedo_color = c
		elif k > 0.9:
			node.scale = node.scale * 0.92

func _dig_dust(center: Vector3, radius: float, power: int) -> void:
	# v0.142: how much dust a scoop raises depends on what it cut
	# and how wet it is - soaked soil and mud clump, dry sand and
	# rock powder, snow puffs white
	var mat := _step_material(center.x, center.z)
	var base := 7.0 + radius * 7.0 + float(power) * 1.5
	match mat:
		"sand": base *= 1.5
		"rock": base *= 1.25
		"snow": base *= 1.35
		"grass": base *= 0.55
		"mud": base *= 0.12
	var dry := 1.0 - ground_wetness * (0.35 if mat == "snow" else 0.88)
	_spawn_motes(center + Vector3(0, 0.12, 0), _dust_color(mat),
		maxi(2, int(round(base * dry))), "dust",
		0.8 + radius * 0.55, 1.5, 0.16 + radius * 0.07, 0.15)

func _spawn_fragment(pos: Vector3, color: Color, impulse: Vector3,
		size_scale := 1.0) -> RigidBody3D:
	var body := RigidBody3D.new()
	# v0.158: rubble lives on layer 3 (value 4): it still lands on
	# terrain/blocks (mask 3) but never pushes the player around
	# or acts as a roller underfoot
	body.collision_layer = 4
	body.collision_mask = 3
	body.position = pos
	body.mass = 0.35
	body.physics_material_override = PhysicsMaterial.new()
	body.physics_material_override.bounce = 0.25
	body.physics_material_override.friction = 0.9
	var size := Vector3(rng.randf_range(0.22, 0.5), rng.randf_range(0.18, 0.4), rng.randf_range(0.22, 0.5)) * size_scale
	var col := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = size
	col.shape = shape
	body.add_child(col)
	var mesh := MeshInstance3D.new()
	var prism := PrismMesh.new()
	prism.size = size
	mesh.mesh = prism
	var mat := _mat()
	mat.albedo_color = color.darkened(rng.randf_range(0.0, 0.25))
	mat.roughness = 0.95
	mesh.material_override = mat
	body.add_child(mesh)
	add_child(body)
	fragments.append(body)
	if fragments.size() > 260:
		fragments = fragments.slice(fragments.size() - 260)
	body.apply_central_impulse(impulse)
	body.apply_torque_impulse(Vector3(rng.randf_range(-1, 1), rng.randf_range(-1, 1), rng.randf_range(-1, 1)) * 0.08)
	# fragments stay and pile up; only cull far-away sleepers eventually
	var body_ref: WeakRef = weakref(body)
	get_tree().create_timer(90.0).timeout.connect(func() -> void:
		var b: RigidBody3D = body_ref.get_ref()
		if b != null and b.sleeping:
			b.queue_free())
	return body

func _fracture_block(body: RigidBody3D, center: Vector3,
		yen_per_kg := 4.0, kg_per_m3 := 10.0, material := "") -> void:
	if material == "":
		material = "土" if yen_per_kg <= 2.0 else ("木" if yen_per_kg <= 3.0 \
			else ("石" if yen_per_kg <= 4.0 else "金属・鉱石"))
	# Real fracture: the block itself is cut into irregular pieces
	# (random cut positions per axis). The pieces ARE the block -
	# nothing is spawned from thin air. They fly, land, then vanish.
	var mesh_node: MeshInstance3D = null
	var col_node: CollisionShape3D = null
	for ch in body.get_children():
		if ch is MeshInstance3D: mesh_node = ch
		if ch is CollisionShape3D: col_node = ch
	if mesh_node == null or col_node == null:
		return
	var size: Vector3 = (col_node.shape as BoxShape3D).size
	var color := Color(0.8, 0.72, 0.6)
	if mesh_node.material_override is StandardMaterial3D:
		color = (mesh_node.material_override as StandardMaterial3D).albedo_color
	# v0.092 root cause of "bag never fills": a freshly added soil
	# body's global_transform is still identity in the same frame,
	# so dug pieces spawned at the world origin and fell away
	# underground. Every fracture body is parented to this root at
	# the origin, so the local transform IS the world transform.
	var xf := body.transform
	# cut positions per axis (fractions), irregular
	var cuts := []
	for axis in 3:
		var n := 2 if size[axis] < 0.7 else 3
		var pts := [0.0]
		for i in range(1, n):
			pts.append(clampf(float(i) / n + rng.randf_range(-0.14, 0.14), 0.12, 0.88))
		pts.append(1.0)
		cuts.append(pts)
	for ix in range(cuts[0].size() - 1):
		for iy in range(cuts[1].size() - 1):
			for iz in range(cuts[2].size() - 1):
				var lo := Vector3(cuts[0][ix], cuts[1][iy], cuts[2][iz])
				var hi := Vector3(cuts[0][ix + 1], cuts[1][iy + 1], cuts[2][iz + 1])
				var psize := (hi - lo) * size
				if psize.x < 0.03 or psize.y < 0.03 or psize.z < 0.03:
					continue
				var local := (lo + hi) * 0.5 * size - size * 0.5
				var piece := RigidBody3D.new()
				piece.collision_layer = 4  # v0.158 rubble layer
				piece.collision_mask = 3
				# thin soil flakes must not tunnel through the heightfield
				piece.continuous_cd = 1  # CCD cast-ray
				piece.mass = maxf(0.05, psize.x * psize.y * psize.z * 2.0)
				piece.physics_material_override = PhysicsMaterial.new()
				piece.physics_material_override.bounce = 0.2
				piece.physics_material_override.friction = 0.95
				var pcol := CollisionShape3D.new()
				var pshape := BoxShape3D.new()
				pshape.size = psize * 0.96
				pcol.shape = pshape
				piece.add_child(pcol)
				var pmesh := MeshInstance3D.new()
				var pbox := BoxMesh.new()
				pbox.size = psize
				pmesh.mesh = pbox
				var pmat := _mat()
				pmat.albedo_color = color.darkened(rng.randf_range(0.0, 0.18))
				pmat.roughness = 0.95
				pmesh.material_override = pmat
				piece.add_child(pmesh)
				piece.transform = Transform3D(xf.basis, xf * local)
				add_child(piece)
				var away := (xf * local - center)
				away.y = absf(away.y) * 0.6 + 0.35
				piece.apply_central_impulse(away.normalized() * rng.randf_range(1.2, 3.2) * piece.mass + Vector3.UP * 0.7 * piece.mass)
				piece.apply_torque_impulse(Vector3(rng.randf_range(-1, 1), rng.randf_range(-1, 1), rng.randf_range(-1, 1)) * 0.05 * piece.mass)
				# the piece itself is the rubble: weight from its real
				# volume, value from what it broke off (v0.057)
				var kg := clampf(psize.x * psize.y * psize.z * kg_per_m3, 0.2, 80.0)
				piece.set_meta("rubble_kg", kg)
				piece.set_meta("rubble_yen", maxi(1, int(round(kg * yen_per_kg))))
				piece.set_meta("rubble_material", material)
				piece.set_meta("rubble_born_frame", Engine.get_physics_frames())
				fragments.append(piece)
				if fragments.size() > 420:
					fragments = fragments.slice(fragments.size() - 420)
				var piece_ref: WeakRef = weakref(piece)
				get_tree().create_timer(rng.randf_range(24.0, 36.0)).timeout.connect(func() -> void:
					var p: Node = piece_ref.get_ref()
					if p != null:
						p.queue_free())
	# v0.142: the fracture sheds its fine fraction as dust of the
	# block's own colour (throttled by the mote cap)
	_spawn_motes(xf.origin, color.lightened(0.05),
		clampi(int(size.length() * 5.0), 3, 14), "dust",
		1.15, 1.6, 0.22, 0.15)


# ---------- tool weight swing (v0.144) ----------
func _swing_spec(level: int) -> Dictionary:
	return TOOL_SWING[clampi(level, 0, TOOL_SWING.size() - 1)]

func _swing_total(level: int) -> float:
	var sp := _swing_spec(level)
	return float(sp["wind"]) + float(sp["strike"]) + float(sp["recover"])

func _swing_impact_time(level: int) -> float:
	var sp := _swing_spec(level)
	return float(sp["wind"]) + float(sp["strike"])

# Pose along the swing: 0 rest, negative hauled back in the
# wind-up, 1.0 at impact, then a damped spring back through rest
# (heavier tools overshoot more and settle slower).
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
		return lerpf(-0.38, 1.0, u * u)  # accelerates into the hit
	var u := clampf((t - wind - strike) / recover, 0.0, 1.0)
	var damp := lerpf(3.2, 1.6, clampf(float(sp["kg"]) / 14.0, 0.0, 1.0))
	return exp(-damp * u) * cos(u * PI * 1.15)

func _land_recoil(strength: float) -> void:
	# a solid hit kicks the hand and camera back; the spring in
	# _update_tool_swing brings them home with an overshoot
	last_recoil = strength
	recoil_vel += strength * 2.6

func _update_tool_swing(delta: float) -> void:
	if not tool_view:
		return
	var was := swing_time
	swing_time += delta
	if pending_hit_t >= 0.0 and was < pending_hit_t \
			and swing_time >= pending_hit_t:
		pending_hit_t = -1.0
		_smash_hit(pending_from, pending_dir, pending_screen)
	var sp := _swing_spec(swing_level if swing_time < 2.0 else tool_level)
	var pose := _swing_pose(swing_level, swing_time) \
		if swing_time < _swing_total(swing_level) else 0.0
	var arc := float(sp["arc"])
	# recoil spring (stiffer for light tools, wallowing for heavy)
	var stiff := lerpf(90.0, 34.0, clampf(float(sp["kg"]) / 14.0, 0.0, 1.0))
	recoil_vel += (-stiff * recoil_pos - 7.0 * recoil_vel) * delta
	recoil_pos += recoil_vel * delta
	# look lag: the held mass trails yaw/pitch changes, then catches up
	var dyaw := wrapf(yaw - prev_yaw, -PI, PI)
	var dpitch := pitch - prev_pitch
	prev_yaw = yaw
	prev_pitch = pitch
	var lag_gain := clampf(0.25 + float(sp["kg"]) * 0.16, 0.25, 2.2)
	tool_lag_vel += (-42.0 * tool_lag - 8.0 * tool_lag_vel) * delta \
		- Vector2(dyaw, dpitch) * lag_gain * 6.0
	tool_lag = (tool_lag + tool_lag_vel * delta).limit_length(0.22)
	# walking bob, phase-lagged and damped by the mass in hand
	var spd := 0.0
	if player:
		spd = Vector2(player.velocity.x, player.velocity.z).length()
	if spd > 0.4 and player.is_on_floor():
		bob_phase += delta * spd * 1.9
	var bob_amp := 0.012 / (1.0 + float(sp["kg"]) * 0.35) \
		* clampf(spd / 4.0, 0.0, 1.0)
	var bob := sin(bob_phase * 2.0) * bob_amp
	tool_view.rotation_degrees = Vector3(
		-18.0 - pose * arc + recoil_pos * 26.0 + tool_lag.y * 30.0,
		-12.0 + tool_lag.x * 34.0,
		24.0 - pose * arc * 0.32 + recoil_pos * 9.0)
	tool_view.position = Vector3(
		0.44 - pose * 0.20 + tool_lag.x * 0.10,
		-0.40 + pose * 0.16 + recoil_pos * 0.05 + bob,
		-1.0 - pose * 0.15 + recoil_pos * 0.06)
	_sync_tool_view()
	var ts: float = [1.0, 1.02, 1.0, 1.05, 1.0, 1.08, 1.12][clampi(tool_level, 0, 6)]
	tool_view.scale = Vector3.ONE * ts * 0.62
	# the kick reaches the camera too, small and brief
	if camera:
		camera.rotation.x = pitch + recoil_pos * 0.045
		camera.rotation.z = recoil_pos * 0.02


func smash(screen_pos := Vector2(-1, -1)) -> void:
	if riding_airship:
		_drop_bomb()
		return
	if riding_tank:
		_fire_cannon()
		return
	if riding_dozer:
		return
	if smash_cooldown > 0.0:
		return
	smash_cooldown = 0.28
	# v0.092 hotbar: tap uses what your hand holds. Tool digs/breaks
	# at the centre aim; bucket/pump, torch and jerrycan do their
	# job; the bag shows its contents (or sells at the yard).
	match hotbar_slot:
		1:
			if Vector2(player.position.x, player.position.z) \
					.distance_to(RUBBLE_SHOP_POS) < 5.0:
				_use_bag()
			else:
				_show_notice("袋 %s %.1f/%.0fkg（今売れば¥%d）村の瓦礫買取所で売れる"
					% [BAGS[bag_level]["name"], bag_kg,
					float(BAGS[bag_level]["cap"]), _bag_payout()])
			return
		2:
			_use_water_tool()
			return
		3:
			place_torch()
			return
		4:
			_use_jerrycan()
			return
	# v0.144: the swing starts now, the hit lands when the strike
	# does. The ray is captured at the tap so turning during the
	# wind-up does not move the hit; heavier tools take longer to
	# land and longer before the next swing (cooldown below).
	swing_t = 0.0
	swing_time = 0.0
	swing_level = tool_level
	smash_cooldown = maxf(0.24, _swing_total(tool_level) * 0.9)
	pending_from = camera.global_position
	pending_dir = -camera.global_transform.basis.z
	if screen_pos.x >= 0.0:
		pending_from = camera.project_ray_origin(screen_pos)
		pending_dir = camera.project_ray_normal(screen_pos)
	pending_screen = screen_pos
	pending_hit_t = _swing_impact_time(tool_level)

func _smash_hit(from: Vector3, dir: Vector3,
		screen_pos: Vector2) -> void:
	var tool: Dictionary = TOOLS[swing_level]
	var radius: float = tool["radius"]
	var reach: float = tool.get("reach", 4.5)
	var recoil := float(_swing_spec(swing_level)["recoil"])
	for m in monsters:
		var mnode: Node3D = m["node"]
		var mcenter := mnode.position + Vector3(0, 0.55, 0)
		var along := clampf((mcenter - from).dot(dir), 0.0, reach)
		if (from + dir * along).distance_to(mcenter) < 1.05:
			_land_recoil(recoil)
			_explode(mnode.position + Vector3(0, 0.4, 0), radius,
				int(tool["power"]), swing_level,
				atan2(-(mnode.position.x - player.position.x),
					-(mnode.position.z - player.position.z)))
			return
	var target := from + dir * 14.0
	var space := get_world_3d().direct_space_state
	var query := PhysicsRayQueryParameters3D.create(from, target)
	query.collision_mask = 3  # v0.158: never aim at rubble pieces
	query.exclude = [player.get_rid()]
	var hit := space.intersect_ray(query)
	if not hit:
		_land_recoil(recoil * 0.08)
		if screen_pos.x >= 0.0:
			_show_notice("そこには届かない。近くの地面・壁・物をタップ")
		return
	var center: Vector3 = hit["position"]
	# v0.137: a tap on a trunk chops that tree (wound, chips, sway)
	var hit_body: Object = hit.get("collider")
	if hit_body != null and hit_body.has_meta("tree_idx"):
		if from.distance_to(center) > reach:
			_show_notice("遠すぎる！%sは%.0fm先まで。近づいて掘ろう"
				% [tool["name"], reach])
			return
		_land_recoil(recoil * 0.8)
		_chop_tree(tree_records[int(hit_body.get_meta("tree_idx"))],
			center, int(tool["power"]), dir)
		return
	# v0.092: a hand tool only reaches so far. Digging ground 10 m
	# ahead left the pieces far outside the bag's suction, which
	# read as "the bag never fills" - now say so and dig nothing.
	if from.distance_to(center) > reach:
		_show_notice("遠すぎる！%sは%.0fm先まで。近づいて掘ろう"
			% [tool["name"], reach])
		return
	var dig_yaw := atan2(-(center.x - player.position.x),
		-(center.z - player.position.z))
	_land_recoil(recoil)
	_explode(center, radius, int(tool["power"]), swing_level, dig_yaw,
		hit.get("normal", Vector3.UP))

func _explode(center: Vector3, radius: float, power: int = 99,
		tool_idx := -1, facing := 0.0,
		hit_normal := Vector3.UP) -> void:
	# Deform terrain with the shape of the tool that hit it (v0.072):
	# a spoon scoops a small smooth ellipse (0.48 x 0.72 m, 10 cm
	# deep) whose long axis follows the facing direction, a scoop /
	# shovel a bigger ellipse, a hammer a round flat-bottomed dent,
	# explosives a round crater. No radius floor, no straight-cut
	# rim: the profile is a cosine falloff on the 0.125 m grid, so
	# the edge of the hollow curves and meets the ground smoothly.
	# (Surface only: underground rock walls are static, ore and
	# structures down there break as rigid blocks instead.)
	var changed := false
	# v0.158: hitting a wall face must not also scoop the ground
	# under it - only downward-ish hits deform terrain
	var digs_terrain := absf(hit_normal.y) > 0.45 or power >= 6
	if center.y < -8.0:
		# still deform terrain when digging down toward a cave ceiling
		var above_cave := false
		for c in cave_ceilings:
			if not c["opened"] and center.y > float(c["ceil_y"]) - 2.5 and (c["rect"] as Rect2).has_point(Vector2(center.x, center.z)):
				above_cave = true
		if not above_cave:
			_explode_blocks(center, radius, power, tool_idx, hit_normal)
			return
	var dw := radius * 0.75
	var dl := radius * 0.75
	var dd := 0.3 + radius * 0.35
	var dp := 0.8
	if tool_idx >= 0 and tool_idx < TOOLS.size():
		var tool: Dictionary = TOOLS[tool_idx]
		dw = float(tool["dw"])
		dl = float(tool["dl"])
		dd = float(tool["dd"])
		dp = float(tool["dp"])
	# v0.158: digging under your own feet widens the scoop to
	# body width - a spoon hollow narrower than the capsule
	# bridged the rim and the player never sank (then bounced
	# on the fragments). Away from the feet the trace stays
	# exactly the tool's size.
	if player and tool_idx >= 0 and power < 6 \
			and Vector2(center.x - player.position.x,
				center.z - player.position.z).length() < 1.0 \
			and center.y < player.position.y + 0.6:
		dw = maxf(dw, 0.55)
		dl = maxf(dl, 0.65)
	var dig_r := maxf(dw, dl)
	var fwd := Vector2(-sin(facing), -cos(facing))  # long axis
	var side := Vector2(-fwd.y, fwd.x)
	var cell := WORLD / GRID
	var min_ix := clampi(int(floor((center.x - dig_r) / cell)
		+ GRID / 2.0), 0, GRID)
	var max_ix := clampi(int(ceil((center.x + dig_r) / cell)
		+ GRID / 2.0), 0, GRID)
	var min_iz := clampi(int(floor((center.z - dig_r) / cell)
		+ GRID / 2.0), 0, GRID)
	var max_iz := clampi(int(ceil((center.z + dig_r) / cell)
		+ GRID / 2.0), 0, GRID)
	if not digs_terrain:
		max_iz = min_iz - 1  # wall face: no terrain scoop
	for iz in range(min_iz, max_iz + 1):
		for ix in range(min_ix, max_ix + 1):
			var x := (float(ix) / GRID - 0.5) * WORLD
			var z := (float(iz) / GRID - 0.5) * WORLD
			var rel := Vector2(x - center.x, z - center.z)
			var u := rel.dot(side) / dw
			var v := rel.dot(fwd) / dl
			var t := sqrt(u * u + v * v)
			if t < 1.0:
				var profile := pow(cos(t * PI) * 0.5 + 0.5, dp)
				var depth := dd * profile
				var idx := iz * (GRID + 1) + ix
				if heights[idx] > center.y - depth:
					heights[idx] = maxf(heights[idx] - depth, -22.0)
					changed = true
	if changed:
		if power >= 6:
			_play_sfx("boom")
		elif tool_idx >= 0:
			# v0.141: the scoop sounds like what it cuts; soaked
			# soil digs lower and wetter
			var dmat := _step_material(center.x, center.z)
			dig_counts[dmat] = int(dig_counts.get(dmat, 0)) + 1
			_play_sfx("dig_" + dmat,
				(1.15 - float(tool_idx) * 0.09)
				* (1.0 - ground_wetness * 0.18))
		_rebuild_terrain_region(center, dig_r)
		# v0.158: digging under your own feet - sink with the
		# ground (floor snap + gentle downward stick), never
		# bounce up off the terrain update or the fragments
		if player and Vector2(center.x - player.position.x,
				center.z - player.position.z).length() < 1.4 \
				and center.y < player.position.y + 0.6:
			player.velocity.y = minf(player.velocity.y, -1.0)
		_check_cave_breakthrough(center)
		money += maxi(2, int(radius * 14))
		destroyed += maxi(1, int(radius * 6))
		# the dug-out soil itself breaks into chunks and flies out;
		# the clump is the size of the scoop that dug it
		var soil := RigidBody3D.new()
		soil.position = Vector3(center.x, center.y - dd * 0.4, center.z)
		soil.rotation.y = facing
		var scol := CollisionShape3D.new()
		var sshape := BoxShape3D.new()
		sshape.size = Vector3(minf(dw * 1.5, 3.0), maxf(dd, 0.08),
			minf(dl * 1.5, 3.0))
		scol.shape = sshape
		soil.add_child(scol)
		var smesh := MeshInstance3D.new()
		var sbox := BoxMesh.new()
		sbox.size = sshape.size
		smesh.mesh = sbox
		var smat := _mat()
		smat.albedo_color = Color(0.45, 0.36, 0.26)
		smesh.material_override = smat
		soil.add_child(smesh)
		add_child(soil)
		_fracture_block(soil, center + Vector3(0, -0.4, 0), 2.0, 60.0, "土")
		soil.queue_free()
		_dig_dust(center, radius, power)
	if not changed and power >= 6:
		_play_sfx("boom")
	_explode_blocks(center, radius, power, tool_idx, hit_normal)


# ---------- v0.158 block damage: dent, crack, chip, then hole ----------
func _block_max_hp(body: RigidBody3D) -> float:
	# wall/roof/glass (hardness 1) take 3 spoon hits; stone
	# foundation (2) 6-ish; harder rock/metal far more. Bigger
	# blocks are tougher than a single wall brick.
	var base: float = [2.0, 3.0, 6.0, 11.0, 18.0, 28.0, 44.0][
		clampi(int(body.get_meta("hardness", 2)), 0, 6)]
	var vol := 0.1
	for ch in body.get_children():
		if ch is CollisionShape3D and (ch as CollisionShape3D).shape is BoxShape3D:
			var sz: Vector3 = ((ch as CollisionShape3D).shape as BoxShape3D).size
			vol = sz.x * sz.y * sz.z
	return base * clampf(0.75 + vol * 1.6, 0.85, 2.2)

func _show_block_damage(body: RigidBody3D, center: Vector3,
		normal: Vector3, frac: float) -> void:
	# the wound stays on the block: a dark dent at the hit point
	# with cracks radiating further each hit, and the block face
	# darkens - so 1 hit reads as a dent, 2 as cracked, and only
	# the breaking hit opens the hole
	if body.has_meta("crack_root"):
		var old: Node = body.get_meta("crack_root")
		if is_instance_valid(old):
			old.queue_free()
	var root := Node3D.new()
	var n_local := (body.global_transform.basis.inverse() * normal).normalized()
	if n_local.length() < 0.5:
		n_local = Vector3(0, 0, 1)
	var up_hint := Vector3.UP if absf(n_local.y) < 0.9 else Vector3(0, 0, 1)
	root.transform = Transform3D(
		Basis.looking_at(n_local, up_hint),
		body.to_local(center) + n_local * 0.015)
	body.add_child(root)
	body.set_meta("crack_root", root)
	var dark := _mat()
	dark.albedo_color = Color(0.42, 0.33, 0.24)
	dark.roughness = 1.0
	var dent := MeshInstance3D.new()
	var ds := SphereMesh.new()
	ds.radius = 0.045 + 0.045 * frac
	ds.height = ds.radius * 2.0
	dent.mesh = ds
	dent.scale = Vector3(1.0, 0.8, 0.16)
	dent.material_override = dark
	root.add_child(dent)
	var crack_len := 0.08 + 0.20 * frac
	for i in 7:
		var ang := float(i) / 7.0 * TAU + 0.4 * sin(float(i) * 2.7)
		var seg := MeshInstance3D.new()
		var bm := BoxMesh.new()
		var l := crack_len * (0.55 + 0.45 * absf(sin(float(i) * 1.9)))
		bm.size = Vector3(l, 0.006 + 0.005 * frac, 0.010)
		seg.mesh = bm
		seg.material_override = dark
		seg.position = Vector3(cos(ang), sin(ang), 0.004) * (l * 0.5)
		seg.rotation.z = ang
		root.add_child(seg)
	# face darkens with damage (base colour remembered once)
	for ch in body.get_children():
		if ch is MeshInstance3D and (ch as MeshInstance3D).material_override is StandardMaterial3D:
			var m := (ch as MeshInstance3D).material_override as StandardMaterial3D
			if not body.has_meta("base_color"):
				body.set_meta("base_color", m.albedo_color)
			m.albedo_color = (body.get_meta("base_color") as Color).darkened(0.28 * frac)

func _chip_fragments(body: RigidBody3D, center: Vector3,
		normal: Vector3, frac: float) -> void:
	# small chips off the wounded face - real rubble for the bag,
	# far smaller than the block that stays standing
	var color := Color(0.8, 0.72, 0.6)
	for ch in body.get_children():
		if ch is MeshInstance3D and (ch as MeshInstance3D).material_override is StandardMaterial3D:
			color = ((ch as MeshInstance3D).material_override as StandardMaterial3D).albedo_color
	var n := 2 + int(frac * 3.0)
	for i in n:
		var chip := _spawn_fragment(
			center + normal * 0.06 + Vector3(rng.randf_range(-0.08, 0.08),
				rng.randf_range(-0.08, 0.08), rng.randf_range(-0.08, 0.08)),
			color,
			(normal * rng.randf_range(0.5, 1.1)
				+ Vector3.UP * rng.randf_range(0.2, 0.7)) * 0.35,
			0.32)
		chip.set_meta("rubble_kg", 0.3)
		chip.set_meta("rubble_yen", 1)
		chip.set_meta("rubble_material",
			"木" if body.has_meta("wood") else "石")
		chip.set_meta("rubble_born_frame", Engine.get_physics_frames())

func _explode_blocks(center: Vector3, radius: float, power: int = 99,
		tool_idx := -1, hit_normal := Vector3.UP) -> void:
	_damage_monsters_at(center, radius, power)
	# v0.137: dynamite and better blast trees over (a spoon tap on
	# the trunk is the slow way; see _chop_tree)
	if tool_idx >= 4:
		for rec in tree_records:
			if int(rec["state"]) == 0 and center.distance_to(
					(rec["pos"] as Vector3) + Vector3(0, 1.2, 0)) \
					< radius + 1.2:
				var away: Vector3 = (rec["pos"] as Vector3) - center
				away.y = 0.0
				_chop_tree(rec, (rec["pos"] as Vector3)
					+ Vector3(0, 1.0, 0), power * 2,
					away.normalized() if away.length() > 0.01
					else Vector3.FORWARD)
	var destroyed_before := destroyed
	# v0.087: the forklift is a real machine, not scenery - a hit
	# that reaches it with iron-shovel power or better dents it
	if forklift != null and not fork_broken and power >= 3 \
			and center.distance_to(forklift.position + Vector3(0, 1.1, 0)) \
				< radius + 1.5:
		_damage_forklift(maxi(1, power - 2), center)
	# v0.089: same for the gantry crane legs / beam
	if crane_frame != null and not crane_broken and power >= 3 \
			and _crane_hit(center, radius):
		_damage_crane(maxi(1, power - 2), center)
	# break destructible blocks in range into fragments
	var space := get_world_3d().direct_space_state
	var shape_query := PhysicsShapeQueryParameters3D.new()
	var sphere := SphereShape3D.new()
	sphere.radius = radius
	shape_query.collision_mask = 1
	shape_query.shape = sphere
	shape_query.transform = Transform3D(Basis.IDENTITY, center)
	var results := space.intersect_shape(shape_query, 64)
	var barrels: Array = []
	var ignitions: Array = []  # [pos, big] fuel sources broken (v0.040)
	# v0.158: nearest block takes the hit first. A spoon damages
	# ONE block (dent -> crack -> hole over 3 hits); stronger
	# hand tools wound a few neighbours with falloff; blasts and
	# machines (tool_idx < 0 or power >= 6) still break outright.
	var cands: Array = []
	for r in results:
		var cb: Object = r["collider"]
		if cb is RigidBody3D and not cb.is_queued_for_deletion() and cb.has_meta("destructible") and power >= int(cb.get_meta("hardness", 2)):
			cands.append(cb)
	cands.sort_custom(func(a: RigidBody3D, b: RigidBody3D) -> bool:
		return a.global_position.distance_squared_to(center) \
			< b.global_position.distance_squared_to(center))
	var max_blocks := 999
	if tool_idx >= 0 and power < 6:
		max_blocks = [1, 2, 4, 10, 999, 999, 999][clampi(tool_idx, 0, 6)]
	var cand_i := 0
	for body in cands:
		if cand_i >= max_blocks:
			break
		var falloff := 1.0 if cand_i == 0 else maxf(0.3, 1.0 - 0.24 * float(cand_i))
		cand_i += 1
		if tool_idx >= 0 and power < 6:
			var max_hp := _block_max_hp(body)
			var hp_left := float(body.get_meta("hp", max_hp)) \
				- float(power) * falloff
			body.set_meta("hp", hp_left)
			if hp_left > 0.0:
				wall_chips += 1
				var frac := clampf(1.0 - hp_left / max_hp, 0.05, 0.95)
				_show_block_damage(body, center, hit_normal, frac)
				_chip_fragments(body, center, hit_normal, frac)
				_play_sfx("crack", 1.35)
				continue
		if true:
			if body.has_meta("dam"):
				dam_broken += 1
				if dam_broken * 2 >= dam_total:
					_trigger_surge()
			if body.has_meta("streetlamp"):
				var li := int(body.get_meta("streetlamp"))
				if li >= 0 and li < streetlamps.size() \
						and bool(streetlamps[li].get("alive", true)):
					streetlamps[li]["alive"] = false
					(streetlamps[li]["bulb"] as MeshInstance3D).visible = false
					(streetlamps[li]["cap"] as MeshInstance3D).visible = false
					(streetlamps[li]["light"] as OmniLight3D).light_energy = 0.0
					lamps_broken += 1
					_show_notice("街灯が壊れた…その区画だけ暗くなった。村人が直しに来る")
			if body.has_meta("mortar"):
				var mi := int(body.get_meta("mortar"))
				if mi >= 0 and mi < firework_mortars.size() \
						and bool(firework_mortars[mi].get("alive", true)):
					firework_mortars[mi]["alive"] = false
					mortars_broken += 1
					if _mortars_alive() == 0:
						_show_notice("花火の筒が全部壊れた…花火は上がらない")
					else:
						_show_notice("花火の筒が壊れた（残り%d本）" % _mortars_alive())
			if body.has_meta("lighthouse"):
				lighthouse_broken += 1
				if lighthouse_broken == 6:
					_show_notice("灯台がきしんでいる…あと少し壊すと倒れる")
				elif lighthouse_broken >= 14 and not lighthouse_toppled:
					_topple_lighthouse()
			if body.has_meta("barrel"):
				barrels.append(body.global_position)
			if body.has_meta("pump"):
				ignitions.append([body.global_position, true])
			elif body.has_meta("jerrycan"):
				ignitions.append([body.global_position, false])
			money += int(body.get_meta("value", 45))
			destroyed += 1
			if body.has_meta("rebuild"):
				# villagers will put this house part back later (v0.045);
				# the wait keeps a fresh hole yours for a while
				var spec: Dictionary = (body.get_meta("rebuild") as Dictionary).duplicate()
				spec["wait"] = 14.0
				rebuild_queue.append(spec)
			# material prices: wood ¥3, stone ¥4, hard rock/metal ¥6-12
			var rate: float = [3.0, 3.0, 4.0, 6.0, 8.0, 10.0, 12.0][
				clampi(int(body.get_meta("hardness", 2)), 0, 6)]
			if int(body.get_meta("value", 45)) >= 1000:
				rate = 16.0
			var hardness := int(body.get_meta("hardness", 2))
			var mat_name := "石"
			if rate >= 6.0:
				mat_name = "金属・鉱石"
			elif body.has_meta("wood") or hardness <= 2:
				mat_name = "木"
			_fracture_block(body, center, rate, 10.0, mat_name)
			body.queue_free()
	# unfreeze nearby blocks so unsupported parts collapse,
	# but only if this hit actually broke something (no mere shifting)
	if destroyed == destroyed_before:
		_update_hud()
		return
	if radius < 2.6:
		_play_sfx("crack", clampf(1.25 - radius * 0.12, 0.8, 1.25))
	# the village notices: blocks broken on the surface near the
	# village raise the wanted level (digging soil does not)
	if center.y > -2.0 and Vector2(center.x, center.z).length() < 48.0:
		_add_crime(float(destroyed - destroyed_before))
	var big := PhysicsShapeQueryParameters3D.new()
	var big_sphere := SphereShape3D.new()
	big_sphere.radius = radius + (7.0 if power >= 6 or tool_idx < 0 else 0.9)
	big.collision_mask = 1
	big.shape = big_sphere
	big.transform = Transform3D(Basis.IDENTITY, center)
	for r in space.intersect_shape(big, 128):
		var body: Object = r["collider"]
		if body is RigidBody3D and body.has_meta("destructible"):
			body.freeze = false
	# villagers run from a blast, then come back to rebuild (v0.045)
	for v in villagers:
		var vnode: Node3D = v["node"]
		if vnode.position.distance_to(center) < radius + 4.0:
			v["flee"] = 2.5
			var away := vnode.position - center
			v["flee_dir"] = atan2(away.x, away.z)
	# launch mobs
	for m in mobs:
		var node: Node3D = m["node"]
		if node.position.distance_to(center) < radius + 3.0:
			m["vel"] = (node.position - center).normalized() * 9.0 + Vector3.UP * 8.0
			money += 120
	_update_hud()
	for ig in ignitions:
		_ignite(ig[0], 9.0 if ig[1] else 5.0, ig[1])
		if ig[1]:
			_show_notice("ポンプが燃えた！近くの缶やポンプに延焼する、離れろ！")
	for bp in barrels:
		await get_tree().create_timer(0.18).timeout
		_explode(bp, 5.0)
		_ignite(bp, 7.0, true)  # burning fuel remains (v0.040)

# ---------- early-game guide (v0.123, user proposal) ----------
# One guide at a time, in order: bag full -> sell at the yard ->
# eco bag when affordable -> kids' scoop when affordable. Done
# items never repeat (bag/tool level prove them). Never guides to
# something the player cannot afford yet.
func _guide_target() -> Dictionary:
	if player == null or player.position.y < -2.0:
		return {}
	var cap: float = BAGS[bag_level]["cap"]
	if bag_kg >= cap - 0.01 and bag_kg > 0.05:
		return {"kind": "sell", "pos": RUBBLE_SHOP_POS,
			"label": "売る ¥%d" % _bag_payout(),
			"hud": "袋が満杯！瓦礫買取所で売ろう"}
	if bag_level == 0 and bag_kg <= 0.05 \
			and money >= int(BAGS[1]["cost"]):
		return {"kind": "bag", "pos": RUBBLE_SHOP_POS,
			"label": "%s ¥%d" % [BAGS[1]["name"], int(BAGS[1]["cost"])],
			"hud": "%sが買える！瓦礫買取所へ" % BAGS[1]["name"]}
	if tool_level == 0 and bag_level >= 1 \
			and money >= int(TOOLS[1]["cost"]):
		return {"kind": "tool", "pos": RUBBLE_SHOP_POS,
			"label": "%s ¥%d" % [TOOLS[1]["name"], int(TOOLS[1]["cost"])],
			"hud": "%sが買える！瓦礫買取所へ" % TOOLS[1]["name"]}
	return {}

func _build_guide() -> void:
	var yellow := Color(1.0, 0.85, 0.2)
	var mat := _mat()
	mat.albedo_color = yellow
	mat.emission_enabled = true
	mat.emission = yellow
	mat.emission_energy_multiplier = 1.6
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	# flat arrow at the player's feet, pointing at the destination
	guide_arrow = Node3D.new()
	var shaft := MeshInstance3D.new()
	var shaft_mesh := BoxMesh.new()
	shaft_mesh.size = Vector3(0.26, 0.07, 0.85)
	shaft.mesh = shaft_mesh
	shaft.material_override = mat
	shaft.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	shaft.position = Vector3(0, 0, 0.18)
	guide_arrow.add_child(shaft)
	# chevron head: two angled bars meeting at the tip (-z)
	for side in [-1.0, 1.0]:
		var bar := MeshInstance3D.new()
		var bar_mesh := BoxMesh.new()
		bar_mesh.size = Vector3(0.26, 0.07, 0.78)
		bar.mesh = bar_mesh
		bar.material_override = mat
		bar.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		bar.position = Vector3(side * 0.27, 0, -0.48)
		bar.rotation.y = side * 0.72
		guide_arrow.add_child(bar)
	guide_arrow.visible = false
	guide_arrow.scale = Vector3.ONE * 0.8
	add_child(guide_arrow)
	# dotted ring on the destination + short label above it
	guide_ring = Node3D.new()
	for i in 18:
		var dot := MeshInstance3D.new()
		var dot_mesh := SphereMesh.new()
		dot_mesh.radius = 0.17
		dot_mesh.height = 0.34
		dot_mesh.radial_segments = 8
		dot_mesh.rings = 4
		dot.mesh = dot_mesh
		dot.material_override = mat
		dot.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		var a := TAU * float(i) / 18.0
		dot.position = Vector3(cos(a) * 2.3, 0.15, sin(a) * 2.3)
		guide_ring.add_child(dot)
	guide_ring_label = Label3D.new()
	guide_ring_label.font_size = 128
	guide_ring_label.pixel_size = 0.0032
	guide_ring_label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	guide_ring_label.no_depth_test = true
	guide_ring_label.modulate = Color(1.0, 0.9, 0.35)
	guide_ring_label.outline_size = 18
	guide_ring_label.outline_modulate = Color(0.1, 0.08, 0.02)
	guide_ring_label.position = Vector3(0, 2.6, 0)
	if jp_font: guide_ring_label.font = jp_font
	guide_ring.add_child(guide_ring_label)
	guide_ring.visible = false
	add_child(guide_ring)

func _update_guide(_delta: float) -> void:
	if guide_arrow == null:
		return
	var g := _guide_target()
	guide_kind = String(g.get("kind", ""))
	if g.is_empty():
		guide_arrow.visible = false
		guide_ring.visible = false
		if guide_label: guide_label.visible = false
		return
	var target: Vector2 = g["pos"]
	var p2 := Vector2(player.position.x, player.position.z)
	var dist := p2.distance_to(target)
	var t := Time.get_ticks_msec() / 1000.0
	guide_ring.visible = true
	guide_ring.position = Vector3(target.x,
		height_at(target.x, target.y) + 0.12 + sin(t * 3.0) * 0.08,
		target.y)
	guide_ring.rotation.y = t * 0.7
	guide_ring_label.text = g["label"]
	if dist > 5.0:
		# arrow at the feet, ahead toward the destination
		var dir := (target - p2).normalized()
		guide_arrow.visible = true
		guide_arrow.position = Vector3(
			player.position.x + dir.x * 2.1,
			height_at(player.position.x + dir.x * 2.1,
				player.position.z + dir.y * 2.1) + 0.18
				+ sin(t * 4.0) * 0.07,
			player.position.z + dir.y * 2.1)
		guide_arrow.rotation.y = atan2(-dir.x, -dir.y)
	else:
		guide_arrow.visible = false  # arrived: ring + big button
	if guide_label:
		guide_label.visible = true
		guide_label.text = "▶ %s（あと%dm）" % [g["hud"], int(round(dist))] \
			if dist > 5.0 else "▶ %s" % g["hud"]


# ---------- input & movement ----------
func _clamped_rel(rel: Vector2) -> Vector2:
	# one event, however broken (finger swap, emulated mouse jump),
	# turns the view by at most LOOK_MAX_REL px worth (v0.123)
	return Vector2(clampf(rel.x, -LOOK_MAX_REL, LOOK_MAX_REL),
		clampf(rel.y, -LOOK_MAX_REL, LOOK_MAX_REL))

func _apply_look(rel: Vector2) -> void:
	var r := _clamped_rel(rel)
	yaw -= r.x * LOOK_SENS
	pitch = clampf(pitch - r.y * LOOK_SENS, -1.35, 1.35)

func _unhandled_input(event: InputEvent) -> void:
	# Buttons and the hotbar consume their own taps before this runs,
	# so anything reaching here is "not a button" and may dig (v0.103).
	# v0.123: while any finger is down, mouse events are the touch
	# emulation echo (project.godot disables it; this is the belt to
	# that braces). The echo used to turn the view from the LEFT
	# finger too, and jump between fingers with a huge relative.
	var finger_down := not tap_touches.is_empty()
	if event is InputEventMouseButton and not finger_down:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
				if event.pressed:
					smash()
			elif event.pressed:
				mouse_held = true
				mouse_dragged = false
				mouse_tap_pos = event.position
				mouse_tap_moved = 0.0
				mouse_tap_t = 0.0
			else:
				if mouse_held and not mouse_dragged \
						and mouse_tap_moved < 24.0 and mouse_tap_t < 0.35:
					smash(event.position)  # click digs where clicked
				mouse_held = false
		elif event.button_index == MOUSE_BUTTON_RIGHT:
			mouse_look_held = event.pressed
	if event is InputEventMouseMotion and not finger_down:
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			_apply_look(event.relative * 0.8)
		elif mouse_look_held:
			_apply_look(event.relative)
		elif mouse_held:
			mouse_tap_moved += event.relative.length()
			mouse_tap_pos = event.position
			if mouse_tap_moved > 24.0:
				mouse_dragged = true  # a drag looks around, not digs
				_apply_look(event.relative)
	if event is InputEventKey and event.pressed \
			and event.keycode >= KEY_1 and event.keycode <= KEY_5:
		_select_hotbar(event.keycode - KEY_1)
	if event is InputEventKey and event.pressed and event.keycode == KEY_E:
		_upgrade()
	if event is InputEventKey and event.pressed and event.keycode == KEY_R:
		place_torch()
	if event is InputEventKey and event.pressed and event.keycode == KEY_T:
		_buy_torches()
	if event is InputEventKey and event.pressed and event.keycode == KEY_F:
		_toggle_vehicle()
	if event is InputEventKey and event.pressed and event.keycode == KEY_B:
		_use_water_tool()
	if event is InputEventKey and event.pressed and event.keycode == KEY_P:
		_use_water_tool()
	if event is InputEventKey and event.pressed and event.keycode == KEY_G:
		_use_jerrycan()
	if event is InputEventKey and event.pressed and event.keycode == KEY_V:
		_use_bag()
	if event is InputEventKey and event.pressed and event.keycode == KEY_Q:
		_toggle_blade()
	if event is InputEventKey and event.pressed and event.keycode == KEY_H:
		_toggle_headlamp()
	if event is InputEventKey and event.pressed and event.keycode == KEY_X:
		if robot_owned and robot != null and player != null \
				and player.position.distance_to(robot.position) < 6.0:
			_cycle_robot_mode()
		elif robot_owned:
			_show_notice("ロボットに近づくと指示（集める／ついてくる／待つ）を切り替えられる")
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event is InputEventScreenTouch:
		var vp := get_viewport().get_visible_rect().size
		if event.pressed:
			# role is fixed here, by where the finger landed, and
			# never changes even if it crosses the centre (v0.123).
			# A second finger on the same side is tap-only: it must
			# not steal the other side's job.
			var role := "tap"
			if event.position.x < vp.x * 0.45:
				if move_touch_id == -1:
					move_touch_id = event.index
					role = "move"
			elif look_touch_id == -1:
				look_touch_id = event.index
				last_look_pos = event.position
				look_touch_start = event.position
				look_touch_moved = 0.0
				role = "look"
			tap_touches[event.index] = {"pos": event.position,
				"start": event.position,
				"moved": 0.0, "t": 0.0, "role": role}
			mouse_held = false  # kill any emulated-mouse leftovers
			mouse_look_held = false
		else:
			var info: Dictionary = tap_touches.get(event.index, {})
			tap_touches.erase(event.index)
			if event.index == move_touch_id:
				move_touch_id = -1
				touch_move = Vector2.ZERO
			if event.index == look_touch_id:
				look_touch_id = -1
			# a short still tap digs at that spot, left/centre/right
			# alike; a drag was movement/look, a long hold already dug
			if not info.is_empty() and float(info["moved"]) < 24.0 \
					and float(info["t"]) < 0.35:
				smash(event.position)
	if event is InputEventScreenDrag:
		if tap_touches.has(event.index):
			var info2: Dictionary = tap_touches[event.index]
			info2["moved"] = float(info2["moved"]) + event.relative.length()
			info2["pos"] = event.position
			tap_touches[event.index] = info2
		if event.index == move_touch_id:
			# virtual stick from where the finger landed: holding
			# still holds the direction, lifting stops (v0.123;
			# the old accumulating stick drifted and never centred)
			var start: Vector2 = tap_touches[event.index]["start"]
			var off: Vector2 = event.position - start
			touch_move = Vector2.ZERO if off.length() < 10.0 \
				else (off / 70.0).limit_length(1.0)
		elif event.index == look_touch_id:
			look_touch_moved += event.relative.length()
			if look_touch_moved > 12.0:
				_apply_look(event.relative)

func _update_held_taps(delta: float) -> void:
	# v0.103: holding a finger/cursor still keeps digging that spot
	# (smash cooldown paces it). Only the tool slot repeats, so a
	# long press repeats only for the tool slot.
	# v0.123: a planted move/look finger must not long-press dig
	# while the other finger works; repeat only for a lone finger
	var can_repeat := (hotbar_slot == 0 or riding_tank or riding_airship) \
		and tap_touches.size() <= 1
	for idx in tap_touches.keys():
		var info: Dictionary = tap_touches[idx]
		info["t"] = float(info["t"]) + delta
		tap_touches[idx] = info
		if can_repeat and float(info["t"]) >= 0.35 \
				and float(info["moved"]) < 24.0:
			smash(info["pos"])
	if mouse_held:
		mouse_tap_t += delta
		if can_repeat and mouse_tap_t >= 0.35 and not mouse_dragged \
				and mouse_tap_moved < 24.0:
			smash(mouse_tap_pos)

func _upgrade() -> void:
	if tool_level + 1 >= TOOLS.size():
		return
	var cost: int = TOOLS[tool_level + 1]["cost"]
	if money >= cost:
		money -= cost
		tool_level += 1
		_update_hud()


func _walk(delta: float, input_dir: Vector2) -> void:
	# v0.158 jump buffering / coyote timers (see jump branch below)
	var jump_key := Input.is_key_pressed(KEY_SPACE)
	if jump_key and not prev_jump_key:
		jump_buffer_t = 0.22
	prev_jump_key = jump_key
	jump_buffer_t = maxf(0.0, jump_buffer_t - delta)
	if player.is_on_floor():
		coyote_t = 0.16
	else:
		coyote_t = maxf(0.0, coyote_t - delta)
	var basis_yaw := Basis(Vector3.UP, yaw)
	var wish := (basis_yaw * Vector3(input_dir.x, 0, input_dir.y))
	var speed := (11.0 if Input.is_key_pressed(KEY_SHIFT) else 7.0) \
		* _bag_load_factor()
	player.velocity.x = wish.x * speed
	player.velocity.z = wish.z * speed
	# river current: inside the channel the water carries you downstream
	# and buoys you up; a dam-break flood carries you much harder
	var pri := river_info(Vector2(player.position.x, player.position.z))
	var water_y_eff: float = pri["water_y"]
	if float(pri["s"]) >= dam_lake_s0 and float(pri["s"]) <= dam_lake_s1 \
			and not dam_lake.is_empty():
		# float on the dam lake's real surface, walk its dry bed
		water_y_eff = _pool_surface_y(dam_lake) \
			if float(dam_lake["volume"]) > 0.5 else -100.0
	if pri["dist"] < 2.1 and player.position.y < water_y_eff + 0.35 \
			and player.position.y > water_y_eff - 2.2:
		var cdir: Vector2 = pri["dir"]
		var strength := 2.6 + (6.5 if surge_time > 0.0 else 0.0)
		player.velocity.x += cdir.x * strength
		player.velocity.z += cdir.y * strength
		var float_y: float = water_y_eff - 0.55
		if player.position.y < float_y:
			player.velocity.y = maxf(player.velocity.y,
				(float_y - player.position.y) * 3.5)
	# v0.111 rope ladder: grab it and climb (Space / climb button /
	# pushing forward = up, C / pulling back = down, else hang)
	var rope := _near_cave_rope()
	# v0.110 swimming: in real water, drag slows you, buoyancy lifts
	# you slowly, Space swims up, C dives. Not walking on the bed.
	var swim_surf := _water_surface_y(player.position)
	var swimming := swim_surf > -900.0 and player.position.y < swim_surf - 0.25
	if not rope.is_empty() and not swimming:
		player.velocity.x *= 0.35
		player.velocity.z *= 0.35
		var climb_up := Input.is_key_pressed(KEY_SPACE) or climb_held or input_dir.y < -0.3
		var climb_down := Input.is_key_pressed(KEY_C) or input_dir.y > 0.3
		player.velocity.y = move_toward(player.velocity.y,
			_climb_velocity(climb_up, climb_down), delta * 18.0)
	elif swimming:
		player.velocity.x *= 0.55
		player.velocity.z *= 0.55
		var vy_target := 1.1  # gentle buoyancy
		if Input.is_key_pressed(KEY_SPACE):
			vy_target = 3.0
		elif Input.is_key_pressed(KEY_C):
			vy_target = -2.6
		player.velocity.y = move_toward(player.velocity.y, vy_target, delta * 7.0)
	elif jump_buffer_t > 0.0 and (player.is_on_floor() or coyote_t > 0.0):
		# v0.158: buffered jump + coyote time, so a press on a
		# rigid block (where is_on_floor flickers) still jumps
		player.velocity.y = 8.5 * (0.75 + 0.25 * _bag_load_factor())
		jump_buffer_t = 0.0
		coyote_t = 0.0
	elif not player.is_on_floor():
		player.velocity.y = maxf(player.velocity.y - 24.0 * delta, -32.0)
	elif player.velocity.y < 0.0:
		player.velocity.y = -2.0  # stick to block/ground, no bounce
	player.rotation.y = yaw
	camera.rotation.x = pitch
	var before := player.position
	var was_on_floor := player.is_on_floor()
	player.move_and_slide()
	# v0.158 step assist: one wall-block (0.53 m) is a step, not a
	# wall - if walking was blocked while grounded, try the same
	# move raised by one block and settle back down onto it
	if wish.length() > 0.1 and was_on_floor and not swimming \
			and rope.is_empty() and player.velocity.y <= 0.1:
		var intended := Vector2(wish.x, wish.z).normalized() * speed * delta
		var got := Vector2(player.position.x - before.x,
			player.position.z - before.z)
		if got.dot(intended.normalized()) < intended.length() * 0.45:
			var fwd3 := Vector3(intended.x, 0, intended.y).normalized()
			var raised := Transform3D(player.transform.basis,
				before + Vector3.UP * 0.62)
			if not player.test_move(raised,
					fwd3 * (intended.length() + 0.3), null, 0.04):
				player.position = before + Vector3.UP * 0.62 \
					+ fwd3 * (intended.length() + 0.05)
				player.move_and_collide(Vector3.DOWN * 0.72)
				if player.velocity.y < 0.0:
					player.velocity.y = -2.0
	# v0.141 footsteps: real travel on real ground only - silent
	# while swimming, climbing a rope, or airborne
	var travelled := Vector2(player.position.x - before.x,
		player.position.z - before.z).length()
	var wading := swim_surf > -900.0 \
		and player.position.y < swim_surf + 0.45 \
		and player.position.y > swim_surf - 0.6
	_update_footsteps(travelled,
		Vector2(player.velocity.x, player.velocity.z).length(),
		player.is_on_floor() and not swimming and rope.is_empty(),
		wading)
	# safety net: never fall through the world (slow devices can tunnel
	# through the heightmap between physics frames)
	var ground_h := height_at(player.position.x, player.position.z)
	if player.position.y > -2.0 and player.position.y < ground_h - 2.5:
		debug_errors.append("地面すり抜けを復帰 y=%.1f ground=%.1f" %
			[player.position.y, ground_h])
		player.position.y = ground_h + 1.2
		player.velocity.y = 0.0
	if player.position.y < UNDER_Y - 6.0:
		debug_errors.append("地下落下を復帰 y=%.1f" % player.position.y)
		player.position = Vector3(0, height_at(0, 27) + 2.0, 27)
		player.velocity = Vector3.ZERO


func _update_river_world(delta: float) -> void:
	_update_foam(delta)
	if dam_bed_exposed:
		flop_time += delta
		for f in dam_bed_fish:
			var root: Node3D = f["root"]
			var ph: float = f["phase"]
			root.rotation.z = sin(flop_time * 7.0 + ph) * 0.55
			root.position.y = float(f["base_y"]) \
				+ absf(sin(flop_time * 7.0 + ph)) * 0.14
	# river inflow refills the dam lake toward full (v0.050); the
	# pump at 400L/s outruns it, a bucket does not. A breached dam
	# holds nothing (v0.052): no refill until villagers rebuild it
	if not dam_lake.is_empty() and surge_time <= 0.0 and dam_broken * 2 < dam_total:
		var missing := _dam_lake_full() - float(dam_lake["volume"])
		if missing > 0.0:
			_pool_add(dam_lake, minf(DAM_LAKE_INFLOW * delta, missing))
	if surge_time > 0.0:
		surge_time -= delta
		surge_s += delta * 11.0
		var wrp := river_point_at(minf(surge_s, river_length()))
		var wpos: Vector3 = wrp["pos"]
		var wdir: Vector2 = wrp["dir"]
		surge_wave.position = wpos + Vector3(0, 0.55, 0)
		surge_wave.rotation.y = atan2(wdir.x, wdir.y)
		if surge_time <= 0.0:
			surge_wave.visible = false
	# fragments in the river get carried downstream by the same current
	for fb in fragments:
		if not is_instance_valid(fb):
			continue
		var fri := river_info(Vector2(fb.position.x, fb.position.z))
		if fri["dist"] < 2.1 and fb.position.y < fri["water_y"] + 0.2 \
				and fb.position.y > fri["water_y"] - 1.6:
			var fdir: Vector2 = fri["dir"]
			var fstr := 14.0 + (40.0 if surge_time > 0.0 else 0.0)
			fb.apply_central_force(Vector3(fdir.x, 2.2, fdir.y) * fstr * fb.mass)

func _physics_process(delta: float) -> void:
	terrain_lod_timer -= delta
	if terrain_lod_timer <= 0.0:
		terrain_lod_timer = 0.12
		_update_terrain_lod()
	if cloud_root:
		# clouds ride the same wind the grass bends in (v0.136)
		var drift := wind_dir * (0.35 + wind_strength * 0.55)
		for c in cloud_root.get_children():
			c.position.x += delta * drift.x
			c.position.z += delta * drift.y
			if c.position.x > 125.0:
				c.position.x = -125.0
			if c.position.x < -125.0:
				c.position.x = 125.0
			if c.position.z > 125.0:
				c.position.z = -125.0
			if c.position.z < -125.0:
				c.position.z = 125.0
	smash_cooldown = maxf(0.0, smash_cooldown - delta)
	swing_t = minf(1.0, swing_t + delta * 3.2)
	if Engine.get_physics_frames() % 30 == 0:
		_update_fov()
	for f in fish:
		f["phase"] = float(f["phase"]) + delta * float(f["speed"])
		var ph: float = f["phase"]
		var c: Vector3 = f["center"]
		var r: float = f["radius"]
		var node: Node3D = f["node"]
		node.position = c + Vector3(cos(ph) * r, sin(ph * 2.3) * 0.18, sin(ph) * r)
		var ahead := c + Vector3(cos(ph + 0.1 * signf(float(f["speed"]))) * r, 0,
			sin(ph + 0.1 * signf(float(f["speed"]))) * r)
		node.look_at(Vector3(ahead.x, node.position.y, ahead.z), Vector3.UP)
		node.rotate_object_local(Vector3.UP, PI)
	if notice_timer > 0.0:
		notice_timer -= delta
	var input_dir := Vector2.ZERO
	if Input.is_key_pressed(KEY_W): input_dir.y -= 1
	if Input.is_key_pressed(KEY_S): input_dir.y += 1
	if Input.is_key_pressed(KEY_A): input_dir.x -= 1
	if Input.is_key_pressed(KEY_D): input_dir.x += 1
	input_dir += touch_move
	input_dir = input_dir.limit_length(1.0)
	_update_weather(delta)
	_update_wind(delta)
	_update_motes(delta)
	_update_pump(delta)
	_update_river_world(delta)
	_update_waterwheel(delta)
	_update_channel_flow(delta)
	market_phase += delta * TAU / 240.0  # full price cycle ~4 min
	_update_market_sign(delta)
	_update_rubble_bag(delta)
	_update_robot(delta)
	_update_fires(delta)
	_update_villagers(delta)
	_update_town(delta)
	_update_gates(delta)
	_update_guard(delta)
	_update_monsters(delta)
	_update_police(delta)
	_update_lighthouse(delta)
	_update_ship(delta)
	_update_port(delta)
	_update_shells(delta)
	if riding_airship:
		var lift := air_touch_lift
		if Input.is_key_pressed(KEY_SPACE): lift += 1.0
		if Input.is_key_pressed(KEY_C) or Input.is_key_pressed(KEY_SHIFT):
			lift -= 1.0
		_update_airship(delta, -input_dir.y, -input_dir.x,
			clampf(lift, -1.0, 1.0))
		player.rotation.y = yaw
		camera.rotation.x = pitch
	elif riding_tank:
		_update_tank(delta, -input_dir.y, -input_dir.x)
		player.rotation.y = yaw
		camera.rotation.x = pitch
	elif riding_dozer:
		_update_dozer(delta, -input_dir.y, -input_dir.x)
		player.rotation.y = yaw
		camera.rotation.x = pitch
	else:
		_walk(delta, input_dir)
	_update_tool_swing(delta)  # v0.144 mass swing + recoil
	_update_engine_audio(delta)
	_update_siren_audio(delta)
	_update_army_audio(delta)
	_update_sheep_bleats(delta)
	if debug_label and Engine.get_physics_frames() % 15 == 0:
		debug_label.text = "DEBUG v0.181 FPS %d 描画%d 物体%d 位置(%.0f, %.0f, %.0f) 地面高 %.1f 足元:%s 床:%s 羊%d 魚%d 魔物%d yaw%.2f pitch%.2f cam(%.0f,%.0f,%.0f) fwd(%.1f,%.1f,%.1f)" % [
			Engine.get_frames_per_second(),
			int(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)),
			int(Performance.get_monitor(Performance.RENDER_TOTAL_OBJECTS_IN_FRAME)),
			player.position.x,
			player.position.y, player.position.z, height_at(player.position.x, player.position.z),
			_step_material(player.position.x, player.position.z),
			"はい" if player.is_on_floor() else "いいえ", mobs.size(), fish.size(), monsters.size(),
			yaw, pitch, camera.global_position.x, camera.global_position.y,
			camera.global_position.z, -camera.global_transform.basis.z.x,
			-camera.global_transform.basis.z.y, -camera.global_transform.basis.z.z]
		debug_label.text += "\n描画物%d 頂点%d 画面%dx%d 方式:%s GPU:%s" % [
			RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_DRAW_CALLS_IN_FRAME),
			RenderingServer.get_rendering_info(RenderingServer.RENDERING_INFO_TOTAL_PRIMITIVES_IN_FRAME),
			int(get_viewport().get_visible_rect().size.x),
			int(get_viewport().get_visible_rect().size.y),
			ProjectSettings.get_setting("rendering/renderer/rendering_method"),
			RenderingServer.get_video_adapter_name()]
		if not debug_errors.is_empty():
			debug_label.text += "\n" + str(debug_errors[debug_errors.size() - 1])
	_update_daynight(delta)
	_update_darkness(delta)
	# torch flames flicker (real point lights); far lights sleep so
	# the Compatibility per-object light cap keeps the nearest ones
	light_cull_t -= delta
	if light_cull_t <= 0.0:
		light_cull_t = 0.25
		_update_torch_lights()
	var tsec := Time.get_ticks_msec() / 1000.0
	for t in placed_torches:
		var light: OmniLight3D = t["light"]
		if not light.visible:
			continue
		light.light_energy = TORCH_LIGHT_ENERGY \
			+ sin(tsec * 11.0 + t["phase"]) * 0.3 \
			+ sin(tsec * 23.0 + t["phase"] * 2.0) * 0.15
		var flame: MeshInstance3D = t["flame"]
		var s := 1.0 + sin(tsec * 13.0 + t["phase"]) * 0.15
		flame.scale = Vector3(s, 2.0 - s, s)
	if held_torch_light:
		held_torch_light.visible = hotbar_slot == 3 and torches > 0
		held_torch_light.light_energy = 1.5 + sin(tsec * 12.0) * 0.2
	# magma burns and launches the player; HP regen elsewhere
	var pp := player.position
	if pp.y < UNDER_Y + 1.2 and MAGMA_RECT.has_point(Vector2(pp.x, pp.z)):
		hp -= 30.0 * delta
		player.velocity.y = 9.0
		if hp <= 0.0:
			hp = 100.0
			money = int(money * 0.75)
			player.position = Vector3(0, height_at(0, 27) + 2.0, 27)
			player.velocity = Vector3.ZERO
		_update_hud()
	elif hp < 100.0:
		hp = minf(100.0, hp + 2.0 * delta)
	_update_underwater(delta)
	_update_context_buttons()  # every frame: shop buttons track walking
	_update_guide(delta)
	if Engine.get_physics_frames() % 30 == 0:
		_update_hud()
	_update_held_taps(delta)
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) \
			and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		smash()
	# arrow keys look around on desktop (click now digs, not captures)
	if Input.is_key_pressed(KEY_LEFT): yaw += delta * 1.8
	if Input.is_key_pressed(KEY_RIGHT): yaw -= delta * 1.8
	if Input.is_key_pressed(KEY_UP):
		pitch = clampf(pitch + delta * 1.4, -1.35, 1.35)
	if Input.is_key_pressed(KEY_DOWN):
		pitch = clampf(pitch - delta * 1.4, -1.35, 1.35)
	# sheep walk / graze / watch / fly (v0.143)
	_update_sheep(delta, tsec)

# ---------- dev checks (only with --selftest / --shot=<place> user args) ----------
func _handle_dev_args() -> void:
	var args := OS.get_cmdline_user_args()
	if "--planet" in args:
		get_tree().change_scene_to_file("res://planet.tscn")
		return
	if "--selftest" in args:
		_run_selftest()
	for a in args:
		if a.begins_with("--shot="):
			_take_shot(a.trim_prefix("--shot="))

func _run_selftest() -> void:
	await get_tree().physics_frame
	await get_tree().physics_frame
	var fails: Array = []
	var check := func(name: String, ok: bool) -> void:
		print("SELFTEST %s %s" % ["PASS" if ok else "FAIL", name])
		if not ok:
			fails.append(name)
	check.call("ore veins placed (%d)" % ore_count, ore_count >= 25)
	var near_sheep := 0
	for m in mobs:
		var n: Node3D = m["node"]
		if Vector2(n.position.x, n.position.z).distance_to(Vector2(0, 27)) < 16.0 and n.position.y > -2.0:
			near_sheep += 1
	# v0.181: sheep are dispersed to pastures, none crowd spawn
	var sheep_homes := {}
	for m in mobs:
		if m.has("home"):
			sheep_homes[m["home"]] = int(sheep_homes.get(m["home"], 0)) + 1
	check.call("sheep dispersed from spawn (%d near, %d pastures)"
		% [near_sheep, sheep_homes.size()],
		near_sheep <= 1 and sheep_homes.size() >= 6)
	var villager_home_min := 999.0
	for v in villagers:
		villager_home_min = minf(villager_home_min,
			(v["home"] as Vector2).distance_to(Vector2(0, 27)))
	check.call("villager homes dispersed from spawn (nearest %.0fm)"
		% villager_home_min, villager_home_min > 20.0)
	var wool_batches := 0
	for m in mobs:
		for c in (m["node"] as Node3D).find_children("*", "MultiMeshInstance3D", true, false):
			wool_batches += 1
	check.call("sheep wool batched (%d)" % wool_batches, wool_batches >= 120)
	# v0.134 wool is curl tufts, not spheres: tuft mesh has tapered
	# strands with dark roots / cream tips, coat layers are instanced
	var tuft := _wool_tuft()
	var tarr := tuft.surface_get_arrays(0)
	var tcols: PackedColorArray = tarr[Mesh.ARRAY_COLOR]
	var root_dark := false
	var tip_bright := false
	for c in tcols:
		if c.a < 0.05 and c.r < 0.75:
			root_dark = true
		if c.a > 0.9 and c.r > 0.88:
			tip_bright = true
	check.call("wool tuft strands root-to-tip (%d verts)" % tcols.size(),
		tcols.size() >= 80 and root_dark and tip_bright)
	var coat_instances := 0
	var first_sheep: Dictionary = {}
	for m in mobs:
		if m.has("wool_mats"):
			first_sheep = m
			break
	for c in (first_sheep["node"] as Node3D).find_children("*", "MultiMeshInstance3D", true, false):
		coat_instances += (c as MultiMeshInstance3D).multimesh.instance_count
	check.call("sheep coat layered tufts (%d)" % coat_instances,
		coat_instances >= 200)
	# sway spring: walking makes the coat trail, then it settles
	var sway_mob: Dictionary = first_sheep
	for i in 40:
		_wool_sway(sway_mob, 1.0 / 60.0, Vector3(0, 0.4, 2.2),
			Vector3.ZERO, 0.012)
	var sway_trail: Vector3 = sway_mob.get("wool_sway", Vector3.ZERO)
	for i in 240:
		_wool_sway(sway_mob, 1.0 / 60.0, Vector3.ZERO, Vector3.ZERO, 0.012)
	var sway_settled: Vector3 = sway_mob.get("wool_sway", Vector3.ZERO)
	check.call("wool trails walk then settles (%.3f -> %.3f)"
		% [sway_trail.length(), sway_settled.length()],
		sway_trail.z < -0.03 and sway_settled.length() < 0.01)
	# v0.136 living wind: shared uniforms on every swaying batch,
	# rain strengthens it, direction veers over time
	check.call("wind batches registered (%d)" % wind_mats.size(),
		wind_mats.size() >= 12)
	var saved_rain := rain_level
	rain_level = 0.0
	wind_time = 10.0
	_update_wind(0.0)
	var calm_strength := wind_strength
	var calm_dir := wind_dir
	rain_level = 1.0
	_update_wind(0.0)
	check.call("rain strengthens wind (%.2f -> %.2f)"
		% [calm_strength, wind_strength],
		wind_strength > calm_strength + 0.8)
	rain_level = 0.0
	wind_time = 150.0
	_update_wind(0.0)
	check.call("wind direction veers (%.2f rad)"
		% absf(calm_dir.angle_to(wind_dir)),
		absf(calm_dir.angle_to(wind_dir)) > 0.15)
	rain_level = saved_rain
	_update_wind(0.0)
	var wind_uniform_ok := true
	for mat in wind_mats:
		if (mat as ShaderMaterial).get_shader_parameter("wind_vec") == null:
			wind_uniform_ok = false
	check.call("wind uniforms fed to plants", wind_uniform_ok)
	# v0.139 living water: shore data baked, wind+rain fed to the
	# water shader, waves grow with wind and flatten at the beach,
	# the waterline laps up the sand and never moves offshore
	check.call("sea shore data baked (%d verts, %d shore)"
		% [sea_vertex_count, sea_shore_vertex_count],
		sea_vertex_count >= 8000 and sea_shore_vertex_count >= 200)
	check.call("water materials registered (%d)" % water_mats.size(),
		water_mats.size() >= 2 and sea_mat != null
		and river_mat != null)
	rain_level = 1.0
	wind_time = 26.0
	_update_wind(0.0)
	var water_wind: Vector3 = sea_mat.get_shader_parameter("wind_vec")
	check.call("wind+rain fed to water (wind %.2f rain %.1f)"
		% [water_wind.length(),
			float(sea_mat.get_shader_parameter("rain_level"))],
		water_wind.length() > 0.5
		and float(sea_mat.get_shader_parameter("rain_level")) > 0.9)
	rain_level = saved_rain
	_update_wind(0.0)
	var wave_max_calm := 0.0
	var wave_max_gale := 0.0
	var wave_max_shore := 0.0
	for i in 120:
		var t := float(i) * 0.11
		wind_strength = 0.3
		wave_max_calm = maxf(wave_max_calm,
			absf(_wave_height_at(Vector2(60, 40), t, 0.0)))
		wind_strength = 2.0
		wave_max_gale = maxf(wave_max_gale,
			absf(_wave_height_at(Vector2(60, 40), t, 0.0)))
		wave_max_shore = maxf(wave_max_shore,
			absf(_wave_height_at(Vector2(60, 40), t, 0.95)))
	_update_wind(0.0)
	check.call("waves grow with wind, flatten at shore (%.3f/%.3f/%.3f)"
		% [wave_max_calm, wave_max_gale, wave_max_shore],
		wave_max_gale > wave_max_calm * 1.8
		and wave_max_shore < wave_max_gale * 0.45)
	var lap_max := 0.0
	var lap_min := 1e9
	for i in 120:
		var lap := _shore_lap_at(Vector2(60, 40), float(i) * 0.13, 0.9)
		lap_max = maxf(lap_max, lap)
		lap_min = minf(lap_min, lap)
	check.call("waterline laps and retreats (%.2f..%.2f m)"
		% [lap_min, lap_max],
		lap_max > 0.4 and lap_min < 0.08
		and _shore_lap_at(Vector2(60, 40), 1.0, 0.0) == 0.0)
	# v0.139 wet ground: puddle hollows baked from the real
	# terrain, wetness soaks in rain, lingers after, then dries
	var puddle_sites := 0
	var best_puddle := 0.0
	var best_puddle_at := Vector2.ZERO
	for iz in range(0, GRID + 1, 8):
		for ix in range(0, GRID + 1, 8):
			var ph := heights[iz * (GRID + 1) + ix]
			var pf := _puddle_factor_at(ix, iz)
			if pf > 0.45:
				puddle_sites += 1
			var px := (float(ix) / GRID - 0.5) * WORLD
			var pz := (float(iz) / GRID - 0.5) * WORLD
			if Vector2(px, pz).distance_to(Vector2(0, 27)) < 34.0 \
					and pf > best_puddle:
				best_puddle = pf
				best_puddle_at = Vector2(px, pz)
	check.call("puddle hollows baked (%d sites, best %.2f at %.0f,%.0f)"
		% [puddle_sites, best_puddle, best_puddle_at.x,
		best_puddle_at.y],
		puddle_sites >= 40 and best_puddle > 0.6)
	var saved_wet := ground_wetness
	var saved_timer := weather_timer
	weather_timer = 999.0
	lightning_timer = 999.0
	raining = true
	rain_level = 1.0
	ground_wetness = 0.0
	_update_weather(12.0)
	var soaked := ground_wetness
	raining = false
	rain_level = 0.0
	_update_weather(12.0)
	var lingered := ground_wetness
	_update_weather(400.0)
	check.call("ground soaks, lingers, dries (%.2f -> %.2f -> %.2f)"
		% [soaked, lingered, ground_wetness],
		soaked > 0.45 and lingered > soaked - 0.25
		and lingered > 0.2 and ground_wetness < 0.05)
	ground_wetness = saved_wet
	rain_level = saved_rain
	weather_timer = saved_timer
	_update_weather(0.0)
	check.call("wetness fed to terrain shader (%.2f)"
		% float(terrain_mat.get_shader_parameter("wetness")),
		absf(float(terrain_mat.get_shader_parameter("wetness"))
		- ground_wetness) < 0.01)
	check.call("treasure chests placed (%d)" % chest_count, chest_count == 8)
	check.call("trees planted (%d)" % tree_count, tree_count >= 40)
	check.call("terrain fine grid 0.125m chunked (%d verts, %d chunks)"
		% [terrain_vertex_count, terrain_chunks.size()],
		terrain_vertex_count == (GRID + 1) * (GRID + 1)
		and terrain_chunks.size() == CHUNKS * CHUNKS
		and absf(WORLD / GRID - 0.125) < 0.001)
	check.call("pre-placed torches lit (%d)" % placed_torches.size(), placed_torches.size() >= 10)
	# v0.105 torch lighting: strong real point light, wall mount clears
	# the wall, far lights sleep so the per-object cap keeps near ones
	var wall_torch_at := placed_torches.size()
	_torch_at(Vector3(13.0, UNDER_Y + 1.7, 23.55), Vector3(0, 0, 1))
	var wt: Dictionary = placed_torches[wall_torch_at]
	var wt_flame: MeshInstance3D = wt["flame"]
	var wt_light: OmniLight3D = wt["light"]
	check.call("wall torch flame clears wall (z %.2f)" % wt_flame.global_position.z,
		wt_flame.global_position.z > 23.55 + 0.35)
	check.call("torch light strong (energy %.1f range %.0f)" % [
		wt_light.light_energy, wt_light.omni_range],
		wt_light.light_energy >= 2.4 and wt_light.omni_range >= 10.0
		and not wt_light.shadow_enabled)
	player.position = Vector3(13.0, UNDER_Y + 0.2, 26.4)
	_update_torch_lights(true)
	check.call("near torch light enabled", wt_light.visible)
	player.position = Vector3(60.0, 6.0, -60.0)
	_update_torch_lights(true)
	check.call("far torch light sleeps (cap room for near)", not wt_light.visible)
	check.call("lights-per-object cap raised (%d)" % int(
		ProjectSettings.get_setting(
			"rendering/limits/opengl/max_lights_per_object", 8)),
		int(ProjectSettings.get_setting(
			"rendering/limits/opengl/max_lights_per_object", 8)) >= 16)
	check.call("darkness surface=0", darkness_at(4.0) == 0.0)
	check.call("darkness graded by depth", darkness_at(-3.0) > 0.2 and darkness_at(-3.0) < 0.8)
	check.call("darkness deep=1", darkness_at(UNDER_Y) == 1.0)
	check.call("day factor noon=1", day_factor(12.0) > 0.99)
	check.call("day factor midnight=0", day_factor(0.0) < 0.01)
	check.call("dawn/dusk graded", day_factor(6.0) > 0.2 and day_factor(6.0) < 0.8
		and day_factor(18.0) > 0.2 and day_factor(18.0) < 0.8)
	day_hour = 21.5
	_update_daynight(0.0)
	check.call("night stars visible", star_mat.albedo_color.a > 0.8 and moon.visible)
	day_hour = 9.0
	_update_daynight(0.0)
	check.call("morning stars hidden", star_mat.albedo_color.a < 0.05)
	check.call("magma rect inside cavern", MAGMA_RECT.has_point(Vector2(-10, 33)))
	# v0.110: no pre-dug shaft/stairs; former site is dry ground above
	# sea level, so no water pools there. Cave is found by digging.
	check.call("no shaft funnel: former site is dry land (h=%.1f)" % height_at(SHAFT_POS.x, SHAFT_POS.y),
		height_at(SHAFT_POS.x, SHAFT_POS.y) > SEA_Y + 0.5)
	check.call("cave ceilings registered (%d)" % cave_ceilings.size(),
		cave_ceilings.size() >= 5)
	var cavern_c: Dictionary = {}
	for c in cave_ceilings:
		if absf(float(c["ceil_y"]) + 7.0) < 0.01:
			cavern_c = c
	check.call("cavern ceiling solid before digging", not cavern_c.is_empty() and not cavern_c["opened"])
	_carve_disc(-8.0, 26.0, -8.5, 1.6)  # dig down through the surface
	check.call("digging down breaks into the cave", _check_cave_breakthrough(Vector3(-8, -8, 26)) and cavern_c["opened"])
	# v0.111 rope ladder dropped into the dug hole, climbable back out
	check.call("rope ladder dropped (%d)" % cave_ropes.size(), cave_ropes.size() >= 1)
	if not cave_ropes.is_empty():
		var rp0: Vector3 = cave_ropes[0]["pos"]
		player.position = Vector3(rp0.x, UNDER_Y + 0.3, rp0.z)
		check.call("rope reachable from cave floor", not _near_cave_rope().is_empty())
		check.call("climb up/down/hang speeds", _climb_velocity(true, false) > 3.0 and _climb_velocity(false, true) < -2.9 and _climb_velocity(false, false) == 0.0)
		check.call("rope top reaches the rim (%.1f)" % rp0.y, rp0.y > 0.0)
	# underwater: real state with oxygen + fog
	player.position = Vector3(78.0, -2.2, 0.0)
	oxygen = 100.0
	_update_underwater(2.0)
	check.call("eye underwater in the sea, oxygen drains (%.0f)" % oxygen,
		eye_underwater and oxygen < 96.0)
	_update_darkness(1.0)
	check.call("underwater fog on, teal", world_env.fog_enabled and world_env.fog_density > 0.03)
	player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
	_update_underwater(2.0)
	_update_darkness(1.0)
	check.call("surfacing refills oxygen, fog off", not eye_underwater and oxygen > 99.0 and not world_env.fog_enabled)
	# placing a torch consumes one and adds a real light
	player.position = Vector3(-8, UNDER_Y + 0.2, 26)
	yaw = PI / 2.0
	var before_torches := torches
	var before_lights := placed_torches.size()
	place_torch()
	check.call("place_torch consumes and lights",
		torches == before_torches - 1 and placed_torches.size() == before_lights + 1)
	# mining a diamond ore pays out its value
	money = 0
	_explode(Vector3(-51.1, UNDER_Y + 1.2, 21.5), 1.6)
	await get_tree().physics_frame
	check.call("diamond ore pays >=5000 (got %d)" % money, money >= 5000)
	# headlamp is a mid-game purchase, then toggles
	money = 20000
	_toggle_headlamp()
	check.call("headlamp bought for 15000 and on",
		has_headlamp and headlamp_on and money == 5000 and headlamp.visible)
	_toggle_headlamp()
	check.call("headlamp toggles off", not headlamp_on and not headlamp.visible)
	# underground smash must not deform the surface heightfield
	var h_before := height_at(-39, 26)
	_explode(Vector3(-39, UNDER_Y + 2.0, 26), 3.0)
	check.call("underground smash leaves surface intact", height_at(-39, 26) == h_before)
	# spoon scoop (v0.072 emergency fix): one dig is a small smooth
	# ellipse, long axis along facing (yaw 0 = -z), ~10 cm deep, and
	# the ground 0.3 m to the side is untouched (not a 1.9 m crater)
	var spoon_h := height_at(0, 27)
	var side_h := height_at(0.3, 27)
	var along_h := height_at(0, 26.7)
	var far_h := height_at(0, 26.4)
	_explode(Vector3(0, spoon_h, 27), 0.55, 1, 0, 0.0)
	var spoon_depth := spoon_h - height_at(0, 27)
	check.call("spoon scoops small ellipse (depth %.3fm)" % spoon_depth,
		spoon_depth > 0.06 and spoon_depth < 0.14)
	check.call("spoon ellipse long axis along facing (along %.3fm side %.3fm)"
		% [along_h - height_at(0, 26.7), side_h - height_at(0.3, 27)],
		along_h - height_at(0, 26.7) > 0.003
		and absf(side_h - height_at(0.3, 27)) < 0.002
		and absf(far_h - height_at(0, 26.4)) < 0.002)
	# rim is a smooth curve: heights rise monotonically from centre
	# to rim with no single straight-cut step
	var rim_ok := true
	var prev := height_at(0, 27)
	for k in range(1, 5):
		var hh := height_at(0, 27.0 - float(k) * 0.09)
		if hh < prev - 0.001 or hh - prev > 0.055:
			rim_ok = false
		prev = hh
	check.call("spoon rim curves smoothly, no straight cut", rim_ok)
	# each tool digs its own size: scoop wider/deeper than spoon,
	# hammer round and deeper still
	var scoop_h := height_at(3, 27)
	_explode(Vector3(3, scoop_h, 27), 1.0, 2, 1, 0.0)
	var hammer_h := height_at(6, 27)
	var hammer_edge_h := height_at(6.7, 27)
	_explode(Vector3(6, hammer_h, 27), 2.4, 4, 3, 0.0)
	check.call("scoop and hammer dig bigger than spoon (scoop %.2fm hammer %.2fm edge %.2fm)"
		% [scoop_h - height_at(3, 27), hammer_h - height_at(6, 27),
			hammer_edge_h - height_at(6.7, 27)],
		scoop_h - height_at(3, 27) > spoon_depth + 0.04
		and hammer_h - height_at(6, 27) > scoop_h - height_at(3, 27)
		and height_at(6.7, 27) < hammer_edge_h - 0.02)
	# river: channel carved below water, dry inland stays dry and high
	var rmid: Vector3 = river_point_at(river_length() * 0.55)["pos"]
	check.call("river bed below water surface",
		height_at(rmid.x, rmid.z) < rmid.y - 0.4)
	check.call("river flows downhill to the sea",
		RIVER_Y[0] > RIVER_Y[4] and RIVER_Y[4] > RIVER_Y[9]
		and absf(RIVER_Y[9] - SEA_Y) < 0.1)
	check.call("waterfall drop is steep", RIVER_Y[1] - RIVER_Y[2] >= 2.5)
	check.call("dam built (%d blocks)" % dam_total, dam_total >= 20)
	check.call("foam streaks placed (%d)" % foam_s.size(), foam_s.size() >= 100)
	var foam_before: float = foam_s[0]
	_update_foam(1.0)
	check.call("foam travels downstream", foam_s[0] != foam_before)
	var dry := river_info(Vector2(0, 27))
	check.call("spawn is dry land away from river", dry["dist"] > 20.0)
	check.call("hud/help/debug wrap inside portrait width",
		hud_label.autowrap_mode != TextServer.AUTOWRAP_OFF
		and help_label.autowrap_mode != TextServer.AUTOWRAP_OFF
		and debug_label.autowrap_mode != TextServer.AUTOWRAP_OFF
		and help_label.anchor_right == 1.0 and debug_label.anchor_right == 1.0)
	check.call("spoon viewmodel compact with hollow bowl",
		tool_view != null and tool_view.scale.x < 0.7
		and tool_view.get_child_count() >= 3)
	# v0.145: seven distinct tool shapes, only the equipped shows
	var shapes_ok := tool_views.size() == TOOLS.size()
	var part_counts := {}
	for i in tool_views.size():
		var c: int = (tool_views[i] as Node3D).get_child_count()
		part_counts[c] = true
		if c < 3:
			shapes_ok = false
	var saved_lvl := tool_level
	tool_level = 3
	_sync_tool_view()
	var hammer_only: bool = (tool_views[3] as Node3D).visible \
		and not (tool_views[0] as Node3D).visible
	tool_level = saved_lvl
	_sync_tool_view()
	check.call("seven distinct tool viewmodels (%d part-counts)"
		% part_counts.size(),
		shapes_ok and part_counts.size() >= 5 and hammer_only)
	# v0.144 tool weight: heavier tools wind up longer, land later,
	# recover slower and kick harder; pose hauls back before impact
	check.call("hammer lands later than spoon (%.2fs vs %.2fs)"
		% [_swing_impact_time(3), _swing_impact_time(0)],
		_swing_impact_time(3) > _swing_impact_time(0) + 0.12
		and _swing_total(6) > _swing_total(3)
		and _swing_total(3) > _swing_total(0))
	check.call("swing pose winds back then strikes (%.2f -> %.2f)"
		% [_swing_pose(3, 0.18), _swing_pose(3, _swing_impact_time(3))],
		_swing_pose(3, 0.18) < -0.25
		and _swing_pose(3, _swing_impact_time(3)) > 0.95
		and absf(_swing_pose(3, _swing_total(3))) < 0.25)
	check.call("recoil grows with mass (%.2f/%.2f/%.2f)"
		% [float(_swing_spec(0)["recoil"]),
		float(_swing_spec(3)["recoil"]),
		float(_swing_spec(6)["recoil"])],
		float(_swing_spec(6)["recoil"]) > float(_swing_spec(3)["recoil"])
		and float(_swing_spec(3)["recoil"])
		> float(_swing_spec(0)["recoil"]) * 3.0)
	check.call("diggable rock face placed (%d)" % diggable_rock_count,
		diggable_rock_count == 45)
	var rock_destroyed_before := destroyed
	_explode(Vector3(-11, UNDER_Y + 1.5, 16.0), 0.55, 1)  # spoon
	await get_tree().physics_frame
	check.call("spoon cannot break underground rock",
		destroyed == rock_destroyed_before)
	var rock_money_before := money
	_explode(Vector3(-11, UNDER_Y + 1.5, 16.0), 1.6, 3)  # iron shovel
	await get_tree().physics_frame
	check.call("iron shovel digs through rock face",
		destroyed > rock_destroyed_before and money > rock_money_before)
	var hard_before := destroyed
	_explode(Vector3(-12.5, UNDER_Y + 1.5, 8.0), 1.0, 3)  # iron shovel
	await get_tree().physics_frame
	check.call("iron shovel cannot break hard rock face",
		destroyed == hard_before)
	var hard_money_before := money
	_explode(Vector3(-12.5, UNDER_Y + 1.5, 8.0), 1.0, 4)  # hammer
	await get_tree().physics_frame
	check.call("hammer digs through hard rock face",
		destroyed > hard_before and money > hard_money_before)
	var vault_before := destroyed
	_explode(Vector3(-52.3, UNDER_Y + 1.5, 24.0), 0.7, 4)  # hammer
	await get_tree().physics_frame
	check.call("hammer cannot break treasury bedrock (%d->%d)" % [vault_before, destroyed],
		destroyed == vault_before)
	var vault_money_before := money
	_explode(Vector3(-52.3, UNDER_Y + 1.5, 24.0), 0.7, 6)  # dynamite
	await get_tree().physics_frame
	check.call("dynamite digs through treasury bedrock",
		destroyed > vault_before and money > vault_money_before)
	# bulldozer: too expensive at first, then bought and ridden with F logic
	player.position = dozer.position + Vector3(2.0, 0.5, 2.0)
	money = DOZER_COST - 1
	_toggle_dozer()
	check.call("bulldozer not bought when short of money",
		not dozer_owned and not riding_dozer and money == DOZER_COST - 1)
	money = DOZER_COST + 10000
	_toggle_dozer()
	check.call("bulldozer bought and ridden",
		dozer_owned and riding_dozer and money == 10000)
	var dozer_before := dozer.position
	_update_dozer(0.5, 1.0, 0.0)
	_update_dozer(0.5, 1.0, 0.0)
	check.call("bulldozer drives forward (%.1fm)" %
		dozer.position.distance_to(dozer_before),
		dozer.position.distance_to(dozer_before) > 1.0)
	# blade against a house wall breaks the actual wall blocks
	dozer_yaw = 0.0
	dozer.position = Vector3(-8.0, height_at(-8.0, -2.6) + 0.05, -2.6)
	var blade_before := destroyed
	_dozer_blade_hit()
	await get_tree().physics_frame
	check.call("bulldozer blade breaks house wall", destroyed > blade_before)
	# blade raise: no breaking while up, faster travel, tread prints left
	_toggle_blade()
	for i in 10:
		_update_dozer(0.1, 0.0, 0.0)
	check.call("blade raises (lift %.2f)" % blade_lift,
		not blade_down and blade_lift > 0.9 and dozer_blade.position.y > 1.4)
	var raised_before := destroyed
	dozer_speed = 5.0
	_update_dozer(0.05, 1.0, 0.0)
	check.call("raised blade breaks nothing", destroyed == raised_before)
	check.call("track marks left (%d)" % track_marks.size(),
		track_marks.size() >= 2)
	_toggle_blade()
	for i in 10:
		_update_dozer(0.1, 0.0, 0.0)
	check.call("blade lowers again", blade_down and blade_lift < 0.1)
	# fuel: driving burns it and puffs exhaust, empty tank kills engine
	fuel = 50.0
	_update_dozer(0.5, 1.0, 0.0)
	check.call("driving burns fuel (%.2fL)" % fuel, fuel < 50.0)
	check.call("exhaust puffs while driving (%d)" % exhaust_puffs.size(),
		exhaust_puffs.size() >= 1)
	fuel = 0.0
	dozer_speed = 0.0
	var dead_before := dozer.position
	for i in 4:
		_update_dozer(0.5, 1.0, 0.0)
	check.call("empty tank: engine dead, no drive",
		dozer.position.distance_to(dead_before) < 0.2)
	# refuel beside the pump: fuel up, money down; no money, no fuel
	dozer.position = Vector3(PUMP_POS.x - 3.0,
		height_at(PUMP_POS.x - 3.0, PUMP_POS.y) + 0.05, PUMP_POS.y)
	dozer_speed = 0.0
	fuel = 10.0
	money = 10000
	_update_dozer(1.0, 0.0, 0.0)
	check.call("refuel at pump fills and charges (%.0fL ¥%d)" % [fuel, money],
		fuel > 20.0 and money < 10000)
	fuel = 10.0
	money = 0
	_update_dozer(1.0, 0.0, 0.0)
	check.call("no money, no refuel", fuel == 10.0)
	_toggle_dozer()
	check.call("bulldozer dismounts", not riding_dozer)
	# jerrycan: buy at the station, carry, pour into an empty tank
	player.position = Vector3(PUMP_POS.x + 3.0,
		height_at(PUMP_POS.x + 3.0, PUMP_POS.y + 2.0) + 0.4, PUMP_POS.y + 2.0)
	money = 1000
	_use_jerrycan()
	check.call("jerrycan bought at station", carrying_can and money == 500)
	fuel = 0.0
	player.position = dozer.position + Vector3(2.0, 0.5, 0.0)
	_use_jerrycan()
	check.call("jerrycan pours 20L into dozer", not carrying_can and fuel == 20.0)
	money = 100
	player.position = Vector3(PUMP_POS.x, height_at(PUMP_POS.x, PUMP_POS.y) + 0.4, PUMP_POS.y)
	_use_jerrycan()
	check.call("jerrycan not bought when short of money",
		not carrying_can and money == 100)
	# pump fire: breaking a pump ignites it, and the fire spreads to
	# the jerrycans / other pump, which blow in turn
	var fires_before := fires_started
	var pump0: RigidBody3D = fuel_pumps[0]
	_explode(pump0.global_position, 1.2, 2)
	await get_tree().physics_frame
	check.call("broken pump catches fire", fires_started > fires_before and fires.size() >= 1)
	for i in 6:
		_update_fires(0.6)
		await get_tree().physics_frame
	check.call("fire spreads to cans or other pump (%d ignitions)" % fires_started,
		fires_started >= fires_before + 2)
	# fire spreads to wooden house walls and burns them through (v0.040)
	var wood_before := wood_burned
	_ignite(Vector3(-4.0, height_at(-4.0, 7.5) + 1.2, 7.5), 9.0, true)
	for i in 14:
		_update_fires(0.6)
		await get_tree().physics_frame
	check.call("fire spreads to wooden walls (%d burning)" % burning.size(),
		burning.size() > 0 or wood_burned > wood_before)
	for i in 10:
		_update_fires(0.6)
		await get_tree().physics_frame
	check.call("burning wood crumbles (%d burned)" % wood_burned,
		wood_burned > wood_before)
	# water puts fire out: no ignition in the sea
	var fires_before_sea := fires_started
	_ignite(Vector3(0.0, 0.4, 88.0), 9.0, true)
	check.call("no fire starts in the sea", fires_started == fires_before_sea)
	# rain (v0.041): soaked wood won't catch, surface fire dies fast,
	# river swells in its channel; underground fire is unaffected
	_set_rain(true)
	rain_level = 1.0
	_update_weather(0.01)
	check.call("rain swells river in channel", river_mi.position.y > 0.3)
	var rain_fires_before := fires_started
	_ignite(Vector3(-4.0, height_at(-4.0, 7.5) + 1.2, 7.5), 9.0, true)
	for i in 8:
		_update_fires(0.6)
		await get_tree().physics_frame
	check.call("rain kills surface fire fast (%d left)" % fires.size(),
		fires.size() == 0)
	_set_rain(false)
	rain_level = 0.0
	_update_weather(0.01)
	check.call("river back to normal after rain", river_mi.position.y < 0.05)
	# tree fire (v0.042): fire at a tree base takes the tree, foliage
	# burns away and a stump is left; rain-soaked trees do not catch
	var tree0: Dictionary = tree_records[0]
	_ignite((tree0["pos"] as Vector3) + Vector3(0, 1.0, 0), 9.0, true)
	for i in 8:
		_update_fires(0.6)
		await get_tree().physics_frame
	check.call("fire spreads to a tree (%d burning)" % burning_trees.size(),
		burning_trees.size() > 0 or trees_burned > 0)
	for i in 16:
		_update_fires(0.6)
		await get_tree().physics_frame
	check.call("tree burns down to a stump (%d)" % trees_burned,
		trees_burned >= 1 and int(tree0["state"]) == 2)
	_trigger_surge()
	check.call("dam break triggers flood", surge_time > 0.0 and surge_wave.visible)
	surge_time = 0.0
	surge_wave.visible = false
	# thunderstorm (v0.043): lightning sets a tree burning through
	# the rain, and a rainbow follows when the storm passes
	var tree1: Dictionary = {}
	for rec in tree_records:
		if int(rec["state"]) == 0:
			tree1 = rec
			break
	_set_rain(true)
	var strikes_before := lightning_count
	_strike_lightning(tree1["pos"])
	check.call("lightning strikes and tree catches in rain",
		lightning_count == strikes_before + 1 and int(tree1["state"]) == 1)
	for i in 4:
		_update_fires(0.6)
		await get_tree().physics_frame
	check.call("struck tree keeps burning in rain",
		int(tree1["state"]) != 0)
	day_hour = 9.0
	_set_rain(false)
	check.call("rainbow after the storm", rainbow_timer > 0.0)
	for i in 12:
		_update_weather(0.1)
	check.call("rainbow arc fades in", rainbow_alpha > 0.2 and rainbow_root.visible)
	# forest regeneration (v0.044): the stump from the tree-fire test
	# sprouts and grows back into a living tree; rain speeds it up
	check.call("stump queued for regrowth", regrowing_trees.size() >= 1)
	for i in 30:
		_update_regrowing(5.0)
	check.call("stump regrows into a tree (%d)" % trees_regrown,
		trees_regrown >= 1 and int(tree0["state"]) == 0)
	# bucket & bounded water (v0.046): volume is conserved exactly
	check.call("village pond placed (%d pools)" % pools.size(), pools.size() >= 1)
	var pond: Dictionary = pools[0]
	var pond_vol0 := float(pond["volume"])
	var pond_depth0 := _pool_depth(pond)
	bucket_litres = 0.0
	_use_bucket_at(Vector3(POND_POS.x, _pool_surface_y(pond), POND_POS.y))
	check.call("scooping pond fills bucket 50L", bucket_litres == BUCKET_MAX)
	check.call("pond volume drops by exactly the bucket",
		absf(float(pond["volume"]) - (pond_vol0 - BUCKET_MAX)) < 0.01
		and _pool_depth(pond) < pond_depth0)
	var dry_spot := Vector3(4.0, height_at(4.0, 34.0), 34.0)
	var pools_before := pools.size()
	_use_bucket_at(dry_spot)
	check.call("pouring on dry ground makes a pool that holds the water",
		bucket_litres == 0.0 and pools.size() == pools_before + 1
		and absf(float(pools[pools.size() - 1]["volume"]) - BUCKET_MAX) < 0.01
		and _pool_depth(pools[pools.size() - 1]) > 0.005)
	_use_bucket_at(Vector3(dry_spot.x, _pool_surface_y(pools[pools.size() - 1]), dry_spot.z))
	check.call("scooping the puddle back empties it",
		bucket_litres == BUCKET_MAX
		and float(pools[pools.size() - 1]["volume"]) < 0.5)
	bucket_litres = 0.0
	var sea_spot := Vector3(0.0, SEA_Y, 78.0)
	_use_bucket_at(sea_spot)
	check.call("scooping the sea fills without draining a pool",
		bucket_litres == BUCKET_MAX
		and absf(float(pond["volume"]) - (pond_vol0 - BUCKET_MAX)) < 0.01)
	bucket_litres = 0.0
	# portable pump (v0.047): buy at the pond, drain it into a new pool
	player.position = Vector3(POND_POS.x + 2.6, height_at(POND_POS.x + 2.6, POND_POS.y - 1.6) + 1.0, POND_POS.y - 1.6)
	money = PUMP_COST - 1
	_use_pump_at(Vector3(POND_POS.x, _pool_surface_y(pond), POND_POS.y))
	check.call("pump not bought when short of money", not pump_owned)
	money = PUMP_COST + 2000
	_use_pump_at(Vector3(POND_POS.x, _pool_surface_y(pond), POND_POS.y))
	check.call("pump bought beside the pond", pump_owned and money == 2000)
	var pond_before_pump := float(pond["volume"])
	_use_pump_at(Vector3(POND_POS.x, _pool_surface_y(pond), POND_POS.y))
	check.call("pump intake set on the pond", pump_state == 1)
	var pump_dry := Vector3(2.0, height_at(2.0, 34.0), 34.0)
	var pools_before_pump := pools.size()
	_use_pump_at(pump_dry)
	# outlet near the emptied puddle refills that basin instead of
	# spawning a second overlapping pool (v0.049)
	check.call("pump running into a pool basin", pump_state == 2
		and not pump_dest.is_empty())
	_update_pump(1.0)
	var pumped_pool: Dictionary = pools[pools.size() - 1]
	check.call("one second moves exactly 400L pond to pool",
		absf(float(pond["volume"]) - (pond_before_pump - PUMP_RATE)) < 0.01
		and absf(float(pumped_pool["volume"]) - PUMP_RATE) < 0.01
		and absf(pump_moved - PUMP_RATE) < 0.01)
	_use_pump_at(pump_dry)
	check.call("pump stops on P", pump_state == 0)
	# sea intake is unbounded: the pool gains, the pond is untouched
	var pond_before_sea := float(pond["volume"])
	_use_pump_at(sea_spot)
	_use_pump_at(Vector3(pump_dry.x, _pool_surface_y(pumped_pool), pump_dry.z))
	_update_pump(0.5)
	check.call("sea intake fills pool without draining pond",
		absf(float(pumped_pool["volume"]) - (PUMP_RATE + PUMP_RATE * 0.5)) < 0.01
		and absf(float(pond["volume"]) - pond_before_sea) < 0.01)
	_use_pump_at(pump_dry)
	# dousing (v0.049): a bucket poured on flames, then pump discharge
	var douse_spot := Vector3(8.0, height_at(8.0, 34.0) + 0.6, 34.0)
	_ignite(douse_spot, 9.0, true)
	var doused_before := fires_doused
	bucket_litres = BUCKET_MAX
	_use_bucket_at(douse_spot)
	check.call("bucket of water puts the fire out",
		bucket_litres == 0.0 and fires_doused > doused_before
		and steam_puffs.size() > 0)
	_ignite(douse_spot, 9.0, true)
	doused_before = fires_doused
	_use_pump_at(Vector3(POND_POS.x, _pool_surface_y(pond), POND_POS.y))
	_use_pump_at(douse_spot)
	_update_pump(0.5)
	check.call("pump discharge puts the fire out",
		fires_doused > doused_before and pump_state == 2)
	_use_pump_at(douse_spot)
	# underground lake (v0.049): bounded like the pond, treasure on bed
	var lake_pool: Dictionary = {}
	for pool in pools:
		if pool["name"] == "地下湖":
			lake_pool = pool
	check.call("underground lake is a bounded pool (%dL)" % int(lake_pool.get("volume", 0)),
		not lake_pool.is_empty() and float(lake_pool["volume"]) > 5000.0)
	var lake_vol0 := float(lake_pool["volume"])
	bucket_litres = 0.0
	_use_bucket_at(Vector3(2.2, _pool_surface_y(lake_pool), 20.0))
	check.call("scooping the lake drops only the lake",
		bucket_litres == BUCKET_MAX
		and absf(float(lake_pool["volume"]) - (lake_vol0 - BUCKET_MAX)) < 0.01)
	bucket_litres = 0.0
	# standing on the surface above the lake must not scoop it through rock
	player.position = Vector3(2.2, height_at(2.2, 20.0) + 1.0, 20.0)
	_use_bucket_at(Vector3(2.2, height_at(2.2, 20.0), 20.0))
	check.call("surface above lake cannot scoop it",
		absf(float(lake_pool["volume"]) - (lake_vol0 - BUCKET_MAX)) < 0.01)
	bucket_litres = 0.0
	# pump can drain it dry, and pouring back refills the same basin
	player.position = Vector3(2.2, UNDER_Y + 1.0, 23.5)
	_use_pump_at(Vector3(2.2, _pool_surface_y(lake_pool), 20.0))
	_use_pump_at(Vector3(-3.0, UNDER_Y, 20.0))
	for i in 40:
		_update_pump(1.0)
	check.call("pump drains the lake dry for its treasure",
		float(lake_pool["volume"]) < 0.5)
	_use_pump_at(Vector3(-3.0, UNDER_Y, 20.0))
	bucket_litres = BUCKET_MAX
	_use_bucket_at(Vector3(2.2, UNDER_Y + 0.1, 20.0))
	check.call("pouring into the dry basin refills the same lake",
		bucket_litres == 0.0
		and absf(float(lake_pool["volume"]) - BUCKET_MAX) < 0.01)
	# dam lake (v0.050): bounded volume behind the dam; draining it
	# weakens the break, overfilling strengthens it
	check.call("dam lake is a bounded pool (%dL)" % int(dam_lake.get("volume", 0)),
		not dam_lake.is_empty() and _dam_lake_full() > 15000.0)
	_pool_add(dam_lake, _dam_lake_full() - float(dam_lake["volume"]))
	var dam_center: Vector2 = dam_lake["center"]
	var dam_vol0 := float(dam_lake["volume"])
	bucket_litres = 0.0
	_use_bucket_at(Vector3(dam_center.x, _pool_surface_y(dam_lake), dam_center.y))
	check.call("scooping the dam lake drops only the lake",
		bucket_litres == BUCKET_MAX
		and absf(float(dam_lake["volume"]) - (dam_vol0 - BUCKET_MAX)) < 0.01
		and dam_lake_mi.position.y < 0.0)
	bucket_litres = 0.0
	var dam_before_pump := float(dam_lake["volume"])
	if pump_state != 0:  # earlier lake test left it set up
		_stop_pump("test reset")
	_use_pump_at(Vector3(dam_center.x, _pool_surface_y(dam_lake), dam_center.y))
	_use_pump_at(Vector3(dam_center.x + 14.0,
		height_at(dam_center.x + 14.0, dam_center.y), dam_center.y))
	_update_pump(1.0)
	check.call("pump drains dam lake 400L in a second (state%d vol%d want%d src%s dst%s)" % [
		pump_state, int(dam_lake["volume"]), int(dam_before_pump - PUMP_RATE),
		str(pump_source.get("name", "-")), str(pump_dest.get("name", "-"))],
		absf(float(dam_lake["volume"]) - (dam_before_pump - PUMP_RATE)) < 0.01)
	_use_pump_at(Vector3(dam_center.x + 14.0, 0.0, dam_center.y))
	_pool_take(dam_lake, float(dam_lake["volume"]))
	surge_time = 0.0
	_trigger_surge()
	check.call("breaking an empty dam makes no flood",
		surge_time == 0.0 and not surge_wave.visible)
	_pool_add(dam_lake, _dam_lake_full() * 1.6)
	var dam_over := float(dam_lake["volume"])
	_trigger_surge()
	check.call("overfilled dam breaks harder and empties",
		surge_time > 7.0 and float(dam_lake["volume"]) < dam_over * 0.2)
	surge_time = 0.0
	surge_wave.visible = false
	_pool_add(dam_lake, _dam_lake_full() - float(dam_lake["volume"]))
	# dam-lake bed treasure (v0.052): draining exposes chest + stranded
	# fish, refilling submerges them again
	check.call("sunken chest waits on the dam lake bed",
		is_instance_valid(dam_chest) and dam_bed_fish.size() == 3
		and not dam_bed_exposed)
	_pool_take(dam_lake, float(dam_lake["volume"]) * 0.9)
	check.call("drained dam lake strands fish on the bed",
		dam_bed_exposed
		and (dam_bed_fish[0]["root"] as Node3D).visible)
	_update_river_world(0.2)
	check.call("stranded fish flop on the exposed bed",
		absf((dam_bed_fish[0]["root"] as Node3D).rotation.z) > 0.01)
	# fish rescue (v0.053): empty bucket cannot, full bucket scoops a
	# stranded fish alive, pouring into the pond releases it swimming
	bucket_litres = 0.0
	var fish_spot: Vector3 = (dam_bed_fish[0]["root"] as Node3D).position
	_use_bucket_at(fish_spot)
	check.call("empty bucket cannot rescue a fish",
		not bucket_fish and dam_bed_fish.size() == 3)
	bucket_litres = BUCKET_MAX
	_use_bucket_at(fish_spot)
	check.call("full bucket scoops the stranded fish",
		bucket_fish and dam_bed_fish.size() == 2)
	var swim_before := fish.size()
	_use_bucket_at(Vector3(POND_POS.x, _pool_surface_y(pools[0]), POND_POS.y))
	check.call("pouring into the pond releases the fish swimming",
		not bucket_fish and bucket_litres == 0.0
		and fish.size() == swim_before + 1 and fish_rescued == 1)
	_pool_add(dam_lake, _dam_lake_full() - float(dam_lake["volume"]))
	check.call("refilled dam lake hides the bed again",
		not dam_bed_exposed
		and not (dam_bed_fish[0]["root"] as Node3D).visible)
	# villagers rebuild (v0.045): breaking house wall queues the parts,
	# builders walk over, hammer, and the real blocks stand again
	check.call("three villagers in the village", villagers.size() == 3)
	var queue_before := rebuild_queue.size()
	var gy14 := height_at(14.0, 3.5)
	_explode(Vector3(14.0, gy14 + 1.3, 3.5), 0.9, 2)
	await get_tree().physics_frame
	check.call("broken house parts queued for rebuild (%d)" % rebuild_queue.size(),
		rebuild_queue.size() > queue_before)
	for entry in rebuild_queue:
		entry["wait"] = 0.0
	var rebuilt_before := blocks_rebuilt
	for v in villagers:
		v["flee"] = 0.0
		if not rebuild_queue.is_empty():
			var ep: Vector3 = rebuild_queue[0]["pos"]
			(v["node"] as Node3D).position = Vector3(ep.x, height_at(ep.x, ep.z + 1.2), ep.z + 1.2)
	for i in 40:
		_update_villagers(0.5)
	check.call("villagers rebuilt house parts (%d)" % blocks_rebuilt,
		blocks_rebuilt > rebuilt_before)
	# villagers rebuild dam + gas station too (v0.052): break a dam
	# timber and a fuel pump, builders restore both with their roles
	# the pump fire may already have taken both pumps (v0.072 shape
	# queries find them reliably); keep one pump rebuild entry so
	# the villagers still have a pump to restore in this test
	var saved_pump_entry := {}
	for entry in rebuild_queue:
		if String(entry.get("kind", "")) == "pump":
			saved_pump_entry = entry
			break
	rebuild_queue.clear()
	if not saved_pump_entry.is_empty():
		rebuild_queue.append(saved_pump_entry)
	for v in villagers:
		v["target"] = {}
	var dam_rp3 := river_point_at(river_info(Vector2(-42, 13))["s"])
	var dam_pos3: Vector3 = dam_rp3["pos"]
	var dam_broken_before := dam_broken
	_explode(dam_pos3 + Vector3(0, -0.35, 0), 0.55, 2)
	await get_tree().physics_frame
	check.call("broken dam timber queued for rebuild",
		dam_broken > dam_broken_before and rebuild_queue.size() > 0)
	var pump_dead: RigidBody3D = null
	for fp in fuel_pumps:
		if is_instance_valid(fp):
			pump_dead = fp
			break
	var pump_pos3 := Vector3(PUMP_POS.x - 1.6,
		height_at(PUMP_POS.x, PUMP_POS.y) + 0.85, PUMP_POS.y)
	if pump_dead:
		pump_pos3 = pump_dead.global_position
		_explode(pump_pos3, 0.8, 2)
		await get_tree().physics_frame
	elif not saved_pump_entry.is_empty():
		pump_pos3 = saved_pump_entry["pos"]
	check.call("broken fuel pump queued for rebuild (valid %s queue %d kinds %s)"
		% [is_instance_valid(pump_dead), rebuild_queue.size(),
			str(rebuild_queue.map(func(e): return String(e.get("kind", "?"))))],
		not is_instance_valid(pump_dead)
		and (rebuild_queue.any(func(e): return String(e.get("kind", "")) == "pump")
			or villagers.any(func(v): return String((v["target"] as Dictionary).get("kind", "")) == "pump")))
	for entry in rebuild_queue:
		entry["wait"] = 0.0
	for v in villagers:
		v["flee"] = 0.0
	for i in 400:
		if rebuild_queue.is_empty() and villagers.all(func(v): return (v["target"] as Dictionary).is_empty()):
			break
		# teleport builders to their targets: walking to the dam is
		# gameplay, not what this test measures
		for v in villagers:
			var tg: Dictionary = v["target"]
			if not tg.is_empty():
				var st4: Vector3 = v["stand"]
				(v["node"] as Node3D).position = Vector3(st4.x, height_at(st4.x, st4.z), st4.z)
		_update_villagers(0.5)
	check.call("villagers rebuilt the dam timber (broken %d)" % dam_broken,
		dam_broken == dam_broken_before)
	check.call("villagers rebuilt a working fuel pump",
		_pump_alive() and fuel_pumps.any(func(p): return is_instance_valid(p) and p.global_position.distance_to(pump_pos3) < 0.6))
	# channel flow (v0.054): carve a channel out of the pond and
	# real litres move into the dug ground, volume conserved
	var pond_target := PI * 1.35 * 1.35 * 0.5 * 1000.0
	if float(pools[0]["volume"]) < pond_target:
		_pool_add(pools[0], pond_target - float(pools[0]["volume"]))
	var total_before := 0.0
	for pool in pools:
		total_before += float(pool["volume"])
	var pond_before := float(pools[0]["volume"])
	# v0.059: a fish living in the pond and a fire beside the dug
	# outlet: the arriving channel water must douse the fire and
	# the fish must swim down into the new pool
	bucket_fish = true
	_release_bucket_fish(Vector3(POND_POS.x, _pool_surface_y(pools[0]),
		POND_POS.y), _pool_surface_y(pools[0]))
	raining = false
	_ignite(Vector3(POND_POS.x + 3.8,
		height_at(POND_POS.x + 3.8, POND_POS.y) + 0.5, POND_POS.y), 9.0, false)
	var channel_doused_before := channel_doused
	var fish_migrated_before := fish_migrated
	_dev_carve_channel()
	for i in 8:
		_update_channel_flow(0.5)
	var total_after := 0.0
	for pool in pools:
		total_after += float(pool["volume"])
	check.call("dug channel drains the pond (%.0fL flowed)" % channel_flow_total,
		channel_flow_total > 50.0 and float(pools[0]["volume"]) < pond_before - 50.0)
	check.call("channel flow conserves volume",
		absf(total_after - total_before) < 1.0)
	check.call("channel water douses fire at the outlet",
		channel_doused > channel_doused_before)
	check.call("fish swims down the channel into the new pool",
		fish_migrated > fish_migrated_before)
	check.call("channel water pools in the dug ground",
		pools.any(func(pl): return pl["name"] == "水路のため水" and float(pl["volume"]) > 50.0))
	# dam-lake channel (v0.055): dig through the lake bank and the
	# lake itself drains into the dug ground, volume conserved
	dam_lake["volume"] = _dam_lake_full()
	_refresh_pool(dam_lake)
	var dam_before := float(dam_lake["volume"])
	var flow_before := channel_flow_total
	total_before = 0.0
	for pool in pools:
		total_before += float(pool["volume"])
	_dev_carve_dam_channel()
	for i in 8:
		_update_channel_flow(0.5)
	total_after = 0.0
	for pool in pools:
		total_after += float(pool["volume"])
	check.call("dug channel drains the dam lake (%.0fL flowed)" \
			% (channel_flow_total - flow_before),
		float(dam_lake["volume"]) < dam_before - 100.0)
	check.call("dam channel flow conserves volume",
		absf(total_after - total_before) < 1.0)
	# river diversion (v0.056): dig through the flowing river's bank
	# and real litres run into the dug ground; the river is unbounded
	# so total pool volume grows by exactly the diverted amount
	var divert_before := river_divert_total
	total_before = 0.0
	for pool in pools:
		total_before += float(pool["volume"])
	_dev_carve_river_channel()
	for i in 8:
		_update_channel_flow(0.5)
	total_after = 0.0
	for pool in pools:
		total_after += float(pool["volume"])
	check.call("dug channel diverts the river (%.0fL flowed)" \
			% (river_divert_total - divert_before),
		river_divert_total - divert_before > 100.0)
	check.call("diverted litres arrive in dug ground",
		absf((total_after - total_before)
			- (river_divert_total - divert_before)) < 1.0)
	# rubble bag (v0.057): fracture pieces are sucked into the plastic
	# bag, sold at the yard, and an empty bag buys the next size up
	bag_level = 0
	_clear_bag()
	market_phase = 0.0
	rubble_collected = 0
	player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
	yaw = 0.0
	var rubble_block := _block(player.position + Vector3(0, 1.0, -2.0),
		Vector3(1.2, 1.0, 0.6), Color(0.85, 0.78, 0.66))
	_fracture_block(rubble_block, rubble_block.position, 8.0)
	rubble_block.queue_free()
	var loose := []
	for piece in fragments:
		if is_instance_valid(piece) and piece.has_meta("rubble_kg"):
			piece.set_meta("rubble_born_frame", 0)
			loose.append(piece)
	check.call("fracture pieces are rubble (%d pieces)" % loose.size(),
		loose.size() >= 6)
	# a piece inside suction range gets pulled toward the bag mouth
	var pulled: RigidBody3D = loose[0]
	pulled.global_position = _bag_mouth() + Vector3(0, -0.2, -2.0)
	pulled.linear_velocity = Vector3.ZERO
	_update_rubble_bag(0.1)
	check.call("bag sucks nearby rubble in (vel %.1f)" % pulled.linear_velocity.length(),
		pulled.linear_velocity.z > 0.5)
	# a piece at the mouth is swallowed: weight and value enter the bag
	for piece in loose:
		if is_instance_valid(piece):
			piece.global_position = _bag_mouth()
	_update_rubble_bag(0.1)
	check.call("rubble collected into bag (%.1fkg ¥%d)" % [bag_kg, bag_value],
		rubble_collected >= 6 and bag_kg > 1.0 and bag_value > 0
		and bag_kg <= float(BAGS[0]["cap"]) + 0.01)
	# a full bag pulls nothing more
	var saved_kg := bag_kg
	bag_kg = float(BAGS[0]["cap"])
	var extra_block := _block(player.position + Vector3(0, 1.0, -1.5),
		Vector3(0.8, 0.8, 0.5), Color(0.8, 0.7, 0.6))
	_fracture_block(extra_block, extra_block.position, 8.0)
	extra_block.queue_free()
	for piece in fragments:
		if is_instance_valid(piece) and piece.has_meta("rubble_kg"):
			piece.set_meta("rubble_born_frame", 0)
			piece.global_position = _bag_mouth()
	var collected_before := rubble_collected
	_update_rubble_bag(0.1)
	check.call("full plastic bag collects nothing more",
		rubble_collected == collected_before)
	bag_kg = saved_kg
	# contents are tracked per material and sum back to the bag (v0.058)
	var contents_kg := 0.0
	for mat_name in bag_contents:
		contents_kg += float(bag_contents[mat_name]["kg"])
	check.call("bag contents by material (%s)" % _bag_breakdown_text(),
		bag_contents.size() >= 1 and absf(contents_kg - bag_kg) < 0.01)
	# market: the same contents fetch more at a high phase than a low one
	var main_mat := ""
	var main_yen := -1
	for mat_name in bag_contents:
		if int(bag_contents[mat_name]["yen"]) > main_yen:
			main_yen = int(bag_contents[mat_name]["yen"])
			main_mat = mat_name
	var main_off := float(RUBBLE_MATERIALS.find(main_mat)) * 1.7
	market_phase = PI / 2.0 - main_off  # main material at 1.25x
	var payout_high := _bag_payout()
	market_phase = -PI / 2.0 - main_off  # main material at 0.75x
	var payout_low := _bag_payout()
	check.call("market price drifts (high ¥%d > low ¥%d)"
		% [payout_high, payout_low], payout_high > payout_low)
	market_phase = 0.9
	# sell at the yard, then buy the next bag with the empty one
	player.position = Vector3(RUBBLE_SHOP_POS.x + 1.5,
		height_at(RUBBLE_SHOP_POS.x + 1.5, RUBBLE_SHOP_POS.y + 2.0) + 0.2,
		RUBBLE_SHOP_POS.y + 2.0)
	money = 5000
	var bag_yen := _bag_payout()
	_use_bag()
	check.call("rubble sold at yard (+¥%d)" % bag_yen,
		money == 5000 + bag_yen and bag_kg == 0.0 and bag_value == 0
		and bag_contents.is_empty())
	_use_bag()
	check.call("empty bag buys next size up (エコバッグ)",
		bag_level == 1 and money == 5000 + bag_yen - 200
		and float(BAGS[1]["cap"]) > float(BAGS[0]["cap"])
		and float(BAGS[1]["range"]) > float(BAGS[0]["range"]))
	# balance (ROADMAP table): each bag holds roughly 6-12 swings of
	# its matching tool, so bag and tool grow at the same speed
	var swing_units := [6.0, 9.0, 32.0, 97.0, 299.0, 759.0, 2949.0]
	var balance_ok := BAGS.size() == swing_units.size()
	for i in BAGS.size():
		var swings: float = float(BAGS[i]["cap"]) / swing_units[i]
		if swings < 5.0 or swings > 13.0:
			balance_ok = false
	check.call("bag capacities match tool swing balance", balance_ok)
	# bag weight (v0.060): empty is full speed, a full plastic bag
	# slows you, and the top vacuum carries a full load far lighter
	bag_level = 0
	bag_kg = 0.0
	var f_empty := _bag_load_factor()
	bag_kg = float(BAGS[0]["cap"]) * 0.5
	var f_half := _bag_load_factor()
	bag_kg = float(BAGS[0]["cap"])
	var f_full := _bag_load_factor()
	bag_level = BAGS.size() - 1
	bag_kg = float(BAGS[bag_level]["cap"])
	var f_vacuum := _bag_load_factor()
	check.call("heavy bag slows walking (empty %.2f half %.2f full %.2f)" \
			% [f_empty, f_half, f_full],
		f_empty == 1.0 and f_half < f_empty and f_full < f_half
		and f_full > 0.55 and f_full < 0.75)
	check.call("top bag carries full load lighter (%.2f)" % f_vacuum,
		f_vacuum > 0.9)
	bag_level = 0
	_clear_bag()
	# market board (v0.062): sign shows live prices, names the high
	# material, forecasts the next peak, and the village rumor fires
	market_phase = PI / 2.0 - 3.0 * 1.7  # metal/ore at its 1.25x peak
	market_rumor_material = ""
	market_sign_timer = 0.0
	_update_market_sign(0.1)
	var sign_text := _market_sign_text()
	check.call("market board names high material (%s)" % sign_text.replace("\n", " / "),
		sign_text.contains("金属・鉱石1.25倍↑")
		and sign_text.contains("高値：金属・鉱石")
		and market_sign_labels.size() == 2
		and String(market_sign_labels[0].text) == sign_text)
	check.call("village rumor announces the high (%s)" % notice,
		notice.contains("村の噂") and notice.contains("金属・鉱石"))
	market_phase = 0.0
	var forecast := _market_best()
	check.call("next peak forecast (%s in %.0fs)" % [forecast["next"], forecast["next_secs"]],
		String(forecast["next"]) != "" and float(forecast["next_secs"]) > 3.0
		and float(forecast["next_secs"]) < 240.0)
	# tank (v0.062): second vehicle, turret aim, real shell flight
	player.position = tank.position + Vector3(2.5, 0.5, 2.5)
	money = TANK_COST - 1
	_toggle_tank()
	check.call("tank not bought when short of money",
		not tank_owned and not riding_tank and money == TANK_COST - 1)
	money = TANK_COST + 5000
	_toggle_tank()
	check.call("tank bought and ridden", tank_owned and riding_tank and money == 5000)
	var tank_before := tank.position
	for i in 4:
		_update_tank(0.5, 1.0, 0.0)
	check.call("tank drives forward (%.1fm)" % tank.position.distance_to(tank_before),
		tank.position.distance_to(tank_before) > 3.0 and tank_fuel < 100.0)
	# aim at a house wall and fire: shell must fly and break blocks
	tank.position = Vector3(-4.0, height_at(-4.0, 19.0) + 0.05, 19.0)
	tank_yaw = 0.0
	yaw = 0.0
	pitch = -0.05
	_update_tank(0.1, 0.0, 0.0)
	player.rotation.y = yaw
	camera.rotation.x = pitch
	var destroyed_before_shell := destroyed
	_fire_cannon()
	check.call("cannon fires a shell", shells_fired >= 1 and shells.size() == 1)
	for i in 40:
		_update_shells(0.05)
		if shells.is_empty():
			break
	check.call("shell flies and explodes on the house (%d broken)" % (destroyed - destroyed_before_shell),
		shells.is_empty() and destroyed > destroyed_before_shell)
	_toggle_tank()
	check.call("tank exit on foot", not riding_tank)
	# waterwheel mill (v0.063): flow drives the wheel, flour mills
	# only while it turns, a drained lake nearly stops it, sacks sell
	var flow_full := _waterwheel_flow()
	var saved_lake_vol := float(dam_lake["volume"])
	_pool_take(dam_lake, saved_lake_vol)
	var flow_drained := _waterwheel_flow()
	check.call("drained dam lake starves the waterwheel (%.2f -> %.2f)" % [flow_full, flow_drained],
		flow_drained < flow_full * 0.45)
	_pool_add(dam_lake, saved_lake_vol)
	waterwheel_speed = 0.0
	flour_kg = 0.0
	player.position = waterwheel_hut_pos + Vector3(30, 2, 30)
	for i in 40:
		_update_waterwheel(0.25)
	check.call("wheel spins up and mills flour (%.2f rad/s, %.1fkg)" % [waterwheel_speed, flour_kg],
		waterwheel_speed > 0.5 and flour_kg > 1.0
		and waterwheel_angle > 2.0)
	flour_kg = 25.0
	var money_before_flour := money
	player.position = waterwheel_hut_pos + Vector3(1.0, 1.0, 0)
	_update_waterwheel(0.01)
	check.call("flour sacks sell at the hut (¥%d, %.0fkg left)" % [money - money_before_flour, flour_kg],
		money - money_before_flour == 2 * FLOUR_SACK_YEN and flour_kg < FLOUR_SACK_KG)
	rain_level = 1.0
	var flow_rain := _waterwheel_flow()
	rain_level = 0.0
	check.call("rain swells the wheel flow (%.2f -> %.2f)" % [flow_full, flow_rain],
		flow_rain > flow_full + 0.5)
	# street lamps (v0.064): night + turning wheel lights the
	# village, a starved wheel lets them die, daytime keeps them off
	check.call("village street lamps placed (%d)" % streetlamps.size(),
		streetlamps.size() == 6)
	day_hour = 21.5
	waterwheel_speed = 0.85
	lamp_level = 0.0
	for i in 20:
		_update_streetlamps(0.25)
	var lamp_energy := (streetlamps[0]["light"] as OmniLight3D).light_energy
	check.call("lamps burn at night on waterwheel power (level %.2f, %.2f)" % [lamp_level, lamp_energy],
		lamp_level > 0.8 and lamp_energy > 1.0)
	waterwheel_speed = 0.05
	for i in 20:
		_update_streetlamps(0.25)
	check.call("starved wheel lets the lamps die (level %.2f)" % lamp_level,
		lamp_level < 0.25)
	day_hour = 9.0
	waterwheel_speed = 0.85
	for i in 20:
		_update_streetlamps(0.25)
	check.call("lamps stay off in daytime (level %.2f)" % lamp_level,
		lamp_level < 0.1)
	# breakable street lamps (v0.065): smash one pole at night and
	# only that lamp dies; the rest keep burning on wheel power,
	# and the part queues for a villager to put back
	day_hour = 21.5
	waterwheel_speed = 0.85
	lamp_level = 1.0
	_update_streetlamps(0.01)
	var lamp0_pos: Vector3 = streetlamps[0]["pos"]
	_explode_blocks(lamp0_pos, 0.9, 99)
	_update_streetlamps(0.01)
	check.call("smashed street lamp goes dark, others stay lit (broken %d)" % lamps_broken,
		lamps_broken == 1 and not bool(streetlamps[0]["alive"])
		and (streetlamps[0]["light"] as OmniLight3D).light_energy == 0.0
		and (streetlamps[1]["light"] as OmniLight3D).light_energy > 1.0)
	check.call("broken lamp queued for villager rebuild",
		rebuild_queue.any(func(e): return str(e.get("kind", "")) == "streetlamp"))
	_restore_streetlamp(0)
	_update_streetlamps(0.01)
	check.call("rebuilt street lamp relights",
		bool(streetlamps[0]["alive"])
		and (streetlamps[0]["light"] as OmniLight3D).light_energy > 1.0)
	# west pavilions (v0.140): textless background buildings; lit
	# lamps at night light their lanterns and villagers gather;
	# killing the power sends everyone home. No stall names,
	# prices or food anywhere - hotbar is five slots.
	check.call("textless pavilions placed (%d)" % market_stalls.size(),
		market_stalls.size() == 3
		and market_stalls.all(func(st): return st.size() == 1)
		and HOTBAR_SLOTS == 5 and hotbar_btns.size() == 5)
	rebuild_queue.clear()
	for v in villagers:
		v["target"] = {}
		v["flee"] = 0.0
	day_hour = 21.5
	waterwheel_speed = 0.85
	lamp_level = 1.0
	_update_streetlamps(0.01)
	check.call("lanterns light when lamps burn at night", market_active)
	for i in 160:
		_update_villagers(0.25)
	var at_market := 0
	for v in villagers:
		var vn: Node3D = v["node"]
		if Vector2(vn.position.x, vn.position.z).distance_to(v["market_spot"]) < 0.6:
			at_market += 1
	check.call("villagers gather at the pavilions (%d/3)" % at_market, at_market == 3)
	# v0.095: empty torch slot buys a pack from the hotbar
	var money_before_torch := money
	var torches_before_buy := torches
	torches = 0
	money = 250
	_select_hotbar(3)
	check.call("empty torch slot shows price, hand empty (%s)" % String(hotbar_btns[3].text).replace("\n", "/"),
		not torch_view.visible and String(hotbar_btns[3].text).contains("¥100"))
	smash_cooldown = 0.0
	smash()
	check.call("tapping empty torch slot buys 10 for ¥100 (torches %d, ¥%d)" % [torches, money],
		torches == 10 and money == 150 and torch_view.visible)
	var placed_before_torch := placed_torches.size()
	smash_cooldown = 0.0
	smash()
	check.call("next tap places the bought torch (torches %d, placed %d)" % [torches, placed_torches.size()],
		torches == 9 and placed_torches.size() == placed_before_torch + 1)
	torches = 0
	money = 50
	place_torch()
	check.call("cannot buy torches without money (torches %d, ¥%d)" % [torches, money],
		torches == 0 and money == 50)
	money = money_before_torch
	torches = torches_before_buy
	# v0.096: empty can slot shows where/how much; far tap guides,
	# near tap buys; low torches warn in the slot
	var money_before_can := money
	carrying_can = false
	player.position = Vector3(0, height_at(0, 27) + 0.4, 27)
	_select_hotbar(4)
	check.call("empty can slot shows station price, hand empty (%s)" % String(hotbar_btns[4].text).replace("\n", "/"),
		not can_view.visible and String(hotbar_btns[4].text).contains("給油所¥500"))
	_use_jerrycan()
	check.call("far tap guides to station, no can from thin air (%s)" % notice,
		not carrying_can and notice.contains("m先"))
	player.position = Vector3(PUMP_POS.x + 3.0, height_at(PUMP_POS.x + 3.0, PUMP_POS.y + 2.0) + 0.4, PUMP_POS.y + 2.0)
	money = 900
	_update_hud()
	check.call("near station big button says buy (%s)" % shop_btn.text,
		shop_btn.visible and shop_btn.text.contains("携行缶を買う"))
	smash_cooldown = 0.0
	smash()
	check.call("tapping can slot at station buys, can in hand (¥%d)" % money,
		carrying_can and money == 400 and can_view.visible)
	carrying_can = false
	money = money_before_can
	torches = 2
	_refresh_hotbar()
	check.call("low torches warn in slot (%s)" % String(hotbar_btns[3].text).replace("\n", "/"),
		String(hotbar_btns[3].text).contains("残り2本!"))
	torches = torches_before_buy
	# v0.097: beside a low-fuel owned vehicle the can slot warns and
	# the HUD guides to the station; with a can it says pourable;
	# full tank or far away, no warning
	var fuel_before_low := fuel
	var tank_fuel_before_low := tank_fuel
	var air_fuel_before_low := airship_fuel
	var dozer_owned_before_low := dozer_owned
	dozer_owned = true
	fuel = 12.0
	tank_fuel = 100.0
	airship_fuel = 100.0
	carrying_can = false
	player.position = dozer.position + Vector3(3.0, 0.6, 3.0)
	_select_hotbar(0)
	_update_hud()
	check.call("low fuel beside dozer warns in can slot + HUD guide (%s / %s)" % [String(hotbar_btns[4].text).replace("\n", "/"), hud_label.text.contains("燃料残り12L")],
		String(hotbar_btns[4].text).contains("なし!") and hud_label.text.contains("燃料残り12L") and hud_label.text.contains("給油所"))
	carrying_can = true
	_update_hud()
	check.call("with can, slot says pourable (%s)" % String(hotbar_btns[4].text).replace("\n", "/"),
		String(hotbar_btns[4].text).contains("注げる!") and hud_label.text.contains("注げる"))
	fuel = 80.0
	_update_hud()
	check.call("full-enough tank clears warning (%s)" % String(hotbar_btns[4].text).replace("\n", "/"),
		String(hotbar_btns[4].text).contains("20L") and not hud_label.text.contains("燃料残り"))
	fuel = 12.0
	carrying_can = false
	player.position = Vector3(-30, height_at(-30, 45) + 0.4, 45)
	_update_hud()
	check.call("low fuel far away does not warn (%s)" % String(hotbar_btns[4].text).replace("\n", "/"),
		not String(hotbar_btns[4].text).contains("なし!") and not hud_label.text.contains("燃料残り"))
	fuel = fuel_before_low
	tank_fuel = tank_fuel_before_low
	airship_fuel = air_fuel_before_low
	dozer_owned = dozer_owned_before_low
	carrying_can = false
	player.position = Vector3(0, height_at(0, 27) + 0.4, 27)
	_select_hotbar(0)
	# village fund (v0.140): exports feed it, pavilions never do;
	# standing by one at night offers no buy button at all
	player.position = market_stalls[0]["pos"] + Vector3(0, 0.5, 1.8)
	money = 1000
	_update_context_buttons()
	check.call("no buy button at a pavilion (%s)" % shop_btn.text,
		not shop_btn.visible and village_fund == 0
		and _fund_sign_text().contains("輸出1個で¥500"))
	var lamps0 := streetlamps.size()
	village_fund = FUND_LAMP_COST - 100
	_fund_add(250)
	check.call("fund builds a new lamp (%d->%d, fund ¥%d)" % [
		lamps0, streetlamps.size(), village_fund],
		streetlamps.size() == lamps0 + 1 and village_fund == 150
		and fund_lamps_built == 1)
	# fireworks (v0.067): while the lanterns are lit, rockets
	# launch from the mortars, rise, and burst into falling sparks;
	# the lights going out stops new launches
	firework_timer = 0.0
	var launched0 := fireworks_launched
	for i in 40:
		_update_fireworks(0.1)
		if fireworks_burst >= 1 and firework_sparks.size() > 10:
			break
	check.call("fireworks launch while lanterns lit (%d)" % fireworks_launched,
		fireworks_launched > launched0 and fireworks_burst >= 1)
	var sparks0 := firework_sparks.size()
	var spark_y := 0.0
	if sparks0 > 0:
		spark_y = (firework_sparks[0]["node"] as MeshInstance3D).position.y
	for i in 10:
		_update_fireworks(0.1)
	check.call("burst sparks fall under gravity (%d sparks)" % sparks0,
		sparks0 > 10)
	# mortars (v0.069): tubes are breakable blocks; smash all
	# five and no rocket launches even with lanterns lit, villagers
	# queue the tubes for rebuild, one restored tube relaunches
	check.call("five firework mortars standing (%d)" % _mortars_alive(),
		firework_mortars.size() == 5 and _mortars_alive() == 5)
	for m in firework_mortars:
		_explode_blocks(m["pos"], 0.3, 3)
	var mortar_queued := 0
	for e in rebuild_queue:
		if str(e.get("kind", "")) == "mortar":
			mortar_queued += 1
	var launched_dead := fireworks_launched
	firework_timer = 0.0
	for i in 20:
		_update_fireworks(0.1)
	check.call("smashed mortars stop fireworks (alive %d, queued %d)" % [
		_mortars_alive(), mortar_queued],
		_mortars_alive() == 0 and mortar_queued == 5
		and fireworks_launched == launched_dead)
	_restore_mortar(2)
	_launch_firework()
	check.call("one rebuilt mortar relaunches (%d)" % fireworks_launched,
		fireworks_launched == launched_dead + 1)
	waterwheel_speed = 0.0
	lamp_level = 0.0
	_update_streetlamps(0.01)
	check.call("lanterns die when the lamps die", not market_active)
	var launched1 := fireworks_launched
	firework_timer = 0.0
	for i in 20:
		_update_fireworks(0.1)
	check.call("no new fireworks after lanterns die",
		fireworks_launched == launched1)
	# villagers first finish rebuilding the smashed mortars, then
	# head home in the dark (no favor hurry any more, v0.140)
	for i in 400:
		_update_villagers(0.25)
	var back_home := 0
	for v in villagers:
		var vn2: Node3D = v["node"]
		if Vector2(vn2.position.x, vn2.position.z).distance_to(v["home"]) < 1.2:
			back_home += 1
	check.call("villagers stay home in the dark (%d/3)" % back_home, back_home == 3)
	# fund houses (v0.072): after every lamp spot, ¥12,000 builds a
	# new breakable house and a fourth villager moves in; the sign
	# then points at the next house
	fund_lamps_built = FUND_LAMP_SPOTS.size()
	var villagers0 := villagers.size()
	village_fund = FUND_HOUSE_COST - 200
	_fund_add(500)
	check.call("fund builds a new house + villager (%d->%d, fund ¥%d)" % [
		villagers0, villagers.size(), village_fund],
		fund_houses_built == 1 and villagers.size() == villagers0 + 1
		and village_fund == 300
		and _fund_sign_text().contains("新しい家"))
	var plot0: Vector2 = FUND_HOUSE_PLOTS[0]
	var wall_hit := false
	for child in get_children():
		if child is RigidBody3D and child.has_meta("rebuild"):
			var rp: Vector3 = child.get_meta("rebuild")["pos"]
			if absf(rp.x - plot0.x) < 3.2 and absf(rp.z - plot0.y) < 2.7:
				wall_hit = true
				break
	check.call("new house blocks stand on the plot", wall_hit)
	check.call("new house adds no stall (%d pavilions)" % market_stalls.size(),
		market_stalls.size() == 3)
	# police & wanted level (v0.073): breaking village blocks
	# raises stars and calls reinforcements, officers chase and
	# catch for a fine, lying low cools the heat off
	# earlier tests smashed half the village, so reset the heat
	# and send reinforcements home before checking the patrol
	crime_points = 0.0
	crime_cooldown = 0.0
	while officers.size() > 2:
		(officers[officers.size() - 1]["node"] as Node3D).queue_free()
		officers.remove_at(officers.size() - 1)
	for o in officers:
		var onode: Node3D = o["node"]
		onode.position = Vector3(KOBAN_POS.x,
			height_at(KOBAN_POS.x, KOBAN_POS.y + 2.2), KOBAN_POS.y + 2.2)
	check.call("two officers patrol from the koban (%d)" % officers.size(),
		officers.size() == 2)
	_add_crime(8.0)
	check.call("crime raises one star (%d)" % _wanted_stars(),
		_wanted_stars() == 1)
	_add_crime(40.0)
	check.call("more crime, three stars + reinforcements (%d stars, %d officers)"
		% [_wanted_stars(), officers.size()],
		_wanted_stars() == 3 and officers.size() == 4)
	player.position = Vector3(KOBAN_POS.x + 9.0,
		height_at(KOBAN_POS.x + 9.0, KOBAN_POS.y + 3.0) + 0.2,
		KOBAN_POS.y + 3.0)
	var officer0: Node3D = officers[0]["node"]
	patrol_active = true
	patrol_warmup = 99.0  # car still warming up; officers only
	var chase_d0 := Vector2(officer0.position.x - player.position.x,
		officer0.position.z - player.position.z).length()
	for i in 10:
		_update_police(0.1)
	var chase_d1 := Vector2(officer0.position.x - player.position.x,
		officer0.position.z - player.position.z).length()
	check.call("officers chase the player (%.1f->%.1fm)" % [chase_d0, chase_d1],
		chase_d1 < chase_d0 - 2.0)
	money = 5000
	crime_points = 45.0  # another officer may have caught us mid-chase
	officer0.position = player.position + Vector3(1.0, 0, 0)
	_update_police(0.1)
	check.call("caught: fine paid, heat cleared (¥%d left)" % money,
		police_catches >= 1 and money == 5000 - 1400
		and _wanted_stars() == 0)
	patrol_active = false
	patrol_speed = 0.0
	patrol_car.position = Vector3(PATROL_HOME.x,
		height_at(PATROL_HOME.x, PATROL_HOME.y), PATROL_HOME.y)
	_add_crime(30.0)
	crime_cooldown = 10.0
	player.position = Vector3(0, UNDER_Y + 0.2, 26)
	for i in 20:
		_update_police(0.5)
	check.call("hiding underground cools the heat (%.0f pts)" % crime_points,
		crime_points == 0.0)
	# patrol car (v0.074): parked at the koban, rolls out at
	# two stars, chases faster than officers, catches for a fine
	check.call("patrol car parked at the koban",
		patrol_car != null and not patrol_active
		and Vector2(patrol_car.position.x - PATROL_HOME.x,
			patrol_car.position.z - PATROL_HOME.y).length() < 1.5)
	player.position = Vector3(PATROL_HOME.x,
		height_at(PATROL_HOME.x, PATROL_HOME.y + 18.0) + 0.2,
		PATROL_HOME.y + 18.0)
	_add_crime(25.0)
	var car_d0 := Vector2(patrol_car.position.x - player.position.x,
		patrol_car.position.z - player.position.z).length()
	for i in 40:
		for o in officers:  # keep foot officers out of this check
			(o["node"] as Node3D).position = Vector3(KOBAN_POS.x - 6.0,
				height_at(KOBAN_POS.x - 6.0, KOBAN_POS.y), KOBAN_POS.y)
		_update_police(0.1)
	var car_d1 := Vector2(patrol_car.position.x - player.position.x,
		patrol_car.position.z - player.position.z).length()
	check.call("patrol car rolls out at two stars (%.1f->%.1fm, %.1fm/s)"
		% [car_d0, car_d1, patrol_speed],
		patrol_active and car_d1 < car_d0 - 3.0 and patrol_speed > 7.5)
	money = 5000
	patrol_car.position = player.position + Vector3(1.6, 0, 0)
	_update_police(0.1)
	check.call("patrol car catch: fine paid, heat cleared (¥%d left)"
		% money,
		patrol_catches >= 1 and money == 5000 - 1000
		and _wanted_stars() == 0 and not patrol_active)
	crime_points = 0.0
	# army (v0.076): a fourth star brings the truck and soldiers
	player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
	_add_crime(80.0)
	check.call("four stars call the army (%d stars)" % _wanted_stars(),
		_wanted_stars() == 4)
	for o in officers:  # keep foot officers out of this check
		(o["node"] as Node3D).position = Vector3(KOBAN_POS.x - 6.0,
			height_at(KOBAN_POS.x - 6.0, KOBAN_POS.y), KOBAN_POS.y)
	patrol_active = true
	patrol_warmup = 99.0  # patrol car held back; army only
	var truck_d0 := Vector2(army_truck.position.x - player.position.x,
		army_truck.position.z - player.position.z).length()
	for i in 30:
		for o in officers:
			(o["node"] as Node3D).position = Vector3(KOBAN_POS.x - 6.0,
				height_at(KOBAN_POS.x - 6.0, KOBAN_POS.y), KOBAN_POS.y)
		_update_police(0.1)
	var truck_d1 := Vector2(army_truck.position.x - player.position.x,
		army_truck.position.z - player.position.z).length()
	check.call("army truck rolls in at four stars (%.1f->%.1fm)"
		% [truck_d0, truck_d1],
		army_active and army_truck.visible and truck_d1 < truck_d0 - 5.0)
	# v0.098: horn blares while dispatched, beacon flashes on the cab
	for i in 12:
		_update_army_audio(0.25)
	check.call("army horn sounds while dispatched (level %.2f)"
		% army_horn_level,
		army_horn_level > 0.3 and army_horn_player != null
		and army_horn_player.playing)
	var beacon_peak := 0.0
	army_truck.position = player.position + Vector3(42.0, 0, 0)
	army_truck.position.y = height_at(army_truck.position.x,
		army_truck.position.z)
	for i in 20:
		_update_army(0.08, 4)
		beacon_peak = maxf(beacon_peak,
			army_beacon_mat.emission_energy_multiplier)
	check.call("army beacon flashes while dispatched (peak %.1f)"
		% beacon_peak, beacon_peak > 1.5)
	check.call("police yield once the army is in (yields %d)"
		% police_yields,
		police_yielding and police_yields >= 1 and not patrol_active)
	# stage the deployment: truck close, soldiers jump off and chase
	var evac_v: Dictionary = villagers[0]
	(evac_v["node"] as Node3D).position = player.position \
		+ Vector3(4.0, 0, 4.0)
	evac_v["flee"] = 0.0
	var evacuated_before := villagers_evacuated
	army_truck.position = player.position + Vector3(11.0, 0, 0)
	army_truck.position.y = height_at(army_truck.position.x,
		army_truck.position.z)
	army_speed = 0.0
	for i in 5:
		for o in officers:
			(o["node"] as Node3D).position = Vector3(KOBAN_POS.x - 6.0,
				height_at(KOBAN_POS.x - 6.0, KOBAN_POS.y), KOBAN_POS.y)
		_update_police(0.1)
	var soldier0: Node3D = soldiers[0]["node"]
	var sol_d0 := Vector2(soldier0.position.x - player.position.x,
		soldier0.position.z - player.position.z).length()
	for i in 10:
		for o in officers:
			(o["node"] as Node3D).position = Vector3(KOBAN_POS.x - 6.0,
				height_at(KOBAN_POS.x - 6.0, KOBAN_POS.y), KOBAN_POS.y)
		_update_police(0.1)
	var sol_d1 := Vector2(soldier0.position.x - player.position.x,
		soldier0.position.z - player.position.z).length()
	check.call("soldiers deploy and chase (%.1f->%.1fm)"
		% [sol_d0, sol_d1],
		army_deployed and soldiers.size() == 3 and sol_d1 < sol_d0 - 3.0)
	# v0.098: deploying whistles, and the chase keeps whistling
	check.call("soldier whistles on deploy (%d)" % soldier_whistles,
		soldier_whistles >= 1 and int(sfx_counts.get("whistle", 0)) >= 1)
	check.call("whistle evacuates nearby villagers (%d)"
		% villagers_evacuated,
		villagers_evacuated > evacuated_before
		and float(evac_v["flee"]) > 0.0)
	var evac_pos0: Vector3 = (evac_v["node"] as Node3D).position
	for i in 10:
		_update_villagers(0.1)
	check.call("evacuating villager runs clear with hands up",
		(evac_v["node"] as Node3D).position.distance_to(evac_pos0) > 2.0
		and (evac_v["arms"][0] as Node3D).rotation.x < -2.0)
	var whistles_before := soldier_whistles
	soldier_whistle_timer = 0.01
	for o in officers:
		(o["node"] as Node3D).position = Vector3(KOBAN_POS.x - 6.0,
			height_at(KOBAN_POS.x - 6.0, KOBAN_POS.y), KOBAN_POS.y)
	_update_police(0.1)
	check.call("soldier keeps whistling while chasing (%d->%d)"
		% [whistles_before, soldier_whistles],
		soldier_whistles > whistles_before
		and soldier_whistle_flash > 0.0)
	money = 5000
	soldier0.position = player.position + Vector3(1.0, 0, 0)
	for o in officers:
		(o["node"] as Node3D).position = Vector3(KOBAN_POS.x - 6.0,
			height_at(KOBAN_POS.x - 6.0, KOBAN_POS.y), KOBAN_POS.y)
	_update_police(0.1)
	check.call("soldier catch: heavy fine, heat cleared (¥%d left)" % money,
		army_catches >= 1 and money == 5000 - 1800
		and _wanted_stars() == 0 and not army_active)
	# v0.098: caught = horn winds down, beacon goes dark
	for i in 20:
		_update_army_audio(0.25)
		_update_army(0.08, 0)
	check.call("army horn and beacon stop after catch (level %.2f, beacon %.2f)"
		% [army_horn_level, army_beacon_mat.emission_energy_multiplier],
		army_horn_level < 0.05
		and army_beacon_mat.emission_energy_multiplier < 0.2)
	_update_police(0.1)
	check.call("police stand back up after the army leaves",
		not police_yielding)
	patrol_active = false
	patrol_speed = 0.0
	# airship (v0.075): bought at the mooring, rises, flies forward,
	# drops a bomb that falls and explodes, refuses exit at altitude
	player.position = airship.position + Vector3(3.0, 0.0, 3.0)
	money = AIRSHIP_COST - 1
	_toggle_airship()
	check.call("airship not bought when short of money",
		not airship_owned and not riding_airship and money == AIRSHIP_COST - 1)
	money = AIRSHIP_COST + 5000
	_toggle_airship()
	check.call("airship bought and boarded",
		airship_owned and riding_airship and money == 5000)
	var ship_y0 := airship.position.y
	for i in 10:
		_update_airship(0.2, 0.0, 0.0, 1.0)
	check.call("airship rises under lift (%.1f->%.1fm)" % [ship_y0, airship.position.y],
		airship.position.y > ship_y0 + 3.0)
	var ship_pos0 := airship.position
	for i in 15:
		_update_airship(0.2, 1.0, 0.0, 0.0)
	check.call("airship flies forward (%.1fm, %.1fm/s)"
		% [airship.position.distance_to(ship_pos0), airship_speed],
		airship.position.distance_to(ship_pos0) > 8.0 and airship_speed > 6.0)
	var bomb_destroyed0 := destroyed
	_drop_bomb()
	check.call("bomb dropped from the gondola", bombs_dropped == 1 and shells.size() >= 1)
	for i in 60:
		if shells.is_empty():
			break
		_update_shells(0.1)
	check.call("bomb falls and explodes on the ground (%d->%d)"
		% [bomb_destroyed0, destroyed], destroyed > bomb_destroyed0)
	_toggle_airship()
	check.call("cannot exit the airship at altitude", riding_airship)
	for i in 40:
		_update_airship(0.2, 0.0, 0.0, -1.0)
	_toggle_airship()
	check.call("lands and exits on foot", not riding_airship)
	# cargo ship (v0.078): sails the offshore lane by day / lit night
	check.call("cargo ship built and afloat", ship != null
		and not ship_grounded and ship_pos.x > 78.0)
	var ship_z0 := ship_pos.z
	for i in 20:
		_update_ship(0.25)
	check.call("ship sails the lane (z %.0f->%.0f)" % [ship_z0, ship_pos.z],
		absi(ship_pos.z - ship_z0) > 8.0 and not ship_grounded
		and ship_wake.size() > 3)
	# port (v0.079): the ship docks and the crane unloads crates
	check.call("port built (%d blocks)" % port_blocks.size(),
		port_blocks.size() >= 30 and crane_trolley != null)
	day_hour = 9.0
	_update_daynight(0.0)
	ship_state = "sail"
	ship_leg = 2
	ship_target = Vector2(83.0, 12.0)
	ship_pos = Vector3(83.0, SEA_Y, 30.0)
	ship_yaw = PI
	for i in 240:
		_update_ship(0.25)
		if ship_state == "docked":
			break
	check.call("ship docks at the port (z=%.1f)" % ship_pos.z,
		ship_state == "docked" and absf(ship_pos.z - 12.0) < 3.0)
	var unloaded0 := port_unloaded
	for i in 600:
		_update_ship(0.25)
		_update_port(0.25)
		if port_unloaded > unloaded0:
			break
	check.call("crane unloads a crate onto the pier (%d)" % port_unloaded,
		port_unloaded > unloaded0 and (port_crates.size() > 0
		or fork_crate != null or fork_delivered > 0))
	ship_dock_timer = 0.01
	_update_ship(0.25)
	check.call("ship departs after unloading",
		ship_state == "sail" and ship_leg == 0)
	# forklift (v0.080): carries the unloaded crate into the warehouse
	check.call("forklift built on the pier", forklift != null
		and fork_carriage != null)
	for i in 900:
		_update_forklift(0.25)
		if fork_delivered > 0:
			break
	check.call("forklift stores crate in warehouse (delivered %d stock %d)"
		% [fork_delivered, warehouse_crates.size()],
		fork_delivered > 0 and warehouse_crates.size() >= 1
		and (warehouse_crates[0] as Node3D).position.x < 64.0)
	# export (v0.081): fill the warehouse to 6, dock the ship, and
	# the forklift + crane ship the stock out for ¥1,500 a crate
	while warehouse_crates.size() < 6:
		var eslot := _warehouse_slot()
		if eslot == Vector3.ZERO:
			break
		var ecrate := _port_block(eslot, Vector3(3.4, 1.6, 1.8),
			Color(0.15, 0.45, 0.7), 2, 900)
		ecrate.set_meta("port_cargo", true)
		warehouse_crates.append(ecrate)
	ship_state = "docked"
	ship_grounded = false
	ship_dock_crates = 0
	ship_dock_timer = 999.0
	crane_phase = 0
	money = 0
	for i in 6000:
		_update_port(0.25)
		if export_loaded >= 2:
			break
	check.call("full warehouse exports by ship (loaded %d income ¥%d stock %d)"
		% [export_loaded, export_income, warehouse_crates.size()],
		export_loaded >= 2 and export_income >= 3000 and money >= 3000
		and warehouse_crates.size() < 6)
	check.call("export pays village fund (¥%d for %d crates)"
		% [export_fund_total, export_loaded],
		export_fund_total == export_loaded * 500
		and export_fund_total >= 1000)
	export_active = false
	ship_state = "sail"
	# warehouse expansion (v0.102): ¥9,000 lifetime export income
	# builds the annex; capacity 6 -> 12 and slots reach into it
	export_income = 9000
	_update_port(0.25)
	while warehouse_crates.size() < 12:
		var aslot := _warehouse_slot()
		if aslot == Vector3.ZERO:
			break
		var acrate := _port_block(aslot, Vector3(3.4, 1.6, 1.8),
				Color(0.6, 0.25, 0.55), 2, 900)
		acrate.set_meta("port_cargo", true)
		warehouse_crates.append(acrate)
	var annex_crates := 0
	for c in warehouse_crates:
		if is_instance_valid(c) and (c as Node3D).position.z < 8.0:
			annex_crates += 1
	check.call("export income expands warehouse (annex %d blocks stock %d/%d in annex %d)" % [warehouse_annex_blocks, warehouse_crates.size(), _warehouse_capacity(), annex_crates],
			warehouse_expanded and warehouse_annex_blocks >= 15
			and _warehouse_capacity() == 12
			and warehouse_crates.size() == 12
			and annex_crates == 6
			and _warehouse_slot() == Vector3.ZERO
			and _port_sign_text().contains("/12個"))
	while warehouse_crates.size() > 3:
		var extra: RigidBody3D = warehouse_crates.pop_back()
		if is_instance_valid(extra):
			extra.queue_free()
	# lighthouse (v0.077): giant tower on the coast, beams at night,
	# and breaking enough of it topples the whole structure
	check.call("lighthouse tower built (%d blocks)" % lighthouse_total,
		lighthouse_total >= 100 and lighthouse_lamp != null)
	day_hour = 22.0
	_update_daynight(0.0)
	_update_lighthouse(0.5)
	check.call("lighthouse beams sweep at night (a=%.2f angle=%.2f)"
		% [lighthouse_beam_mat.albedo_color.a, lighthouse_angle],
		lighthouse_beam_mat.albedo_color.a > 0.04
		and lighthouse_angle > 0.1
		and (lighthouse_spots[0] as SpotLight3D).light_energy > 1.0)
	var lamp_y0 := lighthouse_lamp.global_position.y
	var lh_base := Vector3(LIGHTHOUSE_POS.x,
		height_at(LIGHTHOUSE_POS.x, LIGHTHOUSE_POS.y) + 1.4,
		LIGHTHOUSE_POS.y)
	for i in 6:
		_explode_blocks(lh_base + Vector3(0, float(i) * 1.58, 0), 3.4, 99)
	check.call("lighthouse topples when gutted (broken %d)" % lighthouse_broken,
		lighthouse_toppled and lighthouse_broken >= 14)
	for i in 90:
		await get_tree().physics_frame
	check.call("lamp falls with the tower (%.1f->%.1fm)"
		% [lamp_y0, lighthouse_lamp.global_position.y],
		not is_instance_valid(lighthouse_lamp)
		or lighthouse_lamp.global_position.y < lamp_y0 - 4.0)
	# tower down + night: ship loses the channel and grounds
	day_hour = 22.0
	_update_daynight(0.0)
	ship_pos = Vector3(84.0, SEA_Y, -28.0)
	ship_yaw = -PI / 2.0
	for i in 240:
		_update_ship(0.25)
		if ship_grounded:
			break
	check.call("dark lighthouse grounds the ship (x=%.0f cargo=%d)"
		% [ship_pos.x, ship_cargo.size()],
		ship_grounded and ship_cargo.size() == 8)
	for i in 30:
		_update_ship(0.25)
	check.call("grounded ship lists on the shoal (%.2f rad)" % ship_list,
		ship_list > 0.2 and ship_speed == 0.0)
	# refloat (v0.086): undug shoal holds her; digging the seabed
	# out from under the hull frees her and she backs into the lane
	for i in 40:
		_update_ship(0.25)
	check.call("undug shoal keeps ship grounded",
		ship_grounded and not ship_refloating)
	var gfwd := Vector3(sin(ship_yaw), 0, cos(ship_yaw))
	for k in range(-2, 5):
		var dp: Vector3 = ship_pos + gfwd * float(k) * 2.4
		for j in 4:
			_explode(Vector3(dp.x, height_at(dp.x, dp.z), dp.z),
				3.4, 99)
	var graze_pos0 := ship_pos
	for i in 200:
		_update_ship(0.25)
		if not ship_grounded:
			break
	check.call("digging shoal refloats ship (moved %.0fm list %.2f)"
		% [ship_pos.distance_to(graze_pos0), ship_list],
		not ship_grounded and ship_refloats >= 1
		and ship_pos.distance_to(graze_pos0) > 14.0 and ship_list < 0.02)
	day_hour = 9.0
	_update_daynight(0.0)
# forklift damage & repair (v0.087): spoon cannot dent it, iron
	# shovel can; broken it drops its load and stops, the port
	# worker walks over, hammers, and work resumes
	fork_broken = false
	fork_hp = 6
	fork_state = "idle"
	fork_route.clear()
	forklift.position = Vector3(69.5, PORT_DECK_Y, 12.0)
	forklift.rotation.y = PI / 2.0
	forklift.rotation.z = 0.0
	if fork_driver:
		fork_driver.visible = true
	var fc0 := _port_block(Vector3(74.5, PORT_DECK_Y + 0.8, 8.6),
		Vector3(3.4, 1.6, 1.8), Color(0.85, 0.45, 0.12), 2, 900)
	fc0.set_meta("port_cargo", true)
	port_crates.append(fc0)
	var fork_hit := forklift.position + Vector3(0, 2.1, 0)
	_explode_blocks(fork_hit, 0.55, 1)  # spoon
	check.call("spoon cannot dent forklift (hp %d)" % fork_hp,
		fork_hp == 6 and not fork_broken)
	_explode_blocks(fork_hit, 1.6, 3)  # iron shovel
	check.call("iron shovel dents forklift (hp %d)" % fork_hp,
		fork_hp == 5 and not fork_broken)
	# carrying the crate when it breaks: load is set down, not lost
	port_crates.erase(fc0)
	fork_crate = fc0
	fork_dest = "warehouse"
	fork_carry_y = PORT_DECK_Y + 2.2
	fc0.position = forklift.position + Vector3(2.8, 2.2, 0)
	var delivered0 := fork_delivered
	var repairs0 := fork_repairs
	_damage_forklift(99, fork_hit)
	check.call("broken forklift drops load on pier",
		fork_broken and fork_crate == null and fc0 in port_crates
		and absf(fc0.position.y - (PORT_DECK_Y + 0.8)) < 0.01
		and not fork_driver.visible)
	for i in 8:
		_update_forklift(0.25)
	check.call("broken forklift stops port work",
		fork_broken and fork_delivered == delivered0
		and fc0 in port_crates)
	for i in 400:
		_update_forklift(0.25)
		if not fork_broken:
			break
	check.call("port worker repairs forklift (repairs %d)" % fork_repairs,
		not fork_broken and fork_hp == 6 and fork_repairs > repairs0
		and fork_driver.visible and forklift.rotation.z == 0.0)
	for i in 1200:
		_update_forklift(0.25)
		if fork_delivered > delivered0:
			break
	check.call("repaired forklift resumes deliveries (%d)" % fork_delivered,
		fork_delivered > delivered0)
	# crane damage & repair (v0.089): spoon cannot dent the gantry,
	# iron shovel can; broken it drops its hanging container to the
	# pier, unloading stops with the ship waiting, the port worker
	# repairs it, and unloading resumes
	crane_broken = false
	crane_hp = 8
	crane_phase = 0
	crane_x = 76.0
	crane_z = 12.0
	crane_hook_y = 11.5
	crane_load.visible = false
	export_active = false
	while warehouse_crates.size() >= 6:
		warehouse_crates.pop_back()  # keep this an unloading test
	ship_state = "docked"
	ship_grounded = false
	ship_dock_crates = 0
	ship_dock_timer = 999.0
	var crane_hit := Vector3(71.0, PORT_DECK_Y + 2.0, crane_z)
	_explode_blocks(crane_hit, 0.55, 1)  # spoon
	check.call("spoon cannot dent crane (hp %d)" % crane_hp,
		crane_hp == 8 and not crane_broken)
	_explode_blocks(crane_hit, 1.6, 3)  # iron shovel
	check.call("iron shovel dents crane (hp %d)" % crane_hp,
		crane_hp == 7 and not crane_broken)
	# hanging container when it breaks: falls to the pier, not lost
	crane_load.visible = true
	var unloaded_c0 := port_unloaded
	var crane_repairs0 := crane_repairs
	_damage_crane(99, crane_hit)
	check.call("broken crane drops container on pier",
		crane_broken and not crane_load.visible
		and port_unloaded == unloaded_c0 + 1
		and crane_frame.position.y < 0.0)
	var crane_x0 := crane_x
	ship_dock_timer = 10.0
	for i in 8:
		_update_port(0.25)
	check.call("broken crane stops unloading, ship waits",
		crane_broken and crane_x == crane_x0
		and ship_dock_timer >= 29.0)
	for i in 600:
		_update_port(0.25)
		if not crane_broken:
			break
	check.call("port worker repairs crane (repairs %d)" % crane_repairs,
		not crane_broken and crane_hp == 8
		and crane_repairs > crane_repairs0
		and crane_frame.position.y == 0.0)
	var unloaded_c1 := port_unloaded
	for i in 600:
		_update_port(0.25)
		if port_unloaded > unloaded_c1:
			break
	check.call("repaired crane resumes unloading (%d)" % port_unloaded,
		port_unloaded > unloaded_c1)
	ship_state = "sail"
	ship_dock_crates = 0
	crane_phase = 0
	crane_x = 76.0
	crane_z = 12.0
	crane_hook_y = 11.5
	crane_load.visible = false
	# dual repair (v0.091): crane + forklift broken together ->
	# two workers hammer in parallel, both machines come back
	crane_broken = false
	crane_hp = 8
	crane_phase = 0
	crane_x = 76.0
	crane_z = 12.0
	crane_hook_y = 11.5
	crane_load.visible = false
	fork_broken = false
	fork_hp = 6
	fork_crate = null
	fork_state = "idle"
	fork_route.clear()
	forklift.position = Vector3(69.5, PORT_DECK_Y, 12.0)
	forklift.rotation.y = PI / 2.0
	forklift.rotation.z = 0.0
	if fork_driver:
		fork_driver.visible = true
	(port_worker["node"] as Node3D).position = port_worker_home
	(port_worker2["node"] as Node3D).position = port_worker2_home
	ship_state = "sail"
	export_active = false
	var dual0 := dual_repairs
	var fork_repairs_d0 := fork_repairs
	_damage_forklift(99, forklift.position + Vector3(0, 2.0, 0))
	_damage_crane(99, Vector3(71.0, PORT_DECK_Y + 2.0, crane_z))
	check.call("both machines broken together",
		fork_broken and crane_broken
		and not port_worker2.is_empty())
	var fork_t0 := fork_repair_t
	var crane_t0 := crane_repair_t
	for i in 20:
		_update_port(0.25)
	check.call("two workers repair in parallel (fork %.1f crane %.1f)"
		% [fork_repair_t, crane_repair_t],
		fork_repair_t < fork_t0 and crane_repair_t < crane_t0)
	for i in 400:
		_update_port(0.25)
		if not fork_broken and not crane_broken:
			break
	check.call("parallel repair restores both (dual %d)" % dual_repairs,
		not fork_broken and not crane_broken
		and fork_repairs > fork_repairs_d0 and dual_repairs > dual0)
	# falling crane load (v0.091): dropped from the hook it falls
	# under gravity (no teleport to the deck), crushes the pier
	# crate under it, and lands on the deck itself
	crane_broken = false
	crane_hp = 8
	crane_x = 74.5
	crane_z = 12.0
	crane_hook_y = 11.5
	crane_load.visible = true
	ship_state = "sail"
	export_active = false
	var victim := _port_block(Vector3(74.5, PORT_DECK_Y + 0.8, 12.0),
		Vector3(3.4, 1.6, 1.8), Color(0.2, 0.6, 0.3), 2, 900)
	victim.set_meta("port_cargo", true)
	port_crates.append(victim)
	var crushes0 := crane_load_crushes
	var drops0 := crane_load_drops
	_damage_crane(99, Vector3(71.0, PORT_DECK_Y + 2.0, crane_z))
	var falling_body: RigidBody3D = null
	if falling_loads.size() > 0:
		falling_body = falling_loads[falling_loads.size() - 1]["body"]
	check.call("dropped container starts at hook height",
		falling_body != null
		and falling_body.position.y > PORT_DECK_Y + 4.0)
	var fall_y0: float = falling_body.position.y if falling_body else 0.0
	for i in 4:
		_update_falling_loads(0.1)
	check.call("dropped container falls under gravity",
		falling_body != null and falling_body.position.y < fall_y0 - 0.2
		and falling_body.position.y > PORT_DECK_Y + 2.0)
	for i in 60:
		_update_falling_loads(0.1)
		if falling_loads.is_empty():
			break
	check.call("falling container crushes pier cargo (crushes %d)"
		% crane_load_crushes,
		crane_load_crushes > crushes0
		and not is_instance_valid(victim) or victim.is_queued_for_deletion())
	check.call("crushed-through container lands on deck",
		falling_loads.is_empty() and crane_load_drops > drops0
		and falling_body != null
		and absf(falling_body.position.y - (PORT_DECK_Y + 0.8)) < 0.05)
	crane_broken = false
	crane_hp = 8
	crane_frame.position.y = 0.0
	crane_x = 76.0
	crane_z = 12.0
	crane_hook_y = 11.5
	# context buttons (v0.084): ride only near a vehicle, exit only
	# riding, one water slot (bucket replaced by pump), bag at yard only
	riding_dozer = false
	riding_tank = false
	riding_airship = false
	pump_owned = false
	player.position = Vector3(0, height_at(0, 27) + 1.7, 27)
	_update_context_buttons()
	check.call("no ride button far from vehicles", not ride_btn.visible
		and not ride_prompt.visible)
	check.call("water slot shows bucket before pump",
		water_btn.visible and water_btn.text == "バケツ")
	check.call("bag button hidden away from yard", not bag_btn.visible)
	player.position = dozer.position + Vector3(3.0, 0.5, 3.0)
	_update_context_buttons()
	check.call("ride button appears beside vehicle",
		ride_btn.visible and ride_btn.text.begins_with("乗る")
		and ride_prompt.visible)
	dozer_owned = true
	_toggle_dozer()
	_update_context_buttons()
	check.call("exit button only while riding",
		ride_btn.visible and ride_btn.text == "降りる"
		and not jump_btn.visible and not water_btn.visible)
	_toggle_dozer()
	pump_owned = true
	player.position = Vector3(0, height_at(0, 27) + 1.7, 27)
	_update_context_buttons()
	check.call("water slot is pump only after upgrade",
		water_btn.text == "ポンプ" and not bucket_root.visible)
	pump_owned = false
	# engine sound (v0.084): idle rumble, pitch rises with speed,
	# stops on foot / empty tank
	riding_dozer = true
	riding_tank = false
	riding_airship = false
	fuel = 50.0
	dozer_speed = 0.0
	for i in 20:
		_update_engine_audio(0.1)
	var idle_pitch := engine_pitch
	check.call("engine idles while riding (pitch %.2f)" % idle_pitch,
		engine_player.playing and idle_pitch > 0.6 and idle_pitch < 1.0)
	dozer_speed = 6.0
	for i in 20:
		_update_engine_audio(0.1)
	check.call("engine pitch rises with speed (%.2f->%.2f)" % [idle_pitch, engine_pitch],
		engine_pitch > idle_pitch + 0.3)
	fuel = 0.0
	for i in 30:
		_update_engine_audio(0.1)
	check.call("engine stops on empty tank", not engine_player.playing)
	riding_dozer = false
	dozer_speed = 0.0
	# effect sounds (v0.085): dig / crack / boom actually trigger
	var dig_before := 0
	for k in dig_counts:
		dig_before += int(dig_counts[k])
	var dig_at2 := Vector3(-2.0, height_at(-2.0, 23.5), 23.5)
	_explode(dig_at2, 0.55, 1, 0, 0.0)
	var dig_after := 0
	for k in dig_counts:
		dig_after += int(dig_counts[k])
	check.call("dig sound on spoon dig (material %s)" % str(dig_counts.keys()),
		dig_after > dig_before)
	sfx_last_msec.clear()
	var boom_before := int(sfx_counts["boom"])
	_explode(Vector3(-6.0, height_at(-6.0, 23.5), 23.5), 3.6, 6, 4, 0.0)
	check.call("boom sound on dynamite blast",
		int(sfx_counts["boom"]) > boom_before)
	sfx_last_msec.clear()
	var crack_before := int(sfx_counts["crack"])
	_play_sfx("crack")
	check.call("crack sound pool plays",
		sfx_players.size() == 8
		and int(sfx_counts["crack"]) > crack_before)
	# siren / fireworks / sheep sounds (v0.088)
	patrol_active = false
	for i in 30:
		_update_siren_audio(0.1)
	check.call("siren silent while parked", not siren_player.playing)
	patrol_active = true
	patrol_car.position = player.position + Vector3(8.0, 0.0, 0.0)
	for i in 30:
		_update_siren_audio(0.1)
	var siren_near := siren_level
	check.call("siren sounds while dispatched (level %.2f)" % siren_near,
		siren_player.playing and siren_near > 0.7)
	patrol_car.position = player.position + Vector3(80.0, 0.0, 0.0)
	for i in 30:
		_update_siren_audio(0.1)
	check.call("siren fades with distance (%.2f<%.2f)" % [siren_level, siren_near],
		siren_level < siren_near - 0.3)
	patrol_active = false
	for i in 40:
		_update_siren_audio(0.1)
	check.call("siren stops when heat is off", not siren_player.playing)
	sfx_last_msec.clear()
	var launch_before := int(sfx_counts["launch"])
	_launch_firework()
	check.call("firework launch whistle",
		int(sfx_counts["launch"]) > launch_before)
	sfx_last_msec.clear()
	var burst_before := int(sfx_counts["burst"])
	_burst_firework(player.position + Vector3(0, 18, 0),
		Color(1.0, 0.5, 0.3), false)
	check.call("firework burst crackle",
		int(sfx_counts["burst"]) > burst_before)
	sfx_last_msec.clear()
	var baa_before := int(sfx_counts["baa"])
	for m in mobs:
		if m.has("wool_mats"):  # a real surface sheep (mobs[0] is underground)
			(m["node"] as Node3D).position = \
				player.position + Vector3(3.0, 0.0, 0.0)
			break
	sheep_bleat_timer = 0.0
	sfx_last_msec.clear()  # an ambient bleat may throttle this one
	_update_sheep_bleats(0.1)
	check.call("nearby sheep bleats",
		int(sfx_counts["baa"]) > baa_before)
	# v0.181: the bleat itself is a low soft "mee" (the old synth
	# swept over a kilohertz and sounded like a rotating buzz).
	# Measure the generated samples: duration, peak, and pitch by
	# zero crossings over the steady middle of the call.
	var baa_stream: AudioStreamWAV = sfx_streams["baa"]
	var baa_data := baa_stream.data
	var baa_frames := baa_data.size() / 2
	var baa_peak := 0
	var baa_zc := 0
	var baa_prev := 0
	var zc_from := int(baa_stream.mix_rate * 0.15)
	var zc_to := int(baa_stream.mix_rate * 0.55)
	for fi in baa_frames:
		var sv := baa_data.decode_s16(fi * 2)
		baa_peak = maxi(baa_peak, absi(sv))
		if fi >= zc_from and fi < zc_to:
			if (baa_prev < 0 and sv >= 0) or (baa_prev > 0 and sv <= 0):
				baa_zc += 1
			baa_prev = sv
	var baa_hz := float(baa_zc) / (2.0 * 0.40)
	check.call("bleat is a low soft mee (%.2fs, ~%.0fHz, peak %.2f)"
		% [float(baa_frames) / baa_stream.mix_rate, baa_hz,
			float(baa_peak) / 12000.0],
		float(baa_frames) / baa_stream.mix_rate > 0.7
		and baa_hz > 260.0 and baa_hz < 390.0
		and float(baa_peak) / 12000.0 < 0.75)
	# v0.092 user reports: (1) digging never filled the bag,
	# (2) the bucket floated like a placed object -> Minecraft-style
	# hotbar. Real play check, last because it runs live physics:
	# stand at spawn, aim down at ground ~2.6 m ahead, dig once
	# with the spoon through smash(), stand still, and the soil
	# pieces must fly, land, and be sucked into the carried bag.
	riding_dozer = false
	riding_tank = false
	riding_airship = false
	bag_level = 0
	_clear_bag()
	tool_level = 0
	crime_points = 0.0
	_select_hotbar(0)
	for piece in fragments:
		if is_instance_valid(piece):
			piece.queue_free()
	fragments.clear()
	player.position = Vector3(24, height_at(24, 42) + 0.2, 42)
	player.velocity = Vector3.ZERO
	yaw = 0.0
	pitch = -0.7
	player.rotation.y = yaw
	camera.rotation.x = pitch
	smash_cooldown = 0.0
	await get_tree().physics_frame
	await get_tree().physics_frame
	player.velocity = Vector3.ZERO
	var collected_before_dig := rubble_collected
	smash()
	for i in 200:
		await get_tree().physics_frame
	check.call("spoon dig at play distance fills bag (%.1fkg, +%d pieces)"
		% [bag_kg, rubble_collected - collected_before_dig],
		bag_kg >= 1.0 and rubble_collected > collected_before_dig)
	check.call("bag slot shows the weight (%.1fkg)" % bag_kg,
		hotbar_btns.size() == HOTBAR_SLOTS
		and String(hotbar_btns[1].text).contains("%.1fkg" % bag_kg))
	# aiming far ahead digs nothing and says why, instead of
	# leaving pieces where the bag can never reach them
	var kg_before_far := bag_kg
	pitch = -0.12
	camera.rotation.x = pitch
	smash_cooldown = 0.0
	smash()
	for i in 30:  # v0.144: the hit lands at strike time
		await get_tree().physics_frame
	check.call("far dig refused with reach notice (%s)" % notice,
		notice.contains("遠すぎる") and bag_kg == kg_before_far)
	pitch = -0.55
	camera.rotation.x = pitch
	# hotbar selection is what the hand holds: bucket slot shows
	# the bucket (with hand) and hides the spoon, bag slot the bag
	_select_hotbar(2)
	check.call("bucket slot holds bucket in hand, spoon hidden",
		bucket_root.visible and not tool_view.visible
		and not bag_root.visible and bucket_root.get_child_count() >= 8)
	_select_hotbar(1)
	check.call("bag slot holds bag in hand",
		bag_root.visible and not bucket_root.visible
		and bag_fill_view.visible)
	# v0.140: no favor system - a fresh break is left alone for
	# its wait, then a villager claims it and walks over
	rebuild_queue.clear()
	for v in villagers:
		v["target"] = {}
		v["flee"] = 0.0
	var prio_v: Dictionary = villagers[1]
	(prio_v["node"] as Node3D).position = Vector3(0.0, height_at(0.0, 18.0), 18.0)
	rebuild_queue.append({"pos": Vector3(0.0, height_at(0.0, 10.0) + 0.6, 10.0),
		"size": Vector3(0.7, 0.75, 1.05), "color": Color(0.9, 0.85, 0.7),
		"hardness": 2, "wood": false, "kind": "house", "wait": 10.0})
	_update_villagers(0.1)
	check.call("villagers respect the rebuild wait",
		villagers.all(func(v): return (v["target"] as Dictionary).is_empty())
		and rebuild_queue.size() == 1)
	for entry in rebuild_queue:
		entry["wait"] = 0.0
	_update_villagers(0.1)
	check.call("villager claims the break once the wait ends",
		villagers.any(func(v): return not (v["target"] as Dictionary).is_empty())
		and rebuild_queue.is_empty())
	for v in villagers:
		v["target"] = {}
	rebuild_queue.clear()
	_select_hotbar(0)
	check.call("tool slot holds spoon in hand",
		tool_view.visible and not bag_root.visible)
	# v0.103 shop button: appears on approach with the amount, sells,
	# then offers the next bag, and is gone when you walk away
	riding_dozer = false
	riding_tank = false
	riding_airship = false
	pump_owned = false
	carrying_can = false
	market_active = false
	player.position = Vector3(24, height_at(24, 42) + 0.2, 42)
	_update_context_buttons()
	check.call("shop button hidden far from shops", not shop_btn.visible)
	bag_level = 0
	bag_kg = 10.0
	bag_value = 20
	bag_contents = {"土": {"kg": 10.0, "yen": 20}}
	money = 1000
	player.position = Vector3(RUBBLE_SHOP_POS.x,
		height_at(RUBBLE_SHOP_POS.x, RUBBLE_SHOP_POS.y + 3.0) + 0.2,
		RUBBLE_SHOP_POS.y + 3.0)
	_update_context_buttons()
	check.call("sell button at yard with amount (%s)" % shop_btn.text,
		shop_btn.visible and shop_btn.text.begins_with("売る ¥"))
	var money_before_sell := money
	_press_shop_btn()
	check.call("sell button sells, then buy next bag offered (%s)"
		% shop_btn.text, money > money_before_sell and bag_kg == 0.0
		and shop_btn.visible and shop_btn.text.begins_with("買う エコバッグ ¥200"))
	var money_before_bag := money
	_press_shop_btn()
	check.call("buy button buys the next bag",
		bag_level == 1 and money == money_before_bag - 200)
	player.position = Vector3(24, height_at(24, 42) + 0.2, 42)
	_update_context_buttons()
	check.call("shop button gone after leaving", not shop_btn.visible)
	# pump sale, jerrycan, night-market stall, vehicle sale
	player.position = Vector3(POND_POS.x + 2.6,
		height_at(POND_POS.x + 2.6, POND_POS.y - 1.6) + 0.2,
		POND_POS.y - 1.6)
	_update_context_buttons()
	check.call("pump buy button at pump sale (%s)" % shop_btn.text,
		shop_btn.visible and shop_btn.text.begins_with("ポンプを買う ¥"))
	money = PUMP_COST
	_press_shop_btn()
	check.call("pump buy button buys pump (bucket replaced)",
		pump_owned and money == 0)
	player.position = Vector3(PUMP_POS.x,
		height_at(PUMP_POS.x, PUMP_POS.y) + 0.2, PUMP_POS.y)
	money = 1000
	_update_context_buttons()
	check.call("jerrycan buy button at station (%s)" % shop_btn.text,
		shop_btn.visible and shop_btn.text.begins_with("携行缶を買う ¥"))
	_press_shop_btn()
	check.call("jerrycan buy button buys can",
		carrying_can and money == 1000 - CAN_COST)
	market_active = true
	var stall0: Dictionary = market_stalls[0]
	player.position = (stall0["pos"] as Vector3) + Vector3(0, 0.2, 2.5)
	money = 1000
	_update_context_buttons()
	check.call("no buy button at a lit pavilion (%s)" % shop_btn.text,
		not shop_btn.visible and money == 1000)
	market_active = false
	dozer_owned = false
	player.position = dozer.position + Vector3(3.0, 0.5, 0)
	money = DOZER_COST
	_update_context_buttons()
	check.call("vehicle buy button beside dozer (%s)" % shop_btn.text,
		shop_btn.visible
		and shop_btn.text.begins_with("ブルドーザーを買って乗る ¥"))
	_press_shop_btn()
	check.call("vehicle buy button buys and rides",
		dozer_owned and riding_dozer)
	_toggle_dozer()
	# v0.103 tap anywhere digs there: left / centre / right of screen
	player.position = Vector3(24, height_at(24, 42) + 0.2, 42)
	yaw = 0.0
	pitch = -0.85
	player.rotation.y = yaw
	camera.rotation.x = pitch
	player.velocity = Vector3.ZERO
	await get_tree().physics_frame
	await get_tree().physics_frame
	player.velocity = Vector3.ZERO
	var vp_size := get_viewport().get_visible_rect().size
	for fx in [0.2, 0.5, 0.8]:
		var destroyed_before_tap := destroyed
		smash_cooldown = 0.0
		smash(Vector2(vp_size.x * fx, vp_size.y * 0.75))
		for i in 40:  # v0.144: hit lands at strike time
			await get_tree().physics_frame
		check.call("tap at screen x=%.1f digs there" % fx,
			destroyed > destroyed_before_tap)
	var destroyed_before_sky := destroyed
	pitch = -0.05
	camera.rotation.x = pitch
	smash_cooldown = 0.0
	smash(Vector2(vp_size.x * 0.5, vp_size.y * 0.08))
	for i in 40:
		await get_tree().physics_frame
	check.call("tap at sky/far digs nothing, says unreachable (%s)" % notice,
		destroyed == destroyed_before_sky
		and (notice.contains("届かない") or notice.contains("遠すぎる")))
	pitch = -0.85
	camera.rotation.x = pitch
	# a drag is look/move, not a dig; a still tap is a dig
	var destroyed_before_drag := destroyed
	var yaw_before_drag := yaw
	var touch_down := InputEventScreenTouch.new()
	touch_down.index = 7
	touch_down.position = Vector2(vp_size.x * 0.8, vp_size.y * 0.6)
	touch_down.pressed = true
	_unhandled_input(touch_down)
	var touch_drag := InputEventScreenDrag.new()
	touch_drag.index = 7
	touch_drag.position = Vector2(vp_size.x * 0.6, vp_size.y * 0.6)
	touch_drag.relative = Vector2(-80, 0)
	_unhandled_input(touch_drag)
	var touch_up := InputEventScreenTouch.new()
	touch_up.index = 7
	touch_up.position = touch_drag.position
	touch_up.pressed = false
	_unhandled_input(touch_up)
	check.call("right drag looks around, does not dig",
		destroyed == destroyed_before_drag and yaw != yaw_before_drag)
	yaw = 0.0
	player.rotation.y = yaw
	await get_tree().physics_frame
	player.velocity = Vector3.ZERO
	var destroyed_before_tap2 := destroyed
	var tap_down := InputEventScreenTouch.new()
	tap_down.index = 8
	tap_down.position = Vector2(vp_size.x * 0.25, vp_size.y * 0.75)
	tap_down.pressed = true
	_unhandled_input(tap_down)
	var tap_up := InputEventScreenTouch.new()
	tap_up.index = 8
	tap_up.position = tap_down.position
	tap_up.pressed = false
	smash_cooldown = 0.0
	_unhandled_input(tap_up)
	for i in 40:
		await get_tree().physics_frame
	check.call("left-side still tap digs there",
		destroyed > destroyed_before_tap2)
	# buttons/hotbar eat their own taps before _unhandled_input
	check.call("shop/hotbar buttons consume taps (no dig through)",
		shop_btn.mouse_filter == Control.MOUSE_FILTER_STOP
		and (hotbar_btns[0] as Button).mouse_filter
		== Control.MOUSE_FILTER_STOP)
	# v0.123 multi-touch: left finger moves, right finger looks,
	# at the same time, and neither steals the other's job
	yaw = 0.0
	pitch = -0.3
	var mt_down := InputEventScreenTouch.new()
	mt_down.index = 11
	mt_down.position = Vector2(vp_size.x * 0.2, vp_size.y * 0.7)
	mt_down.pressed = true
	_unhandled_input(mt_down)
	var mt_drag := InputEventScreenDrag.new()
	mt_drag.index = 11
	mt_drag.position = mt_down.position + Vector2(0, -70)
	mt_drag.relative = Vector2(0, -70)
	_unhandled_input(mt_drag)
	check.call("left finger is move stick (fwd), view still",
		touch_move.y < -0.9 and yaw == 0.0)
	var lt_down := InputEventScreenTouch.new()
	lt_down.index = 12
	lt_down.position = Vector2(vp_size.x * 0.8, vp_size.y * 0.5)
	lt_down.pressed = true
	_unhandled_input(lt_down)
	var yaw_mt := yaw
	for step in [Vector2(30, 0), Vector2(-60, 0),
			Vector2(0, 30), Vector2(0, -60)]:
		var lt_drag := InputEventScreenDrag.new()
		lt_drag.index = 12
		lt_drag.position = lt_down.position + step
		lt_drag.relative = step
		_unhandled_input(lt_drag)
	check.call("right finger looks while left moves (yaw %.3f)" % yaw,
		touch_move.y < -0.9 and absf(yaw - yaw_mt) < 0.35
		and pitch > -0.75 and pitch < 0.15)
	# the emulated-mouse echo of those fingers must not turn the view
	var yaw_echo := yaw
	var echo_btn := InputEventMouseButton.new()
	echo_btn.button_index = MOUSE_BUTTON_LEFT
	echo_btn.pressed = true
	echo_btn.position = mt_down.position
	_unhandled_input(echo_btn)
	var echo_motion := InputEventMouseMotion.new()
	echo_motion.position = lt_down.position
	echo_motion.relative = Vector2(400, 300)
	_unhandled_input(echo_motion)
	check.call("emulated mouse echo ignored while fingers down",
		yaw == yaw_echo and not mouse_held)
	# a broken huge relative is clamped, never a view flip
	var yaw_huge := yaw
	var huge_drag := InputEventScreenDrag.new()
	huge_drag.index = 12
	huge_drag.position = lt_down.position + Vector2(900, 0)
	huge_drag.relative = Vector2(900, 0)
	_unhandled_input(huge_drag)
	check.call("huge relative clamped (dyaw %.3f)" % absf(yaw - yaw_huge),
		absf(yaw - yaw_huge) <= LOOK_MAX_REL * LOOK_SENS + 0.001)
	# a second left-side finger is tap-only, never becomes look
	var extra_down := InputEventScreenTouch.new()
	extra_down.index = 13
	extra_down.position = Vector2(vp_size.x * 0.25, vp_size.y * 0.4)
	extra_down.pressed = true
	_unhandled_input(extra_down)
	var yaw_extra := yaw
	var extra_drag := InputEventScreenDrag.new()
	extra_drag.index = 13
	extra_drag.position = extra_down.position + Vector2(80, 0)
	extra_drag.relative = Vector2(80, 0)
	_unhandled_input(extra_drag)
	check.call("second left finger cannot look",
		yaw == yaw_extra and move_touch_id == 11 and look_touch_id == 12)
	for idx in [11, 12, 13]:
		var up_ev := InputEventScreenTouch.new()
		up_ev.index = idx
		up_ev.position = Vector2(vp_size.x * 0.5, vp_size.y * 0.5)
		up_ev.pressed = false
		_unhandled_input(up_ev)
	check.call("fingers up: roles cleared, stick centred",
		move_touch_id == -1 and look_touch_id == -1
		and touch_move == Vector2.ZERO)
	# v0.123 guide order: full -> sell -> eco bag -> scoop, one at
	# a time, never to what cannot be afforded, done items rest
	var saved_money_g := money
	var saved_bag_g := bag_level
	var saved_tool_g := tool_level
	player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
	bag_level = 0
	tool_level = 0
	money = 0
	bag_kg = float(BAGS[0]["cap"])
	bag_value = 120
	_update_guide(0.0)
	check.call("guide: full bag -> sell, arrow+ring shown",
		guide_kind == "sell" and guide_arrow.visible
		and guide_ring.visible and guide_label.visible)
	bag_kg = 0.0
	bag_value = 0
	_update_guide(0.0)
	check.call("guide: empty and broke -> no guide", guide_kind == "")
	money = 250
	_update_guide(0.0)
	check.call("guide: afford eco bag -> bag next (not scoop)",
		guide_kind == "bag")
	bag_level = 1
	_update_guide(0.0)
	check.call("guide: eco bought, scoop unaffordable -> none",
		guide_kind == "")
	money = 300
	_update_guide(0.0)
	check.call("guide: afford scoop -> scoop next",
		guide_kind == "tool"
		and guide_ring_label.text.contains("子供用スコップ"))
	tool_level = 1
	_update_guide(0.0)
	check.call("guide: scoop bought -> guide rests", guide_kind == "")
	money = saved_money_g
	bag_level = saved_bag_g
	tool_level = saved_tool_g
	bag_kg = 0.0
	bag_value = 0
	yaw = 0.0
	pitch = -0.15
	# v0.105 town: districts apart, plots build in stages by villager
	check.call("districts apart (market/yard/koban/gas)",
		MARKET_SPOTS[0].distance_to(RUBBLE_SHOP_POS) > 10.0
		and KOBAN_POS.distance_to(PUMP_POS) > 10.0
		and RUBBLE_SHOP_POS.distance_to(Vector2(0, 27)) > 10.0
		and MARKET_SPOTS[0].distance_to(Vector2(0, 20)) > 10.0)
	check.call("building plots marked (%d)" % town_plots.size(),
		town_plots.size() == 23)  # v0.179 pondside plot added
	money = 20000
	player.position = Vector3(-9, height_at(-9, 2.5) + 0.2, 2.5)
	_update_context_buttons()
	check.call("build button at house plot (%s)" % shop_btn.text,
		shop_btn.visible and shop_btn.text.begins_with("建築を頼む 新しい家 ¥8000"))
	_press_shop_btn()
	var hplot: Dictionary = town_plots[0]
	check.call("paying starts construction, scaffold up",
		money == 12000 and int(hplot["state"]) == 1
		and (hplot["scaffold"] as Node3D).visible
		and int(hplot["shown"]) == 0)
	var villagers_before := villagers.size()
	for i in 400:
		_update_villagers(0.25)
		_update_town(0.25)
		if int(hplot["state"]) == 2:
			break
	check.call("villager builds house in stages (%d blocks)" % int(hplot["shown"]),
		int(hplot["state"]) == 2 and int(hplot["shown"]) > 40
		and not (hplot["scaffold"] as Node3D).visible)
	check.call("new resident moved in (%d villagers)" % villagers.size(),
		villagers.size() == villagers_before + 1)
	# v0.106: inn/warehouse/castle plots exist, inn builds + pays
	var kinds := []
	for tp in town_plots:
		kinds.append(String(tp["kind"]))
	check.call("town stage2 plots %s" % str(kinds),
		"inn" in kinds and "warehouse" in kinds and "castle" in kinds
		and (town_plots[5]["specs"] as Array).size() > 150)
	money = 20000
	_start_build(3)
	for i in 400:
		_update_villagers(0.25)
		_update_town(0.25)
		if int(town_plots[3]["state"]) == 2:
			break
	var money_before_income := money
	smithy_timer = 0.01
	_update_town(0.1)
	check.call("inn built and town income pays",
		int(town_plots[3]["state"]) == 2
		and money == money_before_income + 400)
	# v0.113: stone wall + watchtower defence plots build for real
	check.call("defence plots %s" % str(kinds),
		"stonewall" in kinds or town_plots.size() == 8)
	var sw_specs: Array = town_plots[6]["specs"]
	var wt_specs: Array = town_plots[7]["specs"]
	check.call("stonewall/watchtower specs (%d/%d blocks)" % [
		sw_specs.size(), wt_specs.size()],
		sw_specs.size() > 80 and wt_specs.size() > 60
		and int(sw_specs[0][3]) == 3)
	money = 30000
	_start_build(7)
	for i in 600:
		_update_villagers(0.25)
		_update_town(0.25)
		if int(town_plots[7]["state"]) == 2:
			break
	check.call("watchtower built in stages (%d blocks)" % int(town_plots[7]["shown"]),
		int(town_plots[7]["state"]) == 2
		and int(town_plots[7]["shown"]) == wt_specs.size())
	# v0.115: monster raid - fence holds them, gate lets them in,
	# bites break wood, tool hits damage and defeat them
	day_hour = 21.5
	money = 30000
	_start_build(2)
	for i in 600:
		_update_villagers(0.25)
		_update_town(0.25)
		if int(town_plots[2]["state"]) == 2:
			break
	check.call("fence built for raid test", _plot_built("fence")
		and _defence_at(-4.0) == "fence" and _defence_at(0.0) == "")
	for m in monsters:
		(m["node"] as Node3D).queue_free()
	monsters.clear()
	_start_raid(3)
	var gob_count := 0
	for m in monsters:
		if String(m.get("kind", "")) == "goblin" \
				and (m["node"] as Node3D).position.x > 40.0:
			gob_count += 1
	var north_count := 0
	for m in monsters:
		if String(m.get("from", "")) == "north":
			north_count += 1
	check.call("raid: 3S + 2E goblins + 2N, tower warns (%s, %d)"
		% [str(raid_warned_early), monsters.size()],
		monsters.size() == 7 and gob_count == 2 \
		and north_count == 2 and raid_warned_early)
	var m0: Dictionary = monsters[0]
	var m0node: Node3D = m0["node"]
	m0node.position = Vector3(-4.0, height_at(-4.0, 38.0), 38.0)
	for i in 40:
		_update_monsters(0.1)
	check.call("fence holds slime at the line (z=%.1f)" % m0node.position.z,
		m0node.position.z >= 36.6)
	var broken_before := defence_broken
	for i in 8:
		_monster_bite(m0)
		if defence_broken > broken_before:
			break
	check.call("bites break through wooden fence (%d)" % defence_broken,
		defence_broken > broken_before)
	var m1: Dictionary = monsters[1]
	var m1node: Node3D = m1["node"]
	m1node.position = Vector3(0.0, height_at(0.0, 38.0), 38.0)
	for i in 30:
		_update_monsters(0.1)
	check.call("slime slips through the gate gap (z=%.1f)" % m1node.position.z,
		m1node.position.z < 36.0)
	var hp_before := int(m1["hp"])
	_explode_blocks(m1node.position + Vector3(0, 0.4, 0), 0.55, 1)
	check.call("spoon hit damages slime (%d->%d)" % [hp_before, int(m1["hp"])],
		int(m1["hp"]) == hp_before - 1)
	var money_before_raid := money
	var defeated_before := monsters_defeated
	_explode_blocks(m1node.position + Vector3(0, 0.4, 0), 0.55, 99)
	check.call("defeated slime pays reward",
		monsters_defeated == defeated_before + 1
		and money >= money_before_raid + 150)
	for m in monsters:
		(m["node"] as Node3D).queue_free()
	monsters.clear()
	raid_active = false
	# v0.115: moat - dug trench, real bounded water, slimes slowed
	# and dissolved, bridge crossing dry, drained moat defends nothing
	money = 40000
	_start_build(8)
	for i in 900:
		_update_villagers(0.25)
		_update_town(0.25)
		if int(town_plots[8]["state"]) == 2:
			break
	check.call("moat built (%d blocks, vol %.0fL)" % [int(town_plots[8]["shown"]),
		float(moat_pool.get("volume", 0.0))],
		_plot_built("moat") and not moat_pool.is_empty()
		and float(moat_pool["volume"]) > 50000.0)
	check.call("moat trench dug below banks (h=%.1f)" % height_at(-8.0, 39.4),
		height_at(-8.0, 39.4) < height_at(-8.0, 44.0) - 1.0)
	check.call("moat water is real water, bridge is dry",
		_in_water(Vector3(-8.0, _pool_surface_y(moat_pool) - 0.3, 39.4))
		and not _in_moat_water(Vector2(0.0, 39.4))
		and _in_moat_water(Vector2(-8.0, 39.4)))
	day_hour = 21.5
	_start_raid(1, 0, 0)
	var mm: Dictionary = monsters[0]
	var mmnode: Node3D = mm["node"]
	mmnode.position = Vector3(-8.0, height_at(-8.0, 39.4), 39.4)
	var z_before := mmnode.position.z
	for i in 10:
		_update_monsters(0.1)
	check.call("slime slowed and sunk in moat (dz=%.2f y=%.1f surf=%.1f)"
		% [z_before - mmnode.position.z, mmnode.position.y,
		_pool_surface_y(moat_pool)],
		z_before - mmnode.position.z < 0.8
		and mmnode.position.y < _pool_surface_y(moat_pool))
	var mm_hp := int(mm["hp"])
	for i in 60:
		if monsters.is_empty():
			break
		mmnode.position.x = -8.0
		mmnode.position.z = 39.4
		_update_monsters(0.1)
	check.call("moat water dissolves slime (%d->%d)" % [mm_hp,
		int(mm["hp"]) if not monsters.is_empty() else 0],
		monsters.is_empty() or int(mm["hp"]) < mm_hp)
	for m in monsters:
		(m["node"] as Node3D).queue_free()
	monsters.clear()
	raid_active = false
	var moat_vol := float(moat_pool["volume"])
	_pool_take(moat_pool, moat_vol)
	check.call("drained moat is dry ground again",
		float(moat_pool["volume"]) == 0.0
		and not _in_moat_water(Vector2(-8.0, 39.4)))
	_pool_add(moat_pool, moat_vol)
	# v0.116: goblin - faster than a slime, wades the moat without
	# dissolving, club hits harder, pays more
	day_hour = 21.5
	raid_night_done = true
	raid_active = false
	_spawn_monster(Vector2(30.0, 14.0), "goblin")
	var gb: Dictionary = monsters[0]
	var gbnode: Node3D = gb["node"]
	var gb_from := Vector2(gbnode.position.x, gbnode.position.z)
	for i in 10:
		_update_monsters(0.1)
	check.call("goblin runs faster than slime (%.1fm in 1s, hp %d)"
		% [gb_from.distance_to(Vector2(gbnode.position.x, gbnode.position.z)),
		int(gb["hp"])],
		gb_from.distance_to(Vector2(gbnode.position.x, gbnode.position.z)) > 2.0
		and int(gb["hp"]) == 9)
	for i in 60:
		gbnode.position.x = -8.0
		gbnode.position.z = 39.4
		_update_monsters(0.1)
	check.call("goblin wades moat, does not dissolve (hp %d)" % int(gb["hp"]),
		int(gb["hp"]) == 9)
	hp = 100.0
	gbnode.position = player.position + Vector3(1.0, 0, 0)
	gb["attack_t"] = 0.0
	_update_monsters(0.016)
	check.call("goblin club hits for 10 (hp %.0f)" % hp, hp == 90.0)
	var money_before_gob := money
	_explode_blocks(gbnode.position + Vector3(0, 0.8, 0), 0.55, 99)
	check.call("defeated goblin pays 250", money == money_before_gob + 250)
	# v0.117: east fence - plot builds in stages, holds goblins at
	# x=36, gate gap lets them in, bites break the wood
	money = 20000
	_start_build(9)
	for i in 900:
		_update_villagers(0.25)
		_update_town(0.25)
		if int(town_plots[9]["state"]) == 2:
			break
	check.call("east fence built (%d blocks, gate open)" % int(town_plots[9]["shown"]),
		_plot_built("eastfence") and _east_defence_at(8.0) == "eastfence"
		and _east_defence_at(14.0) == "" and _east_defence_at(34.0) == "")
	day_hour = 21.5
	raid_night_done = true
	raid_active = false
	for v in villagers:  # keep the target the plaza, not a villager by the gate
		(v["node"] as Node3D).position = Vector3(0.0, height_at(0.0, -20.0), -20.0)
	_spawn_monster(Vector2(39.0, 8.0), "goblin")
	var eg: Dictionary = monsters[0]
	var egnode: Node3D = eg["node"]
	for i in 40:
		_update_monsters(0.1)
	check.call("east fence holds goblin at the line (x=%.1f)" % egnode.position.x,
		egnode.position.x >= 36.6)
	var ebroken_before := defence_broken
	for i in 8:
		_monster_bite(eg)
		if defence_broken > ebroken_before:
			break
	check.call("goblin bites break east fence wood (%d)" % defence_broken,
		defence_broken > ebroken_before)
	for m in monsters:
		(m["node"] as Node3D).queue_free()
	monsters.clear()
	_spawn_monster(Vector2(39.0, 14.0), "goblin")
	var gg: Dictionary = monsters[0]
	var ggnode: Node3D = gg["node"]
	for i in 40:
		_update_monsters(0.1)
	check.call("goblin slips through east gate gap (x=%.1f)" % ggnode.position.x,
		ggnode.position.x < 36.0)
	for m in monsters:
		(m["node"] as Node3D).queue_free()
	monsters.clear()
	raid_active = false
	# v0.118: gate doors - open by day, shut at night, swing for
	# the player, monsters bite the wood, villagers rebuild
	check.call("gate doors built on both gates (%d)" % gate_doors.size(),
		gate_doors.size() == 2)
	day_hour = 10.0
	player.position = Vector3(0.0, height_at(0.0, 10.0) + 0.2, 10.0)
	for i in 30:
		_update_gates(0.1)
	check.call("gates open by day, gaps passable",
		not _gate_closed("fence") and not _gate_closed("eastfence")
		and _defence_at(0.0) == "" and _east_defence_at(14.0) == "")
	day_hour = 21.5
	for i in 30:
		_update_gates(0.1)
	check.call("gates shut at night, gaps blocked",
		_gate_closed("fence") and _gate_closed("eastfence")
		and _defence_at(0.0) == "gate"
		and _east_defence_at(14.0) == "gate")
	_spawn_monster(Vector2(0.0, 38.5))
	var gm: Dictionary = monsters[0]
	var gmnode: Node3D = gm["node"]
	for i in 30:
		_update_monsters(0.1)
	check.call("shut south gate holds slime (z=%.1f)" % gmnode.position.z,
		gmnode.position.z >= 36.6)
	var gate_hp_before := int(_gate_door("fence")["hp"])
	for i in 3:
		_monster_bite(gm)
	check.call("bites damage the door wood (%d->%d)"
		% [gate_hp_before, int(_gate_door("fence")["hp"])],
		int(_gate_door("fence")["hp"]) == gate_hp_before - 3)
	player.position = Vector3(0.0, height_at(0.0, 33.5) + 0.2, 33.5)
	for i in 30:
		_update_gates(0.1)
	check.call("gate swings open for the player at night",
		not _gate_closed("fence"))
	player.position = Vector3(0.0, height_at(0.0, 10.0) + 0.2, 10.0)
	for i in 30:
		_update_gates(0.1)
	for i in 20:
		_monster_bite(gm)
		if bool(_gate_door("fence")["broken"]):
			break
	check.call("door breaks under bites, gap open again",
		bool(_gate_door("fence")["broken"]) and _defence_at(0.0) == "")
	_gate_door("fence")["repair_t"] = 0.05
	_update_gates(0.1)
	check.call("villagers rebuild the broken door",
		not bool(_gate_door("fence")["broken"])
		and int(_gate_door("fence")["hp"]) == 12)
	for m in monsters:
		(m["node"] as Node3D).queue_free()
	monsters.clear()
	raid_active = false
	# v0.124: east stone wall - plot builds, defence reads stone,
	# goblin held outside and stone takes far more bites than wood
	money = 40000
	_start_build(10)
	for i in 1200:
		_update_villagers(0.25)
		_update_town(0.25)
		if int(town_plots[10]["state"]) == 2:
			break
	check.call("east stone wall built (%d blocks)" % int(town_plots[10]["shown"]),
		_plot_built("eastwall") and _east_defence_at(8.0) == "eastwall"
		and _east_defence_at(34.0) == "")
	day_hour = 21.5
	raid_night_done = true
	raid_active = false
	_spawn_monster(Vector2(39.5, 8.0), "goblin")
	var wg: Dictionary = monsters[0]
	var wgnode: Node3D = wg["node"]
	for i in 40:
		_update_monsters(0.1)
	check.call("east stone wall holds goblin (x=%.1f)" % wgnode.position.x,
		wgnode.position.x >= 36.6)
	var wbroken_before := defence_broken
	for i in 5:
		_monster_bite(wg)
	check.call("5 bites do not break east stone (%d)" % defence_broken,
		defence_broken == wbroken_before)
	for i in 12:
		_monster_bite(wg)
		if defence_broken > wbroken_before:
			break
	check.call("continued bites eventually break stone (%d)" % defence_broken,
		defence_broken > wbroken_before)
	for m in monsters:
		(m["node"] as Node3D).queue_free()
	monsters.clear()
	raid_active = false
	# v0.133: north fence - plot builds, gate door, holds north
	# slimes at z=-24, gate gap passes by day, bites break wood
	money = 20000
	_start_build(11)
	for i in 1200:
		_update_villagers(0.25)
		_update_town(0.25)
		if int(town_plots[11]["state"]) == 2:
			break
	check.call("north fence built (%d blocks, gate door)" \
		% int(town_plots[11]["shown"]),
		_plot_built("northfence") \
		and _north_defence_at(-8.0) == "northfence" \
		and _north_defence_at(20.0) == "" \
		and not _gate_door("northfence").is_empty())
	day_hour = 21.5
	player.position = Vector3(0.0, height_at(0.0, 10.0) + 0.2, 10.0)
	for i in 30:
		_update_gates(0.1)
	check.call("north gate shut at night, gap blocked",
		_gate_closed("northfence") and _north_defence_at(0.0) == "gate")
	raid_night_done = true
	raid_active = false
	_spawn_monster(Vector2(-8.0, -27.0), "slime", "north")
	var nm: Dictionary = monsters[0]
	var nmnode: Node3D = nm["node"]
	for i in 40:
		_update_monsters(0.1)
	check.call("north fence holds slime at the line (z=%.1f)" \
		% nmnode.position.z, nmnode.position.z <= -24.6)
	var nbroken_before := defence_broken
	for i in 8:
		_monster_bite(nm)
		if defence_broken > nbroken_before:
			break
	check.call("bites break north fence wood (%d)" % defence_broken,
		defence_broken > nbroken_before)
	for m in monsters:
		(m["node"] as Node3D).queue_free()
	monsters.clear()
	day_hour = 13.0  # day (gate open), past the dawn-flee window
	for i in 30:
		_update_gates(0.1)
	_spawn_monster(Vector2(0.0, -27.0), "slime", "north")
	var ng: Dictionary = monsters[0]
	var ngnode: Node3D = ng["node"]
	for i in 40:
		_update_monsters(0.1)
	check.call("slime slips through open north gate (z=%.1f)" \
		% ngnode.position.z, ngnode.position.z > -24.0)
	for m in monsters:
		(m["node"] as Node3D).queue_free()
	monsters.clear()
	raid_active = false
	day_hour = 9.0
	# tree felling (v0.137): trunk bodies, wound + chips + sway on a
	# chop, topple away from the blow, fallen tree becomes wood
	# rubble and a stump that regrows
	var bodies := 0
	for rec in tree_records:
		if rec.get("body") != null:
			bodies += 1
	check.call("every trunk is a body (%d/%d)" % [bodies, tree_count],
		bodies == tree_count and tree_count >= 40)
	var chop_rec: Dictionary = {}
	for rec in tree_records:
		if int(rec["state"]) == 0:
			chop_rec = rec
	if chop_rec.is_empty():
		chop_rec = tree_records[tree_records.size() - 1]
		chop_rec["state"] = 0
		chop_rec["hp"] = chop_rec["max_hp"]
	var chop_pos: Vector3 = chop_rec["pos"]
	player.position = chop_pos + Vector3(0, 0.2, 2.2)
	var frag_before := fragments.size()
	var tree_hp_before := int(chop_rec["hp"])
	_chop_tree(chop_rec, chop_pos + Vector3(0, 1.0, 0.3), 1,
		Vector3(0, 0, -1))
	check.call("chop wounds the trunk (hp %d->%d, wound %s)"
		% [tree_hp_before, int(chop_rec["hp"]),
			str(chop_rec.get("wound") != null)],
		int(chop_rec["hp"]) == tree_hp_before - 1
		and chop_rec.get("wound") != null
		and fragments.size() > frag_before)
	check.call("chopped tree rocks (vel %.2f)" % float(chop_rec["lean_vel"]),
		float(chop_rec["lean_vel"]) > 0.2 and swaying_trees.has(chop_rec))
	var max_lean := 0.0
	for i in 90:
		_update_tree_motion(1.0 / 60.0)
		max_lean = maxf(max_lean, absf(float(chop_rec["lean_angle"])))
	for i in 600:
		_update_tree_motion(1.0 / 60.0)
	check.call("sway rises then settles (max %.3f, end %.4f)"
		% [max_lean, float(chop_rec["lean_angle"])],
		max_lean > 0.03 and absf(float(chop_rec["lean_angle"])) < 0.002
		and not swaying_trees.has(chop_rec))
	var felled_before := trees_felled
	while int(chop_rec["state"]) == 0:
		_chop_tree(chop_rec, chop_pos + Vector3(0, 1.0, 0.3), 4,
			Vector3(0, 0, -1))
	check.call("chopped through, tree topples (state %d)"
		% int(chop_rec["state"]),
		int(chop_rec["state"]) == 3 and falling_trees.has(chop_rec))
	for i in 240:
		_update_tree_motion(1.0 / 60.0)
	var wood_pieces := 0
	for piece in fragments:
		if is_instance_valid(piece) \
				and str(piece.get_meta("rubble_material", "")) == "木":
			wood_pieces += 1
	check.call("fallen tree is wood rubble + stump (felled %d, wood %d)"
		% [trees_felled, wood_pieces],
		trees_felled == felled_before + 1
		and int(chop_rec["state"]) == 2 and wood_pieces >= 12
		and regrowing_trees.any(func(e): return e["rec"] == chop_rec))
	# v0.141 material sounds: classification follows the terrain
	# painting rules, wet ground squelches, strides pace steps
	var mat_found := {}
	for gx in range(-90, 91, 3):
		for gz in range(-90, 91, 3):
			var gmat := _ground_material(float(gx), float(gz))
			if not mat_found.has(gmat):
				mat_found[gmat] = Vector2(gx, gz)
	check.call("ground materials all exist (%s)" % str(mat_found.keys()),
		mat_found.size() >= 5 and mat_found.has("sand")
		and mat_found.has("grass") and mat_found.has("rock"))
	var saved_wet2 := ground_wetness
	ground_wetness = 0.0
	var dry_mat := _step_material(0.0, 27.0)
	ground_wetness = 1.0
	var wet_mat := _step_material(0.0, 27.0)
	ground_wetness = saved_wet2
	check.call("soaked ground squelches (%s -> %s)" % [dry_mat, wet_mat],
		dry_mat in ["grass", "dirt"] and wet_mat == "mud")
	var streams_ok := true
	for kind in ["step_grass", "step_sand", "step_rock", "step_snow",
			"step_mud", "step_water", "dig_sand", "dig_rock", "dig_mud"]:
		streams_ok = streams_ok and sfx_streams.has(kind) \
			and (sfx_streams[kind] as AudioStreamWAV).data.size() > 4000
	check.call("material sound streams synthesized", streams_ok)
	var steps_before := 0
	for k in step_counts:
		steps_before += int(step_counts[k])
	step_accum = 0.0
	for i in 30:
		_update_footsteps(0.12, 7.0, true, false)  # 3.6 m of walking
	var steps_after := 0
	for k in step_counts:
		steps_after += int(step_counts[k])
	check.call("stride paces footsteps (%d in 3.6m)"
		% (steps_after - steps_before),
		steps_after - steps_before == 1)
	var air_before := steps_after
	for i in 30:
		_update_footsteps(0.12, 7.0, false, false)  # airborne: silent
	var air_after := 0
	for k in step_counts:
		air_after += int(step_counts[k])
	check.call("no footsteps in the air", air_after == air_before)
	# v0.142 airborne fines: dry ground dusts, soaked ground does
	# not; dust expands and drifts downwind; leaves flutter down
	# slowly; the mote pool is capped
	var clear_motes := func() -> void:
		for m in motes:
			if is_instance_valid(m["node"]):
				(m["node"] as Node).queue_free()
		motes.clear()
	clear_motes.call()
	var saved_wet3 := ground_wetness
	ground_wetness = 0.0
	_dig_dust(Vector3(0, height_at(0, 27), 27), 1.0, 2)
	var dry_dust := motes.size()
	clear_motes.call()
	ground_wetness = 1.0
	_dig_dust(Vector3(0, height_at(0, 27), 27), 1.0, 2)
	var wet_dust := motes.size()
	clear_motes.call()
	ground_wetness = saved_wet3
	check.call("dry dig dusts, soaked dig does not (%d vs %d)"
		% [dry_dust, wet_dust], dry_dust >= 10 and wet_dust <= dry_dust / 4)
	var saved_wind_dir := wind_dir
	var saved_wind_str := wind_strength
	wind_dir = Vector2(1, 0)
	wind_strength = 1.2
	_spawn_motes(Vector3(0, 3, 27), Color(0.6, 0.5, 0.4), 1,
		"dust", 0.2, 3.0, 0.25, 0.32)
	var dust_node: MeshInstance3D = motes[0]["node"]
	var dust_x0 := dust_node.position.x
	var dust_s0 := dust_node.scale.x
	for i in 60:
		_update_motes(1.0 / 60.0)
	check.call("dust expands and drifts downwind (dx %.2f, scale %.2f->%.2f)"
		% [dust_node.position.x - dust_x0, dust_s0, dust_node.scale.x],
		dust_node.position.x - dust_x0 > 0.35
		and dust_node.scale.x > dust_s0 * 1.4)
	clear_motes.call()
	_spawn_motes(Vector3(0, 6, 27), Color(0.3, 0.58, 0.24), 1,
		"leaf", 0.1, 4.0, 0.17, 0.95)
	var leaf_node: MeshInstance3D = motes[0]["node"]
	var leaf_y0 := leaf_node.position.y
	var leaf_x0 := leaf_node.position.x
	for i in 60:
		_update_motes(1.0 / 60.0)
	var leaf_fall := leaf_y0 - leaf_node.position.y
	check.call("leaf flutters down slowly, rides wind (fall %.2f, dx %.2f)"
		% [leaf_fall, leaf_node.position.x - leaf_x0],
		leaf_fall > 0.15 and leaf_fall < 1.1
		and leaf_node.position.x - leaf_x0 > 0.25)
	clear_motes.call()
	wind_dir = saved_wind_dir
	wind_strength = saved_wind_str
	_spawn_motes(Vector3(0, 3, 27), Color(0.6, 0.5, 0.4), 420,
		"dust", 1.0, 2.0, 0.25, 0.3)
	check.call("mote pool capped (%d)" % motes.size(), motes.size() <= 300)
	clear_motes.call()
	var saw_before := int(mote_counts.get("sawdust", 0))
	var leaf_before := int(mote_counts.get("leaf", 0))
	for rec in tree_records:
		if int(rec["state"]) == 0:
			_chop_tree(rec, (rec["pos"] as Vector3) + Vector3(0, 1, 0),
				2, Vector3(0, 0, -1))
			break
	check.call("chop sprays sawdust and shakes leaves (%d/%d)"
		% [int(mote_counts.get("sawdust", 0)) - saw_before,
			int(mote_counts.get("leaf", 0)) - leaf_before],
		int(mote_counts.get("sawdust", 0)) > saw_before
		and int(mote_counts.get("leaf", 0)) > leaf_before)
	clear_motes.call()
	ground_wetness = 0.0
	player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
	var heel_before := int(mote_counts.get("dust", 0))
	step_accum = 99.0
	_update_footsteps(0.1, 6.0, true, false)
	ground_wetness = 1.0
	step_accum = 99.0
	_update_footsteps(0.1, 6.0, true, false)
	ground_wetness = saved_wet3
	check.call("running heels dust dry dirt only (%d)"
		% (int(mote_counts.get("dust", 0)) - heel_before),
		int(mote_counts.get("dust", 0)) - heel_before == 5)
	clear_motes.call()
	# v0.143 gait & gaze: grazing head-down and still, a close
	# player lifts the head to watch, diagonal trot legs, and a
	# villager turns to an idle-nearby player and blinks
	var gs: Dictionary = {}
	for m in mobs:
		if m.has("wool_mats"):
			gs = m
			break
	var gnode: Node3D = gs["node"]
	player.position = Vector3(0, height_at(0, 44) + 0.2, 44)
	gnode.position = Vector3(0, height_at(0, 20), 20)
	gnode.rotation.y = 0.0
	gs["mode"] = "graze"
	gs["timer"] = 30.0
	gs["vel"] = Vector3.ZERO
	var gait_pos0 := gnode.position
	for i in 25:
		_update_sheep(0.1, float(i) * 0.1)
	var ghead: Node3D = gs["head"]
	check.call("sheep grazes head-down, standing still (pitch %.2f)"
		% ghead.rotation.x,
		ghead.rotation.x > 0.5
		and Vector2(gnode.position.x - gait_pos0.x,
			gnode.position.z - gait_pos0.z).length() < 0.05)
	player.position = Vector3(2.4, height_at(2.4, 20) + 0.2, 20)
	gs["look_cool"] = 0.0
	for i in 8:
		_update_sheep(0.1, 3.0 + float(i) * 0.1)
	check.call("close player lifts sheep head to watch (mode %s, yaw %.2f)"
		% [String(gs.get("mode", "")), ghead.rotation.y],
		String(gs.get("mode", "")) == "look"
		and absf(ghead.rotation.y) > 0.3
		and int(gs.get("looks", 0)) >= 1)
	player.position = Vector3(0, height_at(0, 44) + 0.2, 44)
	gs["mode"] = "walk"
	gs["timer"] = 30.0
	gs["dir"] = 0.0
	var trot_ok := false
	for i in 60:
		_update_sheep(0.05, 6.0 + float(i) * 0.05)
		var gl: Array = gs["legs"]
		var l0 := (gl[0] as Node3D).rotation.x
		if absf(l0) > 0.25:
			trot_ok = absf(l0 - (gl[3] as Node3D).rotation.x) < 0.06 \
				and absf(l0 + (gl[1] as Node3D).rotation.x) < 0.06
			break
	check.call("sheep trot is diagonal (opposite legs together)", trot_ok)
	var gv: Dictionary = villagers[0]
	var gvnode: Node3D = gv["node"]
	var saved_queue := rebuild_queue.duplicate()
	rebuild_queue.clear()
	var saved_market := market_active
	market_active = false
	day_hour = 10.0
	gv["target"] = {}
	gv["build"] = -1
	gv["flee"] = 0.0
	gv["timer"] = 1.1
	gvnode.position = Vector3(-6, height_at(-6, 20), 20)
	gvnode.rotation.y = 0.0
	player.position = Vector3(-3.2, height_at(-3.2, 20) + 0.2, 20)
	for i in 12:
		_update_villagers(0.05)
	var gvhead: Node3D = gv["head"]
	check.call("idle villager turns head to nearby player (yaw %.2f)"
		% gvhead.rotation.y, gvhead.rotation.y > 0.35)
	gv["blink_t"] = 0.01
	_update_villagers(0.05)
	var veye: Node3D = (gv["eyes"] as Array)[0]
	check.call("villager blinks (eye scale %.2f)" % veye.scale.y,
		veye.scale.y < 0.5)
	rebuild_queue = saved_queue
	market_active = saved_market

	# ---- v0.158 scenario tests (user 2026-12-21): play the actual
	# sequence, not just counts. Wall dent->crack->hole, footing
	# on blocks, digging straight down, guide sell->buy->buy.
	set_physics_process(false)
	# wall: 3x3 test wall, spoon hits the centre block
	var twall: Array = []
	var tw_base := Vector3(34.0, height_at(34.0, 44.0), 44.0)
	for ry in 3:
		for rx in 3:
			var tb := _block(tw_base + Vector3((rx - 1) * 0.5,
				0.3 + ry * 0.53, 0), Vector3(0.48, 0.5, 0.4),
				Color(0.9, 0.82, 0.7), 0.6)
			tb.set_meta("hardness", 1)
			tb.set_meta("wood", true)
			twall.append(tb)
	await get_tree().physics_frame
	await get_tree().physics_frame
	var tw_center: RigidBody3D = twall[4]
	var tw_hit := tw_center.global_position + Vector3(0, 0, 0.2)
	var chips_before := wall_chips
	_explode(tw_hit, 0.55, 1, 0, 0.0, Vector3(0, 0, 1))
	var alive1 := 0
	for tb in twall:
		if is_instance_valid(tb) and not tb.is_queued_for_deletion():
			alive1 += 1
	check.call("spoon hit 1 dents one wall block, wall stands (%d/9, hp %.1f)"
		% [alive1, float(tw_center.get_meta("hp", -1))],
		alive1 == 9 and wall_chips == chips_before + 1
		and tw_center.has_meta("crack_root"))
	_explode(tw_hit, 0.55, 1, 0, 0.0, Vector3(0, 0, 1))
	var alive2 := 0
	for tb in twall:
		if is_instance_valid(tb) and not tb.is_queued_for_deletion():
			alive2 += 1
	check.call("spoon hit 2 cracks deeper, still no hole (%d/9)" % alive2,
		alive2 == 9)
	_explode(tw_hit, 0.55, 1, 0, 0.0, Vector3(0, 0, 1))
	await get_tree().physics_frame
	var alive3 := 0
	for tb in twall:
		if is_instance_valid(tb) and not tb.is_queued_for_deletion():
			alive3 += 1
	check.call("spoon hit 3 opens one-block hole, neighbours stay (%d/9)"
		% alive3, alive3 == 8
		and (not is_instance_valid(tw_center)
			or tw_center.is_queued_for_deletion()))
	for tb in twall:
		if is_instance_valid(tb):
			tb.queue_free()
	# footing: step up onto a block, walk across, jump, walk off
	var plat_base := Vector3(28.0, height_at(28.0, 44.0), 44.0)
	var plat: Array = []
	for i in 4:
		var pb := _block(plat_base + Vector3(i * 0.55, 0.25, 0),
			Vector3(0.52, 0.5, 0.9), Color(0.6, 0.55, 0.5), 1.0)
		plat.append(pb)
	await get_tree().physics_frame
	await get_tree().physics_frame
	yaw = -PI / 2.0  # face +x
	player.position = plat_base + Vector3(-1.6, 0.15, 0)
	player.velocity = Vector3.ZERO
	for i in 20:
		_walk(1.0 / 60.0, Vector2.ZERO)
		await get_tree().physics_frame
	var ground_y0 := player.position.y
	var stepped := false
	for i in 90:
		_walk(1.0 / 60.0, Vector2(0, -1))
		await get_tree().physics_frame
		if player.position.y > ground_y0 + 0.35:
			stepped = true
			break
	check.call("walk steps up onto a block (y %.2f -> %.2f, x %.1f)"
		% [ground_y0, player.position.y, player.position.x],
		stepped and player.position.x > plat_base.x - 0.6)
	# settle on top, then buffered jump from the block
	for i in 15:
		_walk(1.0 / 60.0, Vector2.ZERO)
		await get_tree().physics_frame
	var top_y := player.position.y
	jump_buffer_t = 0.22
	var jumped := false
	for i in 30:
		_walk(1.0 / 60.0, Vector2.ZERO)
		await get_tree().physics_frame
		if player.position.y > top_y + 0.5:
			jumped = true
			break
	check.call("jump works standing on a block (y %.2f -> %.2f)"
		% [top_y, player.position.y], jumped)
	for i in 60:
		_walk(1.0 / 60.0, Vector2.ZERO)
		await get_tree().physics_frame
	# walk off the far edge back to the ground
	for i in 240:
		_walk(1.0 / 60.0, Vector2(0, -1))
		await get_tree().physics_frame
		if player.position.x > plat_base.x + 2.8:
			break
	for i in 40:
		_walk(1.0 / 60.0, Vector2.ZERO)
		await get_tree().physics_frame
	var off_ground := height_at(player.position.x, player.position.z)
	check.call("walk off block edge reaches ground (x %.1f y %.2f ground %.2f)"
		% [player.position.x, player.position.y, off_ground],
		player.position.x > plat_base.x + 2.8
		and absf(player.position.y - off_ground) < 0.4)
	for pb in plat:
		if is_instance_valid(pb):
			pb.queue_free()
	# digging straight down: sink smoothly, never bounce up
	player.position = Vector3(-24.0, height_at(-24.0, 44.0) + 0.15, 44.0)
	player.velocity = Vector3.ZERO
	for i in 20:
		_walk(1.0 / 60.0, Vector2.ZERO)
		await get_tree().physics_frame
	var dig_y0 := player.position.y
	var dig_max_y := dig_y0
	for hit_i in 6:
		_explode(Vector3(player.position.x,
			height_at(player.position.x, player.position.z),
			player.position.z), 0.55, 1, 0, 0.0, Vector3.UP)
		for i in 12:
			_walk(1.0 / 60.0, Vector2.ZERO)
			await get_tree().physics_frame
			dig_max_y = maxf(dig_max_y, player.position.y)
	check.call("digging straight down sinks without bouncing (y %.2f -> %.2f, max %.2f)"
		% [dig_y0, player.position.y, dig_max_y],
		player.position.y < dig_y0 - 0.08 and dig_max_y < dig_y0 + 0.12)
	# guide sequence: full bag -> arrow+ring -> arrive, sell button
	# -> sell -> eco-bag guide -> buy -> scoop guide -> buy -> done
	bag_level = 0
	tool_level = 0
	money = 0
	bag_kg = float(BAGS[0]["cap"])
	bag_value = 600
	bag_contents.clear()
	player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
	_update_guide(0.0)
	check.call("guide full bag: arrow at feet + dotted ring at yard (%s)"
		% guide_kind,
		guide_kind == "sell" and guide_arrow.visible and guide_ring.visible)
	player.position = Vector3(RUBBLE_SHOP_POS.x + 2.0,
		height_at(RUBBLE_SHOP_POS.x + 2.0, RUBBLE_SHOP_POS.y) + 0.2,
		RUBBLE_SHOP_POS.y)
	_update_guide(0.0)
	_update_context_buttons()
	check.call("guide arrival: arrow gone, ring + sell button (%s)"
		% shop_btn.text,
		not guide_arrow.visible and guide_ring.visible
		and shop_btn.visible and shop_btn.text.begins_with("売る"))
	# v0.181: press the button through the real viewport input
	# path (finger touch), never by calling its handler -- that is
	# how the dead-on-phone sell button passed every earlier check
	var guide_money_before := money
	var guide_destroyed_before := destroyed
	await _test_tap_button(shop_btn, true)
	_update_guide(0.0)
	_update_context_buttons()
	check.call("touch sell: money up, bag empty, eco-bag guide (%s / %s)"
		% [guide_kind, shop_btn.text],
		money > guide_money_before and bag_kg <= 0.05
		and destroyed == guide_destroyed_before
		and guide_kind == "bag" and guide_ring.visible
		and shop_btn.visible and shop_btn.text.contains("エコバッグ"))
	await _test_tap_button(shop_btn, false)  # mouse click path too
	_update_guide(0.0)
	_update_context_buttons()
	check.call("after eco bag: scoop guide + buy button (%s / %s)"
		% [guide_kind, shop_btn.text],
		bag_level == 1 and guide_kind == "tool" and guide_ring.visible
		and shop_btn.visible and shop_btn.text.contains("子供用スコップ"))
	await _test_tap_button(shop_btn, true)
	_update_guide(0.0)
	check.call("after scoop: guide finished and cleared (tool %d)"
		% tool_level,
		tool_level == 1 and guide_kind == ""
		and not guide_arrow.visible and not guide_ring.visible)
	# hotbar switch + shop button disappears away from shops
	_select_hotbar(1)
	var hb_ok := hotbar_slot == 1
	_select_hotbar(0)
	player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
	_update_context_buttons()
	check.call("hotbar switches, shop button gone away from shop",
		hb_ok and hotbar_slot == 0 and not shop_btn.visible)
	# ---- v0.160 scenario tests part 2: move/jump/dig-collect/
	# swim/vehicle as played sequences (user 2026-12-21)
	bag_level = 0
	tool_level = 0
	bag_kg = 0.0
	bag_value = 0
	bag_contents.clear()
	_select_hotbar(0)
	# walk four directions from one spot, facing -z
	yaw = 0.0
	pitch = -0.55
	var walk_home := Vector3(24.0, height_at(24.0, 42.0) + 0.2, 42.0)
	var walk_dirs: Array = [Vector2(0, -1), Vector2(0, 1),
		Vector2(-1, 0), Vector2(1, 0)]
	var walk_expect: Array = [Vector2(0, -1), Vector2(0, 1),
		Vector2(-1, 0), Vector2(1, 0)]
	var walk_ok := true
	var walk_detail := ""
	for di in 4:
		player.position = walk_home
		player.velocity = Vector3.ZERO
		for i in 12:
			_walk(1.0 / 60.0, Vector2.ZERO)
			await get_tree().physics_frame
		var w_start := Vector2(player.position.x, player.position.z)
		for i in 36:
			_walk(1.0 / 60.0, walk_dirs[di])
			await get_tree().physics_frame
		var w_disp := Vector2(player.position.x, player.position.z) - w_start
		var w_along: float = w_disp.dot(walk_expect[di])
		var w_side: float = absf(w_disp.dot(
			Vector2(-walk_expect[di].y, walk_expect[di].x)))
		walk_detail += " %.1f/%.1f" % [w_along, w_side]
		if w_along < 1.5 or w_side > 0.9:
			walk_ok = false
	check.call("scenario walk four directions (along/side:%s)" % walk_detail,
		walk_ok)
	# ground jump: rises, then lands back on the ground
	player.position = walk_home
	player.velocity = Vector3.ZERO
	for i in 15:
		_walk(1.0 / 60.0, Vector2.ZERO)
		await get_tree().physics_frame
	var jump_y0 := player.position.y
	jump_buffer_t = 0.22
	var jump_peak := jump_y0
	for i in 90:
		_walk(1.0 / 60.0, Vector2.ZERO)
		await get_tree().physics_frame
		jump_peak = maxf(jump_peak, player.position.y)
	check.call("scenario ground jump rises and lands (peak +%.2f, end %.2f)"
		% [jump_peak - jump_y0, player.position.y - jump_y0],
		jump_peak > jump_y0 + 0.7
		and absf(player.position.y - jump_y0) < 0.35)
	# spoon dig at play distance -> rubble flies -> bag fills
	player.position = walk_home
	player.velocity = Vector3.ZERO
	yaw = 0.0
	pitch = -0.7
	player.rotation.y = yaw
	camera.rotation.x = pitch
	for i in 10:
		_walk(1.0 / 60.0, Vector2.ZERO)
		await get_tree().physics_frame
	var dig_kg0 := bag_kg
	for hit_i in 8:
		smash_cooldown = 0.0
		smash()
		for i in 45:
			_update_tool_swing(1.0 / 60.0)
			_update_rubble_bag(1.0 / 60.0)
			await get_tree().physics_frame
	for i in 150:
		_update_rubble_bag(1.0 / 60.0)
		await get_tree().physics_frame
	check.call("scenario spoon digs collect into bag (%.1fkg)" % bag_kg,
		bag_kg > dig_kg0 + 2.0)
	# near-full bag: one more dig tops it up and guide points to yard
	bag_kg = float(BAGS[0]["cap"]) - 1.0
	# fresh ground: the first hole is deep, pieces land out of reach
	player.position = Vector3(19.0, height_at(19.0, 42.0) + 0.2, 42.0)
	player.velocity = Vector3.ZERO
	for i in 10:
		_walk(1.0 / 60.0, Vector2.ZERO)
		await get_tree().physics_frame
	for hit_i in 6:
		smash_cooldown = 0.0
		smash()
		for i in 45:
			_update_tool_swing(1.0 / 60.0)
			_update_rubble_bag(1.0 / 60.0)
			await get_tree().physics_frame
		if bag_kg >= float(BAGS[0]["cap"]) - 0.05:
			break
	for i in 150:
		_update_rubble_bag(1.0 / 60.0)
		await get_tree().physics_frame
	_update_guide(0.0)
	check.call("scenario bag fills to cap, guide to yard (%.1f/%.0fkg %s)"
		% [bag_kg, float(BAGS[0]["cap"]), guide_kind],
		bag_kg >= float(BAGS[0]["cap"]) - 0.05 and guide_kind == "sell")
	bag_kg = 0.0
	bag_value = 0
	_update_guide(0.0)
	# swimming: buoyancy lifts, forward swim moves, oxygen drains
	# while the eye is under, then refills at the surface
	player.position = Vector3(78.0, -2.2, 0.0)
	player.velocity = Vector3.ZERO
	yaw = -PI / 2.0  # face +x, out to sea
	oxygen = 100.0
	var swim_start := player.position
	for i in 60:
		_walk(1.0 / 60.0, Vector2(0, -1))
		_update_underwater(1.0 / 60.0)
		await get_tree().physics_frame
	check.call("scenario swim: buoyancy + forward + oxygen (y %.1f->%.1f x +%.1f O2 %.0f)"
		% [swim_start.y, player.position.y,
			player.position.x - swim_start.x, oxygen],
		player.position.y > swim_start.y + 0.7
		and player.position.x > swim_start.x + 1.2 and oxygen < 99.5)
	for i in 180:
		_walk(1.0 / 60.0, Vector2.ZERO)
		_update_underwater(1.0 / 60.0)
		await get_tree().physics_frame
	check.call("scenario swim: floats at surface, oxygen refills (y %.1f O2 %.0f)"
		% [player.position.y, oxygen],
		player.position.y > SEA_Y - 1.1 and oxygen > 95.0)
	# vehicle: ride button beside it -> ride -> drive -> exit ->
	# button gone away from vehicles
	dozer_owned = true
	fuel = maxf(fuel, 50.0)
	blade_down = false
	player.position = dozer.position + Vector3(2.5, 0.6, 0)
	player.velocity = Vector3.ZERO
	_update_context_buttons()
	var ride_shown: bool = ride_btn.visible and ride_btn.text == "乗る"
	_toggle_vehicle()
	var riding_now := riding_dozer
	_update_context_buttons()
	var exit_shown: bool = ride_btn.visible and ride_btn.text == "降りる"
	var dozer_start := dozer.position
	for i in 90:
		_update_dozer(1.0 / 60.0, 1.0, 0.0)
		await get_tree().physics_frame
	var dozer_moved := Vector2(dozer.position.x - dozer_start.x,
		dozer.position.z - dozer_start.z).length()
	_toggle_vehicle()
	player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
	_update_context_buttons()
	check.call("scenario vehicle ride/drive/exit (moved %.1fm)" % dozer_moved,
		ride_shown and riding_now and exit_shown
		and dozer_moved > 2.0 and not riding_dozer
		and not ride_btn.visible)
	# ---- v0.160 scenario part 3 (total inspection): tree, town,
	# defence, cave rope as played sequences
	# tree: chop a standing trunk until it topples, fallen trunk
	# becomes rubble pieces on the ground
	var fell_rec: Dictionary = {}
	for rec in tree_records:
		if int(rec["state"]) == 0:
			fell_rec = rec
			break
	var felled_before160 := trees_felled
	var fell_hits := 0
	if not fell_rec.is_empty():
		var cbase: Vector3 = fell_rec["pos"]
		player.position = cbase + Vector3(1.4, 0.4, 0)
		while int(fell_rec["state"]) == 0 and fell_hits < 30:
			_chop_tree(fell_rec, cbase + Vector3(0.2, 1.0, 0), 2,
				Vector3(1, 0, 0))
			fell_hits += 1
		for i in 30:
			_update_tree_motion(0.1)
	check.call("scenario tree chopped down, trunk rubble (%d hits)" % fell_hits,
		not fell_rec.is_empty() and int(fell_rec["state"]) == 2
		and trees_felled == felled_before160 + 1)
	# town: pay for an unbuilt plot, builder on site, three stages
	# rise, plot completes and its sign says so
	var plot_i := -1
	for i in town_plots.size():
		if int(town_plots[i]["state"]) == 0:
			plot_i = i
			break
	var plot_ok := plot_i < 0  # everything already built also passes
	var plot_name := "all built"
	if plot_i >= 0:
		plot_name = String(town_plots[plot_i]["name"])
		money = int(town_plots[plot_i]["cost"]) + 1000
		smithy_timer = 9999.0  # town income must not skew the price check
		var money_before_plot := money
		_start_build(plot_i)
		if not villagers.is_empty():
			villagers[0]["build"] = plot_i  # deterministic builder
			var vnode: Node3D = villagers[0]["node"]
			var ppos: Vector2 = town_plots[plot_i]["pos"]
			vnode.position = Vector3(ppos.x + 2.0,
				height_at(ppos.x + 2.0, ppos.y) + 0.2, ppos.y)
		for stage_i in 3:
			_update_town(6.1)
		plot_ok = int(town_plots[plot_i]["state"]) == 2 \
			and money == money_before_plot - int(town_plots[plot_i]["cost"]) \
			and int(town_plots[plot_i]["shown"]) \
				== (town_plots[plot_i]["specs"] as Array).size()
	check.call("scenario town plot paid, built in stages (%s)" % plot_name,
		plot_ok)
	# defence: night slime advances on the village, spoon hits hurt
	# it, defeating it pays out and clears the raid
	day_hour = 21.5
	raid_night_done = true
	raid_active = true
	_spawn_monster(Vector2(-4.0, 44.0))
	var def_m: Dictionary = monsters[monsters.size() - 1]
	var def_node: Node3D = def_m["node"]
	var def_z0 := def_node.position.z
	for i in 20:
		_update_monsters(0.1)
	var def_advanced := def_node.position.z < def_z0 - 0.5
	var def_money0 := money
	var def_hp0 := int(def_m["hp"])
	_explode_blocks(def_node.position + Vector3(0, 0.4, 0), 0.55, 1)
	var def_hurt := int(def_m["hp"]) == def_hp0 - 1
	_explode_blocks(def_node.position + Vector3(0, 0.4, 0), 0.55, 99)
	check.call("scenario night defence: advance, hurt, defeat pays",
		def_advanced and def_hurt and monsters.is_empty()
		and money >= def_money0 + 150 and not raid_active)
	# cave: the rope dropped at breakthrough hangs from rim to cave
	# floor and climbing it raises the player out
	var rope_ok := false
	if not cave_ropes.is_empty():
		var rp: Vector3 = cave_ropes[0]["pos"]
		player.position = Vector3(rp.x, float(cave_ropes[0]["bottom_y"]) + 0.3, rp.z)
		rope_ok = not _near_cave_rope().is_empty() \
			and _climb_velocity(true, false) > 3.0 \
			and rp.y > float(cave_ropes[0]["bottom_y"]) + 3.0
	check.call("scenario cave rope climb out (rim to floor)", rope_ok)
	# ---- v0.161 scenario part 4: helper robot end to end.
	# Buy at the yard (too poor first), dig rubble, robot picks
	# it up, wait/follow orders, full load hauled back and sold,
	# low battery returns to charge. Input to result, as played.
	robot_owned = false
	robot_mode = "collect"
	robot_state = "display"
	robot_kg = 0.0
	robot_contents.clear()
	robot_battery = 100.0
	robot_target = null
	robot.position = Vector3(ROBOT_HOME.x,
		height_at(ROBOT_HOME.x, ROBOT_HOME.y) + 0.12, ROBOT_HOME.y)
	robot_yaw = -PI / 2.0
	robot.rotation.y = robot_yaw
	bag_level = 0
	bag_kg = 0.0
	bag_value = 0
	bag_contents.clear()
	tool_level = 0
	money = 5000
	player.position = Vector3(ROBOT_HOME.x + 2.6,
		height_at(ROBOT_HOME.x + 2.6, ROBOT_HOME.y) + 0.2, ROBOT_HOME.y)
	player.velocity = Vector3.ZERO
	_update_context_buttons()
	var robot_poor_btn: bool = shop_btn.visible \
		and shop_action == "robot" \
		and shop_btn.text.contains("あと¥7000")
	_press_shop_btn()
	check.call("scenario robot: too poor shows shortfall, no sale (%s)"
		% shop_btn.text,
		robot_poor_btn and not robot_owned and money == 5000)
	money = ROBOT_COST + 3000
	_update_context_buttons()
	var robot_buy_btn: bool = shop_btn.visible \
		and shop_btn.text.contains("お手伝いロボットを買う")
	_press_shop_btn()
	_update_context_buttons()
	check.call("scenario robot: bought for ¥12,000, mode button beside it",
		robot_buy_btn and robot_owned and money == 3000
		and robot_mode == "collect" and robot_btn.visible)
	# dig fresh rubble near the yard with the iron shovel, then
	# step away so the player's bag does not take it all
	tool_level = 2
	player.position = Vector3(-8.0, height_at(-8.0, 34.0) + 0.2, 34.0)
	player.velocity = Vector3.ZERO
	yaw = 0.0
	pitch = -0.7
	player.rotation.y = yaw
	camera.rotation.x = pitch
	for i in 10:
		_walk(1.0 / 60.0, Vector2.ZERO)
		await get_tree().physics_frame
	for hit_i in 5:
		smash_cooldown = 0.0
		smash()
		for i in 45:
			_update_tool_swing(1.0 / 60.0)
			await get_tree().physics_frame
	player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
	player.velocity = Vector3.ZERO
	var robot_batt0 := robot_battery
	for i in 1800:
		_update_robot(1.0 / 30.0)
		await get_tree().physics_frame
		if robot_kg > 3.0 and robot_picked >= 2:
			break
	check.call("scenario robot drives out and picks up dug rubble (%.1fkg, %d pieces, batt %.1f->%.1f)"
		% [robot_kg, robot_picked, robot_batt0, robot_battery],
		robot_kg > 3.0 and robot_picked >= 2
		and robot_battery < robot_batt0
		and absf(robot.position.y
			- height_at(robot.position.x, robot.position.z)) < 0.4)
	# wait order: it stops where it is
	_cycle_robot_mode()  # collect -> follow
	_cycle_robot_mode()  # follow -> wait
	var wait_pos := robot.position
	for i in 90:
		_update_robot(1.0 / 30.0)
		await get_tree().physics_frame
	check.call("scenario robot wait order holds position (%s)"
		% robot_mode,
		robot_mode == "wait"
		and robot.position.distance_to(wait_pos) < 0.05)
	# follow order: it comes back to the player at spawn
	_cycle_robot_mode()  # wait -> collect
	_cycle_robot_mode()  # collect -> follow
	var follow_d0 := robot.position.distance_to(player.position)
	for i in 1800:
		_update_robot(1.0 / 30.0)
		await get_tree().physics_frame
		if robot.position.distance_to(player.position) < 4.0:
			break
	check.call("scenario robot follow order comes to player (%.1fm -> %.1fm)"
		% [follow_d0, robot.position.distance_to(player.position)],
		robot_mode == "follow"
		and robot.position.distance_to(player.position) < 4.5
		and robot.position.distance_to(player.position) < follow_d0)
	# near-full hopper + one more piece: tops up (splitting the
	# piece), hauls it to the dock, dumps, sells, charges
	_cycle_robot_mode()  # follow -> wait
	_cycle_robot_mode()  # wait -> collect
	robot_kg = ROBOT_CAP - 5.0
	robot_contents = {"土": {"kg": ROBOT_CAP - 5.0, "yen": 1190}}
	robot_battery = 40.0
	var big_piece := _spawn_fragment(
		robot.position + Vector3(1.6, 0.35, 0.0),
		Color(0.52, 0.42, 0.3), Vector3.ZERO, 1.4)
	big_piece.set_meta("rubble_kg", 20.0)
	big_piece.set_meta("rubble_yen", 40)
	big_piece.set_meta("rubble_material", "土")
	big_piece.set_meta("rubble_born_frame",
		Engine.get_physics_frames() - 100)
	var money_before_sale := money
	var trips_before := robot_trips
	var dock_min := 1e9
	var saw_full := false
	for i in 3600:
		_update_robot(1.0 / 30.0)
		await get_tree().physics_frame
		dock_min = minf(dock_min,
			Vector2(robot.position.x, robot.position.z)
				.distance_to(ROBOT_HOME))
		if robot_kg >= ROBOT_CAP - 0.05:
			saw_full = true
		if robot_trips > trips_before and robot_battery >= 90.0:
			break
	check.call("scenario robot full load sold at dock, charged (¥%d -> ¥%d, dock %.1fm, batt %.0f%%)"
		% [money_before_sale, money, dock_min, robot_battery],
		saw_full and robot_trips == trips_before + 1
		and money > money_before_sale + 500
		and robot_kg <= 0.05 and dock_min < 1.2
		and robot_battery >= 90.0
		and is_instance_valid(big_piece)
		and float(big_piece.get_meta("rubble_kg")) > 10.0)
	# low battery away from the yard: heads home and charges
	robot.position = Vector3(2.0, height_at(2.0, 34.0) + 0.03, 34.0)
	robot_state = "seek"
	robot_battery = 10.0
	robot_low_warned = false
	for i in 3600:
		_update_robot(1.0 / 30.0)
		await get_tree().physics_frame
		if robot_battery >= 90.0 and Vector2(robot.position.x,
				robot.position.z).distance_to(ROBOT_HOME) < 2.0:
			break
	check.call("scenario robot low battery returns to dock and charges (batt %.0f%%)"
		% robot_battery,
		robot_battery >= 90.0
		and Vector2(robot.position.x, robot.position.z)
			.distance_to(ROBOT_HOME) < 2.0)
	# ground rules: pond/sea are refused, dock ground is fine
	check.call("scenario robot refuses water, accepts dock ground",
		not _robot_ground_ok(POND_POS)
		and _robot_ground_ok(ROBOT_HOME)
		and not _robot_ground_ok(Vector2(84.0, 0.0)))
	# ---- v0.162 scenario part 5: plaza scenery as played.
	# Walk into the plaza -> build button -> too poor first ->
	# pay -> villager builds 3 stages -> paving/flowerbed/tree
	# stand, sign says complete, button gone afterwards.
	var plaza_i := -1
	for i in town_plots.size():
		if String(town_plots[i]["kind"]) == "plaza":
			plaza_i = i
	var plaza_ok := plaza_i >= 0
	var plaza_specs := 0
	if plaza_i >= 0:
		plaza_specs = (town_plots[plaza_i]["specs"] as Array).size()
		money = 3000
		bag_kg = 0.0
		player.position = Vector3(8.8, height_at(8.8, 22.3) + 0.2, 22.3)
		player.velocity = Vector3.ZERO
		_update_context_buttons()
		var plaza_btn: bool = shop_btn.visible \
			and shop_btn.text.contains("広場の景観整備")
		_press_shop_btn()  # too poor: nothing starts, money intact
		var plaza_poor: bool = plaza_btn and money == 3000 \
			and int(town_plots[plaza_i]["state"]) == 0
		money = 9000
		_update_context_buttons()
		_press_shop_btn()
		var plaza_started: bool = money == 1000 \
			and int(town_plots[plaza_i]["state"]) == 1
		for v in villagers:
			if int(v.get("build", -1)) == plaza_i:
				var vnode2: Node3D = v["node"]
				vnode2.position = Vector3(2.0, height_at(2.0, 21.7) + 0.2, 21.7)
		var stage_shown: Array = []
		for stage_i in 3:
			_update_town(6.1)
			stage_shown.append(int(town_plots[plaza_i]["shown"]))
		var plaza_sign_text := ""
		for label in town_plots[plaza_i]["sign"]:
			plaza_sign_text = (label as Label3D).text
		_update_context_buttons()
		plaza_ok = plaza_poor and plaza_started \
			and int(town_plots[plaza_i]["state"]) == 2 \
			and int(town_plots[plaza_i]["shown"]) == plaza_specs \
			and stage_shown[0] > 0 and stage_shown[0] < stage_shown[1] \
			and stage_shown[1] < stage_shown[2] \
			and plaza_sign_text.contains("完成") \
			and not (shop_btn.visible and shop_btn.text.contains("広場の景観整備"))
		check.call("scenario plaza stages %s specs=%d" % [str(stage_shown), plaza_specs], plaza_ok)
	else:
		check.call("scenario plaza plot exists", false)
	# ---- v0.163 scenario part 6: shopping street as played.
	# Sign -> too poor -> pay -> 3 stages -> paving slabs are
	# rotated to the road, trees stand, button gone afterwards.
	var street_i := -1
	for i in town_plots.size():
		if String(town_plots[i]["kind"]) == "street":
			street_i = i
	if street_i >= 0:
		var street_specs := (town_plots[street_i]["specs"] as Array).size()
		money = 3000
		bag_kg = 0.0
		player.position = Vector3(13.5, height_at(13.5, 20.6) + 0.2, 20.6)
		player.velocity = Vector3.ZERO
		_update_context_buttons()
		var street_btn: bool = shop_btn.visible \
			and shop_btn.text.contains("商店街の景観整備")
		_press_shop_btn()
		var street_poor: bool = street_btn and money == 3000 \
			and int(town_plots[street_i]["state"]) == 0
		money = 11000
		_update_context_buttons()
		_press_shop_btn()
		var street_started: bool = money == 1000 \
			and int(town_plots[street_i]["state"]) == 1
		for v in villagers:
			if int(v.get("build", -1)) == street_i:
				(v["node"] as Node3D).position = Vector3(9.5,
					height_at(9.5, 20.5) + 0.2, 20.5)
		var street_shown: Array = []
		for stage_i in 3:
			_update_town(6.1)
			street_shown.append(int(town_plots[street_i]["shown"]))
		var street_sign_text := ""
		for label in town_plots[street_i]["sign"]:
			street_sign_text = (label as Label3D).text
		_update_context_buttons()
		# a paving slab near the road centre must carry road yaw
		var slab_rot := 0.0
		var slab_found := false
		for body in get_children():
			if not (body is RigidBody3D) \
					or not body.has_meta("destructible"):
				continue
			var bp3: Vector3 = (body as Node3D).position
			if absf(bp3.x - 9.5) < 1.6 and absf(bp3.z - 17.9) < 1.6 \
					and bp3.y < height_at(bp3.x, bp3.z) + 0.5:
				slab_rot = (body as Node3D).rotation.y
				slab_found = true
		check.call("scenario street stages %s specs=%d slab_yaw=%.2f" \
			% [str(street_shown), street_specs, slab_rot],
			street_poor and street_started \
			and int(town_plots[street_i]["state"]) == 2 \
			and int(town_plots[street_i]["shown"]) == street_specs \
			and street_shown[0] > 0 \
			and street_shown[0] < street_shown[1] \
			and street_shown[1] < street_shown[2] \
			and street_sign_text.contains("完成") \
			and slab_found and absf(slab_rot) > 0.5 \
			and not (shop_btn.visible \
				and shop_btn.text.contains("商店街")))
	else:
		check.call("scenario street plot exists", false)
	# ---- v0.164 scenario part 7: west road scenery as played.
	# Sign -> too poor -> pay -> 3 stages -> paving rotated to
	# the road, 3 real street lamps added, button gone.
	var west_i := -1
	for i in town_plots.size():
		if String(town_plots[i]["kind"]) == "westroad":
			west_i = i
	if west_i >= 0:
		var west_specs := (town_plots[west_i]["specs"] as Array).size()
		var lamps_before := streetlamps.size()
		money = 3000
		bag_kg = 0.0
		player.position = Vector3(-9.0, height_at(-9.0, 19.6) + 0.2, 19.6)
		player.velocity = Vector3.ZERO
		_update_context_buttons()
		var west_btn: bool = shop_btn.visible \
			and shop_btn.text.contains("西の道の景観整備")
		_press_shop_btn()
		var west_poor: bool = west_btn and money == 3000 \
			and int(town_plots[west_i]["state"]) == 0
		money = 12000
		_update_context_buttons()
		_press_shop_btn()
		var west_started: bool = money == 1000 \
			and int(town_plots[west_i]["state"]) == 1
		for v in villagers:
			if int(v.get("build", -1)) == west_i:
				(v["node"] as Node3D).position = Vector3(-9.0,
					height_at(-9.0, 18.5) + 0.2, 18.5)
		var west_shown: Array = []
		for stage_i in 3:
			_update_town(6.1)
			west_shown.append(int(town_plots[west_i]["shown"]))
		var west_sign_text := ""
		for label in town_plots[west_i]["sign"]:
			west_sign_text = (label as Label3D).text
		_update_context_buttons()
		var wslab_rot := 0.0
		var wslab_found := false
		for body in get_children():
			if not (body is RigidBody3D) \
					or not body.has_meta("destructible"):
				continue
			var wbp: Vector3 = (body as Node3D).position
			if absf(wbp.x + 9.0) < 1.8 and absf(wbp.z - 15.8) < 1.8 \
					and wbp.y < height_at(wbp.x, wbp.z) + 0.5:
				wslab_rot = (body as Node3D).rotation.y
				wslab_found = true
		check.call("scenario westroad stages %s specs=%d slab_yaw=%.2f lamps=%d->%d" \
			% [str(west_shown), west_specs, wslab_rot, lamps_before,
			streetlamps.size()],
			west_poor and west_started \
			and int(town_plots[west_i]["state"]) == 2 \
			and int(town_plots[west_i]["shown"]) == west_specs \
			and west_shown[0] > 0 \
			and west_shown[0] < west_shown[1] \
			and west_shown[1] < west_shown[2] \
			and west_sign_text.contains("完成") \
			and streetlamps.size() == lamps_before + 3 \
			and wslab_found and absf(wslab_rot) > 0.5 \
			and not (shop_btn.visible \
				and shop_btn.text.contains("西の道")))
	else:
		check.call("scenario westroad plot exists", false)
	# ---- v0.165 scenario part 8: defence robot as played.
	# Too poor at the dock -> buy -> patrols the south line ->
	# water-gun pushes a slime back -> low water sends it home
	# to refill -> back on patrol, buy button gone.
	day_hour = 10.0
	raid_night_done = true
	for m in monsters:
		(m["node"] as Node3D).queue_free()
	monsters.clear()
	raid_active = false
	money = 5000
	bag_kg = 0.0
	player.position = Vector3(GUARD_HOME.x + 2.2,
		height_at(GUARD_HOME.x + 2.2, GUARD_HOME.y + 0.8) + 0.2,
		GUARD_HOME.y + 0.8)
	player.velocity = Vector3.ZERO
	_update_context_buttons()
	var guard_poor_btn: bool = shop_btn.visible \
		and shop_action == "guard" \
		and shop_btn.text.contains("あと¥10000")
	_press_shop_btn()
	var guard_poor: bool = guard_poor_btn and money == 5000 \
		and not guard_owned
	money = 16000
	_update_context_buttons()
	_press_shop_btn()
	var guard_bought: bool = guard_owned and money == 1000 \
		and guard_state == "patrol"
	guard.position = Vector3(-6.0, height_at(-6.0, 33.2) + 0.03, 33.2)
	guard_wp = 2
	var guard_x0 := guard.position.x
	for i in 90:
		_update_guard(1.0 / 30.0)
	var guard_patrolled: bool = guard.position.x > guard_x0 + 4.0
	_update_context_buttons()
	check.call("scenario guard buy+patrol poor=%s x=%.1f->%.1f btn=%s"
		% [str(guard_poor), guard_x0, guard.position.x, shop_action],
		guard_poor and guard_bought and guard_patrolled
		and shop_action != "guard")
	day_hour = 21.0  # night: by day the slime would flee (dawn rule)
	raid_night_done = true
	_spawn_monster(Vector2(2.0, 38.5), "slime", "south")
	guard.position = Vector3(2.0, height_at(2.0, 33.4) + 0.03, 33.4)
	guard_state = "patrol"
	guard_water = 100.0
	guard_battery = 100.0
	guard_fire_t = 0.0
	var guard_shots0 := guard_shots
	for i in 240:
		_update_guard(1.0 / 30.0)
		_update_monsters(1.0 / 30.0)
		if monsters.is_empty():
			break
	var slime_hp := 0 if monsters.is_empty() \
		else int(monsters[0]["hp"])
	var guard_fought: bool = guard_shots >= guard_shots0 + 2 \
		and slime_hp < 6 and guard_water < 100.0
	for m in monsters:
		(m["node"] as Node3D).queue_free()
	monsters.clear()
	raid_active = false
	day_hour = 10.0
	guard_water = 10.0
	guard_battery = 50.0
	guard_state = "patrol"
	guard.position = Vector3(0.0, height_at(0.0, 33.0) + 0.03, 33.0)
	for i in 900:
		_update_guard(1.0 / 30.0)
		if guard_state == "patrol" and guard_water >= 90.0:
			break
	check.call("scenario guard fight+refill shots=%d slime_hp=%d water=%.0f batt=%.0f state=%s"
		% [guard_shots - guard_shots0, slime_hp, guard_water,
			guard_battery, guard_state],
		guard_fought and guard_state == "patrol" \
		and guard_water >= 90.0 and guard_battery >= 90.0)
	# ---- v0.166 scenario part 9: equipment shop as played.
	# Build the shop -> too poor -> Lv1 nozzle (parts show,
	# spray hits harder/faster) -> Lv2 tank+armour (parts
	# show, water use halves) -> button gone at max.
	var eq_i := -1
	for i in town_plots.size():
		if String(town_plots[i]["kind"]) == "equipshop":
			eq_i = i
	var eq_ok := eq_i >= 0
	if eq_ok:
		money = 20000
		smithy_timer = 9999.0
		_start_build(eq_i)
		if not villagers.is_empty():
			villagers[0]["build"] = eq_i  # deterministic builder
			(villagers[0]["node"] as Node3D).position = Vector3(
				GUARD_EQUIP_POS.x,
				height_at(GUARD_EQUIP_POS.x,
					GUARD_EQUIP_POS.y + 4.5) + 0.2,
				GUARD_EQUIP_POS.y + 4.5)
		for stage_i in 3:
			_update_town(6.1)
		eq_ok = int(town_plots[eq_i]["state"]) == 2 \
			and int(town_plots[eq_i]["shown"]) \
				== (town_plots[eq_i]["specs"] as Array).size() \
			and money == 2000
		player.position = Vector3(GUARD_EQUIP_POS.x,
			height_at(GUARD_EQUIP_POS.x, GUARD_EQUIP_POS.y + 4.2) + 0.2,
			GUARD_EQUIP_POS.y + 4.2)
		player.velocity = Vector3.ZERO
		_update_context_buttons()
		var eq_poor: bool = shop_action == "guard_equip" \
			and shop_btn.text.contains("あと¥7000")
		_press_shop_btn()
		eq_ok = eq_ok and eq_poor and guard_equip == 0 and money == 2000
		money = 30000
		_update_context_buttons()
		_press_shop_btn()
		var lv1_parts: bool = guard_equip == 1 and money == 21000 \
			and (guard_equip_parts[0] as Node3D).visible \
			and not (guard_equip_parts[2] as Node3D).visible
		# upgraded spray: one shot, interval and water use check
		day_hour = 21.0
		raid_night_done = true
		_spawn_monster(Vector2(2.0, 38.5), "slime", "south")
		guard.position = Vector3(2.0, height_at(2.0, 33.4) + 0.03, 33.4)
		guard_state = "patrol"
		guard_water = 100.0
		guard_battery = 100.0
		guard_fire_t = 0.0
		var eq_shots0 := guard_shots
		_update_guard(0.016)
		var lv1_fire: bool = guard_shots == eq_shots0 + 1 \
			and guard_fire_t > 0.4 and guard_fire_t < 0.7 \
			and guard_water == 96.0
		for m in monsters:
			(m["node"] as Node3D).queue_free()
		monsters.clear()
		raid_active = false
		day_hour = 10.0
		player.position = Vector3(GUARD_EQUIP_POS.x,
			height_at(GUARD_EQUIP_POS.x, GUARD_EQUIP_POS.y + 4.2) + 0.2,
			GUARD_EQUIP_POS.y + 4.2)
		_update_context_buttons()
		_press_shop_btn()
		var lv2_ok: bool = guard_equip == 2 and money == 7000 \
			and (guard_equip_parts[2] as Node3D).visible \
			and (guard_equip_parts[5] as Node3D).visible
		_update_context_buttons()
		check.call("scenario equip shop build+lv1+lv2 equip=%d money=%d btn=%s eq=%s lv1=%s fire=%s lv2=%s"
			% [guard_equip, money, shop_action, str(eq_ok),
				str(lv1_parts), str(lv1_fire), str(lv2_ok)],
			eq_ok and lv1_parts and lv1_fire and lv2_ok
			and shop_action == "guard_equip"
			and shop_btn.text.contains("東門センサー"))
	else:
		check.call("scenario equip shop plot exists", false)
	# ---- v0.167 scenario part 10: north road scenery as played.
	# Sign -> too poor -> pay -> 3 stages -> paving/hedges/beds
	# shown, 3 real street lamps added, button gone, road walkable.
	var north_i := -1
	for i in town_plots.size():
		if String(town_plots[i]["kind"]) == "northroad":
			north_i = i
	if north_i >= 0:
		var north_specs := (town_plots[north_i]["specs"] as Array).size()
		var nlamps_before := streetlamps.size()
		money = 3000
		bag_kg = 0.0
		smithy_timer = 9999.0
		player.position = Vector3(2.9, height_at(2.9, 12.6) + 0.2, 12.6)
		player.velocity = Vector3.ZERO
		_update_context_buttons()
		var north_btn: bool = shop_btn.visible \
			and shop_btn.text.contains("北の道の景観整備")
		_press_shop_btn()
		var north_poor: bool = north_btn and money == 3000 \
			and int(town_plots[north_i]["state"]) == 0
		money = 13000
		_update_context_buttons()
		_press_shop_btn()
		var north_started: bool = money == 1000 \
			and int(town_plots[north_i]["state"]) == 1
		if not villagers.is_empty():
			villagers[0]["build"] = north_i
			(villagers[0]["node"] as Node3D).position = Vector3(0.0,
				height_at(0.0, 4.0) + 0.2, 4.0)
		var north_shown: Array = []
		for stage_i in 3:
			_update_town(6.1)
			north_shown.append(int(town_plots[north_i]["shown"]))
		var north_sign_text := ""
		for label in town_plots[north_i]["sign"]:
			north_sign_text = (label as Label3D).text
		# walk the paved road: stand on a slab, step north, jump
		player.position = Vector3(0.0, height_at(0.0, 8.0) + 0.6, 8.0)
		player.velocity = Vector3.ZERO
		for i in 40:
			_physics_process(1.0 / 60.0)
		var slab_y := player.position.y
		_update_context_buttons()
		check.call("scenario northroad stages %s specs=%d lamps=%d->%d slab_y=%.2f" \
			% [str(north_shown), north_specs, nlamps_before,
				streetlamps.size(), slab_y],
			north_poor and north_started \
			and int(town_plots[north_i]["state"]) == 2 \
			and int(town_plots[north_i]["shown"]) == north_specs \
			and north_shown[0] > 0 \
			and north_shown[0] < north_shown[1] \
			and north_shown[1] < north_shown[2] \
			and north_sign_text.contains("完成") \
			and streetlamps.size() == nlamps_before + 3 \
			and slab_y > height_at(0.0, 8.0) - 0.2 \
			and slab_y < height_at(0.0, 8.0) + 1.2 \
			and not (shop_btn.visible \
				and shop_btn.text.contains("北の道")))
	else:
		check.call("scenario northroad plot exists", false)
	# ---- v0.168 scenario part 11: helper robot upgrade as
	# played. Beside the owned robot -> upgrade button -> too
	# poor -> pay -> parts appear, capacity 1200, button gone
	# -> load past the old 600 cap -> picks up more -> full
	# haul sold at the dock and charged.
	robot_owned = true
	robot_level = 0
	if robot_up_parts:
		robot_up_parts.visible = false
	robot_mode = "collect"
	robot_state = "seek"
	robot_kg = 0.0
	robot_contents.clear()
	robot_battery = 100.0
	robot_target = null
	robot.position = Vector3(ROBOT_HOME.x,
		height_at(ROBOT_HOME.x, ROBOT_HOME.y) + 0.12, ROBOT_HOME.y)
	robot_yaw = -PI / 2.0
	robot.rotation.y = robot_yaw
	bag_kg = 0.0
	money = 3000
	player.position = Vector3(ROBOT_HOME.x + 2.6,
		height_at(ROBOT_HOME.x + 2.6, ROBOT_HOME.y) + 0.2, ROBOT_HOME.y)
	player.velocity = Vector3.ZERO
	_update_context_buttons()
	var up_poor_btn: bool = shop_btn.visible \
		and shop_action == "robot_up" \
		and shop_btn.text.contains("あと¥6000")
	_press_shop_btn()
	var up_poor: bool = up_poor_btn and money == 3000 \
		and robot_level == 0
	money = 10000
	_update_context_buttons()
	var up_btn: bool = shop_btn.visible \
		and shop_btn.text.contains("ロボット改良")
	_press_shop_btn()
	_update_context_buttons()
	var up_bought: bool = up_btn and money == 1000 \
		and robot_level == 1 and robot_up_parts != null \
		and robot_up_parts.visible \
		and _robot_cap() == 1200.0 \
		and _robot_drain_mult() == 0.5 \
		and not (shop_btn.visible \
			and shop_btn.text.contains("ロボット改良"))
	robot_kg = 900.0
	robot_contents = {"土": {"kg": 900.0, "yen": 1800}}
	robot_battery = 80.0
	robot_state = "seek"
	var up_piece := _spawn_fragment(
		robot.position + Vector3(1.6, 0.35, 0.0),
		Color(0.52, 0.42, 0.3), Vector3.ZERO, 1.4)
	up_piece.set_meta("rubble_kg", 400.0)
	up_piece.set_meta("rubble_yen", 800)
	up_piece.set_meta("rubble_material", "土")
	up_piece.set_meta("rubble_born_frame",
		Engine.get_physics_frames() - 100)
	var up_money0 := money
	var up_trips0 := robot_trips
	var up_max_kg := robot_kg
	for i in 3600:
		_update_robot(1.0 / 30.0)
		await get_tree().physics_frame
		up_max_kg = maxf(up_max_kg, robot_kg)
		if robot_trips > up_trips0 and robot_battery >= 90.0:
			break
	check.call("scenario robot upgrade: bought, 1200kg load sold (max %.0fkg, ¥%d -> ¥%d, batt %.0f%%)"
		% [up_max_kg, up_money0, money, robot_battery],
		up_poor and up_bought and up_max_kg > 1100.0
		and robot_trips == up_trips0 + 1
		and money > up_money0 + 1000
		and robot_kg <= 0.05 and robot_battery >= 90.0)
	# ---- v0.169 scenario part 12: east-front defence as
	# played. Buy the Lv3 sensor at the equip shop -> night
	# goblin at the east gate -> guard routes across town,
	# sprays it -> goblin gone, guard routes back south.
	money = 5000
	bag_kg = 0.0
	player.position = Vector3(GUARD_EQUIP_POS.x,
		height_at(GUARD_EQUIP_POS.x, GUARD_EQUIP_POS.y + 4.2) + 0.2,
		GUARD_EQUIP_POS.y + 4.2)
	player.velocity = Vector3.ZERO
	_update_context_buttons()
	var east_poor: bool = shop_action == "guard_equip" \
		and shop_btn.text.contains("東門センサー") \
		and shop_btn.text.contains("あと¥7000")
	_press_shop_btn()
	east_poor = east_poor and guard_equip == 2 and money == 5000
	money = 13000
	_update_context_buttons()
	_press_shop_btn()
	_update_context_buttons()
	var east_bought: bool = guard_equip == 3 and money == 1000 \
		and guard_equip_parts.size() >= 12 \
		and (guard_equip_parts[7] as Node3D).visible \
		and shop_action == "guard_equip" \
		and shop_btn.text.contains("北門センサー")
	day_hour = 21.0
	raid_night_done = true
	for m in monsters:
		(m["node"] as Node3D).queue_free()
	monsters.clear()
	raid_active = false
	player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
	player.velocity = Vector3.ZERO
	guard.position = Vector3(2.0, height_at(2.0, 33.4) + 0.03, 33.4)
	guard_state = "patrol"
	guard_water = 100.0
	guard_battery = 100.0
	guard_fire_t = 0.0
	if not _plot_built("eastfence"):
		for i in town_plots.size():
			if String(town_plots[i]["kind"]) == "eastfence":
				money = 8000
				_start_build(i)
				if not villagers.is_empty():
					villagers[0]["build"] = i
					(villagers[0]["node"] as Node3D).position = \
						Vector3(33.0, height_at(33.0, 14.0) + 0.2, 14.0)
				for stage_i in 3:
					_update_town(6.1)
	var east_gate := _gate_door("eastfence")
	if not east_gate.is_empty():
		east_gate["hp"] = 12
		east_gate["broken"] = false
		east_gate["open_frac"] = 0.0
	_spawn_monster(Vector2(39.0, 14.0), "goblin", "east")
	var east_shots0 := guard_shots
	var east_max_x := guard.position.x
	var gob_hp := 9
	for i in 2400:
		_update_guard(1.0 / 30.0)
		_update_monsters(1.0 / 30.0)
		east_max_x = maxf(east_max_x, guard.position.x)
		gob_hp = 0 if monsters.is_empty() \
			else int(monsters[0]["hp"])
		if guard_shots >= east_shots0 + 2 and gob_hp < 9:
			break
	var east_fought: bool = east_max_x > 29.0 \
		and guard_shots >= east_shots0 + 2 and gob_hp < 9
	for m in monsters:
		(m["node"] as Node3D).queue_free()
	monsters.clear()
	raid_active = false
	day_hour = 10.0
	guard_water = 100.0
	guard_battery = 100.0
	guard_state = "patrol"
	var east_back := false
	for i in 2400:
		_update_guard(1.0 / 30.0)
		if guard.position.x < 14.0 and guard.position.z > 30.0:
			east_back = true
			break
	check.call("scenario east defence poor=%s bought=%s max_x=%.1f shots=%d gob_hp=%d back=%s guard=(%.1f,%.1f)" \
		% [str(east_poor), str(east_bought), east_max_x,
		guard_shots - east_shots0, gob_hp, str(east_back),
		guard.position.x, guard.position.z],
		east_poor and east_bought and east_fought and east_back)
	# ---- v0.171 scenario part 13: hill garden as played.
	# Sign -> too poor -> pay -> 3 stages -> lamp added, then
	# walk in through the gate and climb the terraces to the top.
	var gard_i := -1
	for i in town_plots.size():
		if String(town_plots[i]["kind"]) == "gardens":
			gard_i = i
	if gard_i >= 0:
		var gard_specs := (town_plots[gard_i]["specs"] as Array).size()
		var glamps_before := streetlamps.size()
		money = 3000
		bag_kg = 0.0
		smithy_timer = 9999.0
		player.position = Vector3(18.6, height_at(18.6, -6.4) + 0.2, -6.4)
		player.velocity = Vector3.ZERO
		_update_context_buttons()
		var gard_btn: bool = shop_btn.visible \
			and shop_btn.text.contains("小高い丘の庭")
		_press_shop_btn()
		var gard_poor: bool = gard_btn and money == 3000 \
			and int(town_plots[gard_i]["state"]) == 0
		money = 14000
		_update_context_buttons()
		_press_shop_btn()
		var gard_started: bool = money == 1000 \
			and int(town_plots[gard_i]["state"]) == 1
		if not villagers.is_empty():
			villagers[0]["build"] = gard_i
			(villagers[0]["node"] as Node3D).position = Vector3(21.0,
				height_at(21.0, -8.0) + 0.2, -8.0)
		var gard_shown: Array = []
		for stage_i in 3:
			_update_town(6.1)
			gard_shown.append(int(town_plots[gard_i]["shown"]))
		var gard_sign_text := ""
		for label in town_plots[gard_i]["sign"]:
			gard_sign_text = (label as Label3D).text
		# walk north through the gate, up the terraces
		player.position = Vector3(21.0, height_at(21.0, -7.6) + 0.2, -7.6)
		player.velocity = Vector3.ZERO
		yaw = 0.0
		var gard_top_y := player.position.y
		for i in 360:
			_walk(1.0 / 60.0, Vector2(0, -1))
			await get_tree().physics_frame
			gard_top_y = maxf(gard_top_y, player.position.y)
			if player.position.z < -12.6:
				break
		_update_context_buttons()
		check.call("scenario gardens stages %s specs=%d lamps=%d->%d climb z=%.1f top_y=%.2f ground=%.2f" \
			% [str(gard_shown), gard_specs, glamps_before,
				streetlamps.size(), player.position.z, gard_top_y,
				height_at(21.0, -13.0)],
			gard_poor and gard_started \
			and int(town_plots[gard_i]["state"]) == 2 \
			and int(town_plots[gard_i]["shown"]) == gard_specs \
			and gard_shown[0] > 0 \
			and gard_shown[0] < gard_shown[1] \
			and gard_shown[1] < gard_shown[2] \
			and gard_sign_text.contains("完成") \
			and streetlamps.size() == glamps_before + 1 \
			and player.position.z < -11.8 \
			and gard_top_y > height_at(21.0, -13.0) + 1.2 \
			and not (shop_btn.visible \
				and shop_btn.text.contains("小高い丘")))
	else:
		check.call("scenario gardens plot exists", false)
	# ---- v0.172 scenario part 14: north-front defence as
	# played. Buy the Lv4 sensor at the equip shop -> night
	# slime at the north gate -> guard routes around the
	# fences, sprays it -> slime hurt, guard routes back south.
	money = 5000
	bag_kg = 0.0
	player.position = Vector3(GUARD_EQUIP_POS.x,
		height_at(GUARD_EQUIP_POS.x, GUARD_EQUIP_POS.y + 4.2) + 0.2,
		GUARD_EQUIP_POS.y + 4.2)
	player.velocity = Vector3.ZERO
	_update_context_buttons()
	var north_poor_btn: bool = shop_action == "guard_equip" \
		and shop_btn.text.contains("北門センサー") \
		and shop_btn.text.contains("あと¥9000")
	_press_shop_btn()
	var north_poor: bool = north_poor_btn and guard_equip == 3 \
		and money == 5000
	money = 15000
	_update_context_buttons()
	_press_shop_btn()
	_update_context_buttons()
	var north_bought: bool = guard_equip == 4 and money == 1000 \
		and guard_equip_parts.size() >= 12 \
		and (guard_equip_parts[10] as Node3D).visible \
		and shop_action != "guard_equip"
	day_hour = 21.0
	raid_night_done = true
	for m in monsters:
		(m["node"] as Node3D).queue_free()
	monsters.clear()
	raid_active = false
	player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
	player.velocity = Vector3.ZERO
	guard.position = Vector3(2.0, height_at(2.0, 33.4) + 0.03, 33.4)
	guard_state = "patrol"
	guard_water = 100.0
	guard_battery = 100.0
	guard_fire_t = 0.0
	if not _plot_built("northfence"):
		for i in town_plots.size():
			if String(town_plots[i]["kind"]) == "northfence":
				money = 8000
				_start_build(i)
				if not villagers.is_empty():
					villagers[0]["build"] = i
					(villagers[0]["node"] as Node3D).position = \
						Vector3(0.0, height_at(0.0, -21.0) + 0.2, -21.0)
				for stage_i in 3:
					_update_town(6.1)
	var north_gate := _gate_door("northfence")
	if not north_gate.is_empty():
		north_gate["hp"] = 12
		north_gate["broken"] = false
		north_gate["open_frac"] = 0.0
	_spawn_monster(Vector2(0.0, -27.5), "slime", "north")
	var north_shots0 := guard_shots
	var north_min_z := guard.position.z
	var north_hp := 6
	for i in 3600:
		_update_guard(1.0 / 30.0)
		_update_monsters(1.0 / 30.0)
		north_min_z = minf(north_min_z, guard.position.z)
		north_hp = 0 if monsters.is_empty() \
			else int(monsters[0]["hp"])
		if guard_shots >= north_shots0 + 2 and north_hp < 6:
			break
	var north_fought: bool = north_min_z < -16.0 \
		and guard_shots >= north_shots0 + 2 and north_hp < 6
	for m in monsters:
		(m["node"] as Node3D).queue_free()
	monsters.clear()
	raid_active = false
	day_hour = 10.0
	guard_water = 100.0
	guard_battery = 100.0
	guard_state = "patrol"
	var north_back := false
	for i in 3600:
		_update_guard(1.0 / 30.0)
		if guard.position.z > 26.0:
			north_back = true
			break
	check.call("scenario north defence poor=%s bought=%s min_z=%.1f shots=%d slime_hp=%d back=%s guard=(%.1f,%.1f)" \
		% [str(north_poor), str(north_bought), north_min_z,
		guard_shots - north_shots0, north_hp, str(north_back),
		guard.position.x, guard.position.z],
		north_poor and north_bought and north_fought and north_back)
	# ---- v0.173 scenario part 15: drone helper as played.
	# Beside the Lv1 robot -> drone button -> too poor -> pay
	# -> rotors appear, button gone -> piece lying in the pond
	# (tracked machine refused it) -> flies over, winches it
	# up, hauls the full load home, sells, lands, charges.
	robot_owned = true
	robot_level = 1
	if robot_up_parts:
		robot_up_parts.visible = true
	if robot_drone_parts:
		robot_drone_parts.visible = false
	robot_mode = "collect"
	robot_state = "seek"
	robot_kg = 0.0
	robot_contents.clear()
	robot_battery = 100.0
	robot_target = null
	robot.position = Vector3(ROBOT_HOME.x,
		height_at(ROBOT_HOME.x, ROBOT_HOME.y) + 0.12, ROBOT_HOME.y)
	robot_yaw = -PI / 2.0
	robot.rotation.y = robot_yaw
	bag_kg = 0.0
	money = 5000
	player.position = Vector3(ROBOT_HOME.x + 2.6,
		height_at(ROBOT_HOME.x + 2.6, ROBOT_HOME.y) + 0.2, ROBOT_HOME.y)
	player.velocity = Vector3.ZERO
	_update_context_buttons()
	var drone_poor_btn: bool = shop_btn.visible \
		and shop_action == "robot_up" \
		and shop_btn.text.contains("ドローン化") \
		and shop_btn.text.contains("あと¥11000")
	_press_shop_btn()
	var drone_poor: bool = drone_poor_btn and money == 5000 \
		and robot_level == 1
	money = 17000
	_update_context_buttons()
	var drone_btn: bool = shop_btn.visible \
		and shop_btn.text.contains("ドローン化")
	_press_shop_btn()
	_update_context_buttons()
	var drone_bought: bool = drone_btn and money == 1000 \
		and robot_level == 2 and robot_drone_parts != null \
		and robot_drone_parts.visible and robot_rotors.size() == 4 \
		and not (shop_btn.visible \
			and shop_btn.text.contains("ドローン化"))
	for piece in fragments:
		if is_instance_valid(piece):
			piece.set_meta("robot_skip_until",
				Engine.get_physics_frames() + 100000)
	robot_kg = 1000.0
	robot_contents = {"土": {"kg": 1000.0, "yen": 2000}}
	robot_battery = 100.0
	robot_state = "seek"
	robot_target = null
	robot_search_t = 0.0
	player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
	player.velocity = Vector3.ZERO
	var pond_piece := _spawn_fragment(
		Vector3(POND_POS.x, height_at(POND_POS.x, POND_POS.y) + 0.35,
			POND_POS.y),
		Color(0.52, 0.42, 0.3), Vector3.ZERO, 1.4)
	pond_piece.set_meta("rubble_kg", 300.0)
	pond_piece.set_meta("rubble_yen", 600)
	pond_piece.set_meta("rubble_material", "土")
	pond_piece.set_meta("rubble_born_frame",
		Engine.get_physics_frames() - 100)
	var drone_money0 := money
	var drone_trips0 := robot_trips
	var drone_max_kg := robot_kg
	var drone_max_alt := 0.0
	var drone_saw_cable := false
	for i in 3600:
		_update_robot(1.0 / 30.0)
		await get_tree().physics_frame
		drone_max_kg = maxf(drone_max_kg, robot_kg)
		drone_max_alt = maxf(drone_max_alt, robot.position.y
			- height_at(robot.position.x, robot.position.z))
		if robot_cable and robot_cable.visible:
			drone_saw_cable = true
		if robot_trips > drone_trips0 and robot_battery >= 90.0:
			break
	check.call("scenario drone helper poor=%s bought=%s max_alt=%.1fm max_kg=%.0f cable=%s ¥%d->¥%d batt=%.0f%% landed_y=%.2f ground=%.2f"
		% [str(drone_poor), str(drone_bought), drone_max_alt,
			drone_max_kg, str(drone_saw_cable), drone_money0, money,
			robot_battery, robot.position.y,
			height_at(robot.position.x, robot.position.z)],
		drone_poor and drone_bought and drone_max_alt > 2.5
		and drone_max_kg > 1150.0 and drone_saw_cable
		and robot_trips == drone_trips0 + 1
		and money > drone_money0 + 1500
		and robot_kg <= 0.05 and robot_battery >= 90.0
		and robot.position.y
			< height_at(robot.position.x, robot.position.z) + 1.0)
	# ---- v0.174 scenario part 16: guard damage + repair.
	# A goblin that gets inside mauls the armoured guard
	# (halved damage) -> repeated waves break it down ->
	# wreck does not shoot -> repair button beside it ->
	# too poor -> pay -> seconds of repair -> patrol again.
	day_hour = 21.0
	raid_night_done = true
	raid_active = false
	for m in monsters:
		(m["node"] as Node3D).queue_free()
	monsters.clear()
	guard_owned = true
	guard_equip = 2
	_apply_guard_equip()
	guard_hp = 100.0
	guard_water = 100.0
	guard_battery = 100.0
	guard_state = "patrol"
	guard_fire_t = 0.0
	guard.position = Vector3(0.0, height_at(0.0, 33.0) + 0.03, 33.0)
	player.position = Vector3(-14.0, height_at(-14.0, 24.0) + 0.2, 24.0)
	player.velocity = Vector3.ZERO
	# one goblin alone is kept off by the water gun; a pair
	# gets hits in while the guard sprays the other
	_spawn_monster(Vector2(0.0, 34.7), "goblin", "south")
	_spawn_monster(Vector2(1.7, 34.2), "goblin", "south")
	for i in 1800:
		_update_guard(1.0 / 30.0)
		_update_monsters(1.0 / 30.0)
		if monsters.is_empty():
			break
	var armour_hp := guard_hp
	var armour_ok: bool = armour_hp < 100.0 and armour_hp >= 50.0
	for m in monsters:
		(m["node"] as Node3D).queue_free()
	monsters.clear()
	var waves := 0
	while guard_state != "broken" and waves < 8:
		waves += 1
		guard_water = 100.0
		guard_battery = 100.0
		if guard_state == "to_dock" or guard_state == "refill":
			guard_state = "patrol"
		for off in [Vector2(0.0, 1.7), Vector2(1.7, 0.9),
				Vector2(-1.7, 0.9)]:
			_spawn_monster(Vector2(guard.position.x,
				guard.position.z) + off, "goblin", "south")
		for i in 2700:
			_update_guard(1.0 / 30.0)
			_update_monsters(1.0 / 30.0)
			if monsters.is_empty() or guard_state == "broken":
				break
		for m in monsters:
			(m["node"] as Node3D).queue_free()
		monsters.clear()
	var broken_ok: bool = guard_state == "broken" and guard_hp <= 0.0
	# the wreck neither patrols nor shoots at a fresh monster
	var wreck_shots0 := guard_shots
	var wreck_pos := guard.position
	_spawn_monster(Vector2(guard.position.x,
		guard.position.z + 3.0), "slime", "south")
	for i in 90:
		_update_guard(1.0 / 30.0)
		_update_monsters(1.0 / 30.0)
	var wreck_ok: bool = guard_shots == wreck_shots0 \
		and guard.position.distance_to(wreck_pos) < 0.05 \
		and guard_hp <= 0.0
	for m in monsters:
		(m["node"] as Node3D).queue_free()
	monsters.clear()
	raid_active = false
	day_hour = 10.0
	money = 1000
	player.position = Vector3(guard.position.x + 2.2,
		height_at(guard.position.x + 2.2,
			guard.position.z + 0.6) + 0.2,
		guard.position.z + 0.6)
	player.velocity = Vector3.ZERO
	_update_context_buttons()
	var repair_poor_btn: bool = shop_btn.visible \
		and shop_action == "guard_repair" \
		and shop_btn.text.contains("あと¥2500")
	_press_shop_btn()
	var repair_poor: bool = repair_poor_btn and money == 1000 \
		and guard_state == "broken"
	money = 5000
	_update_context_buttons()
	var repair_btn: bool = shop_btn.visible \
		and shop_action == "guard_repair" \
		and shop_btn.text.contains("修理 ¥3500")
	_press_shop_btn()
	var repair_started: bool = repair_btn and money == 1500 \
		and guard_state == "repairing"
	var guard_repairs0 := guard_repairs
	for i in 600:
		_update_guard(1.0 / 30.0)
		if guard_state == "patrol":
			break
	_refresh_guard_label()
	_update_context_buttons()
	check.call("scenario guard damage+repair armour_hp=%.0f waves=%d broken=%s wreck=%s poor=%s started=%s hp=%.0f state=%s repairs=%d label=%s btn=%s" \
		% [armour_hp, waves, str(broken_ok), str(wreck_ok),
		str(repair_poor), str(repair_started), guard_hp,
		guard_state, guard_repairs, guard_label.text,
		shop_action],
		armour_ok and broken_ok and wreck_ok and repair_poor
		and repair_started and guard_hp >= 100.0
		and guard_state == "patrol"
		and guard_repairs == guard_repairs0 + 1
		and guard_label.text.contains("耐久100%")
		and shop_action != "guard_repair")
	# ---- v0.175 scenario part 17: south road scenery as played.
	# No build button at spawn -> walk to the gate sign -> too
	# poor -> pay -> 3 stages -> paving/hedges/beds shown, 3
	# real street lamps added, button gone, road walkable and
	# jumpable on the slabs, patrol band left plain.
	var south_i := -1
	for i in town_plots.size():
		if String(town_plots[i]["kind"]) == "southroad":
			south_i = i
	if south_i >= 0:
		var south_specs := (town_plots[south_i]["specs"] as Array).size()
		var slamps_before := streetlamps.size()
		money = 3000
		bag_kg = 0.0
		smithy_timer = 9999.0
		player.position = Vector3(0.0, height_at(0.0, 27.0) + 0.2, 27.0)
		player.velocity = Vector3.ZERO
		_update_context_buttons()
		var south_spawn_clear: bool = not (shop_btn.visible \
			and shop_btn.text.contains("南の道"))
		player.position = Vector3(-3.0, height_at(-3.0, 33.0) + 0.2, 33.0)
		player.velocity = Vector3.ZERO
		_update_context_buttons()
		var south_btn: bool = shop_btn.visible \
			and shop_btn.text.contains("南の道の景観整備")
		_press_shop_btn()
		var south_poor: bool = south_btn and money == 3000 \
			and int(town_plots[south_i]["state"]) == 0
		money = 15000
		_update_context_buttons()
		_press_shop_btn()
		var south_started: bool = money == 1000 \
			and int(town_plots[south_i]["state"]) == 1
		if not villagers.is_empty():
			villagers[0]["build"] = south_i
			(villagers[0]["node"] as Node3D).position = Vector3(0.0,
				height_at(0.0, 29.5) + 0.2, 29.5)
		var south_shown: Array = []
		for stage_i in 3:
			_update_town(6.1)
			south_shown.append(int(town_plots[south_i]["shown"]))
		var south_sign_text := ""
		for label in town_plots[south_i]["sign"]:
			south_sign_text = (label as Label3D).text
		# stand on a slab, settle, then jump off it
		player.position = Vector3(0.0, height_at(0.0, 29.2) + 0.6, 29.2)
		player.velocity = Vector3.ZERO
		for i in 40:
			_physics_process(1.0 / 60.0)
		var south_slab_y := player.position.y
		player.velocity.y = 5.5
		var south_jump_y := south_slab_y
		for i in 30:
			_physics_process(1.0 / 60.0)
			south_jump_y = maxf(south_jump_y, player.position.y)
		_update_context_buttons()
		check.call("scenario southroad spawn_clear=%s stages %s specs=%d lamps=%d->%d slab_y=%.2f jump_y=%.2f" \
			% [str(south_spawn_clear), str(south_shown), south_specs,
				slamps_before, streetlamps.size(), south_slab_y,
				south_jump_y],
			south_spawn_clear and south_poor and south_started \
			and int(town_plots[south_i]["state"]) == 2 \
			and int(town_plots[south_i]["shown"]) == south_specs \
			and south_shown[0] > 0 \
			and south_shown[0] < south_shown[1] \
			and south_shown[1] < south_shown[2] \
			and south_sign_text.contains("完成") \
			and streetlamps.size() == slamps_before + 3 \
			and south_slab_y > height_at(0.0, 29.2) - 0.2 \
			and south_slab_y < height_at(0.0, 29.2) + 1.2 \
			and south_jump_y > south_slab_y + 0.5 \
			and not (shop_btn.visible \
				and shop_btn.text.contains("南の道")))
	else:
		check.call("scenario southroad plot exists", false)

	# ---- v0.176 scenario part 18: east gate road as played.
	# Sign by the gate -> too poor -> pay -> 3 stages -> lamps,
	# slab walk/jump, guard corridor x~32.5 free of tall pieces.
	var egate_i := -1
	for i in town_plots.size():
		if String(town_plots[i]["kind"]) == "eastgate":
			egate_i = i
	if egate_i >= 0:
		var egate_specs := (town_plots[egate_i]["specs"] as Array).size()
		var egate_lamps_before := streetlamps.size()
		var egate_corridor_tall := 0
		for sp in town_plots[egate_i]["specs"]:
			var sp_pos: Vector3 = sp[0]
			var sp_size: Vector3 = sp[1]
			if sp_size.y > 0.3 and sp_pos.x > 31.8 and sp_pos.x < 33.2 \
					and sp_pos.z > 9.0 and sp_pos.z < 19.0:
				egate_corridor_tall += 1
		money = 3000
		bag_kg = 0.0
		smithy_timer = 9999.0
		player.position = Vector3(29.2, height_at(29.2, 18.2) + 0.2, 18.2)
		player.velocity = Vector3.ZERO
		_update_context_buttons()
		var egate_btn: bool = shop_btn.visible \
			and shop_btn.text.contains("東門の道の景観整備")
		_press_shop_btn()
		var egate_poor: bool = egate_btn and money == 3000 \
			and int(town_plots[egate_i]["state"]) == 0
		money = 16000
		_update_context_buttons()
		_press_shop_btn()
		var egate_started: bool = money == 1000 \
			and int(town_plots[egate_i]["state"]) == 1
		if not villagers.is_empty():
			villagers[0]["build"] = egate_i
			(villagers[0]["node"] as Node3D).position = Vector3(27.0,
				height_at(27.0, 15.0) + 0.2, 15.0)
		var egate_shown: Array = []
		for stage_i in 3:
			_update_town(6.1)
			egate_shown.append(int(town_plots[egate_i]["shown"]))
		var egate_sign_text := ""
		for label in town_plots[egate_i]["sign"]:
			egate_sign_text = (label as Label3D).text
		player.position = Vector3(27.0, height_at(27.0, 15.0) + 0.6, 15.0)
		player.velocity = Vector3.ZERO
		for i in 40:
			_physics_process(1.0 / 60.0)
		var egate_slab_y := player.position.y
		player.velocity.y = 5.5
		var egate_jump_y := egate_slab_y
		for i in 30:
			_physics_process(1.0 / 60.0)
			egate_jump_y = maxf(egate_jump_y, player.position.y)
		_update_context_buttons()
		check.call("scenario eastgate stages %s specs=%d lamps=%d->%d egate_corridor_tall=%d slab_y=%.2f jump_y=%.2f" \
			% [str(egate_shown), egate_specs, egate_lamps_before,
				streetlamps.size(), egate_corridor_tall, egate_slab_y,
				egate_jump_y],
			egate_poor and egate_started and egate_corridor_tall == 0 \
			and int(town_plots[egate_i]["state"]) == 2 \
			and int(town_plots[egate_i]["shown"]) == egate_specs \
			and egate_shown[0] > 0 \
			and egate_shown[0] < egate_shown[1] \
			and egate_shown[1] < egate_shown[2] \
			and egate_sign_text.contains("完成") \
			and streetlamps.size() == egate_lamps_before + 3 \
			and egate_slab_y > height_at(27.0, 15.0) - 0.2 \
			and egate_slab_y < height_at(27.0, 15.0) + 1.2 \
			and egate_jump_y > egate_slab_y + 0.5 \
			and not (shop_btn.visible \
				and shop_btn.text.contains("東門の道")))
	else:
		check.call("scenario eastgate plot exists", false)
	# ---- v0.178 scenario part 19: north gate road as played.
	# Sign at east turn -> too poor -> pay -> 3 stages -> lamps,
	# slab walk/jump, guard north route band z~-21 tall-free.
	var ngate_i := -1
	for i in town_plots.size():
		if String(town_plots[i]["kind"]) == "northgate":
			ngate_i = i
	if ngate_i >= 0:
		var ngate_specs := (town_plots[ngate_i]["specs"] as Array).size()
		var ngate_lamps_before := streetlamps.size()
		var ngate_corridor_tall := 0
		for sp in town_plots[ngate_i]["specs"]:
			var sp_pos: Vector3 = sp[0]
			var sp_size: Vector3 = sp[1]
			# thick paving slabs (0.55) are the road itself;
			# tall = hedges/bench/trees above slab height
			if sp_size.y > 0.6 and sp_pos.x > 6.0 and sp_pos.x < 27.0 \
					and sp_pos.z > -22.2 and sp_pos.z < -19.8:
				ngate_corridor_tall += 1
		money = 3000
		bag_kg = 0.0
		smithy_timer = 9999.0
		player.position = Vector3(26.6, height_at(26.6, -16.2) + 0.2, -16.2)
		player.velocity = Vector3.ZERO
		_update_context_buttons()
		var ngate_btn: bool = shop_btn.visible \
			and shop_btn.text.contains("北門の道の景観整備")
		_press_shop_btn()
		var ngate_poor: bool = ngate_btn and money == 3000 \
			and int(town_plots[ngate_i]["state"]) == 0
		money = 17000
		_update_context_buttons()
		_press_shop_btn()
		var ngate_started: bool = money == 1000 \
			and int(town_plots[ngate_i]["state"]) == 1
		if not villagers.is_empty():
			villagers[0]["build"] = ngate_i
			(villagers[0]["node"] as Node3D).position = Vector3(16.0,
				height_at(16.0, -20.9) + 0.2, -20.9)
		var ngate_shown: Array = []
		for stage_i in 3:
			_update_town(6.1)
			ngate_shown.append(int(town_plots[ngate_i]["shown"]))
		var ngate_sign_text := ""
		for label in town_plots[ngate_i]["sign"]:
			ngate_sign_text = (label as Label3D).text
		player.position = Vector3(16.0, height_at(16.0, -20.9) + 0.6, -20.9)
		player.velocity = Vector3.ZERO
		for i in 40:
			_physics_process(1.0 / 60.0)
		var ngate_slab_y := player.position.y
		player.velocity.y = 5.5
		var ngate_jump_y := ngate_slab_y
		for i in 30:
			_physics_process(1.0 / 60.0)
			ngate_jump_y = maxf(ngate_jump_y, player.position.y)
		_update_context_buttons()
		check.call("scenario northgate stages %s specs=%d lamps=%d->%d ngate_corridor_tall=%d slab_y=%.2f jump_y=%.2f" \
			% [str(ngate_shown), ngate_specs, ngate_lamps_before,
				streetlamps.size(), ngate_corridor_tall, ngate_slab_y,
				ngate_jump_y],
			ngate_poor and ngate_started and ngate_corridor_tall == 0 \
			and int(town_plots[ngate_i]["state"]) == 2 \
			and int(town_plots[ngate_i]["shown"]) == ngate_specs \
			and ngate_shown[0] > 0 \
			and ngate_shown[0] < ngate_shown[1] \
			and ngate_shown[1] < ngate_shown[2] \
			and ngate_sign_text.contains("完成") \
			and streetlamps.size() == ngate_lamps_before + 3 \
			and ngate_slab_y > height_at(16.0, -20.9) - 0.2 \
			and ngate_slab_y < height_at(16.0, -20.9) + 1.2 \
			and ngate_jump_y > ngate_slab_y + 0.5 \
			and not (shop_btn.visible \
				and shop_btn.text.contains("北門の道")))
	else:
		check.call("scenario northgate plot exists", false)
	# ---- v0.178 scenario part 20: housing lane as played.
	# Sign at east end -> too poor -> pay -> 3 stages -> lamps,
	# slab walk/jump, lane centre band tall-free.
	var hlane_i := -1
	for i in town_plots.size():
		if String(town_plots[i]["kind"]) == "houselane":
			hlane_i = i
	if hlane_i >= 0:
		var hlane_specs := (town_plots[hlane_i]["specs"] as Array).size()
		var hlane_lamps_before := streetlamps.size()
		var hlane_corridor_tall := 0
		for sp in town_plots[hlane_i]["specs"]:
			var sp_pos: Vector3 = sp[0]
			var sp_size: Vector3 = sp[1]
			if sp_size.y > 0.6 and sp_pos.x > -23.0 and sp_pos.x < -3.0 \
					and sp_pos.z > 3.4 and sp_pos.z < 5.6:
				hlane_corridor_tall += 1
		money = 3000
		bag_kg = 0.0
		smithy_timer = 9999.0
		player.position = Vector3(-8.5, height_at(-8.5, 6.2) + 0.2, 6.2)
		player.velocity = Vector3.ZERO
		_update_context_buttons()
		var hlane_btn: bool = shop_btn.visible \
			and shop_btn.text.contains("住宅街の景観整備")
		_press_shop_btn()
		var hlane_poor: bool = hlane_btn and money == 3000 \
			and int(town_plots[hlane_i]["state"]) == 0
		money = 18000
		_update_context_buttons()
		_press_shop_btn()
		var hlane_started: bool = money == 1000 \
			and int(town_plots[hlane_i]["state"]) == 1
		if not villagers.is_empty():
			villagers[0]["build"] = hlane_i
			(villagers[0]["node"] as Node3D).position = Vector3(-13.0,
				height_at(-13.0, 4.5) + 0.2, 4.5)
		var hlane_shown: Array = []
		for stage_i in 3:
			_update_town(6.1)
			hlane_shown.append(int(town_plots[hlane_i]["shown"]))
		var hlane_sign_text := ""
		for label in town_plots[hlane_i]["sign"]:
			hlane_sign_text = (label as Label3D).text
		player.position = Vector3(-13.0, height_at(-13.0, 4.5) + 0.6, 4.5)
		player.velocity = Vector3.ZERO
		for i in 40:
			_physics_process(1.0 / 60.0)
		var hlane_slab_y := player.position.y
		player.velocity.y = 5.5
		var hlane_jump_y := hlane_slab_y
		for i in 30:
			_physics_process(1.0 / 60.0)
			hlane_jump_y = maxf(hlane_jump_y, player.position.y)
		_update_context_buttons()
		check.call("scenario houselane stages %s specs=%d lamps=%d->%d hlane_corridor_tall=%d slab_y=%.2f jump_y=%.2f" \
			% [str(hlane_shown), hlane_specs, hlane_lamps_before,
				streetlamps.size(), hlane_corridor_tall, hlane_slab_y,
				hlane_jump_y],
			hlane_poor and hlane_started and hlane_corridor_tall == 0 \
			and int(town_plots[hlane_i]["state"]) == 2 \
			and int(town_plots[hlane_i]["shown"]) == hlane_specs \
			and hlane_shown[0] > 0 \
			and hlane_shown[0] < hlane_shown[1] \
			and hlane_shown[1] < hlane_shown[2] \
			and hlane_sign_text.contains("完成") \
			and streetlamps.size() == hlane_lamps_before + 3 \
			and hlane_slab_y > height_at(-13.0, 4.5) - 0.2 \
			and hlane_slab_y < height_at(-13.0, 4.5) + 1.2 \
			and hlane_jump_y > hlane_slab_y + 0.5 \
			and not (shop_btn.visible \
				and shop_btn.text.contains("住宅街")))
	else:
		check.call("scenario houselane plot exists", false)
	# ---- v0.179 scenario part 21: pond shore as played.
	# Sign SE -> too poor -> pay -> 3 stages -> lamps, ring
	# slab walk/jump, nothing tall on the ring band.
	var pond_i := -1
	for i in town_plots.size():
		if String(town_plots[i]["kind"]) == "pondside":
			pond_i = i
	if pond_i >= 0:
		var pond_specs := (town_plots[pond_i]["specs"] as Array).size()
		var pond_lamps_before := streetlamps.size()
		var pond_ring_tall := 0
		for sp in town_plots[pond_i]["specs"]:
			var sp_pos: Vector3 = sp[0]
			var sp_size: Vector3 = sp[1]
			var ring_d := Vector2(sp_pos.x, sp_pos.z).distance_to(POND_POS)
			if sp_size.y > 0.6 and ring_d > 1.8 and ring_d < 3.5:
				pond_ring_tall += 1
		money = 3000
		bag_kg = 0.0
		smithy_timer = 9999.0
		player.position = Vector3(-25.8, height_at(-25.8, 11.4) + 0.2, 11.4)
		player.velocity = Vector3.ZERO
		_update_context_buttons()
		var pond_btn: bool = shop_btn.visible \
			and shop_btn.text.contains("池のほとりの景観整備")
		_press_shop_btn()
		var pond_poor: bool = pond_btn and money == 3000 \
			and int(town_plots[pond_i]["state"]) == 0
		money = 19000
		_update_context_buttons()
		_press_shop_btn()
		var pond_started: bool = money == 1000 \
			and int(town_plots[pond_i]["state"]) == 1
		if not villagers.is_empty():
			villagers[0]["build"] = pond_i
			(villagers[0]["node"] as Node3D).position = Vector3(-17.4,
				height_at(-17.4, 19.0) + 0.2, 19.0)
		var pond_shown: Array = []
		for stage_i in 3:
			_update_town(6.1)
			pond_shown.append(int(town_plots[pond_i]["shown"]))
		var pond_sign_text := ""
		for label in town_plots[pond_i]["sign"]:
			pond_sign_text = (label as Label3D).text
		player.position = Vector3(-17.4, height_at(-17.4, 19.0) + 0.6, 19.0)
		player.velocity = Vector3.ZERO
		for i in 40:
			_physics_process(1.0 / 60.0)
		var pond_slab_y := player.position.y
		player.velocity.y = 5.5
		var pond_jump_y := pond_slab_y
		for i in 30:
			_physics_process(1.0 / 60.0)
			pond_jump_y = maxf(pond_jump_y, player.position.y)
		_update_context_buttons()
		check.call("scenario pondside stages %s specs=%d lamps=%d->%d pond_ring_tall=%d slab_y=%.2f jump_y=%.2f" \
			% [str(pond_shown), pond_specs, pond_lamps_before,
				streetlamps.size(), pond_ring_tall, pond_slab_y,
				pond_jump_y],
			pond_poor and pond_started and pond_ring_tall == 0 \
			and int(town_plots[pond_i]["state"]) == 2 \
			and int(town_plots[pond_i]["shown"]) == pond_specs \
			and pond_shown[0] > 0 \
			and pond_shown[0] < pond_shown[1] \
			and pond_shown[1] < pond_shown[2] \
			and pond_sign_text.contains("完成") \
			and streetlamps.size() == pond_lamps_before + 3 \
			and pond_slab_y > height_at(-17.4, 19.0) - 0.2 \
			and pond_slab_y < height_at(-17.4, 19.0) + 1.2 \
			and pond_jump_y > pond_slab_y + 0.5 \
			and not (shop_btn.visible \
				and shop_btn.text.contains("池のほとり")))
	else:
		check.call("scenario pondside plot exists", false)
	tool_level = 0
	day_hour = 10.0
	set_physics_process(true)
	player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
	print("SELFTEST DONE fails=%d" % fails.size())
	get_tree().quit(1 if fails.size() > 0 else 0)

func _take_shot(place: String) -> void:
	match place:
		"dust", "dustwet":
			# v0.142: a real scoop in dry vs soaked ground, caught
			# while the fines still hang over the hollow
			ground_wetness = 1.0 if place == "dustwet" else 0.0
			var dig_at := Vector3(0, height_at(0, 24.5), 24.5)
			player.position = Vector3(1.7, height_at(1.7, 27.6) + 0.55, 27.6)
			_explode(dig_at, 1.15, 3, 2, 0.0)
			_explode(dig_at + Vector3(0.5, 0, -0.4), 1.15, 3, 2, 0.4)
			for i in 16:
				_update_motes(1.0 / 60.0)
			yaw = atan2(-(dig_at.x - player.position.x),
				-(dig_at.z - player.position.z))
			pitch = -0.42
		"sandfeet", "mudfeet":
			# v0.141: stand on the named material, look at the
			# ground; DEBUG line names the material underfoot
			var spot := Vector2(0, 27)
			if place == "mudfeet":
				ground_wetness = 1.0  # soaked spawn grass squelches
			else:
				# dry beach sand just above the waterline
				for gx in range(-95, 96, 2):
					for gz in range(-95, 96, 2):
						var hh := height_at(float(gx), float(gz))
						if _ground_material(float(gx), float(gz)) == "sand" \
								and hh > SEA_Y + 0.15:
							spot = Vector2(gx, gz)
							break
					if spot != Vector2(0, 27):
						break
			player.position = Vector3(spot.x,
				height_at(spot.x, spot.y) + 0.2, spot.y)
			yaw = 0.6
			pitch = -0.85
		"tank":
			# tank bought and driving, turret turned toward the village
			tank_owned = true
			player.position = tank.position + Vector3(2.5, 0.5, 2.5)
			_toggle_tank()
			yaw = tank_yaw + 0.55
			pitch = -0.18
			for i in 3:
				_update_tank(0.4, 1.0, 0.0)
			player.rotation.y = yaw
			camera.rotation.x = pitch
		"tankpark":
			player.position = Vector3(-3.0, height_at(-3.0, 27.5) + 2.4, 27.5)
			yaw = atan2(-(tank.position.x - player.position.x),
				-(tank.position.z - player.position.z))
			pitch = -0.14
		"guide":
			# full plastic bag at spawn: arrow at feet, ring + label
			# at the yard, guide line on the HUD (v0.123)
			bag_level = 0
			tool_level = 0
			bag_kg = float(BAGS[0]["cap"])
			bag_value = 120
			player.position = Vector3(-4.0, height_at(-4.0, 27) + 0.2, 27)
			yaw = atan2(-(RUBBLE_SHOP_POS.x - player.position.x),
				-(RUBBLE_SHOP_POS.y - player.position.z))
			pitch = -0.32
			_update_guide(0.0)
		"sheepfront", "sheepside", "sheepback", "sheepwalk":
			# v0.134 wool close-ups: first sheep held still, camera
			# 2.7 m away; walk shot poses mid-stride with coat lag
			var sm: Dictionary = {}
			for m in mobs:
				if m.has("wool_mats"):
					sm = m
					break
			var snode: Node3D = sm["node"]
			snode.position = Vector3(10.0, height_at(10.0, 32.0), 32.0)
			snode.rotation.y = 0.0
			sm["timer"] = 999.0
			for other in mobs:
				if other != sm:
					(other["node"] as Node3D).visible = false
			for v in villagers:
				(v["node"] as Node3D).visible = false
			var off := Vector3(0, -0.55, 2.6)
			if place == "sheepside" or place == "sheepwalk":
				off = Vector3(2.6, -0.55, 0.25)
			elif place == "sheepback":
				off = Vector3(0.45, -0.45, -2.6)
			player.position = snode.position + off
			yaw = atan2(-(snode.position.x - player.position.x),
				-(snode.position.z - player.position.z))
			pitch = -0.10
			if place == "sheepwalk":
				sm["phase"] = 1.1
				var slegs: Array = sm["legs"]
				for li in slegs.size():
					(slegs[li] as Node3D).rotation.x = \
						0.5 if li % 2 == 0 else -0.5
				for i in 50:
					_wool_sway(sm, 1.0 / 60.0, Vector3(0, 0.5, 2.6),
						Vector3.ZERO, 0.05)
		"wind", "windrain", "windfeet":
			# v0.136: low over the meadow grass with the player
			# standing in it - gust wave + contact bend at his feet
			if place == "windrain":
				_set_rain(true)
				rain_level = 1.0
			wind_time = 26.0  # a gusty moment
			player.position = Vector3(8.0, height_at(8.0, 26.0) + 0.1, 26.0)
			yaw = atan2(-(26.0 - player.position.x),
				-(10.0 - player.position.z))
			pitch = -1.12 if place == "windfeet" else -0.40
			_update_wind(0.0)
		"treechop", "treefall", "treefallen":
			# v0.137: nearest standing tree to spawn, chopped close up
			var trec: Dictionary = {}
			var best_d := 1e9
			for rec in tree_records:
				if int(rec["state"]) != 0:
					continue
				# broadleaf only: a conifer cone hides the wound
				var broad := true
				for part in rec["parts"]:
					if int(part["batch"]) == 4:
						broad = false
				if not broad or (rec["pos"] as Vector3).length() < 30.0:
					continue
				var d := (rec["pos"] as Vector3).distance_to(
					Vector3(0, 0, 27))
				if d < best_d:
					best_d = d
					trec = rec
			var tpos: Vector3 = trec["pos"]
			player.position = tpos + Vector3(1.6, 0.3, 2.6)
			_chop_tree(trec, tpos + Vector3(0.1, 1.0, 0.28), 3,
				Vector3(-0.4, 0, -1).normalized())
			if place == "treechop":
				for i in 14:
					_update_tree_motion(1.0 / 60.0)
					_update_motes(1.0 / 60.0)
				player.position = tpos + Vector3(1.35, 0.55, 2.3)
				yaw = atan2(-(tpos.x - player.position.x),
					-(tpos.z - player.position.z))
				pitch = -0.02
			else:
				while int(trec["state"]) == 0:
					_chop_tree(trec, tpos + Vector3(0.1, 1.0, 0.28), 4,
						Vector3(-0.4, 0, -1).normalized())
				# side view: fall runs away to the north-west, so
				# stand east of the stump and watch it go over
				if place == "treefall":
					for i in 62:
						_update_tree_motion(1.0 / 60.0)
					player.position = tpos + Vector3(6.4, 1.8, -0.6)
				else:
					for i in 240:
						_update_tree_motion(1.0 / 60.0)
					for i in 26:
						_update_motes(1.0 / 60.0)
					player.position = tpos + Vector3(5.8, 2.0, 0.8)
				var look := tpos + Vector3(-0.7, 1.1, -1.9)
				yaw = atan2(-(look.x - player.position.x),
					-(look.z - player.position.z))
				pitch = -0.16
		"shore", "seawaves", "shoregale":
			# v0.139: find a real beach (sand just above the
			# waterline, well out from the village) and look
			# along the coast so waves, foam and the lapping
			# edge are all in frame
			var beach := Vector2(70, 40)
			var best_score := 1e9
			var bx := -88.0
			while bx < 88.0:
				var bz := -88.0
				while bz < 88.0:
					var bh := height_at(bx, bz)
					var br := Vector2(bx, bz).length()
					if br > 52.0 and bh > SEA_Y + 0.25 \
							and bh < SEA_Y + 1.1:
						var score := absf(bh - (SEA_Y + 0.55)) \
							+ absf(br - 66.0) * 0.01
						if score < best_score:
							best_score = score
							beach = Vector2(bx, bz)
					bz += 2.0
				bx += 2.0
			if place == "shoregale":
				_set_rain(true)
				rain_level = 1.0
				wind_time = 26.0
			var lift := 2.6 if place == "seawaves" else 0.35
			player.position = Vector3(beach.x,
				height_at(beach.x, beach.y) + lift, beach.y)
			# look along the coast (tangent), slightly seaward
			var outward := beach.normalized()
			var tangent := Vector2(-outward.y, outward.x)
			var look2 := beach + tangent * 14.0 + outward * 5.0
			yaw = atan2(-(look2.x - player.position.x),
				-(look2.y - player.position.z))
			pitch = -0.30 if place == "seawaves" else -0.22
			_update_wind(0.0)
		"riverwave":
			# v0.139: low over the river, looking downstream
			var rrp := river_point_at(river_length() * 0.62)
			var rpos: Vector3 = rrp["pos"]
			var rdir: Vector2 = rrp["dir"]
			player.position = rpos + Vector3(-rdir.y, 0, rdir.x) * 3.4 \
				+ Vector3(0, 1.1, 0)
			var rlook := rpos + Vector3(rdir.x, -0.12, rdir.y) * 9.0
			yaw = atan2(-(rlook.x - player.position.x),
				-(rlook.z - player.position.z))
			pitch = -0.24
			_update_wind(0.0)
		"wetground", "wetrain", "dryground":
			# v0.139: strongest puddle hollow near spawn, low
			# camera across it; dry shot is the same view dry
			var bp := Vector2.ZERO
			var bf := 0.0
			for iz in range(0, GRID + 1, 4):
				for ix in range(0, GRID + 1, 4):
					var px2 := (float(ix) / GRID - 0.5) * WORLD
					var pz2 := (float(iz) / GRID - 0.5) * WORLD
					if px2 > 14.0 or Vector2(px2, pz2).distance_to(
							Vector2(0, 27)) > 26.0 or pz2 > 42.0 \
							or Vector2(px2, pz2).distance_to(
							POND_POS) < 10.0 \
							or Vector2(px2, pz2).distance_to(
							RUBBLE_SHOP_POS) < 9.0:
						continue
					var pf2 := _puddle_factor_at(ix, iz)
					if pf2 > bf:
						bf = pf2
						bp = Vector2(px2, pz2)
			if place == "wetrain":
				_set_rain(true)
				rain_level = 1.0
			ground_wetness = 0.0 if place == "dryground" else 1.0
			weather_timer = 999.0
			_update_weather(0.0)
			player.position = Vector3(bp.x + 1.6,
				height_at(bp.x + 1.6, bp.y + 6.4) + 1.15, bp.y + 6.4)
			yaw = atan2(-(bp.x - player.position.x),
				-(bp.y - player.position.z))
			pitch = -0.42
			if help_label:
				help_label.visible = false
			_update_wind(0.0)
		"graze":
			# v0.143: grazing sheep head-down, one mid-trot, one
			# watching, villager head turned to the camera
			player.position = Vector3(0, height_at(0, 44) + 0.2, 44)
			var spots_g := [Vector2(-2.3, 19.6), Vector2(-1.1, 18.4),
				Vector2(2.5, 19.9)]
			var modes_g := ["graze", "walk", "look"]
			var sheep_list: Array = []
			for m in mobs:
				if m.has("wool_mats"):
					sheep_list.append(m)
			for gi in 3:
				var gm: Dictionary = sheep_list[gi]
				var gn: Node3D = gm["node"]
				gn.position = Vector3(spots_g[gi].x,
					height_at(spots_g[gi].x, spots_g[gi].y), spots_g[gi].y)
				gn.rotation.y = 0.5 if gi == 0 else (1.25 if gi == 1 else 0.9)
				gm["mode"] = modes_g[gi]
				gm["timer"] = 30.0
				gm["dir"] = 1.25
				gm["vel"] = Vector3.ZERO
				gm["phase"] = 1.2
			for si in range(3, sheep_list.size()):
				var sn: Node3D = sheep_list[si]["node"]
				sn.position.z = minf(sn.position.z, 8.0)
			# the watching sheep looks at where the camera will be
			player.position = Vector3(0.4, height_at(0.4, 25.6) + 0.2, 25.6)
			for i in 30:
				_update_sheep(0.1, float(i) * 0.1)
			var gvn: Node3D = villagers[0]["node"]
			gvn.position = Vector3(-3.0, height_at(-3.0, 21.8), 21.8)
			gvn.rotation.y = 0.3
			(villagers[0]["head"] as Node3D).rotation.y = 0.55
			player.position = Vector3(0.4, height_at(0.4, 25.6) + 2.0, 25.6)
			yaw = 0.02
			pitch = -0.27
		"toolscoop", "toolshovel", "toolhammer", "tooldyna", "toolbreaker", "tooldrill":
			# v0.145: each tool shape at rest, same spawn view
			tool_level = {"toolscoop": 1, "toolshovel": 2,
				"toolhammer": 3, "tooldyna": 4,
				"toolbreaker": 5, "tooldrill": 6}[place]
			_select_hotbar(0)
			player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
			yaw = 0.0
			pitch = -0.3
			player.rotation.y = yaw
			camera.rotation.x = pitch
			swing_time = 99.0
			pending_hit_t = -1.0
			_update_tool_swing(0.0)
		"hammerwind", "hammerhit", "spoonflick":
			# v0.144: heavy tool hauled back / landed with recoil,
			# spoon mid-flick - same spawn view for comparison
			tool_level = 0 if place == "spoonflick" else 3
			_select_hotbar(0)
			player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
			yaw = 0.0
			pitch = -0.35
			player.rotation.y = yaw
			camera.rotation.x = pitch
			swing_level = tool_level
			if place == "hammerhit":
				swing_time = _swing_impact_time(3) + 0.05
			else:
				swing_time = float(_swing_spec(tool_level)["wind"]) * 0.95
			pending_hit_t = -1.0
			if place == "hammerhit":
				recoil_pos = 0.55
			_update_tool_swing(0.0)
		"spawn":
			player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
			yaw = 0.0
			pitch = -0.15
		"rubble":
			player.position = Vector3(RUBBLE_SHOP_POS.x + 6.5,
				height_at(RUBBLE_SHOP_POS.x + 6.5, RUBBLE_SHOP_POS.y + 6.5) + 0.6,
				RUBBLE_SHOP_POS.y + 6.5)
			yaw = atan2(-(RUBBLE_SHOP_POS.x - player.position.x),
				-(RUBBLE_SHOP_POS.y - player.position.z))
			pitch = -0.08
		"plot", "built":
			money = 30000
			_start_build(0)
			for i in 400:
				_update_villagers(0.25)
				_update_town(0.25)
				if place == "plot" and int(town_plots[0]["stage"]) >= 1:
					break
				if int(town_plots[0]["state"]) == 2:
					break
			player.position = Vector3(-2.0, height_at(-2.0, 7.0) + 2.2, 7.0)
			yaw = atan2(-(-9.0 - player.position.x),
				-(-2.0 - player.position.z))
			pitch = -0.12
		"inn", "castle":
			var idx := 3 if place == "inn" else 5
			money = 200000
			_start_build(idx)
			for i in 600:
				_update_villagers(0.25)
				_update_town(0.25)
				if int(town_plots[idx]["state"]) == 2:
					break
			var cpos: Vector2 = town_plots[idx]["pos"]
			var cam_off := Vector2(9.0, 11.0) if place == "inn" else Vector2(4.0, 19.0)
			player.position = Vector3(cpos.x + cam_off.x,
				height_at(cpos.x + cam_off.x, cpos.y + cam_off.y) + 4.0, cpos.y + cam_off.y)
			yaw = atan2(-(cpos.x - player.position.x),
				-(cpos.y - player.position.z))
			pitch = -0.14
		"wall":
			money = 60000
			_start_build(6)
			_start_build(7)
			for i in 900:
				_update_villagers(0.25)
				_update_town(0.25)
				if int(town_plots[6]["state"]) == 2 \
						and int(town_plots[7]["state"]) == 2:
					break
			player.position = Vector3(-14.0, height_at(-14.0, 47.0) + 4.5, 47.0)
			yaw = atan2(-(-19.0 - player.position.x),
				-(34.0 - player.position.z))
			pitch = -0.1
		"ruins":
			player.position = Vector3(4.0, height_at(4.0, 13.0) + 1.4, 13.0)
			yaw = 0.0
			pitch = -0.1
		"spoon", "scoop":
			# one real dig at close range: the hollow itself is the
			# subject, spoon in hand at the edge of the frame
			tool_level = 0 if place == "spoon" else 1
			var dig_at := Vector3(2.4, height_at(2.4, 23.5), 23.5)  # grass, not the road (v0.105)
			_explode(dig_at, float(TOOLS[tool_level]["radius"]),
				int(TOOLS[tool_level]["power"]), tool_level, 0.0)
			player.position = Vector3(2.65,
				height_at(2.65, 24.85) + 0.2, 24.85)
			yaw = 0.15
			pitch = -0.92
			if help_label:
				help_label.visible = false  # close-up check shot
		"dusk", "night":
			player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
			yaw = 0.0
			pitch = -0.15
			day_hour = 18.2 if place == "dusk" else 21.5
			waterwheel_speed = 0.85
			lamp_level = 1.0
			_update_streetlamps(0.01)
			_update_daynight(0.0)
		"market":
			day_hour = 21.5
			waterwheel_speed = 0.85
			lamp_level = 1.0
			_update_streetlamps(0.01)
			for i in 160:
				_update_villagers(0.25)
			player.position = Vector3(-11.0, height_at(-11.0, 15.0) + 3.2, 15.0)
			yaw = atan2(-(-18.0 - player.position.x),
				-(6.0 - player.position.z))
			pitch = -0.05
			village_fund = 2450
			_fund_add(0)
			_launch_firework()
			_burst_firework(Vector3(-25, height_at(-25, 6.0) + 18.0, 4.0),
				FIREWORK_COLORS[0], true)
			_burst_firework(Vector3(-19, height_at(-19, 2.0) + 14.5, 0.0),
				FIREWORK_COLORS[3], false)
			for i in 4:
				_update_fireworks(0.12)
			_update_daynight(0.0)
		"fundhouse":
			fund_lamps_built = FUND_LAMP_SPOTS.size()
			village_fund = FUND_HOUSE_COST
			_fund_add(0)
			var plot1: Vector2 = FUND_HOUSE_PLOTS[0]
			player.position = Vector3(plot1.x + 10.5,
				height_at(plot1.x + 10.5, plot1.y + 10.5) + 4.6, plot1.y + 10.5)
			yaw = atan2(-(plot1.x - player.position.x),
				-(plot1.y - player.position.z))
			pitch = -0.24
		"fundstall":
			fund_lamps_built = FUND_LAMP_SPOTS.size()
			village_fund = FUND_HOUSE_COST
			_fund_add(0)
			day_hour = 21.5
			waterwheel_speed = 0.85
			lamp_level = 1.0
			_update_streetlamps(0.01)
			for i in 160:
				_update_villagers(0.25)
			player.position = Vector3(-1.0, height_at(-1.0, 34.0) + 7.0, 34.0)
			yaw = 0.05
			pitch = 0.34
			_update_daynight(0.0)
		"mortars":
			day_hour = 21.5
			waterwheel_speed = 0.85
			lamp_level = 1.0
			_update_streetlamps(0.01)
			for i in 160:
				_update_villagers(0.25)
			for m in firework_mortars:
				_explode_blocks(m["pos"], 0.3, 3)
			player.position = Vector3(11.0, height_at(11.0, 6.0) + 3.0, 6.0)
			yaw = atan2(-(0.0 - player.position.x),
				-(6.0 - player.position.z))
			pitch = -0.18
			_update_daynight(0.0)
		"lampbroken":
			player.position = Vector3(0, height_at(0, 24) + 1.4, 24)
			yaw = 0.0
			pitch = -0.05
			lamp_lit = true
			day_hour = 21.5
			waterwheel_speed = 0.85
			lamp_level = 1.0
			_explode_blocks(streetlamps[1]["pos"], 0.9, 99)
			_update_streetlamps(0.01)
			_update_daynight(0.0)
		"surface":
			player.position = Vector3(14, height_at(14, 14) + 1.0, 14)
			yaw = -2.35
			pitch = -0.12
		"shaft":
			player.position = Vector3(SHAFT_POS.x + 11.0, 6.5, SHAFT_POS.y)
			yaw = PI / 2.0
		"underwater":
			player.position = Vector3(72.0, -2.6, 34.0)
			yaw = 0.5
			pitch = -0.08
			oxygen = 62.0
			_update_underwater(0.5)
			_update_darkness(1.0)
			_update_hud()
		"cavehole":
			_carve_disc(1.0, 30.0, -15.0, 2.6)
			_rebuild_terrain_region(Vector3(1, -8, 30), 3.2)
			_check_cave_breakthrough(Vector3(1, -8, 30))
			player.position = Vector3(1.0, height_at(1.0, 21.5) + 1.6, 21.5)
			yaw = PI
			pitch = -0.38
			yaw = PI / 2.0
			pitch = -0.28
		"waterway":
			player.position = Vector3(-11.0, UNDER_Y + 0.2, 6.6)
			yaw = 0.0
			pitch = -0.08
		"rockface":
			player.position = Vector3(-11.0, UNDER_Y + 0.2, 22.5)
			yaw = 0.0
			pitch = -0.22
		"rope":
			_carve_disc(-8.0, 26.0, -8.5, 1.6)
			_rebuild_terrain_region(Vector3(-8, -8, 26), 3.2)
			_check_cave_breakthrough(Vector3(-8, -8, 26))
			player.position = Vector3(-8.0, UNDER_Y + 0.2, 30.5)
			yaw = 0.0
			pitch = 0.22
		"cavern":
			player.position = Vector3(4.0, UNDER_Y + 0.2, 26)
			yaw = PI / 2.0
			pitch = -0.05
		"river":
			var dam_rp2 := river_point_at(river_info(Vector2(-42, 13))["s"])
			var dpos: Vector3 = dam_rp2["pos"]
			player.position = dpos + Vector3(7.5, 3.2, 10.5)
			yaw = atan2(-(dpos.x - player.position.x), -(dpos.z - player.position.z))
			pitch = -0.16
		"falls":
			# elevated viewpoint: at eye level a random tree canopy can
			# fill the whole frame and hide the waterfall
			player.position = Vector3(-25.0, height_at(-25, -22) + 6.5, -22.0)
			yaw = atan2(-(-38.0 - player.position.x), -(-35.0 - player.position.z))
			pitch = -0.3
		"empire":
			player.position = Vector3(-28.0, UNDER_Y + 0.2, 26)
			yaw = PI / 2.0
			pitch = 0.02
		"dozer":
			player.position = Vector3(8.0, height_at(8.0, 25.0) + 0.2, 25.0)
			yaw = atan2(-(14.0 - player.position.x), -(20.0 - player.position.z))
			pitch = -0.1
		"dozerride":
			dozer_owned = true
			riding_dozer = true
			if tool_view:
				tool_view.visible = false
			dozer_yaw = 0.45
			dozer.rotation.y = dozer_yaw
			_update_dozer(0.0, 0.0, 0.0)
			yaw = dozer_yaw
			pitch = -0.3
		"dozertrail":
			# drive a short stretch with the blade down, then look back at
			# the tread prints and the scraped trench from the side
			dozer_owned = true
			riding_dozer = true
			if tool_view:
				tool_view.visible = false
			dozer_yaw = PI / 2.0
			dozer.position = Vector3(13.0, height_at(13.0, 30.0) + 0.05, 30.0)
			for i in 34:
				_update_dozer(0.1, 1.0, 0.0)
			riding_dozer = false
			player.position = Vector3(10.0, height_at(10.0, 38.0) + 1.8, 38.0)
			yaw = atan2(-(2.0 - player.position.x), -(30.0 - player.position.z))
			pitch = -0.2
		"gas":
			dozer_owned = true
			dozer_yaw = PI / 2.0
			dozer.position = Vector3(PUMP_POS.x - 0.5,
				height_at(PUMP_POS.x, PUMP_POS.y + 4.6) + 0.2, PUMP_POS.y + 4.6)
			dozer.rotation.y = dozer_yaw
			fuel = 62.0
			player.position = Vector3(PUMP_POS.x - 12.0,
				height_at(PUMP_POS.x - 12.0, PUMP_POS.y + 12.0) + 2.4,
				PUMP_POS.y + 12.0)
			yaw = atan2(-(PUMP_POS.x - player.position.x),
				-(PUMP_POS.y - player.position.z))
			pitch = -0.08
		"gasfire":
			# break one pump: it must be burning in the shot, cans nearby
			var pp0: RigidBody3D = fuel_pumps[0]
			_explode(pp0.global_position, 1.2, 2)
			player.position = Vector3(PUMP_POS.x - 6.0,
				height_at(PUMP_POS.x - 6.0, PUMP_POS.y + 10.0) + 3.2,
				PUMP_POS.y + 10.0)
			yaw = atan2(-(PUMP_POS.x - player.position.x),
				-(PUMP_POS.y - player.position.z))
			pitch = -0.1
		"housefire":
			# barrel by the house blown: fire must be eating the wall
			_ignite(Vector3(-4.0, height_at(-4.0, 7.5) + 1.2, 7.5), 30.0, true)
			for i in 16:
				_update_fires(0.6)
			player.position = Vector3(-12.0, height_at(-12.0, -1.0) + 2.6, -1.0)
			yaw = atan2(-(-4.0 - player.position.x), -(10.0 - player.position.z))
			pitch = -0.08
		"rain":
			_set_rain(true)
			rain_level = 1.0
			player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
			yaw = 0.0
			pitch = -0.12
			_update_weather(0.05)
		"treefire":
			# nearest tree to a fixed point, set alight and partly burned
			var best: Dictionary = tree_records[0]
			var best_d := 1e9
			for rec in tree_records:
				var tp: Vector3 = rec["pos"]
				var td := Vector2(tp.x - 30.0, tp.z - 5.0).length()
				if td < best_d:
					best_d = td
					best = rec
			_ignite_tree(best)
			for i in 3:
				_update_fires(0.6)
			var bp: Vector3 = best["pos"]
			player.position = bp + Vector3(-6.5, 2.6, 8.5)
			yaw = atan2(-(bp.x - player.position.x), -(bp.z - player.position.z))
			pitch = -0.12
		"storm":
			_set_rain(true)
			rain_level = 1.0
			weather_timer = 999.0
			player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
			yaw = 0.0
			pitch = -0.05
			_strike_lightning(Vector3(-7.0, height_at(-7.0, 2.0), 2.0))
			lightning_t = -999.0  # hold the bolt for the shot
			_update_weather(0.05)
		"rainbow":
			day_hour = 9.0
			rainbow_timer = 45.0
			weather_timer = 999.0
			player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
			yaw = 0.0
			pitch = 0.12
			for i in 14:
				_update_weather(0.1)
		"regrow":
			# burn the nearest tree to a stump, then catch it mid-regrowth:
			# trunk part-grown, canopy a young crown above the stump
			var best2: Dictionary = tree_records[0]
			var best2_d := 1e9
			for rec in tree_records:
				var tp2: Vector3 = rec["pos"]
				var td2 := Vector2(tp2.x - 30.0, tp2.z - 5.0).length()
				if td2 < best2_d:
					best2_d = td2
					best2 = rec
			_ignite_tree(best2)
			for i in 12:
				_update_burning_trees(0.6)
			for fire in fires:  # flames die during the 20 s rest
				if is_instance_valid(fire["root"]):
					fire["root"].queue_free()
			fires.clear()
			for i in 7:
				_update_regrowing(5.0)  # rest + sprout, young tree
			var bp2: Vector3 = best2["pos"]
			player.position = bp2 + Vector3(-6.5, 2.2, 8.5)
			yaw = atan2(-(bp2.x - player.position.x), -(bp2.z - player.position.z))
			pitch = -0.1
		"rebuild":
			# smash a hole in the green-roof house wall; a builder is
			# already at the hole hammering a plank back into place
			var gyh := height_at(-1.0, 10.0)
			_explode(Vector3(-1.0, gyh + 1.3, 10.0), 0.85, 2)
			for entry in rebuild_queue:
				entry["wait"] = 0.0
			var v0: Dictionary = villagers[0]
			(v0["node"] as Node3D).position = Vector3(0.4, height_at(0.4, 10.0), 10.0)
			for i in 10:
				_update_villagers(0.18)
			player.position = Vector3(6.5, height_at(6.5, 17.5) + 1.8, 17.5)
			yaw = atan2(-(-0.5 - player.position.x), -(10.5 - player.position.z))
			pitch = -0.1
		"bucket":
			# scoop several buckets out of the pond first, so the lowered
			# waterline against the gauge pole is what the shot shows
			bucket_litres = 0.0
			for i in 8:
				_use_bucket_at(Vector3(POND_POS.x, _pool_surface_y(pools[0]), POND_POS.y))
				bucket_litres = 0.0
			_use_bucket_at(Vector3(POND_POS.x, _pool_surface_y(pools[0]), POND_POS.y))
			player.position = Vector3(POND_POS.x + 2.6,
				height_at(POND_POS.x + 2.6, POND_POS.y + 5.2) + 1.4, POND_POS.y + 5.2)
			yaw = atan2(-(POND_POS.x - player.position.x),
				-(POND_POS.y - player.position.z))
			pitch = -0.32
		"pump":
			# pump draining the pond into a new pool beside it: unit,
			# blue hoses, splash, and the fresh water all in frame
			pump_owned = true
			_use_pump_at(Vector3(POND_POS.x, _pool_surface_y(pools[0]), POND_POS.y))
			var out_spot := Vector3(POND_POS.x + 3.4,
				height_at(POND_POS.x + 3.4, POND_POS.y + 2.8), POND_POS.y + 2.8)
			_use_pump_at(out_spot)
			_update_pump(1.5)
			player.position = Vector3(POND_POS.x + 0.4,
				height_at(POND_POS.x + 0.4, POND_POS.y + 10.8) + 2.4, POND_POS.y + 10.8)
			yaw = atan2(-(POND_POS.x + 1.5 - player.position.x),
				-(POND_POS.y + 1.0 - player.position.z))
			pitch = -0.3
		"douse":
			# fire beside the pond, pump spraying onto it: flames just
			# died, steam rising, hoses and the fresh pool in frame
			var fire_spot := Vector3(POND_POS.x + 3.6,
				height_at(POND_POS.x + 3.6, POND_POS.y + 2.6) + 0.6, POND_POS.y + 2.6)
			_ignite(fire_spot, 9.0, true)
			pump_owned = true
			_use_pump_at(Vector3(POND_POS.x, _pool_surface_y(pools[0]), POND_POS.y))
			_use_pump_at(fire_spot)
			_update_pump(0.6)
			for i in 3:
				_update_fires(0.18)
			player.position = Vector3(POND_POS.x + 0.2,
				height_at(POND_POS.x + 0.2, POND_POS.y + 11.0) + 2.4, POND_POS.y + 11.0)
			yaw = atan2(-(POND_POS.x + 1.8 - player.position.x),
				-(POND_POS.y + 1.2 - player.position.z))
			pitch = -0.3
		"lake":
			# pump most of the underground lake out first: lowered water,
			# chest and ore emerging on the bed, sign in frame
			for pool in pools:
				if pool["name"] == "地下湖":
					_pool_take(pool, float(pool["volume"]) * 0.82)
			player.position = Vector3(2.2, UNDER_Y + 1.6, 25.6)
			yaw = 0.0
			pitch = -0.22
		"damlake":
			# most of the dam lake pumped out: sunken ribbon surface,
			# exposed channel bed, dam and sign in frame
			_pool_take(dam_lake, float(dam_lake["volume"]) * 0.93)
			_show_notice("ダム湖を抜いた（残り約%dL）底の宝箱と魚が見えた" % int(dam_lake["volume"]))
			var dl_rp := river_point_at(dam_lake_s1 - 2.0)
			var dl_pos: Vector3 = dl_rp["pos"]
			player.position = dl_pos + Vector3(-10.5, 5.2, -8.5)
			yaw = atan2(-(dl_pos.x - player.position.x),
				-(dl_pos.z - player.position.z))
			pitch = -0.24
		"rebuilddam":
			# smash dam timbers, a builder is already hammering one back
			var dam_rp4 := river_point_at(river_info(Vector2(-42, 13))["s"])
			var dpos4: Vector3 = dam_rp4["pos"]
			_explode(dpos4 + Vector3(0, 0.4, 0), 1.5, 2)
			for entry in rebuild_queue:
				entry["wait"] = 0.0
			var v1: Dictionary = villagers[0]
			(v1["node"] as Node3D).position = dpos4 + Vector3(2.2, 1.2, 2.2)
			for i in 8:
				_update_villagers(0.18)
			player.position = dpos4 + Vector3(8.5, 3.6, 10.5)
			yaw = atan2(-(dpos4.x - player.position.x), -(dpos4.z - player.position.z))
			pitch = -0.16
		"fishrescue":
			# drain the dam lake, scoop a stranded fish into a full
			# bucket, release it into the village pond: orange fish
			# circling in the pond + rescue notice in frame
			_pool_take(dam_lake, float(dam_lake["volume"]) * 0.93)
			bucket_litres = BUCKET_MAX
			_use_bucket_at((dam_bed_fish[0]["root"] as Node3D).position)
			_use_bucket_at(Vector3(POND_POS.x, _pool_surface_y(pools[0]), POND_POS.y))
			for i in 30:
				for f in fish:
					f["phase"] = float(f["phase"]) + 0.05
			player.position = Vector3(POND_POS.x + 2.4,
				height_at(POND_POS.x + 2.4, POND_POS.y + 4.6) + 1.6, POND_POS.y + 4.6)
			yaw = atan2(-(POND_POS.x - player.position.x),
				-(POND_POS.y - player.position.z))
			pitch = -0.34
		"channel":
			# carve a channel east out of the pond and let it flow:
			# lowered pond, water pooled along the dug channel; the
			# pond fish swims down it and the outlet fire goes out
			bucket_fish = true
			_release_bucket_fish(Vector3(POND_POS.x,
				_pool_surface_y(pools[0]), POND_POS.y),
				_pool_surface_y(pools[0]))
			_ignite(Vector3(POND_POS.x + 3.8,
				height_at(POND_POS.x + 3.8, POND_POS.y) + 0.5,
				POND_POS.y), 9.0, false)
			_dev_carve_channel()
			for i in 16:
				_update_channel_flow(0.5)
			player.position = Vector3(POND_POS.x + 7.5,
				height_at(POND_POS.x + 7.5, POND_POS.y + 5.5) + 3.4,
				POND_POS.y + 5.5)
			yaw = atan2(-(POND_POS.x + 1.8 - player.position.x),
				-(POND_POS.y - player.position.z))
			pitch = -0.38
		"damchannel":
			# dig through the dam-lake bank: lake water running out
			# along the dug channel into a pool beyond the bank
			var dc := _dev_carve_dam_channel()
			for i in 16:
				_update_channel_flow(0.5)
			var dc_out: Vector2 = dc["out"]
			var dc_side: Vector2 = dc["side"]
			var dc_dir: Vector2 = dc["dir"]
			var dc_center: Vector2 = dc["center"]
			var cam_p := dc_out + dc_side * 7.5 + dc_dir * 5.0
			player.position = Vector3(cam_p.x,
				height_at(cam_p.x, cam_p.y) + 4.5, cam_p.y)
			yaw = atan2(-(dc_center.x - player.position.x),
				-(dc_center.y - player.position.z))
			pitch = -0.38
		"riverchannel":
			# dig through the flowing river's bank downstream of the
			# dam: current running out along the cut into a new pool
			var rc := _dev_carve_river_channel()
			for i in 16:
				_update_channel_flow(0.5)
			var rc_out: Vector2 = rc["out"]
			var rc_side: Vector2 = rc["side"]
			var rc_dir: Vector2 = rc["dir"]
			var rc_center: Vector2 = rc["center"]
			var rc_cam := rc_out + rc_side * 7.5 + rc_dir * 5.0
			player.position = Vector3(rc_cam.x,
				height_at(rc_cam.x, rc_cam.y) + 4.5, rc_cam.y)
			yaw = atan2(-(rc_center.x - player.position.x),
				-(rc_center.y - player.position.z))
			pitch = -0.38
		"rubble":
			player.position = Vector3(-0.8, height_at(-0.8, 30.2) + 1.4, 30.2)
			yaw = atan2(-(RUBBLE_SHOP_POS.x - player.position.x),
				-(RUBBLE_SHOP_POS.y + 0.95 - player.position.z))
			pitch = -0.34
			bag_kg = 38.0
			bag_value = 121
			bag_contents = {"土": {"kg": 24.0, "yen": 48},
				"木": {"kg": 9.0, "yen": 27}, "石": {"kg": 5.0, "yen": 46}}
			market_phase = PI / 2.0 - 3.0 * 1.7
			market_sign_timer = 0.0
			_update_market_sign(0.1)
			_refresh_bag_view()
			var shot_block := _block(
				Vector3(RUBBLE_SHOP_POS.x + 1.8,
				height_at(RUBBLE_SHOP_POS.x + 1.8, RUBBLE_SHOP_POS.y + 2.6) + 0.6,
				RUBBLE_SHOP_POS.y + 2.6),
				Vector3(1.4, 1.1, 0.7), Color(0.88, 0.8, 0.68))
			_fracture_block(shot_block, shot_block.position, 8.0)
			shot_block.queue_free()
			for piece in fragments:
				if is_instance_valid(piece) and piece.has_meta("rubble_kg"):
					piece.global_position.y = height_at(
						piece.global_position.x, piece.global_position.z) + 0.16
					piece.rotation = Vector3(rng.randf_range(-0.4, 0.4),
						rng.randf_range(0, TAU), rng.randf_range(-0.4, 0.4))
			_update_hud()
		"waterwheel":
			for i in 40:
				_update_waterwheel(0.25)
			flour_kg = 32.0
			_update_waterwheel(0.01)
			var ww_side := (waterwheel_hut_pos - waterwheel_pos)
			ww_side.y = 0.0
			ww_side = ww_side.normalized()
			var ww_along := Vector3(-ww_side.z, 0, ww_side.x)
			if ww_along.z < 0.0:
				ww_along = -ww_along
			player.position = waterwheel_pos + ww_along * 13.5 \
				+ ww_side * 3.5 + Vector3(0, 3.2, 0)
			var ww_target := waterwheel_pos + ww_side * 2.6
			yaw = atan2(-(ww_target.x - player.position.x),
				-(ww_target.z - player.position.z))
			pitch = -0.18
		"police":
			# wanted two stars: officers running at the player in
			# front of the koban, red lamp flashing, stars in HUD
			player.position = Vector3(KOBAN_POS.x - 2.0,
				height_at(KOBAN_POS.x - 2.0, KOBAN_POS.y + 13.0) + 2.8,
				KOBAN_POS.y + 13.0)
			yaw = atan2(-(KOBAN_POS.x - player.position.x),
				-(KOBAN_POS.y - player.position.z))
			pitch = -0.3
			_add_crime(25.0)
			for i in 7:
				_update_police(0.12)
		"airship":
			# bought, risen above the village, gondola + stripes in frame
			airship_owned = true
			player.position = airship.position + Vector3(3.0, 0.0, 3.0)
			_toggle_airship()
			yaw = airship_yaw + 0.85
			pitch = -0.24
			for i in 12:
				_update_airship(0.25, 0.6, 0.0, 1.0)
			player.rotation.y = yaw
			camera.rotation.x = pitch
		"airshippark":
			player.position = Vector3(24.0, height_at(24.0, -7.0) + 3.5, -7.0)
			yaw = atan2(-(airship.position.x - player.position.x),
				-(airship.position.z - player.position.z))
			pitch = -0.1
		"patrol":
			# two stars: patrol car mid-chase with its light bar
			# flashing, officers running behind it, koban behind
			player.position = Vector3(KOBAN_POS.x + 1.0,
				height_at(KOBAN_POS.x + 1.0, KOBAN_POS.y + 21.0) + 5.5,
				KOBAN_POS.y + 21.0)
			yaw = atan2(-(KOBAN_POS.x + 2.0 - player.position.x),
				-(KOBAN_POS.y - player.position.z))
			pitch = -0.3
			_add_crime(25.0)
			patrol_car.position = Vector3(PATROL_HOME.x - 1.0,
				height_at(PATROL_HOME.x - 1.0, PATROL_HOME.y + 6.5),
				PATROL_HOME.y + 6.5)
			patrol_yaw = atan2(player.position.x - patrol_car.position.x,
				player.position.z - patrol_car.position.z)
			patrol_warmup = 0.0
			patrol_speed = 8.0
			for i in 3:
				_update_police(0.12)
		"army":
			# four stars: truck stopped in the village, soldiers
			# running at the camera, stars in the HUD
			player.position = Vector3(0, height_at(0, 27) + 3.2, 27)
			yaw = atan2(-(-10.0 - player.position.x),
				-(16.0 - player.position.z))
			pitch = -0.26
			_add_crime(80.0)
			army_truck.position = Vector3(-10.0,
				height_at(-10.0, 16.0), 16.0)
			army_yaw = atan2(player.position.x + 10.0,
				player.position.z - 16.0)
			army_speed = 0.0
			army_active = true  # already rolled in for the shot
			army_truck.visible = true
			for sd in soldiers:
				(sd["node"] as Node3D).visible = true
			for i in 14:
				for o in officers:  # police held back for the shot
					(o["node"] as Node3D).position = Vector3(
						KOBAN_POS.x - 6.0,
						height_at(KOBAN_POS.x - 6.0, KOBAN_POS.y),
						KOBAN_POS.y)
				patrol_warmup = 99.0
				_update_police(0.12)
			# v0.098: catch the beacon at full flash, leader whistling
			army_beacon_phase = PI / 2.0 - 0.07
			_update_army(0.01, 4)
			soldier_whistle_flash = 0.55
			(soldiers[0]["arms"][1] as Node3D).rotation.x = -2.35
		"evacuate":
			# v0.099: army deployed, whistle sent the villagers
			# running hands-up, patrol car turning back to the koban
			player.position = Vector3(8, height_at(8, 33) + 4.6, 33)
			yaw = atan2(-(-6.0 - player.position.x),
				-(17.0 - player.position.z))
			pitch = -0.3
			_add_crime(80.0)
			army_truck.position = Vector3(-10.0,
				height_at(-10.0, 16.0), 16.0)
			army_yaw = atan2(player.position.x + 10.0,
				player.position.z - 16.0)
			army_speed = 0.0
			army_active = true
			army_truck.visible = true
			for sd in soldiers:
				(sd["node"] as Node3D).visible = true
			var evac_spots := [Vector2(-4.0, 20.0), Vector2(-1.0, 22.0),
				Vector2(2.0, 19.0)]
			for vi in villagers.size():
				var vv: Dictionary = villagers[vi]
				(vv["node"] as Node3D).position = Vector3(
					evac_spots[vi % evac_spots.size()].x, 0,
					evac_spots[vi % evac_spots.size()].y)
				vv["flee"] = 0.0
			patrol_car.position = Vector3(6.0, height_at(6.0, 18.0), 18.0)
			patrol_active = true
			for i in 11:
				for o in officers:
					(o["node"] as Node3D).position = Vector3(
						KOBAN_POS.x - 6.0,
						height_at(KOBAN_POS.x - 6.0, KOBAN_POS.y),
						KOBAN_POS.y)
				_update_police(0.12)
				_update_villagers(0.12)
			army_beacon_phase = PI / 2.0 - 0.07
			_update_army(0.01, 4)
			soldier_whistle_flash = 0.55
			(soldiers[0]["arms"][1] as Node3D).rotation.x = -2.35
		"lighthouse":
			# night on the headland: red/white tower, beams sweeping
			day_hour = 22.0
			lighthouse_angle = -0.87  # beams across the frame
			_update_lighthouse(0.01)
			player.position = Vector3(LIGHTHOUSE_POS.x - 26.0,
				height_at(LIGHTHOUSE_POS.x - 26.0, LIGHTHOUSE_POS.y + 14.0) + 6.0,
				LIGHTHOUSE_POS.y + 14.0)
			yaw = atan2(-(LIGHTHOUSE_POS.x - player.position.x),
				-(LIGHTHOUSE_POS.y - player.position.z))
			pitch = 0.12
			_update_daynight(0.0)
		"lighthouseday":
			player.position = Vector3(LIGHTHOUSE_POS.x - 24.0,
				height_at(LIGHTHOUSE_POS.x - 24.0, LIGHTHOUSE_POS.y + 12.0) + 5.0,
				LIGHTHOUSE_POS.y + 12.0)
			yaw = atan2(-(LIGHTHOUSE_POS.x - player.position.x),
				-(LIGHTHOUSE_POS.y - player.position.z))
			pitch = 0.1
		"ship":
			day_hour = 22.0
			lighthouse_angle = 0.5
			_update_lighthouse(0.01)
			ship_pos = Vector3(82.0, SEA_Y, -34.0)
			ship_yaw = PI
			for i in 6:
				_update_ship(0.3)
			player.position = Vector3(58.0, 17.0, -6.0)
			yaw = atan2(-(ship_pos.x - player.position.x),
				-(ship_pos.z - player.position.z))
			pitch = -0.22
			_update_daynight(0.0)
		"shipwreck":
			ship_pos = Vector3(78.0, SEA_Y, -28.0)
			ship_yaw = -PI / 2.0 + 0.25
			_ground_ship()
			for i in 40:
				_update_ship(0.25)
			player.position = Vector3(58.0, 15.0, -52.0)
			yaw = atan2(-(ship_pos.x - player.position.x),
				-(ship_pos.z - player.position.z))
			pitch = -0.24
		"refloat":
			# grounded, shoal dug out, backing off upright (v0.086)
			ship_pos = Vector3(78.0, SEA_Y, -28.0)
			ship_yaw = -PI / 2.0 + 0.25
			_ground_ship()
			for i in 40:
				_update_ship(0.25)
			var rfwd := Vector3(sin(ship_yaw), 0, cos(ship_yaw))
			for k in range(-2, 5):
				var rp: Vector3 = ship_pos + rfwd * float(k) * 2.4
				for j in 4:
					_explode(Vector3(rp.x,
						height_at(rp.x, rp.z), rp.z), 3.4, 99)
			for i in 24:
				_update_ship(0.25)
			player.position = Vector3(58.0, 15.0, -52.0)
			yaw = atan2(-(ship_pos.x - player.position.x),
				-(ship_pos.z - player.position.z))
			pitch = -0.24
		"port":
			# ship alongside, crane mid-cycle with a container
			# hanging over the pier, warehouse behind
			ship_state = "docked"
			ship_dock_timer = 999.0
			ship_pos = Vector3(83.0, SEA_Y, 12.0)
			ship_yaw = PI
			ship.position = ship_pos
			ship.rotation.y = PI
			crane_phase = 0
			for i in 52:
				_update_port(0.25)
			player.position = Vector3(54.0, 13.0, 34.0)
			yaw = atan2(-(74.0 - player.position.x),
				-(12.0 - player.position.z))
			pitch = -0.16
		"portexpanded":
			# v0.103: annex built, crates stacked in both warehouses
			export_income = 9000
			_maybe_expand_warehouse()
			while warehouse_crates.size() < 9:
				var pslot := _warehouse_slot()
				if pslot == Vector3.ZERO:
					break
				var pcrate := _port_block(pslot, Vector3(3.4, 1.6, 1.8),
						Color(0.85, 0.45, 0.12), 2, 900)
				pcrate.set_meta("port_cargo", true)
				warehouse_crates.append(pcrate)
			ship_state = "docked"
			ship_dock_timer = 999.0
			ship_pos = Vector3(83.0, SEA_Y, 12.0)
			ship_yaw = PI
			ship.position = ship_pos
			ship.rotation.y = PI
			player.position = Vector3(79.0, 10.5, -9.0)
			yaw = atan2(-(61.0 - player.position.x),
					-(6.0 - player.position.z))
			pitch = -0.2
		"export":
			# warehouse full, ship docked: forklift hauling a crate
			# back to the pier for the crane to load aboard
			while warehouse_crates.size() < 6:
				var eslot2 := _warehouse_slot()
				if eslot2 == Vector3.ZERO:
					break
				var ec2 := _port_block(eslot2, Vector3(3.4, 1.6, 1.8),
					Color(0.2, 0.6, 0.3), 2, 900)
				ec2.set_meta("port_cargo", true)
				warehouse_crates.append(ec2)
			ship_state = "docked"
			ship_dock_timer = 999.0
			ship_pos = Vector3(83.0, SEA_Y, 12.0)
			ship_yaw = PI
			ship.position = ship_pos
			ship.rotation.y = PI
			crane_phase = 0
			for i in 900:
				_update_port(0.25)
				if export_loaded >= 1 and fork_crate != null \
						and fork_dest == "pier" and forklift.position.x > 68.0:
					break
			player.position = Vector3(54.0, 13.0, 34.0)
			yaw = atan2(-(74.0 - player.position.x),
				-(12.0 - player.position.z))
			pitch = -0.16
		"forklift":
			# a fresh crate on the pier stack; run the forklift until
			# it is carrying it west toward the warehouse
			var fc := _port_block(Vector3(74.5, PORT_DECK_Y + 0.8, 8.6),
				Vector3(3.4, 1.6, 1.8), Color(0.85, 0.45, 0.12), 2, 900)
			fc.set_meta("port_cargo", true)
			port_crates.append(fc)
			for i in 500:
				_update_forklift(0.25)
				if fork_state == "to_warehouse" \
						and forklift.position.x < 70.6:
					break
			ship_pos = Vector3(84.0, SEA_Y, -50.0)
			ship.position = ship_pos
			player.position = Vector3(79.0, 9.5, 25.0)
			yaw = atan2(-(68.5 - player.position.x),
				-(11.0 - player.position.z))
			pitch = -0.18
		"forkrepair":
			# forklift broken and listing, smoke up, worker hammering
			# at its side, dropped crate waiting on the pier
			var rc := _port_block(Vector3(74.5, PORT_DECK_Y + 0.8, 8.6),
				Vector3(3.4, 1.6, 1.8), Color(0.85, 0.45, 0.12), 2, 900)
			rc.set_meta("port_cargo", true)
			port_crates.append(rc)
			fork_crate = rc
			fork_dest = "warehouse"
			rc.position = forklift.position + Vector3(2.8, 2.2, 0)
			_damage_forklift(99, forklift.position + Vector3(0, 2.0, 0))
			for i in 90:
				_update_forklift(0.25)
				_update_fires(0.25)  # age the smoke puffs
				if fork_repair_t < 4.5:
					break
			ship_pos = Vector3(84.0, SEA_Y, -50.0)
			ship.position = ship_pos
			player.position = Vector3(75.0, PORT_DECK_Y + 2.6, 18.0)
			yaw = atan2(-(69.5 - player.position.x),
				-(12.0 - player.position.z))
			pitch = -0.22
		"cranerepair":
			# crane broken mid-unload: container dropped on the
			# pier, frame sagging, smoke up, worker hammering the leg
			ship_state = "docked"
			ship_dock_timer = 999.0
			ship_pos = Vector3(83.0, SEA_Y, 12.0)
			ship_yaw = PI
			ship.position = ship_pos
			ship.rotation.y = PI
			crane_phase = 0
			for i in 52:
				_update_port(0.25)
			_damage_crane(99, Vector3(71.0, PORT_DECK_Y + 2.0, crane_z))
			for i in 120:
				_update_port(0.25)
				_update_fires(0.25)  # age the smoke puffs
				if crane_repair_t < 5.5:
					break
			player.position = Vector3(84.0, 9.0, 29.0)
			yaw = atan2(-(70.0 - player.position.x),
				-(12.5 - player.position.z))
			pitch = -0.16
		"dualrepair":
			# crane + forklift both broken: worker 1 hammers the
			# forklift, worker 2 (green vest) the crane leg, at once
			ship_state = "docked"
			ship_dock_timer = 999.0
			ship_pos = Vector3(83.0, SEA_Y, 12.0)
			ship_yaw = PI
			ship.position = ship_pos
			ship.rotation.y = PI
			crane_phase = 0
			crane_z = 12.0
			_damage_forklift(99, forklift.position + Vector3(0, 2.0, 0))
			_damage_crane(99, Vector3(71.0, PORT_DECK_Y + 2.0, crane_z))
			for i in 160:
				_update_port(0.25)
				_update_fires(0.25)  # age the smoke puffs
				if fork_repair_t < 4.0 and crane_repair_t < 6.0:
					break
			player.position = Vector3(79.0, 7.5, 21.0)
			yaw = atan2(-(70.0 - player.position.x),
				-(11.5 - player.position.z))
			pitch = -0.2
		"craneload":
			# crane just broke with a container hanging over pier
			# cargo: the load is mid-fall above the crate it will crush
			ship_state = "docked"
			ship_dock_timer = 999.0
			ship_pos = Vector3(83.0, SEA_Y, 12.0)
			ship_yaw = PI
			ship.position = ship_pos
			ship.rotation.y = PI
			var vc := _port_block(Vector3(74.5, PORT_DECK_Y + 0.8, 12.0),
				Vector3(3.4, 1.6, 1.8), Color(0.2, 0.6, 0.3), 2, 900)
			vc.set_meta("port_cargo", true)
			port_crates.append(vc)
			crane_x = 74.5
			crane_z = 12.0
			crane_hook_y = 11.5
			crane_load.visible = true
			_damage_crane(99, Vector3(71.0, PORT_DECK_Y + 2.0, crane_z))
			for i in 5:
				_update_falling_loads(0.1)
			player.position = Vector3(82.0, 8.0, 24.0)
			yaw = atan2(-(74.5 - player.position.x),
				-(12.0 - player.position.z))
			pitch = -0.14
		"buttons_far":
			# spawn: no vehicle near -> no 乗る/降りる, one バケツ button
			player.position = Vector3(0, height_at(0, 27) + 1.7, 27)
			yaw = 0.0
			pitch = -0.12
		"buttons_near":
			# beside the bulldozer: 乗る on the vehicle + button appears
			player.position = dozer.position + Vector3(3.0, 1.6, -3.0)
			yaw = atan2(-(dozer.position.x - player.position.x),
				-(dozer.position.z - player.position.z))
			pitch = -0.16
		"buttons_riding":
			dozer_owned = true
			player.position = dozer.position + Vector3(2.5, 0.5, 2.5)
			_toggle_dozer()
			yaw = dozer_yaw + 0.5
			pitch = -0.2
			for i in 3:
				_update_dozer(0.3, 0.0, 0.0)
			player.rotation.y = yaw
			camera.rotation.x = pitch
		"buttons_pump":
			# after the upgrade the slot is pump only, bucket gone
			pump_owned = true
			if bucket_root: bucket_root.visible = false
			player.position = Vector3(POND_POS.x + 4.5,
				height_at(POND_POS.x + 4.5, POND_POS.y + 4.0) + 1.7,
				POND_POS.y + 4.0)
			yaw = atan2(-(POND_POS.x - player.position.x),
				-(POND_POS.y - player.position.z))
			pitch = -0.18
		"bucketheld":
			# bucket held by its handle in hand, water inside (v0.092)
			bucket_litres = BUCKET_MAX
			if bucket_water_view:
				bucket_water_view.visible = true
			_select_hotbar(2)
			player.position = Vector3(POND_POS.x + 4.5,
				height_at(POND_POS.x + 4.5, POND_POS.y + 4.0) + 0.2,
				POND_POS.y + 4.0)
			yaw = atan2(-(POND_POS.x - player.position.x),
				-(POND_POS.y - player.position.z))
			pitch = -0.3
		"bagheld":
			# bag held by its knot, brown fill inside (v0.092)
			bag_kg = 18.0
			bag_value = 54
			_refresh_bag_view()
			_select_hotbar(1)
			player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
			yaw = 0.0
			pitch = -0.3
		"digbag":
			# v0.092: one real spoon dig at play distance, wait for
			# the pieces to land and be sucked in, then hold the bag
			tool_level = 0
			_select_hotbar(0)
			player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
			player.velocity = Vector3.ZERO
			yaw = 0.0
			pitch = -0.55
			player.rotation.y = yaw
			camera.rotation.x = pitch
			smash_cooldown = 0.0
			smash()
			for i in 80:
				await get_tree().physics_frame
			_select_hotbar(1)
			if help_label:
				help_label.visible = false
		"torchbuy":
			# v0.095: empty torch slot shows the pack price, hand empty
			torches = 0
			money = 250
			_select_hotbar(3)
			player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
			yaw = 0.0
			pitch = -0.3
			_update_hud()
		"torchbought":
			# v0.095: tapping the empty slot bought 10, torch in hand
			torches = 0
			money = 250
			_select_hotbar(3)
			player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
			yaw = 0.0
			pitch = -0.3
			place_torch()
		"canguide":
			# v0.096: empty can slot + guidance notice, low torch slot
			carrying_can = false
			torches = 2
			_select_hotbar(4)
			player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
			yaw = 0.0
			pitch = -0.3
			_use_jerrycan()
		"canbuy":
			# v0.096: bought at the station, can held by its handle
			carrying_can = false
			money = 900
			player.position = Vector3(PUMP_POS.x + 3.0, height_at(PUMP_POS.x + 3.0, PUMP_POS.y + 2.0) + 0.2, PUMP_POS.y + 2.0)
			_select_hotbar(4)
			_use_jerrycan()
			player.position = Vector3(0, height_at(0, 27) + 0.2, 27)
			yaw = 0.0
			pitch = -0.3
		"lowfuel", "lowfuelcan":
			# v0.097: low-fuel dozer beside you, can slot warning /
			# pourable with a can in the hotbar
			dozer_owned = true
			fuel = 12.0
			tank_fuel = 100.0
			airship_fuel = 100.0
			carrying_can = place == "lowfuelcan"
			dozer.position = Vector3(2.0, height_at(2.0, 38.0) + 0.05, 38.0)
			player.position = dozer.position + Vector3(-5.8, 1.9, 4.2)
			yaw = atan2(-(dozer.position.x - player.position.x), -(dozer.position.z - player.position.z))
			pitch = -0.22
			_select_hotbar(4 if carrying_can else 0)
		"priorityrepair":
			# v0.100: rubble where a wall part broke; the villager you
			# a villager runs over with a plank to fix it
			rebuild_queue.clear()
			for v in villagers:
				v["target"] = {}
				(v["node"] as Node3D).position = Vector3(-14.0, height_at(-14.0, 30.0), 30.0)
			var rubble_at := Vector3(0.0, height_at(0.0, 20.0), 20.0)
			for ri in 3:
				var rb := _block(rubble_at + Vector3(-0.5 + 0.5 * ri, 0.18, 0.3 * ri),
					Vector3(0.55, 0.35, 0.4), Color(0.9, 0.85, 0.7), 1.0)
				rb.rotation = Vector3(0.3 * ri, 0.7 * ri, 0.2)
			rebuild_queue.append({"pos": rubble_at + Vector3(0, 0.6, 0),
				"size": Vector3(0.7, 0.75, 1.05), "color": Color(0.9, 0.85, 0.7),
				"hardness": 2, "wood": false, "kind": "house", "wait": 0.0})
			var pv: Dictionary = villagers[1]
			(pv["node"] as Node3D).position = Vector3(3.4, height_at(3.4, 24.5), 24.5)
			for i in 5:
				_update_villagers(0.18)
			_update_villagers(0.05)
			player.position = Vector3(6.8, height_at(6.8, 27.5) + 2.2, 27.5)
			yaw = atan2(-(0.8 - player.position.x), -(21.5 - player.position.z))
			pitch = -0.18
		"shopsell", "shopbuy":
			# v0.103: big sell/buy button above the hotbar at the yard
			bag_level = 0
			money = 1000
			if place == "shopsell":
				bag_kg = 38.0
				bag_value = 121
				bag_contents = {"土": {"kg": 24.0, "yen": 48},
					"木": {"kg": 9.0, "yen": 27}, "石": {"kg": 5.0, "yen": 46}}
			else:
				bag_kg = 0.0
				bag_value = 0
				bag_contents = {}
			player.position = Vector3(RUBBLE_SHOP_POS.x + 0.5,
				height_at(RUBBLE_SHOP_POS.x + 0.5, RUBBLE_SHOP_POS.y + 4.2) + 0.2,
				RUBBLE_SHOP_POS.y + 4.2)
			yaw = atan2(-(RUBBLE_SHOP_POS.x - player.position.x),
				-(RUBBLE_SHOP_POS.y - player.position.z))
			pitch = -0.22
		"pumpbuy":
			pump_owned = false
			money = 9000
			player.position = Vector3(POND_POS.x + 2.6,
				height_at(POND_POS.x + 2.6, POND_POS.y + 1.6) + 0.2,
				POND_POS.y + 1.6)
			yaw = 0.0
			pitch = -0.25
		"canbuybtn":
			carrying_can = false
			money = 1000
			player.position = Vector3(PUMP_POS.x - 1.0,
				height_at(PUMP_POS.x - 1.0, PUMP_POS.y + 4.5) + 0.2,
				PUMP_POS.y + 4.5)
			yaw = atan2(-(PUMP_POS.x - player.position.x),
				-(PUMP_POS.y - player.position.z))
			pitch = -0.2
		"marketbuy":
			day_hour = 21.5
			waterwheel_speed = 0.85
			lamp_level = 1.0
			_update_streetlamps(0.01)
			market_active = true
			money = 1000
			var stall_pos: Vector3 = market_stalls[0]["pos"]
			player.position = stall_pos + Vector3(0, 0.2, 3.0)
			yaw = 0.0
			pitch = -0.15
			_update_daynight(0.0)
		"tapdig":
			# v0.103: three taps (left/centre/right) dig three spots
			player.position = Vector3(24, height_at(24, 42) + 0.2, 42)
			yaw = 0.0
			pitch = -0.85
			player.rotation.y = yaw
			camera.rotation.x = pitch
			player.force_update_transform()
			camera.force_update_transform()
			var vp2 := get_viewport().get_visible_rect().size
			for fx in [0.2, 0.5, 0.8]:
				# v0.180 inspection: since v0.144 the hit lands at
				# strike time, so play each tap out like a player
				# (the old shot fired 3 taps in one frame, overwrote
				# the pending hit, and photographed flat grass)
				smash_cooldown = 0.0
				smash(Vector2(vp2.x * fx, vp2.y * 0.75))
				for i in 90:
					await get_tree().physics_frame
			# pull back so all three hollows fit the frame
			player.position = Vector3(24, height_at(24, 45.5) + 1.6, 45.5)
			pitch = -0.62
			if help_label:
				help_label.visible = false
		"torchwall", "torchfloor", "torchmulti", "torchfar":
			# v0.105 user report repro: underground shaft, night,
			# thunderstorm, torch against a wall/pillar. The wall
			# behind the flame must show a warm pool of light.
			day_hour = 22.18
			raining = true
			rain_level = 1.0
			hotbar_slot = 3
			_refresh_held_views()
			if place == "torchwall":
				# wall torch on the corridor north wall (z=23.5),
				# mounted at eye height, player 2.6m back looking at it
				_torch_at(Vector3(13.0, UNDER_Y + 1.7, 23.55),
					Vector3(0, 0, 1))
				player.position = Vector3(13.0, UNDER_Y + 0.2, 26.4)
				yaw = 0.0
				pitch = -0.06
			elif place == "torchfloor":
				_torch_at(Vector3(13.0, UNDER_Y, 24.6))
				player.position = Vector3(13.0, UNDER_Y + 0.2, 27.6)
				yaw = 0.0
				pitch = -0.22
			elif place == "torchmulti":
				_torch_at(Vector3(10.5, UNDER_Y + 1.7, 23.55),
					Vector3(0, 0, 1))
				_torch_at(Vector3(13.0, UNDER_Y, 25.2))
				_torch_at(Vector3(15.5, UNDER_Y + 1.7, 23.55),
					Vector3(0, 0, 1))
				player.position = Vector3(13.0, UNDER_Y + 0.2, 27.9)
				yaw = 0.0
				pitch = -0.1
			else:  # torchfar: same wall torch from 9m, pool must fade
				_torch_at(Vector3(13.0, UNDER_Y + 1.7, 23.55),
					Vector3(0, 0, 1))
				player.position = Vector3(19.5, UNDER_Y + 0.2, 27.0)
				yaw = atan2(-(13.0 - 19.5), -(23.55 - 27.0))
				pitch = -0.05
			_update_torch_lights(true)
			_update_daynight(0.0)
			if help_label:
				help_label.visible = false
		"raid":
			money = 90000
			_start_build(2)
			_start_build(6)
			_start_build(7)
			for i in 1200:
				_update_villagers(0.25)
				_update_town(0.25)
				if int(town_plots[2]["state"]) == 2 \
						and int(town_plots[6]["state"]) == 2 \
						and int(town_plots[7]["state"]) == 2:
					break
			day_hour = 21.5
			_start_raid(3, 0, 0)
			var spots := [Vector2(-14.0, 38.6), Vector2(-4.0, 38.4),
				Vector2(4.5, 38.8)]
			for i in monsters.size():
				var mn: Node3D = monsters[i]["node"]
				mn.position = Vector3(spots[i].x,
					height_at(spots[i].x, spots[i].y), spots[i].y)
				mn.rotation.y = PI
			player.position = Vector3(-4.0, height_at(-4.0, 45.0) + 2.6, 45.0)
			yaw = 0.0
			pitch = -0.16
			_update_daynight(0.0)
		"moat":
			money = 90000
			_start_build(2)
			_start_build(6)
			_start_build(8)
			for i in 1500:
				_update_villagers(0.25)
				_update_town(0.25)
				if int(town_plots[2]["state"]) == 2 \
						and int(town_plots[6]["state"]) == 2 \
						and int(town_plots[8]["state"]) == 2:
					break
			day_hour = 21.5
			_start_raid(3, 0, 0)
			var mspots := [Vector2(-14.0, 39.4), Vector2(-4.0, 39.4),
				Vector2(4.5, 42.5)]
			for i in monsters.size():
				var mn2: Node3D = monsters[i]["node"]
				mn2.position = Vector3(mspots[i].x,
					height_at(mspots[i].x, mspots[i].y), mspots[i].y)
				mn2.rotation.y = PI
			for i in 5:
				_update_monsters(0.1)
			day_hour = 10.0  # daylight so the water/slimes read in the shot
			player.position = Vector3(11.0, height_at(11.0, 46.5) + 3.6, 46.5)
			yaw = atan2(-(-8.0 - player.position.x), -(39.0 - player.position.z))
			pitch = -0.24
			_update_daynight(0.0)
		"goblin":
			# two goblins running in from the east at night (v0.116)
			day_hour = 21.5
			_spawn_monster(Vector2(25.0, 13.0), "goblin")
			_spawn_monster(Vector2(28.0, 18.5), "goblin")
			_spawn_monster(Vector2(22.5, 20.5), "slime")
			for m in monsters:
				var gn: Node3D = m["node"]
				gn.rotation.y = PI / 2.0
			player.position = Vector3(20.0, height_at(20.0, 19.0) + 1.8, 19.0)
			yaw = atan2(-(25.5 - player.position.x),
				-(15.0 - player.position.z))
			pitch = -0.14
			_update_daynight(0.0)
		"eastfence":
			# east fence built, two goblins held outside it (v0.117)
			money = 20000
			_start_build(9)
			for i in 900:
				_update_villagers(0.25)
				_update_town(0.25)
				if int(town_plots[9]["state"]) == 2:
					break
			day_hour = 21.5
			raid_night_done = true
			_spawn_monster(Vector2(38.5, 8.0), "goblin")
			_spawn_monster(Vector2(38.5, 20.0), "goblin")
			for i in 10:
				_update_monsters(0.1)
			day_hour = 10.0  # daylight so fence/gate/goblins read
			player.position = Vector3(29.0, height_at(29.0, 27.0) + 3.2, 27.0)
			yaw = atan2(-(37.0 - player.position.x),
				-(15.0 - player.position.z))
			pitch = -0.12
			_update_daynight(0.0)
		"eastwall":
			# east wooden fence + stone wall outside it, goblin held (v0.124)
			money = 60000
			_start_build(9)
			_start_build(10)
			for i in 1600:
				_update_villagers(0.25)
				_update_town(0.25)
				if int(town_plots[9]["state"]) == 2 \
						and int(town_plots[10]["state"]) == 2:
					break
			day_hour = 10.0
			raid_night_done = true
			_spawn_monster(Vector2(39.0, 8.0), "goblin")
			_spawn_monster(Vector2(39.0, 21.0), "goblin")
			player.position = Vector3(28.5, height_at(28.5, 27.0) + 3.4, 27.0)
			yaw = atan2(-(37.4 - player.position.x),
				-(14.0 - player.position.z))
			pitch = -0.12
			_update_daynight(0.0)
		"gates":
			# both fences built, doors shut at night, slime at south gate
			money = 40000
			_start_build(2)
			_start_build(9)
			for i in 1200:
				_update_villagers(0.25)
				_update_town(0.25)
				if int(town_plots[2]["state"]) == 2 \
						and int(town_plots[9]["state"]) == 2:
					break
			day_hour = 19.0
			player.position = Vector3(0.0, height_at(0.0, 10.0) + 0.2, 10.0)
			for i in 30:
				_update_gates(0.1)
			_spawn_monster(Vector2(0.0, 38.6))
			_spawn_monster(Vector2(-3.5, 39.5))
			player.position = Vector3(4.5, height_at(4.5, 30.5) + 2.0, 30.5)
			yaw = atan2(-(0.0 - player.position.x),
				-(37.0 - player.position.z))
			pitch = -0.12
			_update_daynight(0.0)
		"northfence":
			# north fence built, two slimes held outside it (v0.133)
			money = 20000
			_start_build(11)
			for i in 1200:
				_update_villagers(0.25)
				_update_town(0.25)
				if int(town_plots[11]["state"]) == 2:
					break
			day_hour = 10.0
			raid_night_done = true
			_spawn_monster(Vector2(-5.0, -26.4), "slime", "north")
			_spawn_monster(Vector2(5.5, -26.4), "slime", "north")
			player.position = Vector3(9.0, height_at(9.0, -35.0) + 4.6, -35.0)
			yaw = atan2(-(0.0 - player.position.x),
				-(-24.0 - player.position.z))
			pitch = -0.14
			_update_daynight(0.0)

		"walldent", "wallcrack", "wallhole":
			# v0.158: spoon vs house wall (-10,-8) front face z=-10.5,
			# close up: 1 hit dent, 2 hits cracks, 3 hits small hole
			var wy := height_at(-10.0, -8.0)
			var whit := Vector3(-9.25, wy + 1.36, -5.28)
			var hits := 1 if place == "walldent" else (2 if place == "wallcrack" else 3)
			for i in hits:
				_explode(whit, 0.55, 1, 0, 0.0, Vector3(0, 0, 1))
			player.position = Vector3(-8.85, wy + 0.55, -3.4)
			for m in mobs:
				(m["node"] as Node3D).visible = false
			yaw = atan2(-(whit.x - player.position.x),
				-(whit.z - player.position.z))
			pitch = -0.22
		"blocktop":
			# v0.158: standing on a row of blocks at spawn plaza
			var by := height_at(3.0, 23.0)
			for i in 4:
				_block(Vector3(2.2 + i * 0.55, by + 0.25, 23.0),
					Vector3(0.52, 0.5, 0.9), Color(0.62, 0.56, 0.5), 1.0)
			player.position = Vector3(3.0, by + 0.52, 23.0)
			yaw = -PI / 2.0
			pitch = -0.38
		"downdig":
			# v0.158: dug straight down at spawn, looking at feet
			player.position = Vector3(0, height_at(0, 27) + 0.1, 27)
			for i in 4:
				_explode(Vector3(0, height_at(0, 27), 27),
					0.55, 1, 0, 0.0, Vector3.UP)
			player.position.y = height_at(0, 27) + 0.05
			yaw = 0.0
			pitch = -1.05
		"guidesell", "guidebag", "guidetool":
			# v0.158 guide sequence at the yard: ring + big button
			bag_level = 1 if place == "guidetool" else 0
			tool_level = 0
			money = 600
			bag_kg = float(BAGS[0]["cap"]) if place == "guidesell" else 0.0
			bag_value = 600 if place == "guidesell" else 0
			player.position = Vector3(RUBBLE_SHOP_POS.x + 3.4,
				height_at(RUBBLE_SHOP_POS.x + 3.4, RUBBLE_SHOP_POS.y + 2.0) + 0.2,
				RUBBLE_SHOP_POS.y + 2.0)
			yaw = atan2(-(RUBBLE_SHOP_POS.x - player.position.x),
				-(RUBBLE_SHOP_POS.y - player.position.z))
			pitch = -0.30
			_update_guide(0.0)
			_update_context_buttons()
		"robotbuy":
			# v0.161: display robot at the yard dock with price
			# board, overhead price label and the big buy button
			robot_owned = false
			robot_state = "display"
			robot_kg = 0.0
			robot_battery = 100.0
			money = 15000
			bag_kg = 0.0
			bag_level = 1
			tool_level = 1
			robot_blink_t = 1.0
			for m in mobs:
				(m["node"] as Node3D).visible = false
			for v in villagers:
				(v["node"] as Node3D).visible = false
			if help_label:
				help_label.visible = false
			robot.position = Vector3(ROBOT_HOME.x,
				height_at(ROBOT_HOME.x, ROBOT_HOME.y) + 0.12, ROBOT_HOME.y)
			robot_yaw = -PI / 2.0
			robot.rotation.y = robot_yaw
			_refresh_robot_label()
			_pose_robot(0.016)
			player.position = Vector3(ROBOT_HOME.x + 3.3,
				height_at(ROBOT_HOME.x + 3.3, ROBOT_HOME.y + 1.1) + 0.2,
				ROBOT_HOME.y + 1.1)
			yaw = atan2(-(ROBOT_HOME.x - player.position.x),
				-(ROBOT_HOME.y - player.position.z))
			pitch = -0.3
			_update_context_buttons()
		"robotcollect":
			# v0.161: owned robot mid-pickup, arm reaching for a
			# rubble piece, heap in the hopper, status overhead
			robot_owned = true
			robot_mode = "collect"
			robot_kg = 180.0
			robot_contents = {"土": {"kg": 180.0, "yen": 360}}
			robot_battery = 76.0
			money = 3000
			bag_level = 1
			tool_level = 1
			robot_blink_t = 1.0
			for m in mobs:
				(m["node"] as Node3D).visible = false
			for v in villagers:
				(v["node"] as Node3D).visible = false
			if help_label:
				help_label.visible = false
			var rc := Vector2(10.0, 35.0)
			robot.position = Vector3(rc.x, height_at(rc.x, rc.y) + 0.03, rc.y)
			robot_yaw = -PI / 2.0  # face east toward the pieces
			robot.rotation.y = robot_yaw
			var piece_at := Vector3(rc.x + 1.25,
				height_at(rc.x + 1.25, rc.y) + 0.55, rc.y)
			var held := _spawn_fragment(piece_at,
				Color(0.52, 0.42, 0.3), Vector3.ZERO, 1.3)
			held.set_meta("rubble_kg", 6.0)
			held.set_meta("rubble_yen", 12)
			held.set_meta("rubble_material", "土")
			held.set_meta("rubble_born_frame",
				Engine.get_physics_frames() - 100)
			held.gravity_scale = 0.0
			held.collision_mask = 0
			held.linear_velocity = Vector3.ZERO
			for i in 6:
				var fp := Vector3(rc.x + 1.15 + float(i % 3) * 0.55,
					height_at(rc.x + 1.7, rc.y + 0.8) + 0.22,
					rc.y + 0.8 + float(i / 3) * 0.5)
				var frag := _spawn_fragment(fp,
					Color(0.55, 0.46, 0.36), Vector3.ZERO, 1.0)
				frag.set_meta("rubble_kg", 4.0)
				frag.set_meta("rubble_yen", 8)
				frag.set_meta("rubble_material", "土")
				frag.set_meta("rubble_born_frame",
					Engine.get_physics_frames() - 100)
			robot_target = held
			robot_state = "pickup"
			robot_pick_t = 0.45
			robot_pick_from = piece_at
			_refresh_robot_label()
			_pose_robot(0.016)
			player.position = Vector3(rc.x + 3.5,
				height_at(rc.x + 3.5, rc.y + 2.3) + 0.35, rc.y + 2.3)
			yaw = atan2(-(rc.x + 0.3 - player.position.x),
				-(rc.y - player.position.z))
			pitch = -0.34
			_update_context_buttons()
		"robotsell":
			# v0.161: full robot at the dock dumping into the yard,
			# sale popup up, battery about to charge
			robot_owned = true
			robot_mode = "collect"
			robot_kg = 420.0
			robot_contents = {"土": {"kg": 420.0, "yen": 840}}
			robot_battery = 42.0
			robot_state = "dumping"
			robot_dump_t = 0.45
			robot_dump_kg0 = 600.0
			money = 3000
			bag_level = 1
			tool_level = 1
			robot_blink_t = 1.0
			for m in mobs:
				(m["node"] as Node3D).visible = false
			for v in villagers:
				(v["node"] as Node3D).visible = false
			if help_label:
				help_label.visible = false
			robot.position = Vector3(ROBOT_HOME.x,
				height_at(ROBOT_HOME.x, ROBOT_HOME.y) + 0.12, ROBOT_HOME.y)
			robot_yaw = -PI / 2.0  # hopper toward the container
			robot.rotation.y = robot_yaw
			_refresh_robot_label()
			_pose_robot(0.016)
			if bag_popup_label:
				bag_popup_label.text = "ロボット売却 +¥1,234"
				bag_popup_label.visible = true
			player.position = Vector3(ROBOT_HOME.x + 3.8,
				height_at(ROBOT_HOME.x + 3.8, ROBOT_HOME.y + 1.6) + 0.2,
				ROBOT_HOME.y + 1.6)
			yaw = atan2(-(ROBOT_HOME.x - 0.6 - player.position.x),
				-(ROBOT_HOME.y - player.position.z))
			pitch = -0.3
			_update_context_buttons()
		"robotupbuy", "robotup":
			# v0.168: upgrade button beside the owned robot, then
			# the upgraded machine (side boxes + solar panel) with
			# a 900 kg heap the old hopper could not hold
			robot_owned = true
			robot_mode = "collect"
			robot_state = "seek"
			robot_battery = 82.0
			bag_kg = 0.0
			bag_level = 1
			tool_level = 1
			robot_blink_t = 1.0
			for m in mobs:
				(m["node"] as Node3D).visible = false
			for v in villagers:
				(v["node"] as Node3D).visible = false
			if help_label:
				help_label.visible = false
			robot.position = Vector3(ROBOT_HOME.x,
				height_at(ROBOT_HOME.x, ROBOT_HOME.y) + 0.12, ROBOT_HOME.y)
			robot_yaw = -PI / 2.0
			robot.rotation.y = robot_yaw
			if place == "robotupbuy":
				robot_level = 0
				robot_kg = 240.0
				money = 10000
			else:
				robot_level = 1
				robot_kg = 900.0
				money = 1000
			if robot_up_parts:
				robot_up_parts.visible = robot_level >= 1
			_refresh_robot_label()
			_pose_robot(0.016)
			# buy: front view close enough for the button;
			# upgraded: rear-side view so hopper/panel/heap read
			var rel := Vector2(2.6, 2.2) if place == "robotupbuy" \
				else Vector2(3.0, 1.5)
			player.position = Vector3(ROBOT_HOME.x + rel.x,
				height_at(ROBOT_HOME.x + rel.x,
					ROBOT_HOME.y + rel.y) + 0.55,
				ROBOT_HOME.y + rel.y)
			yaw = atan2(-(ROBOT_HOME.x - player.position.x),
				-(ROBOT_HOME.y - player.position.z))
			pitch = -0.3 if place == "robotupbuy" else -0.36
			_update_context_buttons()
		"plazabefore", "plaza", "plazaclose":
			# v0.162 scenery: before (sign + open plaza from spawn
			# side), after (paving/beds/benches/trees), close-up
			if place != "plazabefore":
				var pi := -1
				for i in town_plots.size():
					if String(town_plots[i]["kind"]) == "plaza":
						pi = i
				money = 9000
				_start_build(pi)
				for v in villagers:
					if int(v.get("build", -1)) == pi:
						(v["node"] as Node3D).position = Vector3(2.0,
							height_at(2.0, 21.7) + 0.2, 21.7)
				for stage_i in 3:
					_update_town(6.1)
			bag_kg = 0.0
			bag_level = 1
			if place == "plazaclose":
				player.position = Vector3(-0.5, height_at(-0.5, 15.2) + 0.7, 15.2)
				yaw = atan2(-(4.5 - player.position.x),
					-(21.4 - player.position.z))
				pitch = -0.3
			else:
				player.position = Vector3(9.5, height_at(9.5, 27.5) + 2.6, 27.5)
				yaw = atan2(-(0.0 - player.position.x),
					-(17.5 - player.position.z))
				pitch = -0.22
			_update_context_buttons()
		"streetbefore", "street", "streetclose":
			# v0.163 scenery stage 2: east road before/after,
			# close-up of paving, flower bed and street tree
			if place != "streetbefore":
				var si := -1
				for i in town_plots.size():
					if String(town_plots[i]["kind"]) == "street":
						si = i
				money = 11000
				_start_build(si)
				for v in villagers:
					if int(v.get("build", -1)) == si:
						(v["node"] as Node3D).position = Vector3(9.5,
							height_at(9.5, 20.5) + 0.2, 20.5)
				for stage_i in 3:
					_update_town(6.1)
			bag_kg = 0.0
			bag_level = 1
			if place == "streetclose":
				player.position = Vector3(8.6, height_at(8.6, 13.2) + 1.1, 13.2)
				yaw = atan2(-(16.0 - player.position.x),
					-(19.5 - player.position.z))
				pitch = -0.3
			else:
				player.position = Vector3(-0.5, height_at(-0.5, 24.5) + 3.2, 24.5)
				yaw = atan2(-(14.0 - player.position.x),
					-(17.0 - player.position.z))
				pitch = -0.2
			_update_context_buttons()
		"westbefore", "west", "westclose", "westnight":
			# v0.164 scenery stage 3: west road before/after,
			# close-up of paving/hedge/bed, night with new lamps
			if place != "westbefore":
				var wi := -1
				for i in town_plots.size():
					if String(town_plots[i]["kind"]) == "westroad":
						wi = i
				money = 12000
				_start_build(wi)
				for v in villagers:
					if int(v.get("build", -1)) == wi:
						(v["node"] as Node3D).position = Vector3(-9.0,
							height_at(-9.0, 18.5) + 0.2, 18.5)
				for stage_i in 3:
					_update_town(6.1)
			bag_kg = 0.0
			bag_level = 1
			if place == "westclose":
				player.position = Vector3(-8.0, height_at(-8.0, 17.6) + 1.2, 17.6)
				yaw = atan2(-(-14.0 - player.position.x),
					-(13.0 - player.position.z))
				pitch = -0.28
			elif place == "westnight":
				day_hour = 21.5
				lamp_level = 1.0
				_update_streetlamps(0.1)
				player.position = Vector3(-2.0, height_at(-2.0, 22.5) + 2.4, 22.5)
				yaw = atan2(-(-13.0 - player.position.x),
					-(13.0 - player.position.z))
				pitch = -0.18
			else:
				player.position = Vector3(1.5, height_at(1.5, 24.5) + 3.2, 24.5)
				yaw = atan2(-(-12.0 - player.position.x),
					-(13.5 - player.position.z))
				pitch = -0.2
			_update_context_buttons()
		"northbefore", "north", "northclose", "northnight":
			# v0.167 scenery stage 4: north road before/after,
			# close-up of paving/hedge/bed, night with new lamps
			if place != "northbefore":
				var ni := -1
				for i in town_plots.size():
					if String(town_plots[i]["kind"]) == "northroad":
						ni = i
				money = 13000
				_start_build(ni)
				for v in villagers:
					if int(v.get("build", -1)) == ni:
						(v["node"] as Node3D).position = Vector3(0.0,
							height_at(0.0, 4.0) + 0.2, 4.0)
				for stage_i in 3:
					_update_town(6.1)
			bag_kg = 0.0
			bag_level = 1
			if place == "northclose":
				player.position = Vector3(0.0, height_at(0.0, 10.5) + 1.0, 10.5)
				yaw = atan2(-(0.5 - player.position.x),
					-(-2.0 - player.position.z))
				pitch = -0.3
			elif place == "northnight":
				day_hour = 21.5
				lamp_level = 1.0
				_update_streetlamps(0.1)
				player.position = Vector3(1.5, height_at(1.5, 15.5) + 2.2, 15.5)
				yaw = atan2(-(0.0 - player.position.x),
					-(0.0 - player.position.z))
				pitch = -0.18
			else:
				player.position = Vector3(6.5, height_at(6.5, 16.5) + 3.0, 16.5)
				yaw = atan2(-(0.0 - player.position.x),
					-(2.0 - player.position.z))
				pitch = -0.2
			_update_context_buttons()
		"gardensbefore", "gardens", "gardensclose", "gardenstop":
			# v0.171 scenery stage 5: hill garden before/after,
			# close-up of beds/rows, view from the bench on top
			if place != "gardensbefore":
				var gi := -1
				for i in town_plots.size():
					if String(town_plots[i]["kind"]) == "gardens":
						gi = i
				money = 14000
				_start_build(gi)
				for v in villagers:
					if int(v.get("build", -1)) == gi:
						(v["node"] as Node3D).position = Vector3(21.0,
							height_at(21.0, -8.0) + 0.2, -8.0)
				for stage_i in 3:
					_update_town(6.1)
			bag_kg = 0.0
			bag_level = 1
			if place == "gardensclose":
				player.position = Vector3(28.0,
					height_at(28.0, -8.5) + 1.6, -8.5)
				yaw = atan2(-(21.5 - player.position.x),
					-(-13.0 - player.position.z))
				pitch = -0.28
			elif place == "gardenstop":
				player.position = Vector3(21.6,
					height_at(21.0, -13.0) + 2.6, -11.9)
				yaw = atan2(-(0.0 - player.position.x),
					-(20.0 - player.position.z))
				pitch = -0.12
			else:
				player.position = Vector3(25.5,
					height_at(25.5, -4.0) + 3.6, -4.0)
				yaw = atan2(-(21.0 - player.position.x),
					-(-13.0 - player.position.z))
				pitch = -0.2
			_update_context_buttons()
		"southbefore", "south", "southclose", "southnight", "southsign":
			# v0.175 scenery stage 6: south road before/after,
			# close-up of paving/hedge/bed, night with new lamps
			if place not in ["southbefore", "southsign"]:
				var si := -1
				for i in town_plots.size():
					if String(town_plots[i]["kind"]) == "southroad":
						si = i
				money = 15000
				_start_build(si)
				for v in villagers:
					if int(v.get("build", -1)) == si:
						(v["node"] as Node3D).position = Vector3(0.0,
							height_at(0.0, 29.5) + 0.2, 29.5)
				for stage_i in 3:
					_update_town(6.1)
			bag_kg = 0.0
			bag_level = 1
			if place == "southsign":
				player.position = Vector3(-3.4, height_at(-3.4, 32.6) + 0.6, 32.6)
				yaw = atan2(-(-4.8 - player.position.x),
					-(34.8 - player.position.z))
				pitch = -0.14
			elif place == "southclose":
				player.position = Vector3(0.0, height_at(0.0, 24.8) + 1.0, 24.8)
				yaw = atan2(-(0.5 - player.position.x),
					-(32.0 - player.position.z))
				pitch = -0.3
			elif place == "southnight":
				day_hour = 21.5
				lamp_level = 1.0
				_update_streetlamps(0.1)
				player.position = Vector3(1.5, height_at(1.5, 22.5) + 2.2, 22.5)
				yaw = atan2(-(0.0 - player.position.x),
					-(34.0 - player.position.z))
				pitch = -0.18
			else:
				player.position = Vector3(6.5, height_at(6.5, 21.5) + 3.0, 21.5)
				yaw = atan2(-(0.0 - player.position.x),
					-(31.0 - player.position.z))
				pitch = -0.2
			_update_context_buttons()

		"eastbefore", "eastgate", "eastclose", "eastnight", "eastsign":
			# v0.176 scenery stage 7: east gate road before/after
			if place not in ["eastbefore", "eastsign"]:
				var ei := -1
				for i in town_plots.size():
					if String(town_plots[i]["kind"]) == "eastgate":
						ei = i
				money = 16000
				_start_build(ei)
				for v in villagers:
					if int(v.get("build", -1)) == ei:
						(v["node"] as Node3D).position = Vector3(27.0,
							height_at(27.0, 15.0) + 0.2, 15.0)
				for stage_i in 3:
					_update_town(6.1)
			bag_kg = 0.0
			bag_level = 1
			if place == "eastsign":
				player.position = Vector3(27.8, height_at(27.8, 18.2) + 0.6, 18.2)
				yaw = atan2(-(30.5 - player.position.x),
					-(18.6 - player.position.z))
				pitch = -0.14
			elif place == "eastclose":
				player.position = Vector3(23.5, height_at(23.5, 16.8) + 1.0, 16.8)
				yaw = atan2(-(28.0 - player.position.x),
					-(14.8 - player.position.z))
				pitch = -0.3
			elif place == "eastnight":
				day_hour = 21.5
				lamp_level = 1.0
				_update_streetlamps(0.1)
				player.position = Vector3(23.0, height_at(23.0, 20.5) + 2.4, 20.5)
				yaw = atan2(-(33.0 - player.position.x),
					-(14.5 - player.position.z))
				pitch = -0.18
			else:
				player.position = Vector3(23.5, height_at(23.5, 21.5) + 3.4, 21.5)
				yaw = atan2(-(30.0 - player.position.x),
					-(14.5 - player.position.z))
				pitch = -0.2
			_update_context_buttons()
		"ngatebefore", "ngate", "ngateclose", "ngatenight", "ngatesign":
			# v0.178 scenery stage 8: north gate road before/after
			if place not in ["ngatebefore", "ngatesign"]:
				var ni := -1
				for i in town_plots.size():
					if String(town_plots[i]["kind"]) == "northgate":
						ni = i
				money = 17000
				_start_build(ni)
				for v in villagers:
					if int(v.get("build", -1)) == ni:
						(v["node"] as Node3D).position = Vector3(16.0,
							height_at(16.0, -20.9) + 0.2, -20.9)
				for stage_i in 3:
					_update_town(6.1)
			bag_kg = 0.0
			bag_level = 1
			if place == "ngatesign":
				player.position = Vector3(26.6, height_at(26.6, -15.8) + 0.6, -15.8)
				yaw = atan2(-(27.8 - player.position.x),
					-(-17.8 - player.position.z))
				pitch = -0.14
			elif place == "ngateclose":
				player.position = Vector3(11.0, height_at(11.0, -16.5) + 1.0, -16.5)
				yaw = atan2(-(16.0 - player.position.x),
					-(-20.5 - player.position.z))
				pitch = -0.3
			elif place == "ngatenight":
				day_hour = 21.5
				lamp_level = 1.0
				_update_streetlamps(0.1)
				player.position = Vector3(4.0, height_at(4.0, -16.0) + 2.6, -16.0)
				yaw = atan2(-(18.0 - player.position.x),
					-(-21.0 - player.position.z))
				pitch = -0.18
			else:
				player.position = Vector3(7.5, height_at(7.5, -16.8) + 2.2, -16.8)
				yaw = atan2(-(18.0 - player.position.x),
					-(-21.0 - player.position.z))
				pitch = -0.2
			_update_context_buttons()
		"hlanebefore", "hlane", "hlaneclose", "hlanenight", "hlanesign":
			# v0.178 scenery stage 9: housing lane before/after
			if place not in ["hlanebefore", "hlanesign"]:
				var hi := -1
				for i in town_plots.size():
					if String(town_plots[i]["kind"]) == "houselane":
						hi = i
				money = 18000
				_start_build(hi)
				for v in villagers:
					if int(v.get("build", -1)) == hi:
						(v["node"] as Node3D).position = Vector3(-13.0,
							height_at(-13.0, 4.5) + 0.2, 4.5)
				for stage_i in 3:
					_update_town(6.1)
			bag_kg = 0.0
			bag_level = 1
			if place == "hlanesign":
				player.position = Vector3(-8.5, height_at(-8.5, 5.6) + 0.6, 5.6)
				yaw = atan2(-(-8.5 - player.position.x),
					-(8.4 - player.position.z))
				pitch = -0.14
			elif place == "hlaneclose":
				player.position = Vector3(-6.8, height_at(-6.8, 8.0) + 1.0, 8.0)
				yaw = atan2(-(-14.0 - player.position.x),
					-(4.5 - player.position.z))
				pitch = -0.3
			elif place == "hlanenight":
				day_hour = 21.5
				lamp_level = 1.0
				_update_streetlamps(0.1)
				player.position = Vector3(-25.0, height_at(-25.0, 10.5) + 2.6, 10.5)
				yaw = atan2(-(-16.0 - player.position.x),
					-(4.5 - player.position.z))
				pitch = -0.18
			else:
				player.position = Vector3(-25.0, height_at(-25.0, 10.5) + 2.4, 10.5)
				yaw = atan2(-(-16.0 - player.position.x),
					-(4.5 - player.position.z))
				pitch = -0.2
			_update_context_buttons()
		"pondbefore", "pondside", "pondclose", "pondnight", "pondsign":
			# v0.179 scenery stage 10: pond shore before/after
			if place not in ["pondbefore", "pondsign"]:
				var pi := -1
				for i in town_plots.size():
					if String(town_plots[i]["kind"]) == "pondside":
						pi = i
				money = 19000
				_start_build(pi)
				for v in villagers:
					if int(v.get("build", -1)) == pi:
						(v["node"] as Node3D).position = Vector3(-17.4,
							height_at(-17.4, 19.0) + 0.2, 19.0)
				for stage_i in 3:
					_update_town(6.1)
				money = 100
			bag_kg = 0.0
			bag_level = 1
			if place == "pondsign":
				player.position = Vector3(-25.8,
					height_at(-25.8, 9.4) + 0.6, 9.4)
				yaw = atan2(-(-25.8 - player.position.x),
					-(13.8 - player.position.z))
				pitch = -0.14
			elif place == "pondclose":
				player.position = Vector3(-15.6,
					height_at(-15.6, 22.6) + 1.0, 22.6)
				yaw = atan2(-(-20.0 - player.position.x),
					-(19.0 - player.position.z))
				pitch = -0.3
			elif place == "pondnight":
				day_hour = 21.5
				lamp_level = 1.0
				_update_streetlamps(0.1)
				player.position = Vector3(-11.0,
					height_at(-11.0, 27.5) + 3.4, 27.5)
				yaw = atan2(-(-20.0 - player.position.x),
					-(19.0 - player.position.z))
				pitch = -0.18
			else:
				player.position = Vector3(-11.0,
					height_at(-11.0, 27.5) + 3.4, 27.5)
				yaw = atan2(-(-20.0 - player.position.x),
					-(19.0 - player.position.z))
				pitch = -0.2
			_update_context_buttons()
		"equipshop", "equipfight":
			# v0.166: built equip shop with its goods and buy
			# button; then the fully equipped guard spraying
			for m in mobs:
				(m["node"] as Node3D).visible = false
			for v in villagers:
				(v["node"] as Node3D).visible = false
			if help_label:
				help_label.visible = false
			bag_kg = 0.0
			bag_level = 1
			tool_level = 1
			var eqi := -1
			for i in town_plots.size():
				if String(town_plots[i]["kind"]) == "equipshop":
					eqi = i
			money = 40000
			_start_build(eqi)
			for v in villagers:
				if int(v.get("build", -1)) == eqi:
					(v["node"] as Node3D).position = Vector3(
						GUARD_EQUIP_POS.x,
						height_at(GUARD_EQUIP_POS.x,
							GUARD_EQUIP_POS.y + 4.5) + 0.2,
						GUARD_EQUIP_POS.y + 4.5)
			for stage_i in 3:
				_update_town(6.1)
			guard_owned = true
			guard_state = "patrol"
			guard_water = 90.0
			guard_battery = 90.0
			if place == "equipshop":
				guard_equip = 0
				_apply_guard_equip()
				guard.position = Vector3(GUARD_HOME.x,
					height_at(GUARD_HOME.x, GUARD_HOME.y) + 0.12,
					GUARD_HOME.y)
				guard_yaw = PI
				guard.rotation.y = guard_yaw
				player.position = Vector3(GUARD_EQUIP_POS.x - 3.8,
					height_at(GUARD_EQUIP_POS.x - 3.8,
						GUARD_EQUIP_POS.y + 5.4) + 0.7,
					GUARD_EQUIP_POS.y + 5.4)
				yaw = atan2(-(GUARD_EQUIP_POS.x - player.position.x),
					-(GUARD_EQUIP_POS.y - player.position.z))
				pitch = -0.22
			else:
				guard_equip = 2
				_apply_guard_equip()
				guard.position = Vector3(2.0,
					height_at(2.0, 33.4) + 0.03, 33.4)
				guard_yaw = PI
				guard.rotation.y = guard_yaw
				day_hour = 19.8
				raid_night_done = true
				_spawn_monster(Vector2(2.0, 38.2), "slime", "south")
				guard_fire_t = 0.0
				_update_guard(0.016)
				player.position = Vector3(-1.6,
					height_at(-1.6, 30.2) + 0.6, 30.2)
				yaw = atan2(-(2.2 - player.position.x),
					-(35.0 - player.position.z))
				pitch = -0.22
			_refresh_guard_label()
			_pose_guard(0.016)
			_update_context_buttons()
		"guardbuy", "guardfight":
			# v0.165: display unit + buy button at the south gate,
			# then owned unit spraying a slime outside the fence
			for m in mobs:
				(m["node"] as Node3D).visible = false
			for v in villagers:
				(v["node"] as Node3D).visible = false
			if help_label:
				help_label.visible = false
			bag_kg = 0.0
			bag_level = 1
			tool_level = 1
			if place == "guardbuy":
				guard_owned = false
				guard_state = "display"
				guard_water = 100.0
				guard_battery = 100.0
				money = 20000
				guard.position = Vector3(GUARD_HOME.x,
					height_at(GUARD_HOME.x, GUARD_HOME.y) + 0.12,
					GUARD_HOME.y)
				guard_yaw = PI
				guard.rotation.y = guard_yaw
				_refresh_guard_label()
				_pose_guard(0.016)
				player.position = Vector3(GUARD_HOME.x + 2.7,
					height_at(GUARD_HOME.x + 2.7, GUARD_HOME.y + 3.2) + 0.35,
					GUARD_HOME.y + 3.2)
				yaw = atan2(-(GUARD_HOME.x - player.position.x),
					-(GUARD_HOME.y - player.position.z))
				pitch = -0.3
			else:
				guard_owned = true
				guard_state = "patrol"
				guard_water = 85.0
				guard_battery = 88.0
				guard.position = Vector3(2.0,
					height_at(2.0, 33.4) + 0.03, 33.4)
				guard_yaw = PI
				guard.rotation.y = guard_yaw
				day_hour = 19.8
				raid_night_done = true
				_spawn_monster(Vector2(2.0, 38.2), "slime", "south")
				guard_fire_t = 0.0
				_update_guard(0.016)
				_refresh_guard_label()
				player.position = Vector3(-3.4,
					height_at(-3.4, 29.4) + 0.7, 29.4)
				yaw = atan2(-(2.0 - player.position.x),
					-(36.0 - player.position.z))
				pitch = -0.24
			_update_context_buttons()
		"guardeast":
			# v0.169: Lv3 sensor guard spraying a goblin at the
			# east gate, dish and label readable
			for m in mobs:
				(m["node"] as Node3D).visible = false
			for v in villagers:
				(v["node"] as Node3D).visible = false
			if help_label:
				help_label.visible = false
			for veh in [dozer, tank, airship]:
				if veh:
					(veh as Node3D).visible = false
			bag_kg = 0.0
			bag_level = 1
			tool_level = 1
			guard_owned = true
			guard_state = "patrol"
			guard_equip = 3
			_apply_guard_equip()
			guard_water = 85.0
			guard_battery = 88.0
			guard.position = Vector3(33.0,
				height_at(33.0, 2.0) + 0.03, 2.0)
			guard_yaw = -PI / 2.0  # face east, toward the gate
			guard.rotation.y = guard_yaw
			day_hour = 17.6
			raid_night_done = true
			_spawn_monster(Vector2(38.5, 2.0), "goblin", "east")
			guard_fire_t = 0.0
			_update_guard(0.016)
			_refresh_guard_label()
			player.position = Vector3(28.6,
				height_at(28.6, 7.8) + 1.0, 7.8)
			yaw = atan2(-(37.5 - player.position.x),
				-(1.5 - player.position.z))
			pitch = -0.2
			_update_context_buttons()
		"guardnorth":
			# v0.172: Lv4 sensor guard spraying a slime at the
			# north gate, both dishes and label readable
			for m in mobs:
				(m["node"] as Node3D).visible = false
			for v in villagers:
				(v["node"] as Node3D).visible = false
			if help_label:
				help_label.visible = false
			for veh in [dozer, tank, airship]:
				if veh:
					(veh as Node3D).visible = false
			bag_kg = 0.0
			bag_level = 1
			tool_level = 1
			guard_owned = true
			guard_state = "patrol"
			guard_equip = 4
			_apply_guard_equip()
			guard_water = 85.0
			guard_battery = 88.0
			guard.position = Vector3(6.0,
				height_at(6.0, -20.2) + 0.03, -20.2)
			guard_yaw = 0.0  # face north, toward the gate
			guard.rotation.y = guard_yaw
			day_hour = 17.6
			raid_night_done = true
			_spawn_monster(Vector2(6.0, -26.0), "slime", "north")
			guard_fire_t = 0.0
			_update_guard(0.016)
			_refresh_guard_label()
			player.position = Vector3(1.6,
				height_at(1.6, -16.6) + 0.8, -16.6)
			yaw = atan2(-(6.0 - player.position.x),
				-(-22.0 - player.position.z))
			pitch = -0.28
			_update_context_buttons()
		"dronebuy", "dronefly":
			# v0.173: drone conversion button beside the Lv1
			# robot, then the drone hovering over the pond
			# winching a piece up on its cable
			robot_owned = true
			robot_mode = "collect"
			robot_battery = 86.0
			bag_kg = 0.0
			bag_level = 1
			tool_level = 1
			robot_blink_t = 1.0
			for m in mobs:
				(m["node"] as Node3D).visible = false
			for v in villagers:
				(v["node"] as Node3D).visible = false
			if help_label:
				help_label.visible = false
			if robot_up_parts:
				robot_up_parts.visible = true
			if place == "dronebuy":
				robot_level = 1
				robot_state = "seek"
				robot_kg = 420.0
				money = 20000
				if robot_drone_parts:
					robot_drone_parts.visible = false
				robot.position = Vector3(ROBOT_HOME.x,
					height_at(ROBOT_HOME.x, ROBOT_HOME.y) + 0.12,
					ROBOT_HOME.y)
				robot_yaw = -PI / 2.0
				robot.rotation.y = robot_yaw
				player.position = Vector3(ROBOT_HOME.x + 2.9,
					height_at(ROBOT_HOME.x + 2.9, ROBOT_HOME.y + 2.0) + 0.55,
					ROBOT_HOME.y + 2.0)
				yaw = atan2(-(ROBOT_HOME.x - player.position.x),
					-(ROBOT_HOME.y - player.position.z))
				pitch = -0.3
			else:
				robot_level = 2
				robot_state = "pickup"
				robot_kg = 640.0
				money = 1000
				if robot_drone_parts:
					robot_drone_parts.visible = true
				var piece_at := Vector3(POND_POS.x,
					height_at(POND_POS.x, POND_POS.y) + 0.9, POND_POS.y)
				var dpiece := _spawn_fragment(piece_at,
					Color(0.52, 0.42, 0.3), Vector3.ZERO, 1.2)
				dpiece.set_meta("rubble_kg", 120.0)
				dpiece.set_meta("rubble_yen", 240)
				dpiece.set_meta("rubble_material", "土")
				dpiece.gravity_scale = 0.0
				dpiece.freeze = true
				robot_target = dpiece
				robot_pick_from = piece_at - Vector3(0, 0.55, 0)
				robot_pick_t = 0.35
				robot.position = Vector3(POND_POS.x + 0.4,
					piece_at.y + 1.7, POND_POS.y + 0.3)
				robot_yaw = 2.4
				robot.rotation.y = robot_yaw
				player.position = Vector3(POND_POS.x - 6.8,
					height_at(POND_POS.x - 6.8, POND_POS.y + 5.2) + 0.7,
					POND_POS.y + 5.2)
				yaw = atan2(-(POND_POS.x - player.position.x),
					-(POND_POS.y - player.position.z))
				pitch = -0.16
			_refresh_robot_label()
			_pose_robot(0.016)
			_update_context_buttons()
			if place == "dronefly" and shop_btn:
				shop_btn.visible = false  # unrelated plot button
		"guardbroken", "guardrepair":
			# v0.174: broken guard smoking by the south gate
			# with its repair button, then mid-repair sparks
			guard_owned = true
			guard_equip = 2
			_apply_guard_equip()
			guard_water = 62.0
			guard_battery = 71.0
			guard.position = Vector3(0.0,
				height_at(0.0, 33.0) + 0.03, 33.0)
			guard_yaw = 2.2  # slumped front toward camera
			guard.rotation.y = guard_yaw
			if help_label:
				help_label.visible = false
			bag_level = 1
			tool_level = 1
			day_hour = 17.4
			raid_night_done = true
			for m in mobs:
				(m["node"] as Node3D).visible = false
			for v in villagers:
				(v["node"] as Node3D).visible = false
			if place == "guardbroken":
				guard_hp = 0.0
				guard_state = "broken"
				money = 6000
				_spawn_monster(Vector2(1.8, 35.6), "slime", "south")
				for i in 40:
					_update_guard(1.0 / 30.0)
					_update_motes(1.0 / 30.0)
			else:
				guard_hp = 46.0
				guard_repair_from = 0.0
				guard_repair_dur = 8.0
				guard_repair_t = 4.3
				guard_state = "repairing"
				money = 2500
				for i in 40:
					_update_guard(1.0 / 30.0)
					_update_motes(1.0 / 30.0)
			_refresh_guard_label()
			player.position = Vector3(-2.4,
				height_at(-2.4, 30.6) + 0.55, 30.6)
			yaw = atan2(-(0.0 - player.position.x),
				-(33.4 - player.position.z))
			pitch = -0.26
			_update_context_buttons()
		"vault":
			player.position = Vector3(-54.0, UNDER_Y + 0.2, 26)
			yaw = PI / 2.0
			pitch = -0.06
	player.velocity = Vector3.ZERO
	set_physics_process(false)  # hold the camera still for the shot
	player.rotation.y = yaw
	camera.rotation.x = pitch
	darkness = darkness_at(player.position.y)
	_update_daynight(0.0)
	_update_darkness(1.0)
	_update_hud()
	_update_guide(0.0)
	_update_wind(0.0)
	if place.begins_with("sheep"):
		_set_hand_views_visible(false)
	if debug_label:
		debug_label.text = "DEBUG v0.181 shot=%s 位置(%.0f, %.0f, %.0f) 足元:%s 羊%d 魚%d" % [
			place, player.position.x, player.position.y, player.position.z,
			_step_material(player.position.x, player.position.z),
			mobs.size(), fish.size()]
	for i in 20:
		await get_tree().process_frame
	var img := get_viewport().get_texture().get_image()
	var path := "/tmp/shot_%s.png" % place
	img.save_png(path)
	print("SHOT SAVED ", path, " ", img.get_size())
	get_tree().quit(0)
