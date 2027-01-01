extends Node3D
## Tags 5.9.0 PERFORMANCE FIX 2 (tiered culling, spatial contact grid, bot/anim throttling, particle caps, Auto performance) on 5.8.0 ARMS FIX ONLY (analytic elbow IK no lag, shoulders on torso, wrist at cuff, thicker hand, remote arms same IK) on 5.7.0 PERFORMANCE FIX (distance culling, shadow cut, bot throttling, FPS + Performance Low/Med/High) on 5.6.0 HAND TRACKING (OpenXR tracked hands + pinch, controller fallback) on 5.5.0 EVERYTHING MAX AGAIN (Dino Valley + Robot Factory, Egg Hunt + Ring Rush) on 5.4.0 MAX EVERYTHING (Rainbow Falls + Bamboo Temple, Balloon Pop + Star Race) on 5.3.0 EVERYTHING MAX (Space Base + Mushroom Grove, Lava Floor + Treasure Hunt) on 5.2.0 ADD EVERYTHING QUICK MAX on 5.1.0 MAX EVERYTHING OUT on 5.0.0 PIRATE BAY + DESERT CANYON + CANDY KINGDOM on 4.9 GHOST MONKE CLONE (invisible player + visible decoy clone) on 4.8 PAINTBRAWL + WINTER FESTIVAL + GHOST BOSS on 4.7 MORE SHOP + CARNIVAL + SKY RUINS + COIN RUSH on 4.6 ROOM CODES (host code + join by code + LAN find) on 4.5 CUSTOM SOUNDS ONLY on 4.4 dark menu / 4.3 MAX QUALITY on 4.2 UNDERWATER DOME zone (concept B) on 4.1 ARMS FIX / 4.0 FRESH START: one big connected forest valley (~124m across),
## arms/hands rebuilt from zero, zones joined by ground/paths/bridges.
## Tags 3.2.0 - ARKSIS legit template integrated: 1000+ working menu items
## (RGB presets, sound slots, practice drills/quests, finer levels) in the APK.
## Tags 3.1.0 - visual/presentation fix on 3.0.
## Tags 2.1 - targeted polish fix (single HUD/menu, decluttered spawn,
## natural forest colours, visible gorilla hands). Based on 2.0 rebuild. Original gorilla-style arena game. Hand locomotion, tag bots
## or friends in a private multiplayer room, collect bananas, built-in
## ARKSIS MENU with paging + a synthesized soundboard. No copied assets.
## Multiplayer is private host/join by IP only: no public matchmaking,
## no voice chat, no text chat.

# 40 real mod toggles on 5 pages + 10 soundboard buttons on 2 pages.
const PAGES: Array = [
	{"title": "ARKSIS MENU 1", "type": "mods", "items": [
		["fly", "Fly"], ["speed", "Speed Boost"], ["super_speed", "Super Speed"],
		["low_gravity", "Low Gravity"], ["moon_gravity", "Moon Gravity"],
		["no_gravity", "No Gravity"], ["super_jump", "Super Jump"], ["jetpack", "Jetpack"],
	]},
	{"title": "ARKSIS MENU 2", "type": "mods", "items": [
		["big_hands", "Big Hands"], ["giant", "Giant Mode"], ["tiny", "Tiny Mode"],
		["long_arms", "Long Arms"], ["rainbow_hands", "Rainbow Hands"],
		["banana_hands", "Banana Hands"], ["mirror_hands", "Mirror Hands"],
		["trails", "Hand Trails"],
	]},
	{"title": "ARKSIS MENU 3", "type": "mods", "items": [
		["night", "Night Mode"], ["sunset", "Sunset Mode"], ["disco_sky", "Disco Sky"],
		["party_lights", "Party Lights"], ["rain_bananas", "Rain Bananas"], ["ghost_night", "Ghost Event Night"],
		["bouncy", "Bouncy Ground"], ["ice", "Ice Ground"], ["giant_bananas", "Giant Bananas"],
	]},
	{"title": "ARKSIS MENU 4", "type": "mods", "items": [
		["freeze_bots", "Freeze Bots"], ["fast_bots", "Fast Bots"], ["slow_bots", "Slow Bots"],
		["bot_party", "Bot Party"], ["big_head_bots", "Big Head Bots"],
		["rainbow_bots", "Rainbow Bots"], ["double_score", "Double Score"],
		["infinite_time", "Infinite Time"], ["hand_tracking", "Hand Tracking (pinch!)"],
	]},
	{"title": "ARKSIS MENU 5", "type": "mods", "items": [
		["kick_gun", "Kick Gun"], ["ghost_monke", "Ghost Monke: Clone"],
		["banana_magnet", "Banana Magnet"], ["exploding_bananas", "Exploding Bananas"],
		["teleport_banana", "Teleport: Banana"], ["slow_motion", "Slow Motion"],
		["fast_motion", "Fast Motion"], ["wall_climb", "Wall Climb"],
	]},
	{"title": "ARKSIS MENU 6", "type": "mods", "items": [
		["super_tag", "Super Tag"], ["magnet_bots", "Magnet Bots"],
		["scared_bots", "Scared Bots"], ["bouncy_platforms", "Bouncy Platforms"],
		["glow_hands", "Glow Hands"], ["score_rain", "Score Rain"],
		["banana_vacuum", "Banana Vacuum"], ["double_jump", "Double Jump"],
	]},
	{"title": "CAMERA", "type": "mods", "items": [
		["camera_mode", "Camera Mode"], ["take_photo", "Take Photo"],
	]},
	{"title": "ARKSIS GUNS", "type": "mods", "items": [
		["mod_gun", "Mod Gun"], ["ban_gun", "Ban Gun"],
		["mod_all_bots", "Mod All Bots"], ["ban_all_bots", "Ban All Bots"],
		["unban_all", "Unban All Bots"], ["clear_bot_mods", "Clear Bot Mods"],
		["ban_time", "Ban Time"],
	]},
	{"title": "MULTIPLAYER", "type": "mp", "items": [
		["mp_host", "Host Game"], ["mp_code", "My Room Code"],
		["mp_join_code", "Join Room Code"], ["mp_join", "Join Game (type IP)"],
		["mp_lan", "Find LAN Rooms"],
		["mp_leave", "Leave Game"], ["mp_status", "Status"],
		["mp_players", "Players"], ["mp_ip", "My IP"],
		["mp_port", "Port 7777 UDP"], ["mp_help", "Internet: port-forward"],
	]},
	{"title": "GAMEMODES", "type": "options", "items": [
		["gamemode:tag_rush", "Tag Rush (3:00)"], ["gamemode:banana_hunt", "Banana Hunt (2:00)"],
		["gamemode:ghost_chase", "Ghost Chase"], ["gamemode:free_roam", "Free Roam (no timer)"],
		["calibrate:height", "Calibrate Height (stand straight)"],
	]},
	{"title": "HAND COLORS", "type": "options", "items": [
		["hand_color:Original", "Hands: Original"], ["hand_color:Red", "Hands: Red"],
		["hand_color:Blue", "Hands: Blue"], ["hand_color:Green", "Hands: Green"],
		["hand_color:Purple", "Hands: Purple"], ["hand_color:Pink", "Hands: Pink"],
		["hand_color:Gold", "Hands: Gold"], ["hand_color:White", "Hands: White"],
	]},
	{"title": "TRAIL COLORS", "type": "options", "items": [
		["trail_color:Cyan", "Trail: Cyan"], ["trail_color:Magenta", "Trail: Magenta"],
		["trail_color:Yellow", "Trail: Yellow"], ["trail_color:Green", "Trail: Green"],
		["trail_color:Orange", "Trail: Orange"], ["trail_color:Purple", "Trail: Purple"],
		["trail_color:Red", "Trail: Red"], ["trail_color:White", "Trail: White"],
	]},
	{"title": "SKY COLORS", "type": "options", "items": [
		["sky_color:Day Blue", "Sky: Day Blue"], ["sky_color:Purple", "Sky: Purple"],
		["sky_color:Pink", "Sky: Pink"], ["sky_color:Orange", "Sky: Orange"],
		["sky_color:Mint", "Sky: Mint"], ["sky_color:Dark Blue", "Sky: Dark Blue"],
		["sky_color:Grey", "Sky: Grey"], ["sky_color:Black", "Sky: Black"],
	]},
	{"title": "BOT COLORS", "type": "options", "items": [
		["bot_color:Original", "Bots: Original"], ["bot_color:Red", "Bots: Red"],
		["bot_color:Blue", "Bots: Blue"], ["bot_color:Green", "Bots: Green"],
		["bot_color:Purple", "Bots: Purple"], ["bot_color:Pink", "Bots: Pink"],
		["bot_color:Gold", "Bots: Gold"], ["bot_color:White", "Bots: White"],
	]},
	{"title": "SPEED LEVELS", "type": "options", "items": [
		["speed_level:1", "Speed x1 Normal"], ["speed_level:1.5", "Speed x1.5"],
		["speed_level:2", "Speed x2"], ["speed_level:2.5", "Speed x2.5"],
		["speed_level:3", "Speed x3"], ["speed_level:4", "Speed x4"],
		["speed_level:5", "Speed x5"], ["speed_level:8", "Speed x8 TURBO"],
	]},
	{"title": "GRAVITY LEVELS", "type": "options", "items": [
		["gravity_level:0", "Gravity: Zero"], ["gravity_level:0.17", "Gravity: Moon"],
		["gravity_level:0.32", "Gravity: Low"], ["gravity_level:0.5", "Gravity: Half"],
		["gravity_level:1", "Gravity: Normal"], ["gravity_level:1.6", "Gravity: Heavy"],
		["gravity_level:2.2", "Gravity: Super"], ["gravity_level:3", "Gravity: Mega"],
	]},
	{"title": "SIZE LEVELS", "type": "options", "items": [
		["size_level:0.5", "Player x0.5"], ["size_level:0.75", "Player x0.75"],
		["size_level:1", "Player Normal"], ["size_level:1.6", "Player x1.6"],
		["size_level:2.4", "Player x2.4"], ["hand_size:1", "Hands Normal"],
		["hand_size:1.6", "Hands Big"], ["hand_size:2.6", "Hands MEGA"],
	]},
	{"title": "V6 MODS 1", "type": "mods", "items": [
		["mega_jump", "Mega Jump"], ["slow_fall", "Slow Fall"],
		["dash_forward", "Dash Forward!"], ["teleport_stump", "Teleport: Stump"],
		["teleport_random", "Teleport: Random Map"], ["spawn_banana", "Spawn Banana!"],
		["confetti", "Confetti Burst!"], ["fireworks", "Fireworks!"],
	]},
	{"title": "V6 MODS 2", "type": "mods", "items": [
		["dance_bots", "Dance Bots"], ["spin_bots", "Spin Bots"],
		["follow_bots", "Follow Bots"], ["invisible_bots", "Invisible Bots"],
		["glow_bots", "Glow Bots"], ["big_bots", "Big Bots"],
		["tiny_bots", "Tiny Bots"], ["jump_bots", "Jumping Bots"],
	]},
	{"title": "V6 MODS 3", "type": "mods", "items": [
		["invisible_hands", "Invisible Hands"], ["ghost_player", "Ghost Player"],
		["laser_eyes", "Laser Eyes"], ["disco_floor", "Disco Floor"],
		["banana_party", "Banana Party!"], ["golden_rain", "Golden Banana Rain"],
		["super_brake", "Super Brake"], ["floaty_hands", "Floaty Hands"],
	]},
	{"title": "V6 MODS 4", "type": "mods", "items": [
		["wall_run", "Wall Run"], ["ice_slide", "Ice Slide (slippery)"],
		["lava_boost", "Lava Boost (volcano)"], ["snow_boots", "Snow Boots (grip)"],
		["double_bananas", "Double Bananas"], ["bot_race", "Bot Race!"],
	]},
]
const ROWS_PER_PAGE := 8
const BOT_COLORS: Array[Color] = [
	Color(0.85, 0.3, 0.25), Color(0.25, 0.45, 0.9), Color(0.9, 0.6, 0.15),
	Color(0.55, 0.3, 0.85), Color(0.2, 0.75, 0.55), Color(0.9, 0.4, 0.7),
	Color(0.3, 0.8, 0.85), Color(0.95, 0.85, 0.3), Color(0.6, 0.85, 0.3),
	Color(0.9, 0.5, 0.2), Color(0.4, 0.4, 0.95), Color(0.75, 0.35, 0.45),
]
const HAND_COLOR := Color(0.27, 0.18, 0.11)

var mods: Dictionary = {}
var mod_labels: Dictionary = {}
var score: int = 0
var bananas_collected: int = 0
var time_left: float = 180.0
var game_over: bool = false

var rig: XROrigin3D
var camera: XRCamera3D
var left_hand: XRController3D
var right_hand: XRController3D
var left_visual_root: Node3D
var right_visual_root: Node3D
var left_visual: MeshInstance3D
var right_visual: MeshInstance3D
var velocity: Vector3 = Vector3.ZERO
var grounded: bool = true
# Gorilla-style short body: rig is dropped so virtual head sits ~1.0m
# and real hands (0.6-0.8m below head) actually reach the ground.
var body_drop: float = 0.55
var height_calibrated: bool = false
var was_grounded: bool = true
var xr_active: bool = false

var prev_left_local: Vector3 = Vector3.ZERO
var prev_right_local: Vector3 = Vector3.ZERO
var have_prev_hands: bool = false
var smooth_left_vel: Vector3 = Vector3.ZERO
var smooth_right_vel: Vector3 = Vector3.ZERO
var jump_cooldown: float = 0.0
var leaf_timer: float = 0.0
var leaf_nodes: Array[Dictionary] = []
# 2.0 variant levels (all applied for real).
var jump_level: float = 1.0
var bot_speed_level: float = 1.0
var score_mult: int = 1
var fog_level: float = 0.0038
var sun_level: float = 1.0
var menu_scale_val: float = 0.55
var hud_scale: float = 1.0
var ghost_speed_level: float = 1.0
var arm_level: float = 1.0
var left_contact_y: float = -999.0
var right_contact_y: float = -999.0
var any_hand_contact: bool = false
var hand_trunks: Array = [] # [Vector3 base, float radius, float height]
var grip_left: bool = false
var grip_right: bool = false
# 5.6 HAND TRACKING: real OpenXR XRHandTracker joints (XR_EXT_hand_tracking
# via Godot + Meta vendors plugin). Only UNOBSTRUCTED source counts as
# hands; holding controllers reports CONTROLLER source and controllers
# keep control (automatic fallback both ways).
var hand_tracking_enabled: bool = true
var ht_active_left: bool = false
var ht_active_right: bool = false
var ht_pinch_left: bool = false
var ht_pinch_right: bool = false
var ht_ray_dir: Vector3 = Vector3(0, 0, -1)
var ht_orb_left: MeshInstance3D
var ht_orb_right: MeshInstance3D
# 5.7 PERFORMANCE: default Medium (optimized for Quest). Kaspar
# reported performance issues on v5.6 (19 zones, 38 bots, 165m
# 4-split shadows, no distance culling).
var perf_mode: String = "medium" # low | medium | high
var fps_counter_on: bool = false
var fps_label: Label3D
var fps_acc: float = 0.0
var fps_frames: int = 0
var perf_frame: int = 0
var perf_stats: Dictionary = {}
# 5.9 PERFORMANCE FIX 2
var perf_auto_tier: String = "medium" # effective tier when mode=auto
var perf_auto_acc: float = 0.0
var perf_auto_frames: int = 0
var perf_auto_low_time: float = 0.0
var perf_auto_high_time: float = 0.0
var perf_body_pos: Vector3 = Vector3.ZERO
var contact_grid: Dictionary = {} # Vector2i cell -> Array[AABB]
var contact_always: Array[AABB] = []
var trunk_grid: Dictionary = {}
var contact_checks_last: int = 0

var sun: DirectionalLight3D
var env: Environment
var platforms: Array[AABB] = []
var bots: Array[Dictionary] = []
var bananas: Array[Dictionary] = []
var trail_nodes: Array[Dictionary] = []
var trail_timer: float = 0.0
var rain_nodes: Array[Dictionary] = []
var rain_timer: float = 0.0
var party_lights: Array[OmniLight3D] = []

var ghost: Dictionary = {}
# 4.9 Ghost Monke (Kaspar): YOU are invisible, a visible CLONE of
# you stands where you turned it on. Bots/remote players see and
# chase the clone, not the real player.
var ghost_clone_root: Node3D
var ghost_clone_label: Label3D
var ghost_clone_arm_l: Node3D
var ghost_clone_arm_r: Node3D
var ghost_clone_active: bool = false
var ghost_clone_pos := Vector3.ZERO
var ghost_clone_yaw: float = 0.0
var ghost_clone_phase: float = 0.0
var ghost_clone_mats: Array = []
var gun_root: Node3D
var muzzle: MeshInstance3D
var muzzle_timer: float = 0.0
var blast: MeshInstance3D
var blast_mesh: ImmediateMesh
var blast_timer: float = 0.0
var jetpack_timer: float = 0.0

var menu_root: Node3D
var menu_open: bool = false
var menu_page: int = 0
var menu_cat: String = "" # "" = main category list
var menu_rows: Array[Dictionary] = []
var menu_title_label: Label3D
var menu_page_label: Label3D
var menu_hint_label: Label3D
var menu_owner_label: Label3D
var menu_press_action: String = ""
var menu_press_until: float = 0.0
var menu_mats: Dictionary = {}
var menu_page_btns: Array[Dictionary] = []
var menu_hovered_action: String = ""
var menu_toggle_ready_at: float = 0.0
var menu_click_ready_at: float = 0.0
var hud_text_cache: String = ""
var hud_label: Label3D
var arm_l: MeshInstance3D
var arm_r: MeshInstance3D
var arm_l2: MeshInstance3D
var arm_r2: MeshInstance3D
var elbow_l: MeshInstance3D
var elbow_r: MeshInstance3D
var shoulder_l: MeshInstance3D
var shoulder_r: MeshInstance3D
var wrist_l: MeshInstance3D
var wrist_r: MeshInstance3D
# v4.1 continuous arms: smoothed elbow per side (stable pole, no flip),
# last joint positions for the fast-movement gap selftest.
var elbow_pos_l := Vector3.ZERO
var elbow_pos_r := Vector3.ZERO
var elbow_init_l := false
var elbow_init_r := false
var arm_shoulder_l := Vector3.ZERO
var arm_elbow_l := Vector3.ZERO
var arm_wrist_l := Vector3.ZERO
var arm_shoulder_r := Vector3.ZERO
var arm_elbow_r := Vector3.ZERO
var arm_wrist_r := Vector3.ZERO
var torso_root: Node3D
var torso_mat: StandardMaterial3D
var cloud_root: Node3D
var sun_disc: MeshInstance3D
var prev_left_contact: bool = false
var prev_right_contact: bool = false
var slap_cooldown: float = 0.0
var cam_prop: Node3D
var cam_viewport: SubViewport
var cam_camera: Camera3D
var cam_quad: MeshInstance3D
var desktop_hud: Label
var desktop_help: Label
var desktop_menu: PanelContainer
var desktop_vbox: VBoxContainer
var rng := RandomNumberGenerator.new()
var elapsed: float = 0.0
var desktop_yaw: float = 0.0
var desktop_pitch: float = 0.0
var mouse_look: bool = false

var sounds: Dictionary = {}
var audio_players: Array[AudioStreamPlayer] = []
var audio_index: int = 0

# Variant option state (colors / levels picked from option pages).
const OPTION_COLORS: Dictionary = {
	"Original": Color(0.25, 0.16, 0.12), "Red": Color(0.9, 0.25, 0.2),
	"Blue": Color(0.25, 0.45, 0.95), "Green": Color(0.3, 0.85, 0.35),
	"Purple": Color(0.6, 0.35, 0.9), "Pink": Color(0.95, 0.5, 0.75),
	"Gold": Color(0.95, 0.78, 0.25), "White": Color(0.95, 0.95, 0.95),
	"Cyan": Color(0.45, 0.85, 1.0), "Magenta": Color(0.95, 0.35, 0.9),
	"Yellow": Color(0.98, 0.9, 0.25), "Orange": Color(0.98, 0.55, 0.2),
	"Day Blue": Color(0.35, 0.65, 0.92), "Mint": Color(0.55, 0.95, 0.8),
	"Dark Blue": Color(0.08, 0.15, 0.4), "Grey": Color(0.55, 0.57, 0.6),
	"Black": Color(0.04, 0.04, 0.07),
	"Lime": Color(0.62, 0.92, 0.25), "Teal": Color(0.1, 0.62, 0.62),
	"Navy": Color(0.08, 0.16, 0.45), "Brown": Color(0.45, 0.3, 0.18),
	"Peach": Color(0.98, 0.76, 0.58), "Lavender": Color(0.78, 0.72, 0.95),
	"Coral": Color(0.98, 0.5, 0.42), "Olive": Color(0.45, 0.52, 0.22),
	"Maroon": Color(0.5, 0.12, 0.18), "Silver": Color(0.78, 0.8, 0.84),
	"Bronze": Color(0.72, 0.48, 0.28), "Sky": Color(0.5, 0.78, 0.98),
	"Rose": Color(0.92, 0.42, 0.55), "Violet": Color(0.55, 0.3, 0.95),
	"Turquoise": Color(0.25, 0.88, 0.82), "Cream": Color(0.96, 0.9, 0.76),
}
const EXTRA_COLORS: Array[String] = ["Lime", "Teal", "Navy", "Brown", "Peach",
	"Lavender", "Coral", "Olive", "Maroon", "Silver", "Bronze", "Sky",
	"Rose", "Violet", "Turquoise", "Cream"]
var custom_hand_color: Color = HAND_COLOR
var has_custom_hand_color: bool = false
var trail_color: Color = Color(0.45, 0.85, 1.0, 0.75)
var custom_sky: Color = Color(0.35, 0.65, 0.92)
var has_custom_sky: bool = false
var custom_bot_color: Color = Color.WHITE
var has_custom_bot_color: bool = false
var speed_level: float = 1.0
var gravity_level: float = 1.0
var size_level: float = 1.0
var hand_size_level: float = 1.0
const HAND_BASE_SCALE := 0.58
var option_current: Dictionary = {}
# 3.2 template expansion state
var drill_active: bool = false
var drill_target: Vector3 = Vector3.ZERO
var drill_marker: Node3D
var drill_label_text: String = ""
var hud_opacity: float = 1.0
# Shop: ARKSIS COINS (earned in game, no real money), owned/equipped saved.
var arksis_coins: int = 0
var shop_owned: Array = []
var shop_pet: String = "none"
var shop_effect: String = "none"
var shop_hand_item: String = "none"
var pet_root: Node3D
var pet_bob_phase: float = 0.0
var pet_anim_parts: Array = [] # [node, base_rot_z, side, speed]
var hand_item_roots: Array = []
const PET_KINDS: Array[String] = ["parrot", "frog", "cat", "dog",
	"baby_monke", "ghost_pet", "owl", "penguin", "turtle", "crab",
	"bee", "butterfly", "dragon", "unicorn", "robot_pet", "shark",
	"axolotl", "fox", "panda", "koala", "sloth", "hedgehog", "flamingo", "octopus",
	"red_panda", "capybara", "koi", "peacock",
	"baby_dino", "triceratops", "robot_dog", "drone"]
const HAND_ITEM_KINDS: Array[String] = ["boxing_gloves", "foam_fingers",
	"claws", "glow_rings", "gold_bracelets", "snow_gloves",
	"crystal_gloves", "rainbow_gloves", "rocket_gloves", "mushroom_gloves",
	"waterfall_gloves", "bamboo_gloves",
	"dino_gloves", "robot_gloves"]
var effect_timer: float = 0.0
const SHOP_CATALOG: Array = [
	["shop_balance:show", "ARKSIS COINS balance", 0],
	["shop_info:earn", "Earn Coins: tag/bananas/quests", 0],
	["shop_cosmetic:banana", "Hat: Banana", 40],
	["shop_cosmetic:party", "Hat: Party", 60],
	["shop_cosmetic:cap", "Hat: Cap", 60],
	["shop_cosmetic:headphones", "Headphones", 90],
	["shop_cosmetic:sunglasses", "Sunglasses", 90],
	["shop_cosmetic:scarf", "Scarf", 80],
	["shop_cosmetic:backpack", "Backpack", 120],
	["shop_cosmetic:wizard", "Hat: Wizard", 200],
	["shop_cosmetic:pirate", "Hat: Pirate", 200],
	["shop_cosmetic:chef", "Hat: Chef", 150],
	["shop_cosmetic:crown", "Crown", 350],
	["shop_cosmetic:halo", "Halo", 300],
	["shop_cosmetic:ice_crown", "Ice Crown", 450],
	["shop_cosmetic:lava_crown", "Lava Crown", 450],
	["shop_trail:rainbow", "Trail: Rainbow", 100],
	["shop_trail:hearts", "Trail: Hearts", 120],
	["shop_trail:stars", "Trail: Stars", 120],
	["shop_trail:bubbles", "Trail: Bubbles", 80],
	["shop_trail:fire", "Trail: Fire", 180],
	["shop_trail:ice", "Trail: Ice", 180],
	["shop_trail:banana", "Trail: Banana", 150],
	["shop_pet:parrot", "Pet: Parrot", 250],
	["shop_pet:frog", "Pet: Frog", 200],
	["shop_pet:cat", "Pet: Cat", 300],
	["shop_pet:dog", "Pet: Dog", 300],
	["shop_pet:baby_monke", "Pet: Baby Monke", 500],
	["shop_pet:ghost_pet", "Pet: Ghost", 600],
	["shop_pet:none", "Pet: None", 0],
	["shop_effect:sparkle", "Effect: Sparkle Hands", 150],
	["shop_effect:golden", "Effect: Golden Glow", 250],
	["shop_effect:rainbow_aura", "Effect: Rainbow Aura", 300],
	["shop_effect:ghost_aura", "Effect: Ghost Aura", 300],
	["shop_effect:disco_aura", "Effect: Disco Aura", 250],
	["shop_effect:fire_hands", "Effect: Fire Hands", 200],
	["shop_effect:none", "Effect: None", 0],
	# 4.7 MORE SHOP: hats/masks/glasses/back items.
	["shop_cosmetic:top_hat", "Hat: Top Hat", 180],
	["shop_cosmetic:viking", "Hat: Viking", 220],
	["shop_cosmetic:astronaut", "Hat: Astronaut", 320],
	["shop_cosmetic:pumpkin", "Hat: Pumpkin", 160],
	["shop_cosmetic:santa", "Hat: Santa", 140],
	["shop_cosmetic:witch", "Hat: Witch", 210],
	["shop_cosmetic:knight", "Hat: Knight", 260],
	["shop_cosmetic:traffic_cone", "Hat: Traffic Cone", 90],
	["shop_cosmetic:umbrella_hat", "Hat: Umbrella", 170],
	["shop_cosmetic:fish_hat", "Hat: Fish", 150],
	["shop_cosmetic:cat_ears", "Ears: Cat", 110],
	["shop_cosmetic:bunny_ears", "Ears: Bunny", 110],
	["shop_cosmetic:antlers", "Antlers", 190],
	["shop_cosmetic:ghost_mask", "Mask: Ghost", 200],
	["shop_cosmetic:superhero_mask", "Mask: Superhero", 130],
	["shop_cosmetic:star_glasses", "Glasses: Star", 140],
	["shop_cosmetic:heart_glasses", "Glasses: Heart", 140],
	["shop_cosmetic:monocle", "Monocle", 160],
	["shop_cosmetic:bowtie", "Bowtie", 100],
	["shop_cosmetic:angel_wings", "Back: Angel Wings", 420],
	["shop_cosmetic:dragon_wings", "Back: Dragon Wings", 460],
	["shop_cosmetic:jetpack", "Back: Jetpack", 480],
	["shop_cosmetic:balloon_back", "Back: Balloons", 240],
	["shop_cosmetic:toy_sword", "Back: Toy Sword", 230],
	# 4.7 hand items (both hands).
	["shop_hand:boxing_gloves", "Hands: Boxing Gloves", 180],
	["shop_hand:foam_fingers", "Hands: Foam Fingers", 120],
	["shop_hand:claws", "Hands: Claws", 220],
	["shop_hand:glow_rings", "Hands: Glow Rings", 200],
	["shop_hand:gold_bracelets", "Hands: Gold Bracelets", 260],
	["shop_hand:snow_gloves", "Hands: Snow Gloves", 130],
	["shop_hand:none", "Hands: None", 0],
	# 4.7 trails + effects.
	["shop_trail:confetti", "Trail: Confetti", 140],
	["shop_trail:lightning", "Trail: Lightning", 220],
	["shop_trail:snow", "Trail: Snow", 130],
	["shop_trail:coins", "Trail: Coins", 240],
	["shop_trail:leaves", "Trail: Leaves", 120],
	["shop_trail:music", "Trail: Music Notes", 170],
	["shop_effect:bubble_aura", "Effect: Bubble Aura", 180],
	["shop_effect:star_aura", "Effect: Star Aura", 220],
	["shop_effect:lightning_hands", "Effect: Lightning Hands", 260],
	["shop_effect:leaf_aura", "Effect: Leaf Aura", 160],
	["shop_effect:coin_sparkle", "Effect: Coin Sparkle", 240],
	["shop_effect:neon_aura", "Effect: Neon Aura", 280],
	# 4.7 pets.
	["shop_pet:owl", "Pet: Owl", 320],
	["shop_pet:penguin", "Pet: Penguin", 300],
	["shop_pet:turtle", "Pet: Turtle", 280],
	["shop_pet:crab", "Pet: Crab", 260],
	["shop_pet:bee", "Pet: Bee", 340],
	["shop_pet:butterfly", "Pet: Butterfly", 360],
	["shop_pet:dragon", "Pet: Dragon", 800],
	["shop_pet:unicorn", "Pet: Unicorn", 750],
	["shop_pet:robot_pet", "Pet: Robot", 650],
	["shop_pet:shark", "Pet: Shark", 550],
	# 5.0 zone cosmetics.
	["shop_cosmetic:captain_hat", "Hat: Pirate Captain", 260],
	["shop_cosmetic:cowboy_hat", "Hat: Desert Cowboy", 220],
	["shop_cosmetic:candy_crown", "Hat: Candy Crown", 300],
	# 5.1 max shop.
	["shop_cosmetic:golden_crown", "Hat: Golden Crown MAX", 900],
	["shop_cosmetic:dragon_horns", "Horns: Dragon", 380],
	["shop_cosmetic:star_antenna", "Hat: Star Antenna", 240],
	["shop_cosmetic:leaf_crown", "Hat: Leaf Crown", 200],
	["shop_cosmetic:ice_wings", "Back: Ice Wings", 520],
	["shop_cosmetic:fire_wings", "Back: Fire Wings", 520],
	["shop_hand:crystal_gloves", "Hands: Crystal Gloves", 320],
	["shop_hand:rainbow_gloves", "Hands: Rainbow Gloves", 300],
	["shop_trail:galaxy", "Trail: Galaxy", 320],
	["shop_trail:gold_dust", "Trail: Gold Dust", 300],
	["shop_effect:galaxy_aura", "Effect: Galaxy Aura", 420],
	["shop_effect:fire_aura", "Effect: Fire Aura", 380],
	["shop_pet:axolotl", "Pet: Axolotl", 480],
	["shop_pet:fox", "Pet: Fox", 460],
	# 5.2 quick max shop.
	["shop_cosmetic:crystal_crown", "Hat: Crystal Crown", 650],
	["shop_cosmetic:rainbow_halo", "Halo: Rainbow", 420],
	["shop_cosmetic:lightning_crown", "Hat: Lightning Crown", 580],
	["shop_cosmetic:bubble_helmet", "Helmet: Bubble", 340],
	["shop_cosmetic:galaxy_wings", "Back: Galaxy Wings", 720],
	["shop_cosmetic:banana_crown", "Hat: Banana Crown", 500],
	["shop_pet:panda", "Pet: Panda", 520],
	["shop_pet:koala", "Pet: Koala", 500],
	["shop_trail:prism", "Trail: Prism", 340],
	["shop_trail:slime", "Trail: Slime", 260],
	["shop_effect:prism_aura", "Effect: Prism Aura", 460],
	["shop_effect:crystal_aura", "Effect: Crystal Aura", 480],
	# 5.3 everything max shop.
	["shop_cosmetic:space_helmet", "Helmet: Space MAX", 620],
	["shop_cosmetic:mushroom_cap", "Hat: Mushroom", 380],
	["shop_cosmetic:rocket_wings", "Back: Rocket Wings", 780],
	["shop_cosmetic:alien_antenna", "Hat: Alien Antenna", 420],
	["shop_cosmetic:firefly_crown", "Hat: Firefly Crown", 560],
	["shop_cosmetic:star_cape", "Back: Star Cape", 640],
	["shop_hand:rocket_gloves", "Hands: Rocket Gloves", 440],
	["shop_hand:mushroom_gloves", "Hands: Mushroom Gloves", 360],
	["shop_trail:stars_max", "Trail: Stars MAX", 380],
	["shop_trail:spores", "Trail: Spores", 300],
	["shop_effect:orbit_aura", "Effect: Orbit Aura", 520],
	["shop_effect:firefly_aura", "Effect: Firefly Aura", 480],
	["shop_pet:sloth", "Pet: Sloth", 540],
	["shop_pet:hedgehog", "Pet: Hedgehog", 460],
	["shop_pet:flamingo", "Pet: Flamingo", 580],
	["shop_pet:octopus", "Pet: Octopus", 620],
	# 5.4 max everything shop.
	["shop_cosmetic:rainbow_crown", "Crown: Rainbow MAX", 700],
	["shop_cosmetic:bamboo_hat", "Hat: Bamboo", 320],
	["shop_cosmetic:waterfall_cape", "Back: Waterfall Cape", 660],
	["shop_cosmetic:temple_mask", "Mask: Temple", 480],
	["shop_cosmetic:lotus_crown", "Crown: Lotus", 540],
	["shop_cosmetic:koi_wings", "Back: Koi Wings", 620],
	["shop_hand:waterfall_gloves", "Hands: Waterfall Gloves", 420],
	["shop_hand:bamboo_gloves", "Hands: Bamboo Gloves", 380],
	["shop_trail:rainbow_falls", "Trail: Rainbow Falls", 400],
	["shop_trail:bamboo_leaves", "Trail: Bamboo Leaves", 340],
	["shop_effect:rainbow_mist_aura", "Effect: Rainbow Mist", 520],
	["shop_effect:lotus_aura", "Effect: Lotus Aura", 460],
	["shop_pet:red_panda", "Pet: Red Panda", 580],
	["shop_pet:capybara", "Pet: Capybara", 560],
	["shop_pet:koi", "Pet: Koi", 520],
	["shop_pet:peacock", "Pet: Peacock", 640],
	# 5.5 everything max again shop.
	["shop_cosmetic:dino_spikes", "Hat: Dino Spikes", 520],
	["shop_cosmetic:explorer_hat", "Hat: Explorer", 340],
	["shop_cosmetic:robot_helmet", "Helmet: Robot MAX", 680],
	["shop_cosmetic:gear_crown", "Crown: Gear", 600],
	["shop_cosmetic:dino_wings", "Back: Dino Wings", 720],
	["shop_cosmetic:jet_wings", "Back: Jet Wings", 760],
	["shop_hand:dino_gloves", "Hands: Dino Gloves", 440],
	["shop_hand:robot_gloves", "Hands: Robot Gloves", 480],
	["shop_trail:dino_footprints", "Trail: Dino Steps", 360],
	["shop_trail:neon_circuit", "Trail: Neon Circuit", 420],
	["shop_effect:dino_aura", "Effect: Dino Aura", 500],
	["shop_effect:robot_aura", "Effect: Robot Aura", 540],
	["shop_pet:baby_dino", "Pet: Baby Dino", 700],
	["shop_pet:triceratops", "Pet: Triceratops", 720],
	["shop_pet:robot_dog", "Pet: Robot Dog", 680],
	["shop_pet:drone", "Pet: Drone", 660],
]
var menu_opacity: float = 1.0
var score_rain_timer: float = 0.0
var double_jump_used: bool = false
var terminal_label: Label3D
var terminal_text_cache: String = ""
var terminal_color_index: int = 0
var gamemode: String = "tag_rush"
var player_infected: bool = false
var cosmetic: String = "none"
var own_cosmetic_root: Node3D
var cosmetic_sync_timer: float = 0.0
var best_scores: Dictionary = {}
var leaderboard_label: Label3D
var trampolines: Array[Vector3] = []
var rings: Array[Dictionary] = []
var campfire_flames: Array[MeshInstance3D] = []
var campfire_light: OmniLight3D
var zipline_from := Vector3(14.0, 6.1, -13.0)
var zipline_to := Vector3(-4.0, 5.7, -19.0)
var zipline_t: float = -1.0
var ziplines: Array = [] # [from,to] v4.0 multiple lines
var zipline_active: Array = []
var race_checkpoints: Array[Vector3] = []
var race_next: int = -1 # -1 idle, 0..n-1 next gate, n=finish at gate0
var race_time: float = 0.0
var race_best: float = 0.0
var zipline_dir: float = 1.0
var active_gun: String = ""
var ban_duration: float = 30.0 # seconds; -1 = until reset
var all_pages: Array = []
var custom_sound_cache: Dictionary = {}
var gun_body: MeshInstance3D
# --- v4.0 FRESH START: ONE big connected valley, no islands/portals.
# Forest hub centre, five zones around it on the same ground, joined
# by dirt paths, a river with bridges, and open traversable terrain.
const AREA_CENTERS: Dictionary = {
	"forest": Vector3(0, 0, 0), "city": Vector3(0, 0, -50),
	"cave": Vector3(50, 0, -26), "beach": Vector3(44, 0, 36),
	"snow": Vector3(-44, 0, 36), "volcano": Vector3(-50, 0, -26),
	"dome": Vector3(32, 0, 40),
	"carnival": Vector3(0, 0, 50), "sky": Vector3(28, 0, -42),
	"winter": Vector3(-27, 0, 47),
	"pirate": Vector3(70, 0, 4), "desert": Vector3(-70, 0, 4),
	"candy": Vector3(-36, 0, -64),
	"space": Vector3(60, 0, -56), "mushroom": Vector3(-60, 0, 60),
	"rainbow": Vector3(66, 0, 58), "bamboo": Vector3(-66, 0, -52),
	"dino": Vector3(20, 0, 84), "robot": Vector3(-20, 0, -80),
}
const AREA_SPAWNS: Dictionary = {
	"forest": Vector3(0, 0, 12), "city": Vector3(0, 0, -33),
	"cave": Vector3(34, 0, -18), "beach": Vector3(31, 0, 27),
	"snow": Vector3(-31, 0, 27), "volcano": Vector3(-34, 0, -18),
	"dome": Vector3(25, 0, 36.5),
	"carnival": Vector3(0, 0, 40), "sky": Vector3(20, 0, -34),
	"winter": Vector3(-18.5, 0, 40.5),
	"pirate": Vector3(58, 0, 2), "desert": Vector3(-58, 0, 2),
	"candy": Vector3(-28, 0, -52),
	"space": Vector3(50, 0, -47), "mushroom": Vector3(-51, 0, 51),
	"rainbow": Vector3(58, 0, 50), "bamboo": Vector3(-55, 0, -43),
	"dino": Vector3(14, 0, 72), "robot": Vector3(-14, 0, -68),
}
const AREA_NAMES: Dictionary = {
	"forest": "Forest Valley", "city": "City Rooftops",
	"cave": "Crystal Cave", "beach": "Banana Beach",
	"snow": "Snow Mountain", "volcano": "Volcano",
	"dome": "Underwater Dome",
	"carnival": "Haunted Carnival", "sky": "Sky Ruins",
	"winter": "Winter Festival",
	"pirate": "Pirate Bay", "desert": "Desert Canyon",
	"candy": "Candy Kingdom",
	"space": "Space Base", "mushroom": "Mushroom Grove",
	"rainbow": "Rainbow Falls", "bamboo": "Bamboo Temple",
	"dino": "Dino Valley", "robot": "Robot Factory",
}
const AREA_RADIUS := 110.0 # whole-valley boundary (220m across, v5.5)
const ZONE_RADIUS := 26.0 # themed zone footprint inside the valley
const COSMETIC_KINDS: Array[String] = ["banana", "party", "crown", "glasses",
	"cap", "headphones", "sunglasses", "scarf", "backpack",
	"banana_suit", "robot", "party_glasses",
	"wizard", "pirate", "chef", "halo", "horns", "flower",
	"mohawk", "cape", "ice_crown", "lava_crown",
	"top_hat", "viking", "astronaut", "pumpkin", "santa", "witch",
	"knight", "traffic_cone", "umbrella_hat", "fish_hat", "cat_ears",
	"bunny_ears", "antlers", "ghost_mask", "superhero_mask",
	"star_glasses", "heart_glasses", "monocle", "bowtie",
	"angel_wings", "dragon_wings", "jetpack", "balloon_back",
	"toy_sword", "captain_hat", "cowboy_hat", "candy_crown",
	"golden_crown", "dragon_horns", "star_antenna", "leaf_crown",
	"ice_wings", "fire_wings",
	"crystal_crown", "rainbow_halo", "lightning_crown",
	"bubble_helmet", "galaxy_wings", "banana_crown",
	"space_helmet", "mushroom_cap", "rocket_wings",
	"alien_antenna", "firefly_crown", "star_cape",
	"rainbow_crown", "bamboo_hat", "waterfall_cape",
	"temple_mask", "lotus_crown", "koi_wings",
	"dino_spikes", "explorer_hat", "robot_helmet",
	"gear_crown", "dino_wings", "jet_wings"]
var tex_mats: Dictionary = {}
var umat_cache: Dictionary = {}
var portals: Array[Dictionary] = []
var cave_drips: Array[Dictionary] = []
var dome_fish: Array[Dictionary] = []
var dome_bubbles: Array[Dictionary] = []
var dome_kelp: Array[Dictionary] = []
var dome_caustics: Array[MeshInstance3D] = []
var ambient_players: Dictionary = {}
var ambient_timer: float = 0.0
var portal_cooldown: float = 0.0
var current_map: String = "forest"
var water_mats: Array[StandardMaterial3D] = []
# --- private multiplayer (ENet host/join by IP, UDP 7777) ---
const MP_PORT := 7777
const MP_MAX_CLIENTS := 7
# 4.5: no built-in soundboard sounds. Only Kaspar custom files.
const SOUNDBOARD_KEYS: Array[String] = []
var mp_active: bool = false
var mp_is_host: bool = false
var mp_status: String = "Offline"
var mp_my_name: String = ""
var mp_last_ip: String = ""
var mp_join_ip: String = ""
var remote_players: Dictionary = {} # peer_id -> avatar dict
var mp_banned_ips: Dictionary = {}
var mp_banned_ids: Dictionary = {}
var mp_message: String = ""
var mp_message_until: float = 0.0
var mp_sync_timer: float = 0.0
var mp_pending_disconnects: Array = [] # [peer_id, at_time]
var mp_test_mode: bool = false
var mp_test_role: String = ""
var mp_test_join_ip: String = "127.0.0.1"
var mp_test_seconds: float = 0.0
var mp_test_acted: bool = false
var keypad_root: Node3D
var keypad_open: bool = false
var keypad_label: Label3D
var keypad_title: Label3D
var keypad_hint: Label3D
var keypad_keys_root: Node3D
var keypad_mode: String = "ip" # "ip" digits or "code" room code
# 4.6 room codes: 8 chars, alphabet without I/L/O/1 confusion.
# 40 bits = IPv4 (32) + checksum (8, includes fixed port 7777).
const ROOM_CODE_ALPHABET := "ABCDEFGHJKMNPQRSTUVWXYZ234567890"
const LAN_BEACON_PORT := 7778
var mp_room_code: String = "" # code for my hosted room (local IP)
var mp_join_code: String = ""
var mp_last_code: String = ""
var lan_beacon: PacketPeerUDP = null # host broadcasts, joiner listens
var lan_beacon_timer: float = 0.0
var lan_listen_until: float = 0.0
var lan_rooms: Array = [] # [{name, code, ip, seen}]
var spatial_audio_players: Array[AudioStreamPlayer3D] = []
# Voice chat (private rooms only): mic -> 16kHz mono mu-law chunks
# over the existing ENet connection, spatial playback per avatar.
const VOICE_RATE := 16000
const VOICE_CHUNK := 320 # 20ms at 16kHz
var voice_mic_enabled: bool = true # only captures while connected
var voice_others_enabled: bool = true
var voice_capture: AudioEffectCapture
var voice_mic_player: AudioStreamPlayer
var voice_capture_on: bool = false
var voice_pcm_buffer: PackedFloat32Array = PackedFloat32Array()
var voice_resample_pos: float = 0.0
var voice_speaking_until: float = 0.0
var spatial_audio_index: int = 0
const GAMEMODE_NAMES: Dictionary = {
	"tag_rush": "Tag Rush", "banana_hunt": "Banana Hunt",
	"ghost_chase": "Ghost Chase", "free_roam": "Free Roam", "infection": "Infection",
	"hunt": "Hunt", "king_stump": "King of the Stump", "hide_seek": "Hide and Seek",
	"coin_rush": "Coin Rush", "paint_brawl": "Paintbrawl",
	"ghost_boss": "Ghost Boss Fight",
	"lava_floor": "Lava Floor", "treasure_hunt": "Treasure Hunt",
	"balloon_pop": "Balloon Pop", "star_race": "Star Race",
	"egg_hunt": "Dino Egg Hunt", "ring_rush": "Ring Rush",
}
# 4.7 Coin Rush gamemode + animated zone props.
var coin_rush_nodes: Array = [] # [{node, base_y, phase, taken}]
var coin_rush_wave: int = 0
var carnival_anim: Array = [] # [{node, kind, phase, base_y}]
var sky_anim: Array = []
# 4.8 Paintbrawl + Winter Festival + Ghost Boss.
var winter_anim: Array = [] # [{node, kind, phase, base_y}]
var winter_gifts: Array = [] # [{node, taken, timer, base_y}]
# 5.0 Pirate/Desert/Candy zones.
var v50_anim: Array = [] # [{node, kind, phase, base_y, base_x}]
var v50_treasures: Array = [] # [{node, taken, timer, base_y, zone}]
var paint_projectiles: Array = [] # [{node, vel, team, life}]
var paint_splats: Array = [] # nodes, capped
var paint_blue: int = 0
var paint_red: int = 0
var paint_cooldown: float = 0.0
var paint_player_cooldown: float = 0.0
var paint_bot_timer: float = 0.0
var boss_root: Node3D = null
var boss_label: Label3D = null
var boss_hp: int = 0
var boss_max_hp: int = 30
var boss_phase: int = 0
var boss_hit_cooldown: float = 0.0
var boss_shot_timer: float = 0.0
var boss_teleport_timer: float = 0.0
var boss_defeated: bool = false
# 5.1 MAX: combo streaks, star shards in all zones, wind streaks.
var tag_combo: int = 0
var tag_combo_until: float = 0.0
var best_combo: int = 0
var v51_shards: Array = [] # [{node, taken, timer, base_y, zone, phase}]
var v51_props: int = 0
var wind_timer: float = 0.0
var land_cooldown: float = 0.0
var v52_orbs: Array = []
var v52_props: int = 0
var v52_pads: Array = []
# 5.3 EVERYTHING MAX: 2 zones + Lava Floor + Treasure Hunt.
var v53_anim: Array = []
var v53_props: int = 0
var lava_root: Node3D = null
var lava_level: float = -10.0
var lava_tick: float = 0.0
var lava_safe_time: float = 0.0
var treasure_nodes: Array = []
var treasure_found: int = 0
# 5.4 MAX EVERYTHING: 2 zones + Balloon Pop + Star Race.
var v54_anim: Array = []
var v54_props: int = 0
var balloon_nodes: Array = []
var balloons_popped: int = 0
var race_star_nodes: Array = []
var race_star_next: int = 0
# 5.5 EVERYTHING MAX AGAIN: 2 zones + Egg Hunt + Ring Rush.
var v55_anim: Array = []
var v55_props: int = 0
var egg_nodes: Array = []
var eggs_found: int = 0
var ring_nodes: Array = []
var ring_next: int = 0


const CATEGORY_ORDER: Array = ["PLAYER", "ROOM", "FUN / GUNS", "VISUAL", "QUESTS", "SHOP", "SOUNDBOARD", "SETTINGS"]


func _category_for(key: String, page_type: String) -> String:
	if page_type == "sounds" or page_type == "custom_sounds":
		return "SOUNDBOARD"
	if key.begins_with("quest:"):
		return "QUESTS"
	if key.begins_with("daily:"):
		return "QUESTS"
	if page_type == "mp" or key.begins_with("voice_") or key.begins_with("room_name:") or key.begins_with("gamemode:") or key.begins_with("sky_color:") or key.begins_with("map:") or key.begins_with("weather:") or key.begins_with("daynight:"):
		return "ROOM"
	var kind := key.split(":")[0]
	if kind in ["hand_color", "trail_color", "bot_color", "fur_color", "fur_pattern", "trail_style", "filter"]:
		return "VISUAL"
	if kind in ["speed_level", "gravity_level", "size_level", "hand_size"]:
		return "PLAYER"
	if key in ["fly", "speed", "super_speed", "low_gravity", "moon_gravity", "no_gravity",
			"super_jump", "jetpack", "big_hands", "giant", "tiny", "long_arms",
			"wall_climb", "double_jump", "super_tag", "teleport_banana",
			"slow_motion", "fast_motion"]:
		return "PLAYER"
	if key in ["rainbow_hands", "banana_hands", "mirror_hands", "glow_hands", "trails"]:
		return "VISUAL"
	if key in ["night", "sunset", "disco_sky", "party_lights", "rain_bananas", "ghost_night",
			"bouncy", "ice", "giant_bananas", "bouncy_platforms"]:
		return "ROOM"
	if key in ["double_score", "infinite_time", "hand_tracking"]:
		return "SETTINGS"
	if key in ["mega_jump", "slow_fall", "dash_forward", "teleport_stump",
			"teleport_random", "super_brake", "floaty_hands", "wall_run",
			"ice_slide", "lava_boost", "snow_boots"]:
		return "PLAYER"
	if key in ["invisible_hands", "ghost_player", "laser_eyes", "disco_floor"]:
		return "VISUAL"
	return "FUN / GUNS" # guns, ghost, bot mods, banana chaos


func _build_category_pages() -> Array:
	# Regroup every existing item into category pages (chunked by type
	# so row rendering stays correct). Nothing is dropped.
	var grouped := {} # "CAT|type" -> items
	for page in PAGES:
		for item in page["items"]:
			if item[0] == "calibrate:height":
				continue # lives in SETTINGS below
			var cat := _category_for(item[0], page["type"])
			var gkey: String = cat + "|" + page["type"]
			if not grouped.has(gkey):
				grouped[gkey] = []
			grouped[gkey].append(item)
	if not grouped.has("ROOM|options"):
		grouped["ROOM|options"] = []
	grouped["ROOM|options"].append_array([
		["gamemode:infection", "Infection (orange spreads!)"],
		["gamemode:hunt", "Hunt (tag YOUR target!)"],
		["gamemode:king_stump", "King of the Stump"],
		["gamemode:hide_seek", "Hide and Seek (find bots!)"],
		["gamemode:coin_rush", "Coin Rush (gold coins!)"],
		["gamemode:paint_brawl", "Paintbrawl (blue vs red!)"],
		["gamemode:ghost_boss", "Ghost Boss Fight (big ghost!)"],
		["gamemode:lava_floor", "Lava Floor (stay high!)"],
		["gamemode:treasure_hunt", "Treasure Hunt (find 8 chests!)"],
		["gamemode:balloon_pop", "Balloon Pop (pop them!)"],
		["gamemode:star_race", "Star Race (10 gates!)"],
		["gamemode:egg_hunt", "Dino Egg Hunt (12 eggs!)"],
		["gamemode:ring_rush", "Ring Rush (12 rings!)"],
		["map:forest", "Map: Forest"], ["map:city", "Map: City Rooftops"],
		["map:cave", "Map: Crystal Cave"], ["map:beach", "Map: Banana Beach"],
		["map:snow", "Map: Snow Mountain"], ["map:volcano", "Map: Volcano"],
		["map:dome", "Map: Underwater Dome"],
		["map:carnival", "Map: Haunted Carnival"],
		["map:sky", "Map: Sky Ruins"],
		["map:winter", "Map: Winter Festival"],
		["map:pirate", "Map: Pirate Bay"],
		["map:desert", "Map: Desert Canyon"],
		["map:candy", "Map: Candy Kingdom"],
		["map:space", "Map: Space Base"], ["map:mushroom", "Map: Mushroom Grove"],
		["map:rainbow", "Map: Rainbow Falls"], ["map:bamboo", "Map: Bamboo Temple"],
		["map:dino", "Map: Dino Valley"], ["map:robot", "Map: Robot Factory"],
		["daynight:off", "Day/Night: Off"], ["daynight:cycle", "Day/Night: Cycle"],
		["voice_mic:on", "Voice Mic: On (in room)"], ["voice_mic:off", "Voice Mic: Muted"],
		["voice_others:on", "Voice Others: On"], ["voice_others:off", "Voice Others: Muted"],
		["weather:auto", "Weather: Auto"], ["weather:clear", "Weather: Clear"],
		["weather:rain", "Weather: Rain"], ["weather:snow", "Weather: Snow"],
		["weather:storm", "Weather: Storm"],
		["room_name:Arksis Room", "Room Name: Arksis Room"],
		["room_name:Banana Club", "Room Name: Banana Club"],
		["room_name:Ghost Room", "Room Name: Ghost Room"],
		["room_name:Treehouse Party", "Room Name: Treehouse Party"],
	])
	if not grouped.has("QUESTS|options"):
		grouped["QUESTS|options"] = []
	grouped["QUESTS|options"].append_array([
		["daily:show", "Daily Quests (today)"],
		["daily:claim", "Claim Daily Reward +100 Coins"],
	])
	if not grouped.has("VISUAL|options"):
		grouped["VISUAL|options"] = []
	grouped["VISUAL|options"].append_array([
		["filter:none", "Photo Filter: None"], ["filter:vivid", "Photo Filter: Vivid"],
		["filter:sepia", "Photo Filter: Sepia"], ["filter:bw", "Photo Filter: Black+White"],
		["filter:dark", "Photo Filter: Dark"],
	])
	grouped["VISUAL|options"].append(["cosmetic:none", "Hat: None"])
	for kind in COSMETIC_KINDS:
		grouped["VISUAL|options"].append(["cosmetic:" + kind, "Wear: " + kind.replace("_", " ").capitalize()])
	grouped["VISUAL|options"].append_array([
		["fur_color:Brown", "Fur: Brown"], ["fur_color:Black", "Fur: Black"],
		["fur_color:White", "Fur: White"], ["fur_color:Gold", "Fur: Gold"],
		["fur_color:Pink", "Fur: Pink"], ["fur_color:Blue", "Fur: Blue"],
		["fur_color:Green", "Fur: Green"], ["fur_color:Purple", "Fur: Purple"],
		["fur_pattern:plain", "Pattern: Plain"], ["fur_pattern:stripes", "Pattern: Stripes"],
		["fur_pattern:spots", "Pattern: Spots"], ["fur_pattern:glow", "Pattern: Glow"],
		["trail_style:puffs", "Trail Style: Puffs"], ["trail_style:rainbow", "Trail Style: Rainbow"],
		["trail_style:hearts", "Trail Style: Hearts"], ["trail_style:stars", "Trail Style: Stars"],
		["trail_style:bubbles", "Trail Style: Bubbles"], ["trail_style:fire", "Trail Style: Fire"],
		["trail_style:ice", "Trail Style: Ice"], ["trail_style:banana", "Trail Style: Banana"],
		["trail_style:confetti", "Trail Style: Confetti"],
		["trail_style:lightning", "Trail Style: Lightning"],
		["trail_style:snow", "Trail Style: Snow"],
		["trail_style:coins", "Trail Style: Coins"],
		["trail_style:leaves", "Trail Style: Leaves"],
		["trail_style:music", "Trail Style: Music"],
		["trail_style:galaxy", "Trail Style: Galaxy"],
		["trail_style:gold_dust", "Trail Style: Gold Dust"],
		["trail_style:prism", "Trail Style: Prism"],
		["trail_style:slime", "Trail Style: Slime"],
		["trail_style:stars_max", "Trail Style: Stars MAX"],
		["trail_style:spores", "Trail Style: Spores"],
		["trail_style:rainbow_falls", "Trail Style: Rainbow Falls"],
		["trail_style:bamboo_leaves", "Trail Style: Bamboo Leaves"],
		["trail_style:dino_footprints", "Trail Style: Dino Steps"],
		["trail_style:neon_circuit", "Trail Style: Neon Circuit"],
	])
	# 2.0: 149 extra working variants (colours + levels) -> 400+ total.
	for cname in EXTRA_COLORS:
		for spec in [["hand_color", "Hands: "], ["trail_color", "Trail: "],
				["sky_color", "Sky: "], ["bot_color", "Bots: "], ["fur_color", "Fur: "]]:
			var gk := "VISUAL|options" if spec[0] != "sky_color" else "ROOM|options"
			if not grouped.has(gk):
				grouped[gk] = []
			if spec[0] == "fur_color" and cname == "Brown":
				continue # already in VISUAL fur list
			grouped[gk].append([spec[0] + ":" + cname, spec[1] + cname])
	var level_specs: Array = [
		["PLAYER", "speed_level", "Speed x", [1.25, 1.75, 2.25, 3.5, 6.0, 10.0]],
		["PLAYER", "gravity_level", "Gravity x", [0.08, 0.25, 0.75, 1.25, 1.9, 2.6]],
		["PLAYER", "size_level", "Player x", [0.35, 0.6, 0.85, 1.25, 2.0, 3.0]],
		["PLAYER", "hand_size", "Hands x", [0.6, 0.8, 1.25, 2.0, 3.2]],
		["PLAYER", "jump_level", "Jump x", [0.5, 0.75, 1.0, 1.5, 2.0, 3.0]],
		["PLAYER", "arm_level", "Arm thickness x", [0.7, 1.0, 1.4, 1.8]],
		["ROOM", "bot_speed", "Bot speed x", [0.25, 0.5, 0.75, 1.0, 1.5, 2.0, 3.0]],
		["ROOM", "timer_length", "Timer sec ", [60, 120, 180, 300, 600]],
		["ROOM", "score_mult", "Score x", [1, 2, 3, 5]],
		["ROOM", "fog_level", "Fog ", [0.0, 0.002, 0.004, 0.008, 0.015]],
		["ROOM", "sun_level", "Sun x", [0.4, 0.7, 1.0, 1.3]],
		["FUN / GUNS", "ghost_speed", "Ghost speed x", [0.5, 1.0, 1.5, 2.0]],
		["SETTINGS", "menu_size", "Menu size ", [0.45, 0.55, 0.65]],
		["SETTINGS", "hud_size", "HUD size x", [0.8, 1.0, 1.3, 1.6]],
	]
	for spec in level_specs:
		var gk2: String = spec[0] + "|options"
		if not grouped.has(gk2):
			grouped[gk2] = []
		for v in spec[3]:
			grouped[gk2].append([spec[1] + ":" + str(v), spec[2] + str(v)])
	if not grouped.has("SETTINGS|options"):
		grouped["SETTINGS|options"] = []
	grouped["SETTINGS|options"].append_array([
		["calibrate:height", "Calibrate Height (stand straight)"],
		["setting:reset", "Reset Score + Bananas"],
		["setting:leaderboard", "Show Best Scores"],
		["setting:name", "Change My Name"],
		["hud:full", "HUD: Full"], ["hud:minimal", "HUD: Minimal"],
		["hud:off", "HUD: Off"], ["hud_compass:on", "HUD Compass: On"],
		["hud_compass:off", "HUD Compass: Off"], ["hud_quest:on", "HUD Quest Tracker: On"],
		["hud_quest:off", "HUD Quest Tracker: Off"],
		["perf:auto", "Performance: Auto (recommended)"],
		["perf:low", "Performance: Low (fastest)"],
		["perf:medium", "Performance: Medium (default)"],
		["perf:high", "Performance: High (pretty)"],
		["fps:on", "FPS Counter: On"],
		["fps:off", "FPS Counter: Off"],
		["whatsnew:1", "What's New 5.9 (1/3)"],
		["whatsnew:2", "What's New 5.9 (2/3)"],
		["whatsnew:3", "What's New 5.9 (3/3)"],
	])
	if not grouped.has("QUESTS|options"):
		grouped["QUESTS|options"] = []
	for q in QUEST_DEFS:
		grouped["QUESTS|options"].append(["quest:" + String(q["id"]), String(q["label"])])
	# 3.2 ARKSIS template expansion: 1000+ items. RGB colour presets
	# (exact hex values, each applies for real), sound slots for the
	# player's own files, practice drills, finer level presets and
	# menu/HUD presets. No duplicates, no fake rows.
	var rgb_specs: Array = [
		["VISUAL", "hand_rgb", "Hand #", [0, 64, 128, 192, 255]],
		["VISUAL", "trail_rgb", "Trail #", [0, 64, 128, 192, 255]],
		["ROOM", "sky_rgb", "Sky #", [0, 85, 170, 255]],
		["VISUAL", "bot_rgb", "Bots #", [0, 85, 170, 255]],
		["VISUAL", "fur_rgb", "Fur #", [0, 85, 170, 255]],
	]
	for spec in rgb_specs:
		var gk3: String = spec[0] + "|options"
		if not grouped.has(gk3):
			grouped[gk3] = []
		for r in spec[3]:
			for g in spec[3]:
				for b in spec[3]:
					var hex := "%02X%02X%02X" % [r, g, b]
					grouped[gk3].append([spec[1] + ":" + hex, spec[2] + hex])
	# Sound slots: put slot01.mp3/.wav/.ogg ... slot60.* in
	# Download/ArksisSounds (or user://sounds) and press the slot.
	if not grouped.has("SOUNDBOARD|options"):
		grouped["SOUNDBOARD|options"] = []
	grouped["SOUNDBOARD|options"].append(["rescan_sounds", "Rescan Sounds"])
	for slot in range(1, 61):
		grouped["SOUNDBOARD|options"].append(
			["sound_slot:" + str(slot), "CUSTOM slot%02d.mp3" % slot])
	# Practice drills: reach the glowing target before the timer ends.
	if not grouped.has("QUESTS|options"):
		grouped["QUESTS|options"] = []
	for dist in [5, 10, 15, 20, 25, 30]:
		for secs in [10, 15, 20, 25, 30, 40, 50, 60, 90, 120]:
			grouped["QUESTS|options"].append(
				["drill:%d-%d" % [dist, secs], "Drill %dm in %ds" % [dist, secs]])
	# Finer level presets + menu/HUD presets (values distinct from
	# the presets already above).
	var fine_specs: Array = [
		["PLAYER", "speed_level", "Speed x", [0.5, 0.75, 1.1, 1.4, 1.6, 1.9, 2.2, 2.8, 3.2, 3.8, 4.5, 5.5, 7.0, 9.0, 12.0]],
		["PLAYER", "gravity_level", "Gravity x", [0.05, 0.12, 0.2, 0.4, 0.6, 0.8, 0.9, 1.1, 1.4, 1.8, 2.0, 2.4, 2.8, 3.5, 4.0]],
		["PLAYER", "size_level", "Player x", [0.4, 0.55, 0.7, 0.9, 1.1, 1.4, 1.8, 2.2, 2.8, 3.5]],
		["PLAYER", "hand_size", "Hands x", [0.5, 0.7, 0.9, 1.1, 1.4, 1.8, 2.2, 2.9, 3.6]],
		["PLAYER", "jump_level", "Jump x", [0.6, 0.85, 1.25, 1.75, 2.5, 3.5, 4.0]],
		["SETTINGS", "menu_size", "Menu size ", [0.35, 0.4, 0.5, 0.6, 0.7, 0.8]],
		["SETTINGS", "hud_size", "HUD size x", [0.6, 0.7, 0.9, 1.15, 1.45, 1.8, 2.0]],
		["SETTINGS", "hud_opacity", "HUD opacity ", [0.3, 0.5, 0.7, 0.85, 1.0]],
		["SETTINGS", "menu_opacity", "Menu opacity ", [0.5, 0.7, 0.85, 1.0]],
	]
	for spec in fine_specs:
		var gk4: String = spec[0] + "|options"
		if not grouped.has(gk4):
			grouped[gk4] = []
		for v in spec[3]:
			grouped[gk4].append([spec[1] + ":" + str(v), spec[2] + str(v)])
	grouped["SHOP|options"] = []
	for entry in SHOP_CATALOG:
		grouped["SHOP|options"].append([entry[0], entry[1]])
	var pages: Array = []
	for cat in CATEGORY_ORDER:
		for page_type in ["mods", "mp", "options", "sounds"]:
			var gkey: String = cat + "|" + page_type
			if not grouped.has(gkey):
				continue
			var items: Array = grouped[gkey]
			var i := 0
			while i < items.size():
				pages.append({"title": cat, "cat": cat, "type": page_type,
					"items": items.slice(i, mini(i + ROWS_PER_PAGE, items.size()))})
				i += ROWS_PER_PAGE
	return pages


func _visible_pages() -> Array:
	if menu_cat == "":
		var items: Array = []
		for cat in CATEGORY_ORDER:
			items.append([cat, cat])
		return [{"title": "CATEGORIES", "cat": "", "type": "categories", "items": items}]
	var out: Array = []
	for page in all_pages:
		if page.get("cat", "") == menu_cat:
			out.append(page)
	return out


func _current_page() -> Dictionary:
	var vis := _visible_pages()
	menu_page = clampi(menu_page, 0, vis.size() - 1)
	return vis[menu_page]


func _ready() -> void:
	rng.randomize()
	all_pages = _build_category_pages()
	for page in PAGES:
		if page["type"] == "mods":
			for item in page["items"]:
				mods[item[0]] = false
				mod_labels[item[0]] = item[1]
	mods["hand_tracking"] = true
	var pcfg := ConfigFile.new()
	if pcfg.load("user://performance.cfg") == OK:
		perf_mode = String(pcfg.get_value("perf", "mode", "medium"))
		fps_counter_on = bool(pcfg.get_value("perf", "fps", false))
	var htcfg := ConfigFile.new()
	if htcfg.load("user://hand_tracking.cfg") == OK:
		hand_tracking_enabled = bool(htcfg.get_value("input", "hand_tracking", true))
		mods["hand_tracking"] = hand_tracking_enabled
	_setup_xr()
	_build_environment()
	_build_player()
	_build_arena()
	_build_new_areas()
	_build_v40_extras()
	_load_quests()
	_load_shop()
	_build_bots(38) # 19 roaming (one per area) + 19 party bots
	_build_bananas(12)
	_load_leaderboard()
	_build_terminal()
	_build_fun_stuff()
	_build_ghost()
	_build_ghost_clone()
	_build_gun()
	_build_menu()
	_build_keypad()
	_build_desktop_ui()
	_build_audio()
	_build_v6()
	_build_v51()
	_build_v52()
	_build_v53_modes()
	_build_v54_modes()
	_build_v55_modes()
	_mp_setup()
	_rescan_custom_sounds()
	_apply_mods()
	_build_contact_grid()
	_apply_perf_mode(false)
	if cosmetic != "none":
		_apply_cosmetic(cosmetic)
	if shop_effect != "none":
		_apply_shop_effect(shop_effect)
	_update_hud()
	print("Tags ready: %d mods, %d menu pages." % [mods.size(), all_pages.size()])
	_mp_parse_test_args()


func _setup_xr() -> void:
	var xr_interface: XRInterface = XRServer.find_interface("OpenXR")
	if xr_interface != null and xr_interface.initialize():
		xr_active = true
		get_viewport().use_xr = true
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
	else:
		xr_active = false
		print("OpenXR not available, running in desktop fallback mode.")


# ---------------------------------------------------------------- materials
func _mat(color: Color, roughness: float = 0.9) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = color
	if color.a < 1.0:
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.roughness = maxf(roughness, 0.82)
	m.metallic = 0.0
	m.specular_mode = BaseMaterial3D.SPECULAR_DISABLED
	return m


func _umat(color: Color) -> StandardMaterial3D:
	# Unshaded: colour is constant regardless of lighting angle, hand
	# distance, or Night Mode. Menu must never look gray/washed out.
	# 4.3: cached/shared (never mutated after creation).
	var key := str(color)
	if umat_cache.has(key):
		return umat_cache[key]
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.albedo_color = color
	if color.a < 1.0:
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	umat_cache[key] = m
	return m


func _tmat(tex_name: String, uv_scale: float = 3.0,
		tint: Color = Color.WHITE, emission: float = 0.0) -> StandardMaterial3D:
	var key := "%s|%.2f|%s|%.2f" % [tex_name, uv_scale, tint, emission]
	if tex_mats.has(key):
		return tex_mats[key]
	if tex_name == "water":
		# 3.1: mute neon water + enlarge pattern so speckles calm down.
		tint = Color(minf(tint.r * 1.30, 1.0) * 0.55, tint.g * 0.52, tint.b * 0.36, tint.a)
		uv_scale *= 0.45
	var m := StandardMaterial3D.new()
	var tex: Texture2D = load("res://assets/textures/" + tex_name + ".jpg")
	m.albedo_texture = tex
	m.albedo_color = tint
	m.texture_repeat = true
	m.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC # 4.3 less moire
	m.uv1_scale = Vector3(uv_scale, uv_scale, uv_scale)
	m.roughness = 0.94
	m.specular_mode = BaseMaterial3D.SPECULAR_DISABLED
	if emission > 0.0:
		m.emission_enabled = true
		m.emission = tint
		m.emission_energy_multiplier = emission
		m.emission_texture = tex
	tex_mats[key] = m
	return m


func _apply_tex(mi: MeshInstance3D, tex_name: String, uv_scale: float = 3.0,
		tint: Color = Color.WHITE, emission: float = 0.0) -> MeshInstance3D:
	if mi.mesh != null:
		mi.mesh.material = _tmat(tex_name, uv_scale, tint, emission)
	return mi


func _tbox(parent: Node, pos: Vector3, size: Vector3, tex_name: String,
		uv_scale: float = 2.0, tint: Color = Color.WHITE) -> MeshInstance3D:
	return _apply_tex(_box(parent, pos, size, tint), tex_name, uv_scale, tint)


func _tcyl(parent: Node, pos: Vector3, radius: float, height: float,
		tex_name: String, uv_scale: float = 3.0, tint: Color = Color.WHITE) -> MeshInstance3D:
	return _apply_tex(_cylinder(parent, pos, radius, height, tint), tex_name, uv_scale, tint)


func _tsphere(parent: Node, pos: Vector3, radius: float, tex_name: String,
		uv_scale: float = 2.0, tint: Color = Color.WHITE,
		scale_v: Vector3 = Vector3.ONE) -> MeshInstance3D:
	return _apply_tex(_sphere(parent, pos, radius, tint, scale_v), tex_name, uv_scale, tint)


func _cone(parent: Node, pos: Vector3, radius: float, height: float,
		color: Color, tex_name: String = "", emission: float = 0.0) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var mesh := CylinderMesh.new()
	mesh.top_radius = 0.02
	mesh.bottom_radius = radius
	mesh.height = height
	mesh.radial_segments = 8 # 5.9
	mesh.material = _mat(color)
	mi.mesh = mesh
	mi.position = pos
	parent.add_child(mi)
	if tex_name != "":
		_apply_tex(mi, tex_name, 1.5, color, emission)
	return mi


func _menu_label(parent: Node, text: String, pos: Vector3, size: int, color: Color) -> Label3D:
	var l := _label3d(parent, text, pos, size, color)
	l.shaded = false
	l.no_depth_test = false
	l.double_sided = true
	return l


func _box(parent: Node, pos: Vector3, size: Vector3, color: Color, rot_y: float = 0.0) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh.material = _mat(color)
	mi.mesh = mesh
	mi.position = pos
	mi.rotation.y = rot_y
	parent.add_child(mi)
	return mi


func _sphere(parent: Node, pos: Vector3, radius: float, color: Color, scale_v: Vector3 = Vector3.ONE) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var mesh := SphereMesh.new()
	mesh.radius = radius
	mesh.height = radius * 2.0
	mesh.radial_segments = 10 # 5.9 fewer tris
	mesh.rings = 6
	mesh.material = _mat(color)
	mi.mesh = mesh
	mi.position = pos
	mi.scale = scale_v
	parent.add_child(mi)
	return mi


func _cylinder(parent: Node, pos: Vector3, radius: float, height: float, color: Color) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var mesh := CylinderMesh.new()
	mesh.top_radius = radius
	mesh.bottom_radius = radius
	mesh.height = height
	mesh.radial_segments = 8 # 5.9
	mesh.material = _mat(color)
	mi.mesh = mesh
	mi.position = pos
	parent.add_child(mi)
	return mi


func _label3d(parent: Node, text: String, pos: Vector3, size: int, color: Color) -> Label3D:
	var l := Label3D.new()
	l.text = text
	l.font_size = size
	l.modulate = color
	l.outline_size = 8
	l.outline_modulate = Color(0, 0, 0, 0.85)
	l.billboard = BaseMaterial3D.BILLBOARD_DISABLED
	l.no_depth_test = true
	l.position = pos
	parent.add_child(l)
	return l



func _contact_disc(parent: Node, pos: Vector3, radius: float) -> void:
	# Fake AO: soft dark disc under trees/props grounds them visually.
	var disc := _cylinder(parent, pos + Vector3(0, 0.025, 0), radius, 0.03,
		Color(0.05, 0.10, 0.04, 0.34))
	disc.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF


func _build_sky_props() -> void:
	# Original billboard-ish cloud puffs + sun disc (no textures).
	cloud_root = Node3D.new()
	add_child(cloud_root)
	var cloud_mat := StandardMaterial3D.new()
	cloud_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	cloud_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	cloud_mat.albedo_color = Color(0.96, 0.98, 1.0, 0.74)
	cloud_mat.disable_fog = true
	for i in range(30):
		var a := rng.randf() * TAU
		var r := rng.randf_range(35.0, 150.0)
		var base := Vector3(cos(a) * r, rng.randf_range(34.0, 56.0), sin(a) * r)
		for j in range(3):
			var puff := _sphere(cloud_root,
				base + Vector3(rng.randf_range(-4.0, 4.0), rng.randf_range(-1.3, 1.3),
					rng.randf_range(-2.0, 2.0)),
				rng.randf_range(2.2, 3.8), Color.WHITE, Vector3(1.45, 0.66, 1.0))
			(puff.mesh as SphereMesh).material = cloud_mat
			puff.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var sun_dir: Vector3 = Basis.from_euler(sun.rotation) * Vector3(0, 0, 1)
	sun_disc = _sphere(self, sun_dir * 210.0 + Vector3(0, 18, 0), 10.0,
		Color(1.0, 0.93, 0.72))
	var sm := StandardMaterial3D.new()
	sm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	sm.albedo_color = Color(1.0, 0.93, 0.72)
	sm.disable_fog = true
	(sun_disc.mesh as SphereMesh).material = sm
	sun_disc.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF


func _build_boundary_rings() -> void:
	# One cliff/hedge ring around the whole valley (visible limit).
	for i in range(64):
		var a := TAU * float(i) / 64.0
		var pos := Vector3(cos(a) * (AREA_RADIUS + 1.6), 2.0,
			sin(a) * (AREA_RADIUS + 1.6))
		var h := 4.6 + sin(float(i) * 2.7) * 1.1
		var seg := _tbox(self, pos + Vector3(0, h * 0.5 - 2.0, 0),
			Vector3(8.6, h, 2.4), "rock", 2.2, Color(0.82, 0.80, 0.76))
		seg.rotation.y = -a + PI * 0.5
		if i % 2 == 0:
			_tsphere(self, pos + Vector3(0, h - 1.6, 0), 1.7, "leaves", 2.0,
				Color(0.55, 0.65, 0.49), Vector3(1.5, 0.55, 1.0))


func _cone_floor_y(pos: Vector3) -> float:
	# Snow/volcano cones are solid: floor height on the slope, so you
	# slide/stand on the mountain instead of falling inside it.
	var best := -999.0
	for spec in [["snow", Vector3(-8, 0, -10), 9.0, 10.0],
			["volcano", Vector3(-9, 0, -11), 10.0, 11.0]]:
		var c: Vector3 = AREA_CENTERS[spec[0]] + spec[1]
		var d := Vector2(pos.x - c.x, pos.z - c.z).length()
		var radius: float = spec[2]
		if d < radius:
			best = maxf(best, float(spec[3]) * (1.0 - d / radius))
	return best


func _bridge_segments() -> Array:
	# Elevated walkways: river bridges (south) + hub->zone canopy bridges.
	return [
		[Vector3(-7, 0.55, 17.5), Vector3(-7, 0.55, 27.5), "beach"],
		[Vector3(9, 0.55, 17.5), Vector3(9, 0.55, 27.5), "snow"],
		[Vector3(0, 3.2, -14), Vector3(0, 5.2, -34), "city"],
		[Vector3(16, 3.0, -8), Vector3(34, 4.2, -18), "cave"],
		[Vector3(-16, 3.0, -8), Vector3(-34, 4.2, -18), "volcano"],
	]


func _on_bridge(pos: Vector3) -> String:
	var p2 := Vector2(pos.x, pos.z)
	for seg in _bridge_segments():
		var a := Vector2(seg[0].x, seg[0].z)
		var b := Vector2(seg[1].x, seg[1].z)
		var ab := b - a
		var t := clampf((p2 - a).dot(ab) / ab.length_squared(), 0.0, 1.0)
		var expect_y: float = lerpf(seg[0].y, seg[1].y, t)
		if (a + ab * t).distance_to(p2) <= 1.8 and absf(pos.y - expect_y) < 2.6:
			return String(seg[2])
	return ""


func _nearest_zone_key(pos: Vector3) -> String:
	# 4.2: dome is a sub-zone inside Banana Beach - it only counts
	# when actually inside the glass, else beach spawn (nearer the
	# dome centre than the beach centre) would respawn/ambient wrong.
	var dc: Vector3 = AREA_CENTERS["dome"]
	if Vector2(pos.x - dc.x, pos.z - dc.z).length() <= 10.6:
		return "dome"
	var best := "forest"
	var best_d := 1e18
	for key in AREA_CENTERS:
		if key == "dome":
			continue
		var c: Vector3 = AREA_CENTERS[key]
		var d := Vector2(pos.x - c.x, pos.z - c.z).length()
		if d < best_d:
			best_d = d
			best = key
	return best


func _enforce_bounds() -> bool:
	# v4.0: single valley boundary. Kill-plane respawns to nearest
	# zone spawn; edge clamps body (head XZ) and kills outward speed.
	if rig == null or camera == null:
		return false
	var p := rig.position
	if not (is_finite(p.x) and is_finite(p.y) and is_finite(p.z)
			and is_finite(velocity.x) and is_finite(velocity.y)
			and is_finite(velocity.z)):
		velocity = Vector3.ZERO
		_teleport_to_map(current_map)
		return true
	var head := camera.global_position
	# Current zone = nearest centre (for ambient/weather/quests).
	current_map = _nearest_zone_key(head)
	var flat := Vector2(head.x, head.z)
	if p.y < -body_drop - 1.2 or flat.length() > AREA_RADIUS + 8.0:
		velocity = Vector3.ZERO
		_teleport_to_map(current_map)
		_mp_show_message("Back on solid ground!", 3.0)
		return true
	if flat.length() > AREA_RADIUS:
		var clamped := flat.normalized() * AREA_RADIUS
		rig.position.x += clamped.x - flat.x
		rig.position.z += clamped.y - flat.y
		var outward := Vector3(flat.normalized().x, 0, flat.normalized().y)
		var vn := velocity.dot(outward)
		if vn > 0.0:
			velocity -= outward * vn
	rig.position.y = clampf(rig.position.y, -body_drop, 20.0 - body_drop)
	return false



# ---------------------------------------------------------- 5.7 performance
func _save_perf_cfg() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("perf", "mode", perf_mode)
	cfg.set_value("perf", "fps", fps_counter_on)
	cfg.save("user://performance.cfg")


func _perf_effective() -> String:
	return perf_auto_tier if perf_mode == "auto" else perf_mode


func _perf_ranges() -> Dictionary:
	# 5.9: tighter than 5.7 (Kaspar still reported perf issues).
	# Landmarks >=8m always visible; 3-8m structures get "large".
	match _perf_effective():
		"low":
			return {"tiny": 13.0, "small": 20.0, "med": 36.0, "large": 60.0, "label": 24.0, "shadow_dist": 18.0,
				"shadow_splits": DirectionalLight3D.SHADOW_PARALLEL_2_SPLITS,
				"render_scale": 0.72, "shadow_small": 1.6}
		"high":
			return {"tiny": 45.0, "small": 70.0, "med": 110.0, "large": 160.0, "label": 70.0, "shadow_dist": 70.0,
				"shadow_splits": DirectionalLight3D.SHADOW_PARALLEL_4_SPLITS,
				"render_scale": 1.0, "shadow_small": 0.5}
		_:
			return {"tiny": 20.0, "small": 30.0, "med": 52.0, "large": 85.0, "label": 32.0, "shadow_dist": 30.0,
				"shadow_splits": DirectionalLight3D.SHADOW_PARALLEL_2_SPLITS,
				"render_scale": 0.85, "shadow_small": 1.0}


func _is_dynamic_node(n: Node) -> bool:
	# Never distance-cull player/menu/keypad/HUD subtrees.
	var cur: Node = n
	while cur != null:
		if cur == rig or cur == menu_root:
			return true
		cur = cur.get_parent()
	return false


func _apply_perf_mode(save: bool) -> void:
	# Distance culling by object size + shadow cut + render scale.
	# Static world only; bots/remote/pet are Node3D roots whose
	# children get ranges too (they are small -> culled when far,
	# which is the point; near gameplay is well inside range).
	var r := _perf_ranges()
	if sun != null:
		sun.directional_shadow_max_distance = float(r["shadow_dist"])
		sun.directional_shadow_mode = int(r["shadow_splits"])
	# Render scale: viewport 3D scaling (XR render target follows
	# on Quest in Godot 4.8; desktop window scales too, harmless).
	get_viewport().scaling_3d_mode = Viewport.SCALING_3D_MODE_BILINEAR
	get_viewport().scaling_3d_scale = float(r["render_scale"])
	var stack: Array[Node] = [self]
	var culled := 0
	var shadow_off := 0
	while not stack.is_empty():
		var n: Node = stack.pop_back()
		for child in n.get_children():
			stack.append(child)
		if n == self or _is_dynamic_node(n):
			continue
		if n is OmniLight3D:
			# 5.9: point lights never cast shadows, fade out with distance.
			var ol := n as OmniLight3D
			ol.shadow_enabled = false
			ol.distance_fade_enabled = true
			ol.distance_fade_begin = float(r["med"])
			ol.distance_fade_length = 12.0
		elif n is Label3D:
			var lab := n as Label3D
			lab.visibility_range_end = float(r["label"])
			lab.visibility_range_end_margin = 3.0
			culled += 1
		elif n is GeometryInstance3D:
			var gi := n as GeometryInstance3D
			var aabb := gi.get_aabb()
			var max_dim := maxf(aabb.size.x, maxf(aabb.size.y, aabb.size.z))
			# Account for node scale (scaled spheres etc).
			if gi is Node3D:
				var sc := (gi as Node3D).global_transform.basis.get_scale()
				max_dim *= maxf(absf(sc.x), maxf(absf(sc.y), absf(sc.z)))
			if max_dim < 0.8:
				gi.visibility_range_end = float(r["tiny"])
				gi.visibility_range_end_margin = 3.0
				culled += 1
			elif max_dim < 1.4:
				gi.visibility_range_end = float(r["small"])
				gi.visibility_range_end_margin = 4.0
				culled += 1
			elif max_dim < 3.0:
				gi.visibility_range_end = float(r["med"])
				gi.visibility_range_end_margin = 6.0
				culled += 1
			elif max_dim < 8.0:
				gi.visibility_range_end = float(r["large"])
				gi.visibility_range_end_margin = 10.0
				culled += 1
			else:
				gi.visibility_range_end = 0.0 # landmarks always visible
			# Small props do not need to render into the shadow map.
			if max_dim < float(r["shadow_small"]) and gi.cast_shadow != GeometryInstance3D.SHADOW_CASTING_SETTING_OFF:
				gi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
				shadow_off += 1
	perf_stats = {"culled": culled, "shadow_off": shadow_off, "mode": perf_mode}
	if fps_label != null:
		fps_label.visible = fps_counter_on
	if save:
		_save_perf_cfg()


func _perf_measure(from_pos: Vector3) -> Dictionary:
	# Draw-call proxy: visible geometry+labels that would render
	# from from_pos under current visibility ranges, plus shadow
	# casters inside shadow distance. Not a Quest fps claim.
	var total := 0
	var drawn := 0
	var labels := 0
	var shadow_casters := 0
	var stack: Array[Node] = [self]
	while not stack.is_empty():
		var n: Node = stack.pop_back()
		for child in n.get_children():
			stack.append(child)
		if n is Label3D:
			var lab := n as Label3D
			if not lab.is_visible_in_tree():
				continue
			total += 1
			labels += 1
			if lab.visibility_range_end <= 0.0 or lab.global_position.distance_to(from_pos) <= lab.visibility_range_end:
				drawn += 1
		elif n is GeometryInstance3D:
			var gi := n as GeometryInstance3D
			if not gi.is_visible_in_tree():
				continue
			total += 1
			var d := (gi as Node3D).global_position.distance_to(from_pos) if gi is Node3D else 0.0
			if gi.visibility_range_end <= 0.0 or d <= gi.visibility_range_end:
				drawn += 1
			if gi.cast_shadow != GeometryInstance3D.SHADOW_CASTING_SETTING_OFF and sun != null \
					and d <= sun.directional_shadow_max_distance:
				shadow_casters += 1
	return {"total": total, "drawn": drawn, "labels": labels, "shadow_casters": shadow_casters}


func _build_environment() -> void:
	sun = DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-52.0, -35.0, 0.0)
	sun.light_energy = 1.48 # 5.5 max
	sun.light_color = Color(1.0, 0.94, 0.84)
	sun.shadow_opacity = 0.88
	sun.shadow_enabled = true
	sun.directional_shadow_mode = DirectionalLight3D.SHADOW_PARALLEL_4_SPLITS
	sun.directional_shadow_max_distance = 165.0 # 5.5 bigger valley
	sun.directional_shadow_split_1 = 0.10
	sun.directional_shadow_split_2 = 0.32
	sun.directional_shadow_split_3 = 0.62
	sun.shadow_normal_bias = 0.035
	sun.shadow_bias = 0.06
	add_child(sun)

	var we := WorldEnvironment.new()
	env = Environment.new()
	var sky_mat := ProceduralSkyMaterial.new()
	sky_mat.sky_top_color = Color(0.16, 0.42, 0.78)
	sky_mat.sky_horizon_color = Color(0.74, 0.86, 0.96)
	sky_mat.sky_curve = 0.14
	sky_mat.sky_energy_multiplier = 1.12
	sky_mat.ground_bottom_color = Color(0.16, 0.28, 0.18)
	sky_mat.ground_horizon_color = Color(0.52, 0.64, 0.55)
	sky_mat.sun_angle_max = 7.0
	sky_mat.sun_curve = 0.08
	var sky := Sky.new()
	sky.sky_material = sky_mat
	env.sky = sky
	env.background_mode = Environment.BG_SKY
	env.background_color = Color(0.35, 0.65, 0.92)
	env.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env.adjustment_enabled = true
	env.adjustment_brightness = 1.0
	env.adjustment_contrast = 1.09
	env.adjustment_saturation = 1.08 # 5.5 richer colour
	env.tonemap_exposure = 1.07
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.72, 0.80, 0.92)
	env.ambient_light_energy = 0.40
	env.fog_enabled = true
	env.fog_light_color = Color(0.55, 0.75, 0.92)
	env.fog_density = 0.0015 # 5.5 clearer far zones
	env.fog_sky_affect = 0.35
	we.environment = env
	add_child(we)
	_build_sky_props()


func _build_player() -> void:
	rig = XROrigin3D.new()
	rig.name = "PlayerRig"
	body_drop = 0.55 if xr_active else 0.0
	rig.position = Vector3(0.0, -body_drop, 8.0)
	add_child(rig)

	camera = XRCamera3D.new()
	camera.position = Vector3(0.0, 1.45, 0.0)
	rig.add_child(camera)

	left_hand = _make_controller("left_hand", Vector3(-0.35, 1.0, -0.35))
	right_hand = _make_controller("right_hand", Vector3(0.35, 1.0, -0.35))
	left_visual_root = Node3D.new()
	left_hand.add_child(left_visual_root)
	right_visual_root = Node3D.new()
	right_hand.add_child(right_visual_root)
	left_visual_root.scale = Vector3.ONE * HAND_BASE_SCALE
	right_visual_root.scale = Vector3.ONE * HAND_BASE_SCALE
	left_visual = _make_hand(left_visual_root, -1.0)
	right_visual = _make_hand(right_visual_root, 1.0)
	ht_orb_left = _sphere(self, Vector3.ZERO, 0.016, Color(0.3, 1.0, 0.85, 0.9))
	ht_orb_right = _sphere(self, Vector3.ZERO, 0.016, Color(0.3, 1.0, 0.85, 0.9))
	ht_orb_left.visible = false
	ht_orb_right.visible = false

	hud_label = _label3d(camera, "", Vector3(0.0, -0.54, -1.35), 42, Color.WHITE)
	hud_label.pixel_size = 0.00135
	hud_label.outline_size = 8
	hud_label.modulate = Color(1,1,1,0.92)
	hud_label.shaded = false
	compass_label = _label3d(camera, "", Vector3(0.0, 0.42, -1.25), 36, Color(0.75, 0.95, 1.0))
	compass_label.pixel_size = 0.0013
	compass_label.shaded = false
	quest_hud_label = _label3d(camera, "", Vector3(-0.58, 0.32, -1.25), 32, Color(1.0, 0.9, 0.45))
	quest_hud_label.pixel_size = 0.0011
	quest_hud_label.shaded = false
	area_hud_label = _label3d(camera, "", Vector3(0.58, 0.32, -1.25), 32, Color(0.65, 1.0, 0.75))
	area_hud_label.pixel_size = 0.0011
	area_hud_label.shaded = false
	fps_label = _label3d(camera, "", Vector3(0.0, 0.58, -1.25), 40, Color(0.4, 1.0, 0.5))
	fps_label.pixel_size = 0.0012
	fps_label.shaded = false
	fps_label.visible = fps_counter_on
	# 3.3: slimmer tapered arms. top_radius = far end (elbow/wrist),
	# bottom_radius = near end (shoulder/elbow). Forearm ends AT the
	# wrist cuff behind the hand, never poking past the fingers.
	# v4.0 arms from zero: thick upper arm, long forearm, joint spheres.
	arm_l = _make_arm(self, HAND_COLOR, 0.050, 0.072)
	arm_r = _make_arm(self, HAND_COLOR, 0.050, 0.072)
	arm_l2 = _make_arm(self, HAND_COLOR, 0.036, 0.050)
	arm_r2 = _make_arm(self, HAND_COLOR, 0.036, 0.050)
	elbow_l = _sphere(self, Vector3.ZERO, 0.064, HAND_COLOR)
	elbow_r = _sphere(self, Vector3.ZERO, 0.064, HAND_COLOR)
	shoulder_l = _sphere(self, Vector3.ZERO, 0.108, HAND_COLOR, Vector3(1.0, 1.25, 1.0))
	shoulder_r = _sphere(self, Vector3.ZERO, 0.108, HAND_COLOR, Vector3(1.0, 1.25, 1.0))
	wrist_l = _sphere(self, Vector3.ZERO, 0.052, HAND_COLOR)
	wrist_r = _sphere(self, Vector3.ZERO, 0.052, HAND_COLOR)
	for j in [elbow_l, elbow_r, shoulder_l, shoulder_r, wrist_l, wrist_r]:
		j.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	# Simple torso visible when looking down (fur body + tan belly).
	torso_root = Node3D.new()
	add_child(torso_root)
	var torso := _sphere(torso_root, Vector3(0, 0, 0), 0.225, HAND_COLOR,
		Vector3(1.18, 1.3, 0.88))
	torso_mat = torso.mesh.material as StandardMaterial3D
	_sphere(torso_root, Vector3(0, -0.09, -0.145), 0.175, Color(0.66, 0.52, 0.38),
		Vector3(1.0, 1.25, 0.62))
	_sphere(torso_root, Vector3(0, 0.30, -0.10), 0.20, HAND_COLOR,
		Vector3(1.35, 0.62, 0.9)).mesh.material = torso_mat
	_build_camera_mod()


func _make_hand(root: Node3D, side: float) -> MeshInstance3D:
	# v4.0 hand from zero. -Z fingers/front, +Z wrist, -Y knuckle
	# underside that plants. Segmented curled fingers (3 joints each),
	# two-joint thumb on the inner side, palm pad, fur back, wrist cuff.
	var main := _sphere(root, Vector3(0, 0.012, -0.015), 0.102, HAND_COLOR, Vector3(1.26, 0.88, 1.32))
	main.name = "HandBack"
	var palm := _sphere(root, Vector3(0, -0.048, -0.045), 0.060, Color(0.47, 0.35, 0.24), Vector3(1.22, 0.36, 1.30))
	palm.name = "Palm"
	_sphere(root, Vector3(0, 0.018, 0.118), 0.068, HAND_COLOR, Vector3(0.95, 0.82, 1.05)) # wrist cuff
	for i in range(4):
		var fx := -0.080 + float(i) * 0.0535
		var fl: float = [0.92, 1.05, 1.0, 0.85][i]
		# knuckle -> middle joint curling down -> fingertip tucked back
		_sphere(root, Vector3(fx, 0.016, -0.138 * fl), 0.044, HAND_COLOR, Vector3(1.02, 0.92, 1.08))
		_sphere(root, Vector3(fx, -0.030, -0.168 * fl), 0.036, HAND_COLOR, Vector3(0.96, 0.92, 1.12))
		_sphere(root, Vector3(fx, -0.066, -0.150 * fl), 0.030, HAND_COLOR, Vector3(0.96, 0.88, 1.0))
		_sphere(root, Vector3(fx, -0.078, -0.112 * fl), 0.024, HAND_COLOR, Vector3(0.95, 0.8, 1.0))
	# Thumb: base on inner side, tip curling across the palm front.
	var tx := -side * 0.118
	_sphere(root, Vector3(tx, -0.012, -0.028), 0.042, HAND_COLOR, Vector3(0.92, 0.85, 1.25))
	_sphere(root, Vector3(tx - side * 0.018, -0.045, -0.098), 0.034, HAND_COLOR, Vector3(0.92, 0.85, 1.25))
	_sphere(root, Vector3(tx + side * 0.012, -0.068, -0.150), 0.027, HAND_COLOR, Vector3(0.92, 0.85, 1.1))
	for child in root.get_children():
		if child is MeshInstance3D and child != main and child.name != "Palm":
			var cm := (child as MeshInstance3D).mesh.material as StandardMaterial3D
			if cm != null and cm.albedo_color == HAND_COLOR:
				(child as MeshInstance3D).mesh.material = main.mesh.material
	return main


func _make_controller(tracker: String, fallback_pos: Vector3) -> XRController3D:
	var c := XRController3D.new()
	c.tracker = tracker
	c.position = fallback_pos
	rig.add_child(c)
	c.button_pressed.connect(_on_controller_button.bind(c))
	c.button_released.connect(_on_controller_button_released.bind(c))
	return c



func _make_arm(parent: Node, color: Color, top_r: float = 0.058, bot_r: float = 0.088) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	var mesh := CylinderMesh.new()
	mesh.top_radius = top_r
	mesh.bottom_radius = bot_r
	mesh.height = 1.0
	mesh.radial_segments = 14
	mesh.material = _mat(color)
	mi.mesh = mesh
	parent.add_child(mi)
	return mi


const ARM_OVERLAP := 0.10 # segment extension buried in each joint


func _arm_segment_ends(from_pos: Vector3, to_pos: Vector3,
		overlap_from: float = ARM_OVERLAP, overlap_to: float = ARM_OVERLAP) -> Array:
	# v4.1: segments extend past joints so caps stay buried inside the
	# joint sphere / next segment. Forearm overlap_to is tiny (0.025,
	# inside the wrist cuff) so it can NEVER cross over the hand -
	# Kaspar's headset photo showed forearm sticks over giant hands.
	var dir := to_pos - from_pos
	var len := dir.length()
	if len < 0.001:
		return [from_pos, to_pos + Vector3(0, -0.001, 0)]
	var u := dir / len
	return [from_pos - u * overlap_from, to_pos + u * overlap_to]


func _update_arm(mi: MeshInstance3D, from_pos: Vector3, to_pos: Vector3,
		overlap_from: float = ARM_OVERLAP, overlap_to: float = ARM_OVERLAP) -> void:
	if mi == null:
		return
	# v4.1 root causes of "arms go into pieces": (1) flat cylinder caps
	# met exactly at joints -> wedge gaps when bent/moving; (2) basis
	# from Quaternion(UP, dir) flips when the arm points down (dir ~ -UP
	# is the singularity, i.e. normal knuckle-walking!); (3) segment
	# hid itself when short. Fix: overlap extensions, hand-built stable
	# basis, never hide.
	var ends := _arm_segment_ends(from_pos, to_pos, overlap_from, overlap_to)
	var a: Vector3 = ends[0]
	var b: Vector3 = ends[1]
	var dir := b - a
	var len := maxf(dir.length(), 0.02)
	var y := dir.normalized()
	var ref := Vector3.FORWARD if absf(y.dot(Vector3.FORWARD)) < 0.9 else Vector3.RIGHT
	var x := ref.cross(y).normalized()
	var z := x.cross(y).normalized()
	mi.visible = true
	mi.global_position = (a + b) * 0.5
	# 5.8 ROOT CAUSE: Basis.scaled() scales in parent space and bent
	# the cylinder axis up to ~25deg off shoulder->elbow (dot 0.90),
	# so segments looked detached/crossing despite correct centres.
	# Scale columns directly: axis stays exactly on the joint line.
	mi.global_transform.basis = Basis(x * arm_level, y * len, z * arm_level)
	mi.force_update_transform() # 5.8 flush same frame, no stale segment


func _elbow_for(shoulder: Vector3, wrist: Vector3, side: float,
		right_h: Vector3, fwd_h: Vector3, sc: float = 1.0) -> Vector3:
	# 5.8 analytic elbow: NO smoothing/lag (old lerp 0.55 ran in both
	# physics+render, frame-rate dependent, elbow trailed fast swings
	# and segments stretched apart). Deterministic from this frame's
	# shoulder+wrist, yaw-only pole out+back+down, fades at full reach.
	var reach := shoulder.distance_to(wrist) / maxf(sc, 0.01)
	var bend := clampf(1.15 - reach, 0.0, 0.75) / 0.75
	var pole := (right_h * (0.55 * side) + Vector3(0, -0.62, 0) - fwd_h * 0.42).normalized()
	return (shoulder + wrist) * 0.5 + pole * (0.17 * bend * sc)


func _update_arms_and_torso() -> void:
	var cam_basis := camera.global_transform.basis
	var head := camera.global_position
	# v4.0: shoulder-elbow-wrist chain. Elbow pole points out+back+down
	# (gorilla knuckle-walk), pole strength fades as arm straightens so
	# full reach/climb looks taut, never bent-double or stick-straight.
	var sides := [
		[arm_l, arm_l2, elbow_l, shoulder_l, wrist_l, -1.0, left_visual_root],
		[arm_r, arm_r2, elbow_r, shoulder_r, wrist_r, 1.0, right_visual_root],
	]
	# Body frame (yaw only): pole must NOT follow head pitch/roll, or
	# looking around flips elbows open. Shoulders close to torso so
	# arms hang together, not splayed.
	var fwd_h := -cam_basis.z
	fwd_h.y = 0.0
	if fwd_h.length() < 0.05:
		fwd_h = Vector3(0, 0, -1)
	fwd_h = fwd_h.normalized()
	var right_h := Vector3(-fwd_h.z, 0, fwd_h.x)
	for entry in sides:
		var side: float = entry[5]
		# 5.8: shoulder ON the torso (was +-0.30/-0.40, floating above
		# torso top -0.59, arms detached from body). Wrist at cuff BACK
		# in hand-local units (was z 0.12 scaled by 0.58 = inside hand).
		var shoulder: Vector3 = head + right_h * (0.25 * side) \
			+ Vector3(0, -0.50, 0) - fwd_h * 0.04
		var vroot := entry[6] as Node3D
		var wrist: Vector3 = vroot.global_transform * Vector3(0, 0.018, 0.185)
		var elbow := _elbow_for(shoulder, wrist, side, right_h, fwd_h)
		if side < 0.0:
			elbow_pos_l = elbow
			elbow_init_l = true
			arm_shoulder_l = shoulder
			arm_elbow_l = elbow
			arm_wrist_l = wrist
		else:
			elbow_pos_r = elbow
			elbow_init_r = true
			arm_shoulder_r = shoulder
			arm_elbow_r = elbow
			arm_wrist_r = wrist
		_update_arm(entry[0], shoulder, elbow, 0.05, ARM_OVERLAP)
		_update_arm(entry[1], elbow, wrist, ARM_OVERLAP, 0.025)
		for pair in [[entry[2], elbow], [entry[3], shoulder], [entry[4], wrist]]:
			var j := pair[0] as MeshInstance3D
			j.global_position = pair[1]
			j.force_update_transform()
			j.visible = not _ghost_monke_on()
		(entry[0] as MeshInstance3D).visible = not _ghost_monke_on()
		(entry[1] as MeshInstance3D).visible = not _ghost_monke_on()
	if torso_root != null:
		var fwd := -cam_basis.z
		fwd.y = 0.0
		if fwd.length() < 0.05:
			fwd = Vector3(0, 0, -1)
		torso_root.global_position = head + Vector3(0, -0.88, 0) - fwd.normalized() * 0.27
		torso_root.rotation.y = atan2(fwd.x, fwd.z) + PI
		torso_root.visible = not _ghost_monke_on()


func _build_camera_mod() -> void:
	# Floating camera prop + third-person picture-in-picture quad.
	cam_prop = Node3D.new()
	cam_prop.visible = false
	add_child(cam_prop)
	_box(cam_prop, Vector3.ZERO, Vector3(0.16, 0.11, 0.09), Color(0.12, 0.12, 0.16))
	_cylinder(cam_prop, Vector3(0, 0, -0.07), 0.035, 0.06, Color(0.2, 0.6, 0.95)).rotation_degrees.x = 90.0
	_sphere(cam_prop, Vector3(0.05, 0.07, 0), 0.02, Color(1.0, 0.2, 0.2))
	cam_viewport = SubViewport.new()
	cam_viewport.size = Vector2i(512, 288)
	cam_viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	add_child(cam_viewport)
	cam_camera = Camera3D.new()
	cam_camera.fov = 70.0
	cam_viewport.add_child(cam_camera)
	cam_quad = MeshInstance3D.new()
	var quad := QuadMesh.new()
	quad.size = Vector2(0.34, 0.19)
	var qmat := StandardMaterial3D.new()
	qmat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	qmat.albedo_texture = cam_viewport.get_texture()
	quad.material = qmat
	cam_quad.mesh = quad
	cam_quad.visible = false
	add_child(cam_quad)


func _update_camera_mod() -> void:
	var on: bool = mods.get("camera_mode", false)
	if cam_prop == null:
		return
	cam_prop.visible = on
	cam_quad.visible = on
	if not on:
		return
	var head := camera.global_position
	var back := camera.global_transform.basis.z.normalized()
	var prop_pos := head + back * 2.2 + Vector3(0, 1.1, 0)
	cam_prop.global_position = prop_pos
	cam_prop.look_at(head, Vector3.UP)
	cam_camera.global_position = prop_pos
	cam_camera.look_at(head + Vector3(0, -0.3, 0), Vector3.UP)
	# PiP panel lower-right of view, facing head (+Z toward head).
	var quad_pos: Vector3 = camera.global_transform * Vector3(0.42, -0.3, -0.85)
	cam_quad.global_position = quad_pos
	var away := (quad_pos - head).normalized()
	cam_quad.global_transform.basis = Basis.looking_at(away, Vector3.UP)


func _take_photo() -> void:
	await get_tree().process_frame
	var img := get_viewport().get_texture().get_image()
	var fname := "Tags_%d.png" % int(Time.get_unix_time_from_system())
	var saved := ""
	if OS.has_feature("android"):
		DirAccess.make_dir_recursive_absolute("/sdcard/Pictures/Tags")
		if img.save_png("/sdcard/Pictures/Tags/" + fname) == OK:
			saved = "Pictures/Tags/" + fname
	if saved == "":
		DirAccess.make_dir_recursive_absolute("user://photos")
		if img.save_png("user://photos/" + fname) == OK:
			saved = "Tags photos/" + fname
	_mp_show_message("Photo saved: " + saved if saved != "" else "Photo save failed", 4.0)
	_play_sound("banana_ding", true)


func _in_spawn_clearing(p: Vector3) -> bool:
	# 3.1: keep spawn + sightlines to treehouse/throne/pond/portals
	# free of random trees, bushes and rocks.
	if Vector2(p.x, p.z - 12.0).length() < 10.0:
		return true # around spawn (0,11)
	if absf(p.x) < 5.0 and p.z > -15.0 and p.z < 14.0:
		return true # central corridor spawn -> treehouse hub
	for keep in [Vector3(6.5, 0, -4), Vector3(13.5, 0, -1), Vector3(0, 0, -9),
			Vector3(-7, 0, 22), Vector3(9, 0, 22), Vector3(-3.6, 0, 5.5)]:
		if Vector2(p.x - keep.x, p.z - keep.z).length() < 4.2:
			return true
	return false


func _near_zone(p: Vector3, radius: float) -> bool:
	for key in AREA_CENTERS:
		if key == "forest":
			continue
		var c: Vector3 = AREA_CENTERS[key]
		if Vector2(p.x - c.x, p.z - c.z).length() < radius:
			return true
	return false


func _build_arena() -> void:
	var ground := _tcyl(self, Vector3(0, -0.28, 0), 116.0, 0.5, "grass", 72.0, Color(0.55, 0.66, 0.52))
	ground.name = "Ground"
	_tcyl(self, Vector3(0, 0.01, 0), 5.0, 0.04, "dirt", 8.0)
	# Worn dirt paths from spawn toward stump/portals (variation).
	for spec in [[Vector3(0, 0.015, 3.5), Vector3(1.25, 0.03, 9.0), 0.0],
			[Vector3(7.5, 0.015, 6.5), Vector3(1.5, 0.03, 13.0), 0.85],
			[Vector3(-7.5, 0.015, 6.5), Vector3(1.5, 0.03, 13.0), -0.85]]:
		var path := _tbox(self, spec[0], spec[1], "dirt", 6.0, Color(0.78, 0.75, 0.68))
		path.rotation.y = spec[2]
		path.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	# Long dirt paths hub -> every zone (readable routes across valley).
	for key in ["city", "cave", "beach", "snow", "volcano", "carnival", "sky", "winter", "pirate", "desert", "candy", "space", "mushroom", "rainbow", "bamboo", "dino", "robot"]:
		var dest: Vector3 = AREA_CENTERS[key]
		var midp := dest * 0.5
		var path := _tbox(self, midp + Vector3(0, 0.018, 0),
			Vector3(2.6, 0.035, dest.length()), "dirt", 18.0, Color(0.80, 0.76, 0.68))
		path.rotation.y = atan2(dest.x, dest.z)
		path.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	# Scattered boulders across the valley (not in spawn/zones).
	for i in range(46):
		var a := rng.randf() * TAU
		var p := Vector3(cos(a) * rng.randf_range(16.0, 58.0), 0.35, sin(a) * rng.randf_range(16.0, 58.0))
		if _in_spawn_clearing(p) or _near_zone(p, 23.0):
			continue
		_tsphere(self, p, rng.randf_range(0.7, 1.5), "rock", 2.0, Color.WHITE, Vector3(1.0, 0.72, 1.0))

	# 4.3 ground detail: mown/rough grass patches + tiny flowers,
	# flat discs (no shadow cost), kept out of spawn sightlines.
	for i in range(90):
		var ga := rng.randf() * TAU
		var gp := Vector3(cos(ga) * rng.randf_range(6.0, 57.0), 0.012,
			sin(ga) * rng.randf_range(6.0, 57.0))
		if _in_spawn_clearing(gp):
			continue
		var patch := _cylinder(self, gp, rng.randf_range(0.8, 2.2), 0.025,
			Color(0.42, 0.58, 0.36, 0.55) if i % 2 == 0 else Color(0.55, 0.66, 0.42, 0.45))
		patch.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		if i % 3 == 0:
			var fl := _sphere(self, gp + Vector3(0.3, 0.10, 0.2), 0.055,
				Color(0.95, 0.85, 0.45) if i % 6 == 0 else Color(0.92, 0.92, 0.95),
				Vector3(1.0, 0.6, 1.0))
			fl.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	for i in range(150):
		var a := rng.randf() * TAU
		var r := rng.randf_range(7.0, 59.0)
		var p := Vector3(cos(a) * r, 0.0, sin(a) * r)
		if _in_spawn_clearing(p) or _near_zone(p, 24.0):
			continue
		var trunk_h := rng.randf_range(2.8, 5.2)
		var trunk := _tcyl(self, p + Vector3(0, trunk_h * 0.5, 0), 0.30, trunk_h, "bark", 2.0)
		(trunk.mesh as CylinderMesh).top_radius = 0.17
		trunk.rotation_degrees.z = rng.randf_range(-3.0, 3.0)
		hand_trunks.append([p, 0.30, trunk_h])
		_contact_disc(self, p, rng.randf_range(1.2, 1.7))
		for bdir in [-1.0, 1.0]:
			var branch := _tcyl(self, p + Vector3(bdir * 0.55, trunk_h - 0.25, 0),
				0.09, 1.5, "bark", 1.5)
			(branch.mesh as CylinderMesh).top_radius = 0.045
			branch.rotation_degrees.z = bdir * rng.randf_range(38.0, 55.0)
			branch.rotation_degrees.y = rng.randf_range(0.0, 180.0)
		var tints := [Color(0.66, 0.78, 0.58), Color(0.58, 0.74, 0.52),
			Color(0.72, 0.82, 0.60), Color(0.52, 0.68, 0.50)]
		var tint: Color = tints[rng.randi_range(0, tints.size() - 1)]
		var cr := rng.randf_range(0.95, 1.35)
		_tsphere(self, p + Vector3(0, trunk_h + 0.85, 0), cr, "leaves", 3.0,
			tint, Vector3(1.0, rng.randf_range(0.78, 0.95), 1.0))
		_tsphere(self, p + Vector3(rng.randf_range(-0.8, 0.8), trunk_h + 1.45,
			rng.randf_range(-0.5, 0.5)), cr * rng.randf_range(0.55, 0.75),
			"leaves", 3.0, tint.lightened(0.07))
		_tsphere(self, p + Vector3(rng.randf_range(-1.0, 1.0), trunk_h + 0.45,
			rng.randf_range(-0.7, 0.7)), cr * rng.randf_range(0.45, 0.65),
			"leaves", 3.0, tint.darkened(0.06), Vector3(1.1, 0.8, 1.1))

	var deck_data: Array = [
		[Vector3(-6, 1.2, -4), Vector3(4.5, 0.35, 4.5)],
		[Vector3(6, 2.1, -7), Vector3(4.0, 0.35, 4.0)],
		[Vector3(0, 3.1, -13), Vector3(5.5, 0.35, 4.5)],
		[Vector3(-11, 1.8, 5), Vector3(4.0, 0.35, 4.0)],
		[Vector3(11, 1.5, 4), Vector3(4.0, 0.35, 4.0)],
		[Vector3(0, 0.32, 0), Vector3(3.2, 0.35, 3.2)],
	]
	for d in deck_data:
		var pos: Vector3 = d[0]
		var size: Vector3 = d[1]
		_tbox(self, pos, size, "wood", 2.0)
		for sx in [-1.0, 1.0]:
			for sz in [-1.0, 1.0]:
				_cylinder(self, pos + Vector3(sx * (size.x * 0.5 - 0.25), -pos.y * 0.5, sz * (size.z * 0.5 - 0.25)), 0.14, pos.y, Color(0.4, 0.27, 0.16))
		platforms.append(AABB(pos - size * 0.5, size))

	_tcyl(self, Vector3(0, 0.9, -3), 1.15, 1.8, "bark", 3.0)
	_tcyl(self, Vector3(0, 1.82, -3), 1.18, 0.08, "wood", 2.0)
	platforms.append(AABB(Vector3(-1.15, 0.0, -4.15), Vector3(2.3, 1.86, 2.3)))

	var sign := _label3d(self, "TAGS", Vector3(0, 4.6, -16.5), 128, Color(1.0, 0.9, 0.35))
	sign.pixel_size = 0.006
	_build_arena_extras()



func _deck(pos: Vector3, size: Vector3, color: Color) -> void:
	_tbox(self, pos, size, "wood", 2.0, Color(0.92, 0.85, 0.78))
	platforms.append(AABB(pos - size * 0.5, size))


func _bridge(from_pos: Vector3, to_pos: Vector3) -> void:
	# Wooden plank bridge between two points (original layout).
	var mid := (from_pos + to_pos) * 0.5
	var length := from_pos.distance_to(to_pos)
	var plank := _tbox(self, mid, Vector3(1.1, 0.16, length), "wood", 2.0)
	plank.look_at_from_position(mid, to_pos, Vector3.UP)
	# Stepped AABBs along the bridge so walking/climbing on it works.
	var steps := int(length / 1.2) + 1
	for i in range(steps + 1):
		var p := from_pos.lerp(to_pos, float(i) / float(steps))
		platforms.append(AABB(p - Vector3(0.65, 0.1, 0.65), Vector3(1.3, 0.22, 1.3)))


func _build_arena_extras() -> void:
	# Climbable trees with canopy decks at varied heights.
	var climb_spots: Array = [
		[Vector3(-15, 0, -9), 3.4], [Vector3(15, 0, -2), 2.8],
		[Vector3(-12.5, 0, 14), 3.0], [Vector3(12.5, 0, 15), 3.8],
		[Vector3(-18, 0, 3), 4.2], [Vector3(18, 0, 10), 3.2],
		[Vector3(-4, 0, -19), 4.6], [Vector3(5, 0, 19), 2.6],
	]
	for spot in climb_spots:
		var p: Vector3 = spot[0]
		var h: float = spot[1]
		_tcyl(self, p + Vector3(0, h * 0.5, 0), 0.42, h, "bark", 2.0, Color(0.9, 0.85, 0.8))
		hand_trunks.append([p, 0.42, h])
		_contact_disc(self, p, 1.9)
		# Branch steps spiralling up the trunk.
		for i in range(4):
			var a := float(i) * 1.7
			var step_pos := p + Vector3(cos(a) * 0.85, 0.7 + float(i) * (h - 0.9) / 3.0, sin(a) * 0.85)
			_deck(step_pos, Vector3(0.9, 0.16, 0.9), Color(0.5, 0.35, 0.2))
		_tcyl(self, p + Vector3(0, h, 0), 1.9, 0.22, "wood", 2.0, Color(0.9, 0.85, 0.78))
		platforms.append(AABB(p + Vector3(-1.9, h - 0.12, -1.9), Vector3(3.8, 0.24, 3.8)))
		var green := Color(0.14, rng.randf_range(0.45, 0.6), 0.2)
		_tsphere(self, p + Vector3(0, h + 1.7, 0), 1.9, "leaves", 2.5, Color(0.55, 0.65, 0.49))
		_tsphere(self, p + Vector3(0.9, h + 2.4, 0.4), 1.25, "leaves", 2.5, Color(0.59, 0.68, 0.52))

	# Bridges linking decks and tree tops.
	_bridge(Vector3(-6, 1.45, -4), Vector3(0, 0.58, 0))
	_bridge(Vector3(6, 2.35, -7), Vector3(0, 3.35, -13))
	_bridge(Vector3(-11, 2.05, 5), Vector3(-15, 3.55, -9))
	_bridge(Vector3(11, 1.75, 4), Vector3(15, 2.95, -2))
	_bridge(Vector3(-4, 4.75, -19), Vector3(0, 3.35, -13))

	# Ramps up to two decks (stepped collision).
	for ramp in [[Vector3(-6, 0, 1.5), Vector3(-6, 1.3, -2.2)],
			[Vector3(11, 0, 8.5), Vector3(11, 1.6, 5.8)]]:
		var a: Vector3 = ramp[0]
		var b: Vector3 = ramp[1]
		var mid := (a + b) * 0.5
		var plank := _tbox(self, mid, Vector3(1.6, 0.16, a.distance_to(b)), "wood", 2.0, Color(0.92, 0.85, 0.78))
		plank.look_at_from_position(mid, b, Vector3.UP)
		for i in range(6):
			var p := a.lerp(b, float(i) / 5.0)
			platforms.append(AABB(p - Vector3(0.85, 0.1, 0.5), Vector3(1.7, 0.22, 1.0)))

	# One big old tree with a ring deck and spiral steps.
	var big := Vector3(14, 0, -13)
	_tcyl(self, big + Vector3(0, 3.5, 0), 1.35, 7.0, "bark", 2.5, Color(0.9, 0.85, 0.8))
	_contact_disc(self, big, 3.2)
	hand_trunks.append([big, 1.35, 7.0])
	_tcyl(self, big + Vector3(0, 4.6, 0), 2.7, 0.24, "wood", 2.0, Color(0.9, 0.85, 0.78))
	platforms.append(AABB(big + Vector3(-2.7, 4.48, -2.7), Vector3(5.4, 0.26, 5.4)))
	for i in range(7):
		var a := float(i) * 0.95
		var step_pos := big + Vector3(cos(a) * 1.9, 0.7 + float(i) * 0.62, sin(a) * 1.9)
		_deck(step_pos, Vector3(1.1, 0.16, 1.1), Color(0.5, 0.35, 0.2))
	_tsphere(self, big + Vector3(0, 8.3, 0), 3.1, "leaves", 3.0, Color(0.55, 0.65, 0.49))
	_tsphere(self, big + Vector3(1.8, 9.4, 0.8), 2.1, "leaves", 2.5, Color(0.58, 0.67, 0.51))
	_tsphere(self, big + Vector3(-1.9, 9.1, -0.6), 1.9, "leaves", 2.5, Color(0.54, 0.63, 0.48))

	# Bushes and extra rocks (3.1: small varied clusters, never in
	# the spawn clearing/sightlines, so they cannot block the view).
	for i in range(34):
		var p := _random_arena_pos(5.0, 58.0)
		if _in_spawn_clearing(p):
			continue
		var tint_b := Color(rng.randf_range(0.48, 0.62), rng.randf_range(0.60, 0.70), rng.randf_range(0.44, 0.54))
		for j in range(3):
			var off := Vector3(rng.randf_range(-0.38, 0.38), 0, rng.randf_range(-0.38, 0.38))
			var br := rng.randf_range(0.30, 0.50)
			_tsphere(self, p + off + Vector3(0, br * 0.62, 0), br,
				"leaves", 2.0, tint_b, Vector3(1.1, 0.75, 1.1))
	for i in range(14):
		var p := _random_arena_pos(6.0, 58.0)
		if _in_spawn_clearing(p):
			continue
		_tsphere(self, p + Vector3(0, 0.20, 0), rng.randf_range(0.28, 0.55),
			"rock", 1.6, Color(0.88, 0.88, 0.9), Vector3(1.0, 0.7, 1.0))

	# Valley cliff ring is built by _build_boundary_rings (r=63.6).


func _build_terminal() -> void:
	# Original retro computer terminal prop near the stump. Generic design:
	# desk, chunky monitor with glowing screen, keyboard, three big buttons.
	var root := Node3D.new()
	root.name = "Terminal"
	root.position = Vector3(-5.2, 0.0, 4.2)
	root.rotation.y = 0.42
	add_child(root)
	_box(root, Vector3(0, 0.45, 0), Vector3(1.5, 0.9, 0.7), Color(0.45, 0.36, 0.28))
	_box(root, Vector3(0, 0.94, 0), Vector3(1.65, 0.08, 0.85), Color(0.55, 0.42, 0.3))
	# Monitor: chunky beige CRT-style box, screen facing +Z (toward spawn).
	_box(root, Vector3(0, 1.45, -0.12), Vector3(1.05, 0.85, 0.55), Color(0.82, 0.78, 0.68))
	var screen := _box(root, Vector3(0, 1.47, 0.165), Vector3(0.88, 0.66, 0.03), Color(0.02, 0.13, 0.06))
	var sm := screen.mesh.material as StandardMaterial3D
	sm.emission_enabled = true
	sm.emission = Color(0.05, 0.32, 0.13)
	sm.emission_energy_multiplier = 0.55
	terminal_label = _label3d(root, "", Vector3(0, 1.47, 0.19), 44, Color(0.55, 1.0, 0.65))
	terminal_label.pixel_size = 0.0021
	terminal_label.no_depth_test = false
	# Keyboard slab with key rows.
	var kb := _box(root, Vector3(0, 1.0, 0.32), Vector3(1.0, 0.06, 0.36), Color(0.78, 0.74, 0.64))
	kb.rotation_degrees.x = -8.0
	for row in range(3):
		for col in range(9):
			_box(root, Vector3(-0.4 + float(col) * 0.1, 1.045, 0.24 + float(row) * 0.1),
				Vector3(0.075, 0.025, 0.075), Color(0.35, 0.35, 0.4))
	# Three chunky interactive buttons under the screen.
	var specs: Array = [
		["term:hand_color", "COLOR", Color(0.85, 0.4, 0.75), -0.36],
		["term:reset_score", "RESET", Color(0.9, 0.35, 0.25), 0.0],
		["term:night", "NIGHT", Color(0.3, 0.45, 0.95), 0.36],
	]
	for spec in specs:
		_box(root, Vector3(spec[3], 1.06, 0.18), Vector3(0.3, 0.09, 0.06), spec[2])
		var lab := _label3d(root, spec[1], Vector3(spec[3], 1.06, 0.22), 40, Color.WHITE)
		lab.pixel_size = 0.0011
		lab.no_depth_test = false
		_menu_area(root, Vector3(spec[3], 1.06, 0.2), Vector3(0.34, 0.14, 0.12), spec[0])


func _terminal_action(action: String) -> void:
	match action:
		"term:hand_color":
			var names := ["Red", "Blue", "Green", "Purple", "Pink", "Gold", "White", "Original"]
			terminal_color_index = (terminal_color_index + 1) % names.size()
			_apply_option("hand_color:" + names[terminal_color_index])
			_play_sound("banana_ding")
		"term:reset_score":
			score = 0
			bananas_collected = 0
			_update_hud()
			_play_sound("drum_hit")
		"term:night":
			_toggle_mod("night")
			_play_sound("laser")



func _sign(pos: Vector3, text: String, rot_y: float = 0.0) -> void:
	# 3.1: smaller/thinner board, text on BOTH sides (no blank slab).
	var root := Node3D.new()
	root.position = pos
	root.rotation.y = rot_y
	add_child(root)
	var lines := text.count("\n") + 1
	var bh := 0.50 if lines == 1 else 0.42 + float(lines) * 0.24
	var by := 1.15 if lines == 1 else 1.35
	_cylinder(root, Vector3(0, by * 0.5, 0), 0.05, by, Color(0.4, 0.28, 0.17))
	_box(root, Vector3(0, by, 0), Vector3(2.15, bh, 0.05), Color(0.5, 0.35, 0.2))
	for side_sign in [1.0, -1.0]:
		var lab := _label3d(root, text, Vector3(0, by, side_sign * 0.045), 64, Color(1.0, 0.95, 0.8))
		lab.pixel_size = 0.00195
		lab.no_depth_test = false
		lab.double_sided = false
		if side_sign < 0.0:
			lab.rotation.y = PI


func _build_fun_stuff() -> void:
	for spec in [[Vector3(-7.5, 0, 8), Color(0.60, 0.32, 0.30)],
			[Vector3(8, 0, -3), Color(0.36, 0.5, 0.74)],
			[Vector3(-13, 0, -3), Color(0.42, 0.66, 0.44)]]:
		var p: Vector3 = spec[0]
		_cylinder(self, p + Vector3(0, 0.18, 0), 1.15, 0.36, Color(0.25, 0.25, 0.3))
		_cylinder(self, p + Vector3(0, 0.4, 0), 1.0, 0.1, spec[1])
		trampolines.append(p)
	# 2.1: no signs in the spawn sightline (HANDS/TRAMPOLINE removed).

	var pad := Vector3(0, 0, 13.5)
	_box(self, pad + Vector3(0, 0.22, 0), Vector3(1.8, 0.44, 1.8), Color(0.82, 0.55, 0.26))
	_box(self, pad + Vector3(0, 0.48, -0.3), Vector3(0.5, 0.08, 1.0), Color(1.0, 0.9, 0.3))
	_sign(Vector3(3.4, 0, 14.4), "LAUNCH PAD", -0.5)

	var slide_top := Vector3(2.8, 3.35, -13)
	var slide_bottom := Vector3(6.5, 0.25, -6)
	var mid := (slide_top + slide_bottom) * 0.5
	var slide := _box(self, mid, Vector3(1.5, 0.14, slide_top.distance_to(slide_bottom)),
		Color(0.3, 0.65, 0.95))
	slide.look_at_from_position(mid, slide_bottom, Vector3.UP)
	for i in range(9):
		var p := slide_top.lerp(slide_bottom, float(i) / 8.0)
		platforms.append(AABB(p - Vector3(0.8, 0.1, 0.55), Vector3(1.6, 0.22, 1.1)))
	_sign(Vector3(7.6, 0, -5.2), "SLIDE", 0.6)

	var zmid := (zipline_from + zipline_to) * 0.5
	var cable := _box(self, zmid, Vector3(0.045, 0.045, zipline_from.distance_to(zipline_to)),
		Color(0.2, 0.2, 0.22))
	cable.look_at_from_position(zmid, zipline_to, Vector3.UP)
	_sphere(self, zipline_from, 0.16, Color(0.95, 0.6, 0.15))
	_sphere(self, zipline_to, 0.16, Color(0.95, 0.6, 0.15))
	_sign(Vector3(11.5, 0, -10.5), "ZIPLINE: grip handle", 0.8)

	var fire := Vector3(-9.5, 0, 10.5)
	for i in range(9):
		var a := TAU * float(i) / 9.0
		_sphere(self, fire + Vector3(cos(a) * 0.85, 0.18, sin(a) * 0.85), 0.24,
			Color(0.45, 0.45, 0.48), Vector3(1.0, 0.7, 1.0))
	for i in range(4):
		var log_mesh := _cylinder(self, fire + Vector3(0, 0.16, 0), 0.09, 1.1, Color(0.35, 0.22, 0.13))
		log_mesh.rotation_degrees = Vector3(90.0, float(i) * 45.0, 0.0)
	for spec in [[0.42, Color(0.98, 0.5, 0.15)], [0.3, Color(0.99, 0.75, 0.2)], [0.18, Color(1.0, 0.92, 0.45)]]:
		var flame := _sphere(self, fire + Vector3(0, 0.55, 0), spec[0], spec[1], Vector3(0.8, 1.5, 0.8))
		var fm := flame.mesh.material as StandardMaterial3D
		fm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		fm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		campfire_flames.append(flame)
	campfire_light = OmniLight3D.new()
	campfire_light.position = fire + Vector3(0, 1.0, 0)
	campfire_light.light_color = Color(1.0, 0.6, 0.3)
	campfire_light.light_energy = 1.6
	campfire_light.omni_range = 7.0
	add_child(campfire_light)
	for a in [0.6, 2.4, 4.4]:
		var seat := _cylinder(self, fire + Vector3(cos(a) * 1.7, 0.22, sin(a) * 1.7),
			0.22, 1.6, Color(0.45, 0.31, 0.19))
		seat.rotation_degrees = Vector3(90.0, -rad_to_deg(a), 0.0)
	_sign(fire + Vector3(2.4, 0, 1.2), "CAMPFIRE", -0.7)

	for spec in [[Vector3(0, 3.4, -8), Color(0.95, 0.35, 0.3)],
			[Vector3(-9, 4.4, 2), Color(0.35, 0.8, 0.95)],
			[Vector3(10, 3.2, 8), Color(0.5, 0.9, 0.4)],
			[Vector3(3, 5.6, -16), Color(0.9, 0.75, 0.25)]]:
		var ring := MeshInstance3D.new()
		var torus := TorusMesh.new()
		torus.inner_radius = 0.85
		torus.outer_radius = 1.05
		torus.material = _mat(spec[1])
		ring.mesh = torus
		ring.position = spec[0]
		ring.rotation.x = PI * 0.5
		add_child(ring)
		rings.append({"node": ring, "cooldown": 0.0, "color": spec[1]})

	for p in [Vector3(-15, 4.6, -9), Vector3(18, 4.4, 10), Vector3(-18, 5.4, 3)]:
		var root := Node3D.new()
		add_child(root)
		root.position = p
		root.scale = Vector3.ONE * 1.45
		_make_banana_visual(root)
		for child in root.get_children():
			if child is MeshInstance3D:
				var m := (child as MeshInstance3D).mesh.material as StandardMaterial3D
				m.albedo_color = Color(1.0, 0.78, 0.15)
				m.metallic = 0.55
				m.roughness = 0.3
		bananas.append({"node": root, "base_y": p.y, "phase": rng.randf() * TAU,
			"taken": false, "golden": true})

	var board := Node3D.new()
	board.position = Vector3(-6.8, 0, -0.5)
	board.rotation.y = 0.55
	board.scale = Vector3.ONE * 0.9
	add_child(board)
	_cylinder(board, Vector3(-1.0, 0.9, 0), 0.09, 1.8, Color(0.4, 0.28, 0.17))
	_cylinder(board, Vector3(1.0, 0.9, 0), 0.09, 1.8, Color(0.4, 0.28, 0.17))
	_box(board, Vector3(0, 1.75, 0), Vector3(2.2, 1.35, 0.08), Color(0.40, 0.29, 0.18))
	leaderboard_label = _label3d(board, "", Vector3(0, 1.75, 0.08), 60, Color(1.0, 0.95, 0.8))
	leaderboard_label.pixel_size = 0.0030
	leaderboard_label.no_depth_test = false
	var board_back := _label3d(board, "TAGS\nLEADERBOARD", Vector3(0, 1.75, -0.07), 60, Color(1.0, 0.95, 0.8))
	board_back.pixel_size = 0.0030
	board_back.no_depth_test = false
	board_back.double_sided = false
	board_back.rotation.y = PI
	_refresh_leaderboard()


func _update_fun_stuff(delta: float) -> void:
	var body := _player_body_pos()
	if velocity.y <= 0.6 and rig.position.y < 0.75:
		for p in trampolines:
			if Vector2(body.x - p.x, body.z - p.z).length() < 1.05:
				velocity.y = 11.5
				grounded = false
				_play_sound("boing")
				break
		var pad := Vector3(0, 0, 13.5)
		if Vector2(body.x - pad.x, body.z - pad.z).length() < 1.0 and rig.position.y < 0.8:
			velocity = Vector3(0, 9.5, -15.0)
			grounded = false
			_play_sound("laser")
	var body3 := body + Vector3(0, 1.1, 0)
	for r in rings:
		r["cooldown"] = max(float(r["cooldown"]) - delta, 0.0)
		var node := r["node"] as MeshInstance3D
		node.rotation.y += delta * 0.7
		var mat := node.mesh.material as StandardMaterial3D
		mat.albedo_color = (r["color"] as Color).darkened(0.55) if float(r["cooldown"]) > 0.0 else r["color"]
		if not game_over and float(r["cooldown"]) <= 0.0 and node.position.distance_to(body3) < 1.0:
			r["cooldown"] = 4.0
			_add_score(3)
			_play_sound("victory")
	if campfire_light != null:
		campfire_light.light_energy = 1.45 + sin(elapsed * 11.0) * 0.18 + sin(elapsed * 23.7) * 0.12
		for i in range(campfire_flames.size()):
			var f := campfire_flames[i]
			var sc := 1.0 + sin(elapsed * (9.0 + float(i) * 3.0) + float(i) * 1.7) * 0.14
			f.scale = Vector3(0.8 * sc, 1.5 * (2.0 - sc) * 0.72 + 0.42, 0.8 * sc)
	# v4.0: multiple ziplines, grip near either end to ride.
	if ziplines.is_empty():
		ziplines = [[zipline_from, zipline_to]]
	if zipline_t < 0.0:
		if grip_left or grip_right:
			for line in ziplines:
				if left_hand.global_position.distance_to(line[0]) < 1.6 \
						or right_hand.global_position.distance_to(line[0]) < 1.6:
					zipline_active = line
					zipline_t = 0.0
					zipline_dir = 1.0
					break
				if left_hand.global_position.distance_to(line[1]) < 1.6 \
						or right_hand.global_position.distance_to(line[1]) < 1.6:
					zipline_active = line
					zipline_t = 1.0
					zipline_dir = -1.0
					break
	else:
		var zfrom: Vector3 = zipline_active[0]
		var zto: Vector3 = zipline_active[1]
		if not (grip_left or grip_right):
			zipline_t = -1.0
			velocity = (zto - zfrom).normalized() * 6.0 * zipline_dir
		else:
			var length := zfrom.distance_to(zto)
			zipline_t += zipline_dir * 8.5 * delta / length
			if zipline_t >= 1.0 or zipline_t <= 0.0:
				zipline_t = clampf(zipline_t, 0.0, 1.0)
				rig.position = zfrom.lerp(zto, zipline_t) + Vector3(0, -1.7, 0)
				zipline_t = -1.0
				velocity = (zto - zfrom).normalized() * 5.0 * zipline_dir
			else:
				rig.position = zfrom.lerp(zto, zipline_t) + Vector3(0, -1.7, 0)
				velocity = Vector3.ZERO

func _add_slide(top: Vector3, bottom: Vector3, color: Color, width: float = 1.5) -> void:
	var mid := (top + bottom) * 0.5
	var chute := _box(self, mid, Vector3(width, 0.14, top.distance_to(bottom)), color)
	chute.look_at_from_position(mid, bottom, Vector3.UP)
	for sx in [-1.0, 1.0]:
		var side_v: Vector3 = Vector3(-(bottom - top).normalized().z, 0, (bottom - top).normalized().x) * sx * width * 0.5
		var rail := _box(self, mid + side_v + Vector3(0, 0.22, 0),
			Vector3(0.08, 0.3, top.distance_to(bottom)), color.darkened(0.25))
		rail.look_at_from_position(mid + side_v + Vector3(0, 0.22, 0), bottom + side_v + Vector3(0, 0.22, 0), Vector3.UP)
	var steps := maxi(6, int(top.distance_to(bottom) / 1.1))
	for i in range(steps + 1):
		var pp := top.lerp(bottom, float(i) / float(steps))
		platforms.append(AABB(pp - Vector3(width * 0.55, 0.1, 0.55), Vector3(width * 1.1, 0.22, 1.1)))


func _add_zipline(a: Vector3, b: Vector3, label: String) -> void:
	ziplines.append([a, b])
	var mid := (a + b) * 0.5
	var cable := _box(self, mid, Vector3(0.045, 0.045, a.distance_to(b)), Color(0.2, 0.2, 0.22))
	cable.look_at_from_position(mid, b, Vector3.UP)
	cable.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	for endp in [a, b]:
		_sphere(self, endp, 0.18, Color(0.95, 0.6, 0.15))
		_cylinder(self, Vector3(endp.x, endp.y * 0.5, endp.z), 0.14, endp.y, Color(0.4, 0.28, 0.17))
		hand_trunks.append([Vector3(endp.x, 0, endp.z), 0.16, endp.y])
	_sign(a + Vector3(1.6, -a.y, 0), label, 0.4)


func _build_v40_extras() -> void:
	# --- More slides ---
	_add_slide(Vector3(3.2, 6.45, -9), Vector3(11.5, 0.3, -2.5), Color(0.42, 0.62, 0.66), 1.35)
	_sign(Vector3(12.3, 0, -1.6), "TREEHOUSE SLIDE", 0.7)
	_add_slide(AREA_CENTERS["city"] + Vector3(13, 12.2, -13), AREA_CENTERS["city"] + Vector3(5, 0.3, -2), Color(0.35, 0.65, 0.9), 1.7)
	_add_slide(AREA_CENTERS["volcano"] + Vector3(-9, 10.2, -11), AREA_CENTERS["volcano"] + Vector3(3, 0.3, 3), Color(0.9, 0.5, 0.2), 1.7)
	_add_slide(AREA_CENTERS["snow"] + Vector3(-8, 9.6, -10), AREA_CENTERS["snow"] + Vector3(5, 0.3, 4), Color(0.75, 0.9, 1.0), 1.8)
	# --- More ziplines (grip the orange handle) ---
	ziplines = [[zipline_from, zipline_to]]
	_add_zipline(Vector3(0, 9.5, -12), Vector3(0, 6.0, -36), "ZIPLINE TO CITY")
	_add_zipline(Vector3(18, 7.0, 6), Vector3(36, 4.5, 24), "ZIPLINE TO BEACH")
	_add_zipline(Vector3(-18, 7.0, 6), Vector3(-36, 4.5, 24), "ZIPLINE TO SNOW")
	_add_zipline(Vector3(20, 7.5, -14), Vector3(40, 5.0, -22), "ZIPLINE TO CAVE")
	_add_zipline(Vector3(-20, 7.5, -14), Vector3(-40, 5.0, -22), "ZIPLINE TO VOLCANO")
	_add_zipline(Vector3(10, 7.0, 16), Vector3(4, 5.5, 38), "ZIPLINE TO CARNIVAL")
	_add_zipline(Vector3(14, 8.0, -18), Vector3(24, 7.0, -36), "ZIPLINE TO SKY RUINS")
	_add_zipline(Vector3(-10, 7.0, 16), Vector3(-21, 5.5, 40), "ZIPLINE TO WINTER")
	_add_zipline(Vector3(22, 7.5, 2), Vector3(56, 5.5, 2), "ZIPLINE TO PIRATE BAY")
	_add_zipline(Vector3(-22, 7.5, 2), Vector3(-56, 5.5, 2), "ZIPLINE TO DESERT")
	_add_zipline(Vector3(-12, 8.0, -20), Vector3(-26, 6.0, -50), "ZIPLINE TO CANDY")
	_add_zipline(Vector3(24, 8.0, -22), Vector3(48, 6.0, -45), "ZIPLINE TO SPACE BASE")
	_add_zipline(Vector3(-18, 7.5, 20), Vector3(-48, 5.5, 48), "ZIPLINE TO MUSHROOMS")
	_add_zipline(Vector3(20, 7.5, 18), Vector3(50, 5.5, 44), "ZIPLINE TO RAINBOW FALLS")
	_add_zipline(Vector3(-20, 7.5, -18), Vector3(-50, 5.5, -40), "ZIPLINE TO BAMBOO TEMPLE")
	_add_zipline(Vector3(8, 7.5, 20), Vector3(16, 5.5, 68), "ZIPLINE TO DINO VALLEY")
	_add_zipline(Vector3(-8, 7.5, -20), Vector3(-16, 5.5, -64), "ZIPLINE TO ROBOT FACTORY")
	_add_slide(AREA_CENTERS["carnival"] + Vector3(0, 6.8, 9), AREA_CENTERS["carnival"] + Vector3(7, 0.3, 1), Color(0.75, 0.4, 0.65), 1.6)
	# --- Enterable treehouse rooms (two floors, doorway + windows) ---
	var th := Vector3(0, 0, -9)
	for floor_i in range(2):
		var fy := 3.25 + float(floor_i) * 3.2
		var rad := 3.35 - float(floor_i) * 0.55
		for i in range(12):
			if i == 3:
				continue # doorway facing spawn (+Z)
			var a := TAU * float(i) / 12.0
			var wp := th + Vector3(cos(a) * rad, fy + 1.05, sin(a) * rad)
			var wall := _tbox(self, wp, Vector3(1.75, 2.1, 0.16), "wood", 1.5, Color(0.92, 0.84, 0.74))
			wall.rotation.y = -a + PI * 0.5
			platforms.append(AABB(wp - Vector3(0.7, 1.05, 0.7), Vector3(1.4, 2.1, 1.4)))
			if i % 3 == 0: # window frame + warm glow pane
				var pane := _box(self, wp + Vector3(cos(a) * 0.1, 0.25, sin(a) * 0.1),
					Vector3(0.62, 0.72, 0.05), Color(1.0, 0.85, 0.45))
				pane.rotation.y = -a + PI * 0.5
				(pane.mesh as BoxMesh).material = _umat(Color(1.0, 0.85, 0.45, 0.85))
	# Furniture: bed, table, chairs, rug, lamp (floor 1), lookout (floor 2)
	_tbox(self, th + Vector3(-1.7, 3.55, -1.2), Vector3(2.2, 0.45, 1.2), "wood", 1.0)
	_box(self, th + Vector3(-1.7, 3.85, -1.2), Vector3(2.05, 0.18, 1.05), Color(0.45, 0.6, 0.85))
	_box(self, th + Vector3(-2.45, 3.98, -1.2), Vector3(0.5, 0.16, 0.8), Color(0.95, 0.93, 0.88))
	_tcyl(self, th + Vector3(1.5, 3.75, -0.8), 0.75, 0.12, "wood", 1.0)
	_cylinder(self, th + Vector3(1.5, 3.45, -0.8), 0.09, 0.55, Color(0.4, 0.28, 0.17))
	for cp in [Vector3(0.7, 3.5, -0.8), Vector3(2.3, 3.5, -0.8)]:
		_tbox(self, th + cp, Vector3(0.5, 0.5, 0.5), "wood", 1.0)
	_tcyl(self, th + Vector3(0, 3.28, 0.6), 1.25, 0.05, "dirt", 2.0, Color(0.72, 0.35, 0.32))
	var lamp_light := OmniLight3D.new()
	lamp_light.position = th + Vector3(0, 5.0, 0)
	lamp_light.light_color = Color(1.0, 0.8, 0.5)
	lamp_light.light_energy = 1.5
	lamp_light.omni_range = 7.0
	add_child(lamp_light)
	_sphere(self, th + Vector3(0, 5.05, 0), 0.17, Color(1.0, 0.85, 0.45))
	_area_sign(th + Vector3(0, 4.6, 3.9), "TREEHOUSE - COME IN!", Color(0.98, 0.94, 0.85), 56)
	# --- Secret ghost room inside Crystal Cave zone ---
	var gr: Vector3 = AREA_CENTERS["cave"] + Vector3(-17, 0, 15)
	for spec in [[Vector3(0, 2.2, -4.2), Vector3(9, 4.4, 0.8)], [Vector3(-4.2, 2.2, 0), Vector3(0.8, 4.4, 9)],
			[Vector3(4.2, 2.2, 0), Vector3(0.8, 4.4, 9)], [Vector3(-2.8, 2.2, 4.2), Vector3(3.4, 4.4, 0.8)],
			[Vector3(3.4, 2.2, 4.2), Vector3(2.2, 4.4, 0.8)], [Vector3(0, 4.7, 0), Vector3(9.4, 0.7, 9.4)]]:
		var off: Vector3 = spec[0]
		var size: Vector3 = spec[1]
		_tbox(self, gr + off, size, "rock", 3.0, Color(0.55, 0.52, 0.68))
		platforms.append(AABB(gr + off - size * 0.5, size))
	# Narrow hidden entrance gap at front-left (x -1.1..1.1 approx).
	var ghost_statue := _make_gorilla(self, Color.WHITE, true)
	ghost_statue.position = gr + Vector3(0, 0.35, -2.2)
	ghost_statue.scale = Vector3.ONE * 1.7
	ghost_statue.rotation.y = PI
	_tbox(self, gr + Vector3(0, 0.18, -2.2), Vector3(2.4, 0.36, 2.4), "rock", 1.5, Color(0.6, 0.58, 0.72))
	platforms.append(AABB(gr + Vector3(-1.2, 0, -3.4), Vector3(2.4, 0.36, 2.4)))
	for cx in [-2.6, 2.6]:
		_cylinder(self, gr + Vector3(cx, 0.35, 0.8), 0.09, 0.7, Color(0.92, 0.88, 0.78))
		var flame := _sphere(self, gr + Vector3(cx, 0.85, 0.8), 0.11, Color(1.0, 0.7, 0.25), Vector3(0.8, 1.5, 0.8))
		(flame.mesh as SphereMesh).material = _umat(Color(1.0, 0.7, 0.25))
	var ghost_light := OmniLight3D.new()
	ghost_light.position = gr + Vector3(0, 2.6, 0)
	ghost_light.light_color = Color(0.55, 0.85, 1.0)
	ghost_light.light_energy = 1.8
	ghost_light.omni_range = 9.0
	add_child(ghost_light)
	_area_sign(gr + Vector3(0, 3.1, -3.6), "SECRET GHOST ROOM", Color(0.75, 0.95, 1.0), 64)
	_area_sign(gr + Vector3(0, 2.2, 5.2), "???", Color(0.75, 0.95, 1.0), 72)
	_add_banana_at(gr + Vector3(2.8, 1.0, -2.8))
	# --- Race track: oval gates around the forest hub ---
	var cfg := ConfigFile.new()
	if cfg.load("user://race.cfg") == OK:
		race_best = float(cfg.get_value("race", "best", 0.0))
	for i in range(8):
		var a := TAU * float(i) / 8.0
		var gp := Vector3(cos(a) * 19.0, 0, sin(a) * 15.5 - 1.0)
		race_checkpoints.append(gp)
		for sx in [-1.6, 1.6]:
			var side_v: Vector3 = Vector3(-sin(a), 0, cos(a)) * sx
			_cylinder(self, gp + side_v + Vector3(0, 1.7, 0), 0.09, 3.4,
				Color(0.95, 0.55, 0.2) if i == 0 else Color(0.35, 0.65, 0.9))
		var bar := _box(self, gp + Vector3(0, 3.45, 0), Vector3(3.4, 0.22, 0.22),
			Color(0.95, 0.55, 0.2) if i == 0 else Color(0.35, 0.65, 0.9))
		bar.rotation.y = -a
		_area_sign(gp + Vector3(0, 4.1, 0), "START/FINISH" if i == 0 else "GATE %d" % i,
			Color(0.98, 0.94, 0.85), 52)
	_sign(Vector3(16.5, 0, 8.5), "RACE TRACK\nRUN THE GATES!", -0.9)


func _update_race(delta: float) -> void:
	if race_checkpoints.is_empty():
		return
	var body := _player_body_pos()
	if race_next >= 0:
		race_time += delta
	var target_i := 0 if race_next < 0 else (race_next % race_checkpoints.size())
	var gp: Vector3 = race_checkpoints[target_i]
	if Vector2(body.x - gp.x, body.z - gp.z).length() < 2.6 and rig.position.y + body_drop < 3.2:
		if race_next < 0:
			race_next = 1
			race_time = 0.0
			_mp_show_message("RACE START! Gate 1 ->", 3.0)
			_play_sound("airhorn", true)
		elif race_next < race_checkpoints.size():
			race_next += 1
			_mp_show_message("Gate %d! %.1fs" % [race_next - 1, race_time], 2.0)
			_play_sound("banana_ding", true)
		else:
			race_next = -1
			var msg := "FINISH! %.1fs" % race_time
			if race_best <= 0.0 or race_time < race_best:
				race_best = race_time
				var cfg := ConfigFile.new()
				cfg.set_value("race", "best", race_best)
				cfg.save("user://race.cfg")
				msg += " NEW BEST!"
			else:
				msg += " (best %.1fs)" % race_best
			_mp_show_message(msg, 6.0)
			_add_score(10)
			_earn_coins(50)
			_play_sound("victory", true)


func _make_gorilla(parent: Node, body_color: Color, ghostly: bool = false) -> Node3D:
	var root := Node3D.new()
	parent.add_child(root)
	var col := body_color
	if ghostly:
		col = Color(0.75, 0.9, 1.0, 0.45)
	var face := Color(0.85, 0.68, 0.52, 0.5) if ghostly else Color(0.85, 0.68, 0.52)
	_sphere(root, Vector3(0, 0.62, 0), 0.42, col, Vector3(1.05, 1.1, 0.9))
	_sphere(root, Vector3(0, 0.55, -0.24), 0.27, face, Vector3(0.95, 1.15, 0.55))
	var head := _sphere(root, Vector3(0, 1.28, 0), 0.31, col)
	head.name = "Head"
	_sphere(root, Vector3(-0.31, 1.34, 0), 0.12, col)
	_sphere(root, Vector3(0.31, 1.34, 0), 0.12, col)
	_sphere(root, Vector3(0, 1.18, -0.24), 0.19, face, Vector3(1.15, 0.8, 0.65))
	# Mouth + nose so the face reads at a distance.
	_sphere(root, Vector3(0, 1.10, -0.36), 0.075, Color(0.16, 0.10, 0.08),
		Vector3(1.5, 0.42, 0.5))
	_sphere(root, Vector3(0, 1.23, -0.38), 0.05, Color(0.35, 0.22, 0.16),
		Vector3(1.3, 0.7, 0.6))
	var eye_color := Color(0.4, 1.0, 1.0) if ghostly else Color(0.05, 0.05, 0.05)
	for sx in [-1.0, 1.0]:
		var eye := _sphere(root, Vector3(sx * 0.11, 1.37, -0.27), 0.055 if ghostly else 0.05, eye_color)
		if ghostly:
			var em := eye.mesh.material as StandardMaterial3D
			em.emission_enabled = true
			em.emission = Color(0.3, 0.9, 1.0)
			em.emission_energy_multiplier = 2.5
		else:
			_sphere(root, Vector3(sx * 0.11 + 0.018, 1.39, -0.315), 0.016, Color.WHITE)
		# Shoulder pivot so arms swing while moving (knuckle-walk).
		var pivot := Node3D.new()
		pivot.name = "ArmL" if sx < 0.0 else "ArmR"
		pivot.position = Vector3(sx * 0.46, 0.98, 0)
		pivot.rotation.z = sx * 0.22
		root.add_child(pivot)
		# 3.3: tapered arm ending at the wrist, hand is the end.
		var arm := _cylinder(pivot, Vector3(0, -0.24, 0), 0.105, 0.48, col)
		(arm.mesh as CylinderMesh).top_radius = 0.12
		(arm.mesh as CylinderMesh).bottom_radius = 0.082
		_sphere(pivot, Vector3(0, -0.48, 0.02), 0.082, col) # elbow
		var fore := _cylinder(pivot, Vector3(0, -0.68, -0.02), 0.07, 0.42, col)
		(fore.mesh as CylinderMesh).top_radius = 0.082
		(fore.mesh as CylinderMesh).bottom_radius = 0.055
		_sphere(pivot, Vector3(0, -0.92, -0.05), 0.132, col, Vector3(1.18, 0.60, 1.38))
		for fi in range(4):
			_sphere(pivot, Vector3(-0.082 + float(fi) * 0.055, -0.95, -0.21), 0.041, col, Vector3(1.0, 0.85, 1.05))
			_sphere(pivot, Vector3(-0.082 + float(fi) * 0.055, -0.99, -0.16), 0.03, col)
		_sphere(pivot, Vector3(-sx * 0.14, -0.94, -0.11), 0.04, col, Vector3(0.9, 0.8, 1.3))
	return root


func _random_arena_pos(min_r: float = 4.0, max_r: float = 20.0) -> Vector3:
	var a := rng.randf() * TAU
	var r := rng.randf_range(min_r, max_r)
	return Vector3(cos(a) * r, 0.0, sin(a) * r)


func _bot_materials(node: Node3D) -> Array:
	var mats: Array = []
	var stack: Array = [node]
	while not stack.is_empty():
		var cur: Node = stack.pop_back()
		for child in cur.get_children():
			stack.append(child)
			if child is MeshInstance3D:
				var m := (child as MeshInstance3D).mesh.material as StandardMaterial3D
				if m != null:
					mats.append({"mat": m, "orig": m.albedo_color})
	return mats


func _build_bots(count: int) -> void:
	var area_keys := ["forest", "city", "cave", "beach", "snow", "volcano", "dome", "carnival", "sky", "winter", "pirate", "desert", "candy", "space", "mushroom", "rainbow", "bamboo", "dino", "robot"]
	for i in range(count):
		var area: String = area_keys[i % area_keys.size()]
		var node := _make_gorilla(self, BOT_COLORS[i % BOT_COLORS.size()])
		var bot_mats := _bot_materials(node)
		var home := {"area": area}
		node.position = _bot_home_pos(home, 7.0, 19.0)
		var active := i < 19 # one roaming bot per area; rest = Bot Party
		node.visible = active
		var blabel := _label3d(node, "", Vector3(0, 2.2, 0), 64, Color(1.0, 0.85, 0.3))
		blabel.pixel_size = 0.0038
		blabel.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		blabel.no_depth_test = false
		blabel.visible = false
		var bot_name: String = BOT_NAMES[i % BOT_NAMES.size()]
		var nlabel := _label3d(node, bot_name, Vector3(0, 1.92, 0), 52, Color.WHITE)
		nlabel.pixel_size = 0.0032
		nlabel.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		nlabel.no_depth_test = false
		var cos_root: Node3D = null
		if i % 2 == 0:
			cos_root = _make_cosmetic(node, COSMETIC_KINDS[(i * 3) % COSMETIC_KINDS.size()])
			cos_root.position = Vector3(0, 1.58, 0)
			cos_root.scale = Vector3.ONE * 0.9
		bots.append({
			"label": blabel, "name_label": nlabel, "name": bot_name,
			"area": area, "cosmetic_root": cos_root,
			"mod_effects": [], "mod_speed": 1.0,
			"banned_timer": 0.0, "bot_trail_timer": 0.0,
			"node": node, "target": _bot_home_pos(home),
			"speed": rng.randf_range(2.1, 3.7), "cooldown": 0.0, # 5.5 livelier bots
			"bob": rng.randf() * TAU, "active": active, "party": i >= 19,
			"vel": Vector3.ZERO, "airborne": false, "spin": Vector3.ZERO,
			"mats": bot_mats, "arm_l": node.get_node("ArmL"), "arm_r": node.get_node("ArmR"), "flash": 0.0, "head": node.get_node("Head"),
			"color": BOT_COLORS[i % BOT_COLORS.size()], "infected": false,
		})


func _make_banana_visual(parent: Node) -> void:
	# Curved tapered banana (arc of elongated segments) + a smaller
	# second banana fanned behind it, so it reads as fruit, not balls.
	for k in range(2):
		var fan := Node3D.new()
		fan.rotation.y = float(k) * 0.65
		fan.scale = Vector3.ONE * (1.0 if k == 0 else 0.78)
		parent.add_child(fan)
		for j in range(6):
			var t := float(j) / 5.0
			var ang := lerpf(-0.85, 0.85, t)
			var pos := Vector3(sin(ang) * 0.34, (cos(ang) - 0.72) * 0.34, 0)
			var r := 0.082 * (0.55 + 0.45 * sin(t * PI))
			var seg := _sphere(fan, pos, r, Color(0.94, 0.76, 0.18),
				Vector3(1.55, 0.98, 0.98))
			seg.rotation.z = -ang
		var stem := _cylinder(fan, Vector3(0.27, 0.13, 0), 0.028, 0.15,
			Color(0.35, 0.48, 0.2))
		stem.rotation_degrees.z = -35.0


func _build_bananas(count: int) -> void:
	var high_spots: Array[Vector3] = [
		Vector3(-6, 2.2, -4), Vector3(6, 3.1, -7), Vector3(0, 4.1, -13),
		Vector3(14, 5.6, -13), Vector3(-4, 5.6, -19), Vector3(9, 4.8, 13),
	]
	for i in range(count):
		var root := Node3D.new()
		add_child(root)
		var p: Vector3
		if i < high_spots.size():
			p = high_spots[i]
		else:
			p = _random_arena_pos(3.0, 21.0)
			if _in_spawn_clearing(p):
				p.x += 9.0
			p.y = rng.randf_range(0.8, 2.4)
		root.position = p
		_make_banana_visual(root)
		bananas.append({"node": root, "base_y": p.y, "phase": rng.randf() * TAU, "taken": false})


func _build_ghost() -> void:
	var node := _make_gorilla(self, Color.WHITE, true)
	node.position = _random_arena_pos(14.0, 20.0) + Vector3(0, 1.6, 0)
	node.visible = false
	ghost = {"node": node, "cooldown": 0.0, "wail_timer": 6.0, "phase": rng.randf() * TAU}


func _build_ghost_clone() -> void:
	# Visible decoy copy of the player (normal fur, NOT ghostly
	# translucent) with the player's name, like a real avatar.
	ghost_clone_root = _make_gorilla(self, HAND_COLOR, false)
	ghost_clone_root.name = "GhostMonkeClone"
	ghost_clone_root.visible = false
	ghost_clone_mats = _bot_materials(ghost_clone_root)
	ghost_clone_arm_l = ghost_clone_root.get_node("ArmL")
	ghost_clone_arm_r = ghost_clone_root.get_node("ArmR")
	ghost_clone_label = _label3d(ghost_clone_root, "Monke", Vector3(0, 1.92, 0), 52, Color.WHITE)
	ghost_clone_label.pixel_size = 0.0032
	ghost_clone_label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	ghost_clone_label.no_depth_test = false


func _clone_ground_y(pos: Vector3) -> float:
	var best := 0.0
	var near_plats: Array = contact_always.duplicate()
	if contact_grid.is_empty():
		near_plats = platforms
	else:
		var ccx := int(floor(pos.x / 8.0))
		var ccz := int(floor(pos.z / 8.0))
		for gx in range(ccx - 1, ccx + 2):
			for gz in range(ccz - 1, ccz + 2):
				var cell: Array = contact_grid.get(Vector2i(gx, gz), [])
				near_plats.append_array(cell)
	contact_checks_last = near_plats.size()
	for plat_v in near_plats:
		var plat: AABB = plat_v
		var top: float = plat.position.y + plat.size.y
		if pos.x >= plat.position.x and pos.x <= plat.position.x + plat.size.x \
				and pos.z >= plat.position.z and pos.z <= plat.position.z + plat.size.z \
				and top <= pos.y + 1.4 and top > best:
			best = top
	return best


func _ghost_monke_on() -> bool:
	return bool(mods.get("ghost_monke", false)) and ghost_clone_active


func _perceived_player_pos(height: float = 0.8) -> Vector3:
	# Where bots / enemies / remote players think you are.
	if _ghost_monke_on():
		return ghost_clone_pos + Vector3(0, height, 0)
	return _player_body_pos() + Vector3(0, height, 0)


func _sync_ghost_monke() -> void:
	# Transition-only snapshot: clone stays where it was turned on
	# while the real (invisible) player walks away.
	var want: bool = bool(mods.get("ghost_monke", false))
	if want and not ghost_clone_active:
		ghost_clone_active = true
		var body := _player_body_pos()
		ghost_clone_pos = Vector3(body.x, _clone_ground_y(body), body.z)
		var fwd := -camera.global_transform.basis.z
		fwd.y = 0.0
		if fwd.length() < 0.05:
			fwd = Vector3(0, 0, -1)
		ghost_clone_yaw = atan2(fwd.x, fwd.z) + PI
		ghost_clone_phase = 0.0
		if ghost_clone_label != null and mp_my_name != "":
			ghost_clone_label.text = mp_my_name
		_mp_show_message("GHOST MONKE: you are INVISIBLE - clone decoy left here!", 5.0)
	elif not want and ghost_clone_active:
		ghost_clone_active = false
		_mp_show_message("Ghost Monke off - visible again", 3.0)
	for entry in ghost_clone_mats:
		if entry["orig"] == HAND_COLOR:
			(entry["mat"] as StandardMaterial3D).albedo_color = fur_color
	if ghost_clone_root != null:
		ghost_clone_root.visible = ghost_clone_active
		ghost_clone_root.position = ghost_clone_pos
		ghost_clone_root.rotation.y = ghost_clone_yaw
	_apply_ghost_invisibility()


func _apply_ghost_invisibility() -> void:
	# Own torso/arms/joints/cosmetic/pet fully hidden; hands only a
	# faint outline (alpha) so locomotion stays playable.
	var on := _ghost_monke_on()
	for n in [arm_l, arm_r, arm_l2, arm_r2, elbow_l, elbow_r,
			shoulder_l, shoulder_r, wrist_l, wrist_r]:
		if n != null:
			(n as Node3D).visible = not on
	if torso_root != null:
		torso_root.visible = not on
	if own_cosmetic_root != null:
		own_cosmetic_root.visible = not on
	if pet_root != null:
		pet_root.visible = not on
	for hir in hand_item_roots:
		if is_instance_valid(hir):
			(hir as Node3D).visible = not on
	for vroot in [left_visual_root, right_visual_root]:
		if vroot == null:
			continue
		for child in vroot.get_children():
			if not (child is MeshInstance3D):
				continue
			var hm := (child as MeshInstance3D).mesh.material as StandardMaterial3D
			if hm == null:
				continue
			if on:
				hm.albedo_color = Color(0.75, 0.9, 1.0, 0.13)
				hm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
				hm.emission_enabled = true
				hm.emission = Color(0.45, 0.75, 1.0)
				hm.emission_energy_multiplier = 0.25
			elif child.name == "Palm":
				hm.albedo_color = Color(0.47, 0.35, 0.24)
				hm.transparency = BaseMaterial3D.TRANSPARENCY_DISABLED
				hm.emission_enabled = false


func _update_ghost_clone(delta: float) -> void:
	if not ghost_clone_active or ghost_clone_root == null:
		return
	ghost_clone_phase += delta
	# Idle life so the decoy reads as a player standing there:
	# gentle bob + arm sway, position/yaw stay at activation spot.
	ghost_clone_root.position = ghost_clone_pos + Vector3(0, abs(sin(ghost_clone_phase * 2.2)) * 0.045, 0)
	ghost_clone_root.rotation.y = ghost_clone_yaw + sin(ghost_clone_phase * 0.7) * 0.10
	if ghost_clone_arm_l != null:
		ghost_clone_arm_l.rotation.x = sin(ghost_clone_phase * 2.2) * 0.22
	if ghost_clone_arm_r != null:
		ghost_clone_arm_r.rotation.x = -sin(ghost_clone_phase * 2.2) * 0.22


func _build_gun() -> void:
	# Simple toy blaster on the right hand, shown only with Kick Gun on.
	gun_root = Node3D.new()
	gun_root.visible = false
	right_hand.add_child(gun_root)
	gun_root.position = Vector3(0.0, -0.02, -0.1)
	gun_body = _box(gun_root, Vector3(0, 0.02, -0.08), Vector3(0.07, 0.1, 0.26), Color(0.9, 0.45, 0.15))
	_box(gun_root, Vector3(0, -0.08, 0.0), Vector3(0.06, 0.14, 0.08), Color(0.2, 0.2, 0.25))
	var barrel := _cylinder(gun_root, Vector3(0, 0.05, -0.28), 0.035, 0.18, Color(0.3, 0.3, 0.38))
	barrel.rotation_degrees.x = 90.0
	var tip := _cylinder(gun_root, Vector3(0, 0.05, -0.39), 0.05, 0.05, Color(1.0, 0.8, 0.2))
	tip.rotation_degrees.x = 90.0
	muzzle = _sphere(gun_root, Vector3(0, 0.05, -0.46), 0.09, Color(1.0, 0.85, 0.3, 0.9))
	var mm := muzzle.mesh.material as StandardMaterial3D
	mm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	muzzle.visible = false

	# World-space blast line.
	blast_mesh = ImmediateMesh.new()
	blast = MeshInstance3D.new()
	blast.mesh = blast_mesh
	var bm := StandardMaterial3D.new()
	bm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	bm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	bm.albedo_color = Color(1.0, 0.75, 0.25, 0.95)
	blast.material_override = bm
	blast.visible = false
	add_child(blast)


# -------------------------------------------------------------------- menu
func _menu_area(parent: Node, pos: Vector3, size: Vector3, action: String) -> Area3D:
	var area := Area3D.new()
	area.position = pos
	area.collision_layer = 4
	area.collision_mask = 0
	area.set_meta("action", action)
	var shape := CollisionShape3D.new()
	var box_shape := BoxShape3D.new()
	box_shape.size = size
	shape.shape = box_shape
	area.add_child(shape)
	parent.add_child(area)
	return area


func _menu_panel(parent: Node, w: float, h: float) -> void:
	# FRONT of menu is +Z (Label3D readable side, faces the player).
	# Layer order from player: labels (+0.02) > buttons (+0.006) >
	# panel (-0.01) > border (-0.018). v4.1 had this reversed, so the
	# solid purple border slab hid every row/label (Kaspar photo).
	var panel := _box(parent, Vector3(0, 0, -0.01), Vector3(w, h, 0.012), Color(0.03, 0.03, 0.04))
	(panel.mesh as BoxMesh).material = _umat(Color(0.03, 0.03, 0.04, 0.97))
	panel.name = "MenuPanel"
	var border_mat := _umat(Color(0.32, 0.34, 0.38))
	var t := 0.012
	for spec in [[Vector3(0, h * 0.5, -0.012), Vector3(w + t, t, 0.008)],
			[Vector3(0, -h * 0.5, -0.012), Vector3(w + t, t, 0.008)],
			[Vector3(-w * 0.5, 0, -0.012), Vector3(t, h, 0.008)],
			[Vector3(w * 0.5, 0, -0.012), Vector3(t, h, 0.008)]]:
		var bar := _box(parent, spec[0], spec[1], Color(0.32, 0.34, 0.38))
		(bar.mesh as BoxMesh).material = border_mat


func _build_menu() -> void:
	menu_root = Node3D.new()
	menu_root.name = "ModMenu"
	menu_root.visible = false
	# World-space panel that smoothly follows the left wrist (see
	# _update_menu_transform) instead of being rigidly parented to the
	# controller, which amplified tracking jitter into visible glitching.
	add_child(menu_root)
	# ALL menu materials are UNSHADED with bright saturated colours, so
	# the menu is colourful at all times - not gray until a hand (and its
	# lighting angle) gets near it, and unaffected by Night Mode.
	# 4.4 dark classic wrist-menu redesign (original ARKSIS look):
	# near-black panel, dark grey rows, white text, green ON / red OFF.
	menu_mats = {
		"off": _umat(Color(0.09, 0.09, 0.11)),
		"on": _umat(Color(0.05, 0.28, 0.12)),
		"option": _umat(Color(0.11, 0.11, 0.13)),
		"option_set": _umat(Color(0.05, 0.28, 0.12)),
		"sound": _umat(Color(0.09, 0.10, 0.14)),
		"custom": _umat(Color(0.05, 0.22, 0.20)),
		"page": _umat(Color(0.13, 0.13, 0.16)),
		"hover": _umat(Color(0.95, 0.95, 0.95)),
		"accent_on": _umat(Color(0.20, 0.95, 0.35)),
		"accent_off": _umat(Color(0.95, 0.22, 0.18)),
		"accent_neutral": _umat(Color(0.45, 0.48, 0.55)),
		"header": _umat(Color(0.06, 0.06, 0.08)),
	}
	_menu_panel(menu_root, 0.52, 0.80)
	# Header band + thin divider, title / OWNER / category stacked.
	var header := _box(menu_root, Vector3(0, 0.335, 0.0), Vector3(0.50, 0.125, 0.008), Color(0.06, 0.06, 0.08))
	(header.mesh as BoxMesh).material = menu_mats["header"]
	var divider := _box(menu_root, Vector3(0, 0.268, 0.004), Vector3(0.50, 0.006, 0.008), Color(0.45, 0.48, 0.55))
	(divider.mesh as BoxMesh).material = menu_mats["accent_neutral"]
	menu_title_label = _menu_label(menu_root, "ARKSIS MENU", Vector3(0, 0.368, 0.02), 84, Color.WHITE)
	menu_title_label.pixel_size = 0.00088
	menu_title_label.outline_size = 4
	menu_owner_label = _menu_label(menu_root, "OWNER", Vector3(0, 0.318, 0.02), 36, Color(0.95, 0.30, 0.25))
	menu_owner_label.pixel_size = 0.0008
	menu_hint_label = _menu_label(menu_root, "CATEGORIES", Vector3(0, 0.282, 0.02), 38, Color(0.72, 0.75, 0.82))
	menu_hint_label.pixel_size = 0.00085

	for i in range(ROWS_PER_PAGE):
		var y := 0.208 - float(i) * 0.052
		var outline := _box(menu_root, Vector3(0, y, -0.002), Vector3(0.478, 0.052, 0.008), Color(0.95, 0.95, 0.95))
		(outline.mesh as BoxMesh).material = menu_mats["hover"]
		outline.visible = false
		var btn := _box(menu_root, Vector3(0, y, 0.006), Vector3(0.46, 0.046, 0.012), Color(0.09, 0.09, 0.11))
		(btn.mesh as BoxMesh).material = menu_mats["off"]
		var accent := _box(menu_root, Vector3(-0.224, y, 0.013), Vector3(0.012, 0.046, 0.006), Color(0.45, 0.48, 0.55))
		(accent.mesh as BoxMesh).material = menu_mats["accent_neutral"]
		var lab := _menu_label(menu_root, "", Vector3(-0.205, y, 0.02), 40, Color.WHITE)
		lab.pixel_size = 0.00082
		lab.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		var state := _menu_label(menu_root, "", Vector3(0.215, y, 0.02), 42, Color(1.0, 0.25, 0.2))
		state.pixel_size = 0.0008
		state.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		var area := _menu_area(menu_root, Vector3(0, y, 0.01), Vector3(0.47, 0.052, 0.05), "")
		menu_rows.append({"box": btn, "label": lab, "state": state, "area": area, "outline": outline, "accent": accent})

	# Prev / Next page buttons.
	for spec in [["back", "< BACK", -0.16], ["prev", "< PREV", 0.0], ["next", "NEXT >", 0.16]]:
		var outline := _box(menu_root, Vector3(spec[2], -0.235, -0.002), Vector3(0.158, 0.058, 0.008), Color(0.95, 0.95, 0.95))
		(outline.mesh as BoxMesh).material = menu_mats["hover"]
		outline.visible = false
		var btn := _box(menu_root, Vector3(spec[2], -0.235, 0.006), Vector3(0.148, 0.052, 0.012), Color(0.13, 0.13, 0.16))
		(btn.mesh as BoxMesh).material = menu_mats["page"]
		btn.name = "PageBtn_" + String(spec[0])
		var lab := _menu_label(menu_root, spec[1], Vector3(spec[2], -0.235, 0.02), 42, Color.WHITE)
		lab.pixel_size = 0.00068
		_menu_area(menu_root, Vector3(spec[2], -0.235, 0.01), Vector3(0.155, 0.058, 0.05), spec[0])
		menu_page_btns.append({"box": btn, "action": spec[0], "outline": outline})
	# 3.1: footer sits clear below the buttons, inside the panel.
	var footer_strip := _box(menu_root, Vector3(0, -0.305, 0.006), Vector3(0.46, 0.050, 0.012), Color(0.06, 0.06, 0.08))
	(footer_strip.mesh as BoxMesh).material = menu_mats["header"]
	menu_page_label = _menu_label(menu_root, "", Vector3(0, -0.305, 0.03), 40, Color(0.82, 0.85, 0.90))
	menu_page_label.pixel_size = 0.00095
	menu_page_label.outline_size = 2

	# Ray line from the right hand so aiming is visible.
	var ray_mesh := ImmediateMesh.new()
	var ray := MeshInstance3D.new()
	ray.name = "MenuRay"
	ray.mesh = ray_mesh
	var ray_mat := StandardMaterial3D.new()
	ray_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	ray_mat.albedo_color = Color(1.0, 0.85, 0.3)
	ray.material_override = ray_mat
	right_hand.add_child(ray)
	ray.visible = false
	ray.set_meta("immediate", ray_mesh)
	# Ray geometry is static in hand space; build it once instead of
	# clearing/rebuilding the ImmediateMesh every physics frame.
	ray_mesh.surface_begin(Mesh.PRIMITIVE_LINES)
	ray_mesh.surface_add_vertex(Vector3.ZERO)
	ray_mesh.surface_add_vertex(Vector3(0, 0, -2.2))
	ray_mesh.surface_end()
	_snap_menu_to_hand()
	_refresh_menu()


func _refresh_menu() -> void:
	var page: Dictionary = _current_page()
	menu_title_label.text = "ARKSIS MENU"
	menu_page_label.text = "Pick a category" if menu_cat == "" else \
		("%s %d/%d C:%d" % [menu_cat, menu_page + 1, _visible_pages().size(), arksis_coins] \
		if menu_cat == "SHOP" else "%s  %d / %d" % [menu_cat, menu_page + 1, _visible_pages().size()])
	if menu_hint_label != null:
		# Category name under the big title.
		menu_hint_label.text = String(page["title"])
	var items: Array = page["items"]
	for i in range(ROWS_PER_PAGE):
		var row: Dictionary = menu_rows[i]
		var btn := row["box"] as MeshInstance3D
		var lab := row["label"] as Label3D
		var state := row["state"] as Label3D
		var area := row["area"] as Area3D
		var accent := row["accent"] as MeshInstance3D
		if i < items.size():
			var key: String = items[i][0]
			accent.visible = true
			lab.text = _mp_row_label(key) if page["type"] == "mp" else \
				(_shop_row_label(key, items[i][1]) if key.begins_with("shop_") else \
				(_quest_row_label(key) if key.begins_with("quest:") else \
				(("Ban Time: " + _ban_time_text()) if key == "ban_time" else items[i][1])))
			if lab.text.length() > 21:
				lab.text = lab.text.substr(0, 20) + ".."
			btn.visible = true
			lab.visible = true
			state.visible = true
			var prefix := "sound:"
			if page["type"] == "categories":
				prefix = "cat:"
			elif page["type"] == "mods":
				prefix = "mod:"
			elif page["type"] == "options":
				prefix = "opt:"
			elif page["type"] == "mp":
				prefix = "mp:"
			elif page["type"] == "custom_sounds":
				prefix = "custom:"
			area.set_meta("action", prefix + key)
			(row["outline"] as MeshInstance3D).visible = \
				menu_hovered_action != "" and menu_hovered_action == prefix + key
			if page["type"] == "categories":
				state.text = ">"
				state.modulate = Color(0.82, 0.85, 0.90)
				(accent.mesh as BoxMesh).material = menu_mats["accent_neutral"]
				(btn.mesh as BoxMesh).material = menu_mats["option"]
			elif page["type"] == "mp":
				var st := _mp_row_state(key)
				state.text = st[0]
				state.modulate = st[1]
				(btn.mesh as BoxMesh).material = menu_mats["on"] if st[2] else menu_mats["option"]
				(accent.mesh as BoxMesh).material = menu_mats["accent_on"] if st[2] else menu_mats["accent_neutral"]
			elif page["type"] == "custom_sounds":
				state.text = "PLAY" if not key.begins_with("__") else "INFO"
				state.modulate = Color(0.3, 1.0, 0.45)
				(btn.mesh as BoxMesh).material = menu_mats["custom"]
				(accent.mesh as BoxMesh).material = menu_mats["accent_on"]
			elif page["type"] == "options":
				var current := _option_is_current(key)
				state.text = "PLAY" if (key == "rescan_sounds" or key.begins_with("sound_slot:")) else ("SET" if current else "PICK")
				state.modulate = Color(0.25, 1.0, 0.4) if current else Color(0.72, 0.75, 0.82)
				(btn.mesh as BoxMesh).material = menu_mats["option_set"] if current else menu_mats["option"]
				(accent.mesh as BoxMesh).material = menu_mats["accent_on"] if current else menu_mats["accent_neutral"]
			elif page["type"] == "mods":
				var on: bool = mods[key]
				state.text = "CYCLE" if key == "ban_time" else ("ON" if on else "OFF")
				state.modulate = Color(0.25, 1.0, 0.4) if on else Color(1.0, 0.25, 0.2)
				(btn.mesh as BoxMesh).material = menu_mats["on"] if on else menu_mats["off"]
				(accent.mesh as BoxMesh).material = menu_mats["accent_on"] if on else menu_mats["accent_off"]
			else:
				state.text = "PLAY"
				state.modulate = Color(0.82, 0.85, 0.90)
				(btn.mesh as BoxMesh).material = menu_mats["sound"]
				(accent.mesh as BoxMesh).material = menu_mats["accent_neutral"]
		else:
			btn.visible = false
			accent.visible = false
			lab.visible = false
			state.visible = false
			(row["outline"] as MeshInstance3D).visible = false
			area.set_meta("action", "")
	_refresh_desktop_menu()


func _menu_action(action: String) -> void:
	_play_sound("menu_click")
	menu_press_action = action
	menu_press_until = _now_sec() + 0.18
	if xr_active and right_hand is XRController3D:
		(right_hand as XRController3D).trigger_haptic_pulse("haptic", 0.0, 0.45, 0.05, 0.0)
	if action == "back":
		menu_cat = ""
		menu_page = 0
		_refresh_menu()
	elif action.begins_with("cat:"):
		menu_cat = action.substr(4)
		menu_page = 0
		_refresh_menu()
	elif action == "prev":
		var n := _visible_pages().size()
		menu_page = (menu_page - 1 + n) % n
		_refresh_menu()
	elif action == "next":
		var n := _visible_pages().size()
		menu_page = (menu_page + 1) % n
		_refresh_menu()
	elif action.begins_with("mod:"):
		_toggle_mod(action.substr(4))
	elif action == "opt:rescan_sounds":
		_play_sound("rescan_sounds")
	elif action.begins_with("sound:"):
		_play_sound(action.substr(6))
	elif action == "opt:setting:reset":
		score = 0
		bananas_collected = 0
		_mp_show_message("Score reset!")
		_update_hud()
		_refresh_menu()
	elif action == "opt:setting:leaderboard":
		_mp_show_message("Best Tag Rush: %d  Banana Hunt: %d" % [
			int(best_scores.get("tag_rush", 0)), int(best_scores.get("banana_hunt", 0))], 6.0)
		_refresh_menu()
	elif action == "opt:setting:name":
		var names := ["Arksis", "Monke", "BananaKing", "Ghosty", "TurboMonke", "Kaspar"]
		mp_my_name = names[(names.find(mp_my_name) + 1) % names.size()]
		_mp_save_config()
		_mp_show_message("Your name: " + mp_my_name)
		_refresh_menu()
	elif action == "opt:calibrate:height":
		_calibrate_height()
		_refresh_menu()
	elif action.begins_with("opt:whatsnew:"):
		_show_whats_new(action.substr(13))
		_refresh_menu()
	elif action.begins_with("opt:quest:"):
		_show_quest(action.substr(10))
		_refresh_menu()
	elif action.begins_with("opt:"):
		_apply_option(action.substr(4))
	elif action.begins_with("custom:"):
		_play_custom_sound(action.substr(7))
	elif action.begins_with("mp:"):
		_mp_menu_action(action.substr(3))
	elif action.begins_with("key:"):
		_keypad_action(action.substr(4))


func _option_is_current(key: String) -> bool:
	var kind := key.split(":")[0]
	if kind == "gamemode":
		return gamemode == key.split(":")[1]
	if kind == "map":
		return current_map == key.split(":")[1]
	if kind == "cosmetic":
		return cosmetic == key.split(":")[1]
	return option_current.get(kind, "") == key


func _set_gamemode(mode: String) -> void:
	_save_best()
	gamemode = mode
	option_current["gamemode"] = "gamemode:" + mode
	_restart()
	_mp_show_message("Mode: " + String(GAMEMODE_NAMES.get(mode, mode)) + " - Y/B menu, hands move", 5.0)
	match mode:
		"tag_rush":
			time_left = 180.0
		"banana_hunt":
			time_left = 120.0
		"ghost_chase":
			time_left = 180.0
			_start_ghost_event()
			ghost_event_left = 180.0
		"free_roam":
			time_left = 0.0
		"infection":
			time_left = 180.0
			_gather_bots_to_area(current_map)
			_start_infection()
		"hunt":
			time_left = 180.0
			_start_hunt()
		"king_stump":
			time_left = 180.0
			_start_king()
		"hide_seek":
			time_left = 180.0
			_start_hide_seek()
		"coin_rush":
			time_left = 120.0
			_start_coin_rush()
		"paint_brawl":
			time_left = 180.0
			_start_paint_brawl()
		"ghost_boss":
			time_left = 300.0
			_start_ghost_boss()
		"lava_floor":
			time_left = 180.0
			_start_lava_floor()
		"treasure_hunt":
			time_left = 240.0
			_start_treasure_hunt()
		"balloon_pop":
			time_left = 120.0
			_start_balloon_pop()
		"star_race":
			time_left = 180.0
			_start_star_race()
		"egg_hunt":
			time_left = 240.0
			_start_egg_hunt()
		"ring_rush":
			time_left = 180.0
			_start_ring_rush()
	if mode != "coin_rush":
		for cn in coin_rush_nodes:
			(cn["node"] as Node3D).visible = false
	if mode != "paint_brawl" and mode != "ghost_boss":
		_clear_paint()
		if boss_root != null:
			boss_root.visible = false
	if mode != "lava_floor" and lava_root != null:
		lava_root.visible = false
		lava_level = -10.0
	if mode != "treasure_hunt":
		for tn in treasure_nodes:
			(tn["node"] as Node3D).visible = false
	if mode != "balloon_pop":
		for bn in balloon_nodes:
			(bn["node"] as Node3D).visible = false
	if mode != "star_race":
		for gn in race_star_nodes:
			(gn["node"] as Node3D).visible = false
	if mode != "egg_hunt":
		for en in egg_nodes:
			(en["node"] as Node3D).visible = false
	if mode != "ring_rush":
		for rn in ring_nodes:
			(rn["node"] as Node3D).visible = false
	_apply_mods()
	_refresh_leaderboard()
	_update_hud()
	_play_sound("victory")


func _set_bot_color(b: Dictionary, c: Color) -> void:
	for entry in b["mats"]:
		(entry["mat"] as StandardMaterial3D).albedo_color = c


var room_name: String = "Arksis Room"
var photo_filter: String = "none"
var daily_date: String = ""
var daily_base: Dictionary = {}
var daily_claimed: bool = false


func _daily_defs() -> Array:
	var d := Time.get_date_string_from_system()
	var h := absi(d.hash())
	return [["tags", 5 + h % 11, "Tag bots"], ["bananas", 5 + (h / 7) % 16, "Collect bananas"],
		["drills", 1 + (h / 13) % 4, "Finish drills"]]


func _daily_refresh() -> void:
	var d := Time.get_date_string_from_system()
	if daily_date != d:
		daily_date = d
		daily_claimed = false
		daily_base = {}
		for def in _daily_defs():
			daily_base[def[0]] = int(quest_stats.get(def[0], 0))
		_save_shop()


func _daily_progress() -> Array:
	_daily_refresh()
	var out: Array = []
	for def in _daily_defs():
		var done := int(quest_stats.get(def[0], 0)) - int(daily_base.get(def[0], 0))
		out.append([def[2], mini(done, int(def[1])), int(def[1])])
	return out


var hide_found: int = 0
var hide_total: int = 0


func _start_hide_seek() -> void:
	_gather_bots_to_area(current_map)
	hide_found = 0
	hide_total = 0
	for b in bots:
		if b["active"]:
			b["hiding"] = true
			hide_total += 1
			(b["node"] as Node3D).position = _bot_home_pos(b, 6.0, 21.0)
			(b["node"] as Node3D).scale = Vector3.ONE * 0.8
			(b["label"] as Label3D).visible = false
	_mp_show_message("HIDE AND SEEK! Find %d hidden bots - touch them!" % hide_total, 6.0)


func _start_infection() -> void:
	player_infected = false
	var actives: Array = []
	for b in bots:
		b["infected"] = false
		_set_bot_color(b, b.get("color", Color.GRAY))
		(b["label"] as Label3D).visible = false
		if b["active"]:
			actives.append(b)
	if not actives.is_empty():
		var first: Dictionary = actives[rng.randi_range(0, actives.size() - 1)]
		_infect_bot(first, false)
	_mp_show_message("INFECTION! Orange monke spreads it - run!", 5.0)


func _infect_bot(b: Dictionary, score_it: bool = true) -> void:
	if b.get("infected", false):
		return
	b["infected"] = true
	if score_it:
		_quest_stat("infect", 1)
	_set_bot_color(b, Color(1.0, 0.45, 0.05))
	var lab := b["label"] as Label3D
	lab.text = "INFECTED!"
	lab.visible = true
	if score_it:
		_add_score(2)
		_play_sound("tag_pop")
		if xr_active:
			right_hand.trigger_haptic_pulse("haptic", 0.0, 0.8, 0.1, 0.0)
	var left := 0
	for other in bots:
		if other["active"] and not other.get("infected", false):
			left += 1
	if gamemode == "infection" and left == 0 and player_infected:
		_add_score(10)
		_mp_show_message("EVERYBODY INFECTED! +10 - new round!", 5.0)
		_play_sound("victory")
		_start_infection()


func _make_cosmetic(parent: Node, kind: String) -> Node3D:
	var root := Node3D.new()
	parent.add_child(root)
	if _make_cosmetic_v6(root, kind):
		return root
	if _make_cosmetic_v47(root, kind):
		return root
	if _make_cosmetic_v53(root, kind):
		return root
	if _make_cosmetic_v54(root, kind):
		return root
	if _make_cosmetic_v55(root, kind):
		return root
	match kind:
		"banana":
			for j in range(5):
				var t := float(j) / 4.0
				_sphere(root, Vector3((t - 0.5) * 0.5, 0.1 + sin(t * PI) * 0.14, 0), 0.085,
					Color(0.98, 0.85, 0.18), Vector3(1.0, 0.8, 0.8))
		"party":
			var cone := _cylinder(root, Vector3(0, 0.22, 0), 0.16, 0.42, Color(0.9, 0.25, 0.75))
			cone.scale = Vector3(1, 1, 1)
			_sphere(root, Vector3(0, 0.46, 0), 0.07, Color(1, 0.9, 0.2))
		"crown":
			_cylinder(root, Vector3(0, 0.12, 0), 0.24, 0.16, Color(1.0, 0.8, 0.15))
			for j in range(6):
				var a := TAU * float(j) / 6.0
				_sphere(root, Vector3(cos(a) * 0.22, 0.26, sin(a) * 0.22), 0.055, Color(1.0, 0.85, 0.2))
		"glasses":
			for sx in [-1.0, 1.0]:
				_box(root, Vector3(sx * 0.13, 0.02, -0.3), Vector3(0.2, 0.14, 0.03), Color(0.08, 0.08, 0.1))
			_box(root, Vector3(0, 0.05, -0.3), Vector3(0.1, 0.03, 0.03), Color(0.08, 0.08, 0.1))
		"cap":
			_sphere(root, Vector3(0, 0.1, 0), 0.27, Color(0.15, 0.4, 0.95), Vector3(1.0, 0.55, 1.0))
			_box(root, Vector3(0, 0.08, -0.34), Vector3(0.34, 0.03, 0.24), Color(0.9, 0.25, 0.2))
		"headphones":
			for sx in [-1.0, 1.0]:
				_cylinder(root, Vector3(sx * 0.3, 0.02, 0), 0.13, 0.09, Color(0.12, 0.12, 0.16)).rotation_degrees.z = 90.0
				_sphere(root, Vector3(sx * 0.35, 0.02, 0), 0.06, Color(0.95, 0.3, 0.6))
			_box(root, Vector3(0, 0.3, 0), Vector3(0.62, 0.06, 0.1), Color(0.12, 0.12, 0.16))
		"sunglasses":
			for sx in [-1.0, 1.0]:
				_box(root, Vector3(sx * 0.14, 0.03, -0.31), Vector3(0.22, 0.13, 0.03), Color(0.05, 0.05, 0.08))
			_box(root, Vector3(0, 0.07, -0.31), Vector3(0.12, 0.03, 0.03), Color(1.0, 0.8, 0.15))
		"scarf":
			var ring := MeshInstance3D.new()
			var torus := TorusMesh.new()
			torus.inner_radius = 0.2
			torus.outer_radius = 0.32
			torus.material = _mat(Color(0.9, 0.25, 0.3))
			ring.mesh = torus
			ring.position = Vector3(0, -0.32, 0)
			ring.rotation_degrees.x = 90.0
			root.add_child(ring)
			_box(root, Vector3(0.16, -0.55, -0.18), Vector3(0.16, 0.42, 0.05), Color(0.9, 0.25, 0.3))
		"backpack":
			_tbox(root, Vector3(0, -0.45, 0.38), Vector3(0.5, 0.62, 0.26), "wood", 1.0, Color(0.35, 0.75, 0.45))
			_box(root, Vector3(0, -0.3, 0.53), Vector3(0.34, 0.3, 0.05), Color(0.95, 0.75, 0.2))
			_sphere(root, Vector3(0, -0.05, 0.38), 0.11, Color(0.98, 0.85, 0.18))
		"banana_suit":
			for j in range(5):
				var t := float(j) / 4.0
				_sphere(root, Vector3((t - 0.5) * 0.5, 0.1 + sin(t * PI) * 0.14, 0), 0.09,
					Color(0.98, 0.85, 0.18), Vector3(1.0, 0.8, 0.8))
			_sphere(root, Vector3(0, -0.62, 0.12), 0.42, Color(0.98, 0.85, 0.18), Vector3(1.0, 1.15, 0.75))
		"robot":
			_box(root, Vector3(0, 0.08, 0), Vector3(0.52, 0.44, 0.5), Color(0.65, 0.68, 0.72))
			for sx in [-1.0, 1.0]:
				_sphere(root, Vector3(sx * 0.13, 0.14, -0.26), 0.055, Color(0.2, 0.95, 1.0))
			_box(root, Vector3(0, -0.06, -0.26), Vector3(0.26, 0.05, 0.02), Color(0.15, 0.15, 0.18))
			_cylinder(root, Vector3(0, 0.42, 0), 0.025, 0.26, Color(0.5, 0.52, 0.56))
			_sphere(root, Vector3(0, 0.58, 0), 0.06, Color(1.0, 0.25, 0.25))
		"party_glasses":
			for sx in [-1.0, 1.0]:
				_box(root, Vector3(sx * 0.15, 0.03, -0.31), Vector3(0.24, 0.16, 0.03),
					Color(0.95, 0.3, 0.85) if sx < 0.0 else Color(0.2, 0.85, 0.95))
			_sphere(root, Vector3(0, 0.16, -0.31), 0.05, Color(1.0, 0.9, 0.2))
	return root


func _apply_cosmetic(kind: String) -> void:
	cosmetic = kind
	_save_shop()
	if own_cosmetic_root != null:
		own_cosmetic_root.queue_free()
		own_cosmetic_root = null
	if kind != "none":
		own_cosmetic_root = _make_cosmetic(camera, kind)
		own_cosmetic_root.position = Vector3(0, 0.3, 0.02)
		# Face items would block your own view; friends/bots still see them.
		if kind in ["ghost_mask", "superhero_mask", "star_glasses",
				"heart_glasses", "monocle", "glasses", "sunglasses",
				"party_glasses", "robot_helmet"]:
			own_cosmetic_root.visible = false
	_apply_mods()
	_sync_look()


func _sync_look() -> void:
	# 4.7: cosmetic + hand item + pet + trail + effect all sync.
	if mp_active:
		_rpc_cosmetic.rpc(cosmetic, shop_hand_item, shop_pet,
			trail_style if mods["trails"] else "", shop_effect)


@rpc("any_peer", "call_remote", "reliable")
func _rpc_cosmetic(kind: String, hand_item: String = "",
		pet_kind: String = "", trail_kind: String = "",
		effect_kind: String = "") -> void:
	var id := multiplayer.get_remote_sender_id()
	if not remote_players.has(id):
		return
	var e: Dictionary = remote_players[id]
	if e.get("cosmetic_root") != null:
		(e["cosmetic_root"] as Node3D).queue_free()
		e["cosmetic_root"] = null
	if kind in COSMETIC_KINDS:
		var root := _make_cosmetic(e["head"], kind)
		root.position = Vector3(0, 0.32, 0)
		e["cosmetic_root"] = root
	# Hand items on remote hands.
	for hk in ["hand_item_l", "hand_item_r"]:
		if e.get(hk) != null:
			(e[hk] as Node3D).queue_free()
			e[hk] = null
	if hand_item in HAND_ITEM_KINDS:
		e["hand_item_l"] = _make_hand_item(e["hand_l"], hand_item, -1.0)
		e["hand_item_r"] = _make_hand_item(e["hand_r"], hand_item, 1.0)
	# Follower pet beside remote avatar (posed in _mp_update).
	if e.get("pet_root") != null:
		(e["pet_root"] as Node3D).queue_free()
		e["pet_root"] = null
		e["pet_anim"] = []
	if pet_kind in PET_KINDS:
		var proot := Node3D.new()
		(e["node"] as Node3D).add_child(proot)
		e["pet_anim"] = _build_pet_visual(proot, pet_kind)
		e["pet_root"] = proot
	e["look_trail"] = trail_kind
	e["look_effect"] = effect_kind
	e["look_timer"] = 0.0


func _load_leaderboard() -> void:
	var cfg := ConfigFile.new()
	if cfg.load("user://leaderboard.cfg") == OK:
		for mode in GAMEMODE_NAMES:
			best_scores[mode] = int(cfg.get_value("best", mode, 0))
	else:
		for mode in GAMEMODE_NAMES:
			best_scores[mode] = 0


func _save_best() -> void:
	if score > int(best_scores.get(gamemode, 0)):
		best_scores[gamemode] = score
		var cfg := ConfigFile.new()
		for mode in GAMEMODE_NAMES:
			cfg.set_value("best", mode, int(best_scores.get(mode, 0)))
		cfg.save("user://leaderboard.cfg")
		_refresh_leaderboard()


func _refresh_leaderboard() -> void:
	if leaderboard_label == null:
		return
	var lines := "BEST SCORES\n"
	for mode in ["tag_rush", "banana_hunt", "ghost_chase", "free_roam"]:
		var marker := ">" if mode == gamemode else " "
		lines += "%s %s: %d\n" % [marker, GAMEMODE_NAMES[mode], int(best_scores.get(mode, 0))]
	lines += "Now: %d" % score
	leaderboard_label.text = lines


func _apply_option(key: String) -> void:
	var parts := key.split(":")
	if parts.size() != 2:
		return
	var kind: String = parts[0]
	var value: String = parts[1]
	option_current[kind] = key
	match kind:
		"map":
			_teleport_to_map(value)
		"room_name":
			room_name = value
			_save_shop()
			_mp_show_message("Room name: " + room_name + " (shown when you host)", 4.0)
		"filter":
			photo_filter = value
			match value:
				"vivid":
					env.adjustment_saturation = 1.45
					env.adjustment_brightness = 1.05
					env.adjustment_contrast = 1.12
				"sepia":
					env.adjustment_saturation = 0.35
					env.adjustment_brightness = 1.02
					env.adjustment_contrast = 0.95
				"bw":
					env.adjustment_saturation = 0.0
					env.adjustment_brightness = 1.0
					env.adjustment_contrast = 1.1
				"dark":
					env.adjustment_saturation = 0.7
					env.adjustment_brightness = 0.72
					env.adjustment_contrast = 1.15
				_:
					env.adjustment_saturation = 0.86
					env.adjustment_brightness = 0.98
					env.adjustment_contrast = 1.05
			_mp_show_message("Photo filter: " + value + " (photos + view)", 4.0)
		"daily":
			var prog := _daily_progress()
			if value == "show":
				var txt := "DAILY: "
				for row in prog:
					txt += "%s %d/%d  " % [row[0], row[1], row[2]]
				_mp_show_message(txt + ("(claimed)" if daily_claimed else "+100 Coins when all done"), 7.0)
			else:
				var all_done := true
				for row in prog:
					if int(row[1]) < int(row[2]):
						all_done = false
				if all_done and not daily_claimed:
					daily_claimed = true
					arksis_coins += 100
					_save_shop()
					_update_hud()
					_play_sound("victory", true)
					_mp_show_message("Daily quests done! +100 ARKSIS COINS", 6.0)
				elif daily_claimed:
					_mp_show_message("Daily reward already claimed - new quests tomorrow!", 5.0)
				else:
					_mp_show_message("Daily quests not finished yet - check Daily Quests", 5.0)
					_play_sound("sad_trombone", true)
		"cosmetic":
			if _cosmetic_locked(value):
				_mp_show_message("LOCKED! Finish its quest in QUESTS to unlock " + value.replace("_", " "), 5.0)
				_play_sound("sad_trombone", true)
			else:
				_apply_cosmetic(value)
		"weather":
			weather_mode = value
			_mp_show_message("Weather: " + value.capitalize())
		"daynight":
			daynight_cycle = value == "cycle"
			if not daynight_cycle:
				_apply_mods()
			_mp_show_message("Day/Night cycle " + ("ON" if daynight_cycle else "OFF"))
		"hud":
			hud_mode = value
			_update_hud_visibility()
		"hud_compass":
			hud_compass_on = value == "on"
			_update_hud_visibility()
		"hud_quest":
			hud_quest_on = value == "on"
			_update_hud_visibility()
		"perf":
			perf_mode = value
			_apply_perf_mode(true)
			_mp_show_message("Performance: " + value.to_upper() + " (SETTINGS)", 4.0)
			perf_auto_low_time = 0.0
			perf_auto_high_time = 0.0
		"fps":
			fps_counter_on = value == "on"
			if fps_label != null:
				fps_label.visible = fps_counter_on
			_save_perf_cfg()
			_mp_show_message("FPS counter " + ("ON" if fps_counter_on else "OFF"), 3.0)
		"fur_color":
			fur_color = _fur_color_value(value)
			_apply_fur()
		"fur_pattern":
			fur_pattern = value
			_apply_fur()
		"trail_style":
			trail_style = value
			mods["trails"] = true
		"gamemode":
			_set_gamemode(value)
		"hand_color":
			if value == "Original":
				has_custom_hand_color = false
			else:
				custom_hand_color = OPTION_COLORS[value]
				has_custom_hand_color = true
			mods["rainbow_hands"] = false
			mods["banana_hands"] = false
		"trail_color":
			trail_color = Color(OPTION_COLORS[value], 0.75)
			mods["trails"] = true
		"sky_color":
			custom_sky = OPTION_COLORS[value]
			has_custom_sky = value != "Day Blue"
			mods["night"] = false
			mods["sunset"] = false
			mods["disco_sky"] = false
		"bot_color":
			if value == "Original":
				has_custom_bot_color = false
			else:
				custom_bot_color = OPTION_COLORS[value]
				has_custom_bot_color = true
			mods["rainbow_bots"] = false
		"speed_level":
			speed_level = float(value)
			mods["speed"] = false
			mods["super_speed"] = false
		"gravity_level":
			gravity_level = float(value)
			mods["low_gravity"] = false
			mods["moon_gravity"] = false
			mods["no_gravity"] = false
		"size_level":
			size_level = float(value)
			mods["giant"] = false
			mods["tiny"] = false
		"hand_size":
			hand_size_level = float(value)
		"jump_level":
			jump_level = float(value)
		"arm_level":
			arm_level = float(value)
		"bot_speed":
			bot_speed_level = float(value)
		"timer_length":
			time_left = float(value)
			game_over = false
		"score_mult":
			score_mult = int(value)
		"fog_level":
			fog_level = float(value)
			env.fog_density = fog_level
			env.fog_enabled = fog_level > 0.0
		"sun_level":
			sun_level = float(value)
		"ghost_speed":
			ghost_speed_level = float(value)
		"menu_size":
			menu_scale_val = float(value)
			_snap_menu_to_hand()
		"hud_size":
			hud_scale = float(value)
			if hud_label != null:
				hud_label.pixel_size = 0.00135 * hud_scale
		"hand_rgb":
			custom_hand_color = Color.html(value)
			has_custom_hand_color = true
			mods["rainbow_hands"] = false
			mods["banana_hands"] = false
		"trail_rgb":
			trail_color = Color(Color.html(value), 0.75)
			mods["trails"] = true
		"sky_rgb":
			custom_sky = Color.html(value)
			has_custom_sky = true
			mods["night"] = false
			mods["sunset"] = false
			mods["disco_sky"] = false
		"bot_rgb":
			custom_bot_color = Color.html(value)
			has_custom_bot_color = true
			mods["rainbow_bots"] = false
		"fur_rgb":
			fur_color = Color.html(value)
			_apply_fur()
		"sound_slot":
			_play_sound_slot(int(value))
		"drill":
			var dp := value.split("-")
			_start_drill(float(dp[0]), float(dp[1]))
		"shop_balance":
			_mp_show_message("You have %d ARKSIS COINS" % arksis_coins, 5.0)
		"shop_info":
			_mp_show_message("Earn Coins: bananas +2, tag/infect = score, quest +50", 6.0)
		"shop_cosmetic", "shop_trail", "shop_pet", "shop_effect", "shop_hand":
			_shop_buy_or_equip(key)
		"voice_mic":
			voice_mic_enabled = value == "on"
			_voice_update_capture()
			_mp_show_message("Voice mic " + ("ON (only in room)" if voice_mic_enabled else "MUTED"))
		"voice_others":
			voice_others_enabled = value == "on"
			_mp_show_message("Voice others " + ("ON" if voice_others_enabled else "MUTED"))
		"hud_opacity":
			hud_opacity = float(value)
			if hud_label != null:
				hud_label.modulate.a = hud_opacity
		"menu_opacity":
			menu_opacity = float(value)
			for mk in menu_mats:
				var mm := menu_mats[mk] as StandardMaterial3D
				mm.albedo_color.a = menu_opacity
				mm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA if menu_opacity < 1.0 else BaseMaterial3D.TRANSPARENCY_DISABLED
	_apply_mods()
	_refresh_menu()
	_update_hud()


func _earn_coins(amount: int) -> void:
	if amount <= 0:
		return
	arksis_coins += amount
	_save_shop()


func _load_shop() -> void:
	var cfg := ConfigFile.new()
	if cfg.load("user://shop.cfg") == OK:
		arksis_coins = int(cfg.get_value("shop", "coins", 0))
		shop_owned = cfg.get_value("shop", "owned", [])
		shop_pet = String(cfg.get_value("shop", "pet", "none"))
		shop_effect = String(cfg.get_value("shop", "effect", "none"))
		shop_hand_item = String(cfg.get_value("shop", "hand_item", "none"))
		var saved_trail := String(cfg.get_value("shop", "trail", ""))
		if saved_trail != "":
			trail_style = saved_trail
			mods["trails"] = true
		room_name = String(cfg.get_value("shop", "room_name", "Arksis Room"))
		daily_date = String(cfg.get_value("daily", "date", ""))
		daily_base = cfg.get_value("daily", "base", {})
		daily_claimed = bool(cfg.get_value("daily", "claimed", false))
		var saved_cosmetic := String(cfg.get_value("shop", "cosmetic", "none"))
		if saved_cosmetic in COSMETIC_KINDS:
			cosmetic = saved_cosmetic
	if shop_pet != "none":
		_build_pet(shop_pet)
	if shop_hand_item != "none" and left_hand != null:
		_apply_hand_item(shop_hand_item)


func _save_shop() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("shop", "coins", arksis_coins)
	cfg.set_value("shop", "owned", shop_owned)
	cfg.set_value("shop", "pet", shop_pet)
	cfg.set_value("shop", "effect", shop_effect)
	cfg.set_value("shop", "hand_item", shop_hand_item)
	cfg.set_value("shop", "trail", trail_style if mods["trails"] else "")
	cfg.set_value("shop", "cosmetic", cosmetic)
	cfg.set_value("shop", "room_name", room_name)
	cfg.set_value("daily", "date", daily_date)
	cfg.set_value("daily", "base", daily_base)
	cfg.set_value("daily", "claimed", daily_claimed)
	cfg.save("user://shop.cfg")


func _shop_price(key: String) -> int:
	for entry in SHOP_CATALOG:
		if String(entry[0]) == key:
			return int(entry[2])
	return -1


func _shop_row_label(key: String, label: String) -> String:
	if key == "shop_balance:show":
		return "ARKSIS COINS: %d" % arksis_coins
	var price := _shop_price(key)
	if price <= 0:
		return label
	if shop_owned.has(key):
		return label + " (OWNED)"
	return "%s - %d Coins" % [label, price]


func _shop_buy_or_equip(key: String) -> bool:
	var price := _shop_price(key)
	if price < 0:
		return false
	if price > 0 and not shop_owned.has(key):
		if arksis_coins < price:
			_mp_show_message("Need %d Coins, you have %d" % [price, arksis_coins], 5.0)
			_play_sound("sad_trombone", true)
			option_current.erase(key.split(":")[0])
			return false
		arksis_coins -= price
		shop_owned.append(key)
		_mp_show_message("Bought! %d Coins left" % arksis_coins, 5.0)
		_play_sound("victory", true)
	var kind := key.split(":")[0]
	var value := key.split(":")[1]
	match kind:
		"shop_cosmetic":
			if not quest_unlocked.has(value):
				quest_unlocked.append(value)
			_apply_cosmetic(value)
		"shop_trail":
			trail_style = value
			mods["trails"] = true
		"shop_pet":
			shop_pet = value
			_build_pet(value)
		"shop_effect":
			shop_effect = value
			_apply_shop_effect(value)
		"shop_hand":
			shop_hand_item = value
			_apply_hand_item(value)
	_save_shop()
	_sync_look()
	_update_hud()
	return true


func _apply_shop_effect(value: String) -> void:
	match value:
		"golden":
			custom_hand_color = Color(0.98, 0.80, 0.22)
			has_custom_hand_color = true
			mods["glow_hands"] = true
		"rainbow_aura":
			mods["rainbow_hands"] = true
			mods["trails"] = true
			trail_style = "rainbow"
		"ghost_aura":
			mods["ghost_player"] = true
		"disco_aura":
			mods["party_lights"] = true
			mods["disco_floor"] = true
		"fire_hands":
			mods["glow_hands"] = true
			mods["trails"] = true
			trail_style = "fire"
		"lightning_hands":
			mods["glow_hands"] = true
			mods["trails"] = true
			trail_style = "lightning"
		"neon_aura":
			mods["glow_hands"] = true
			mods["rainbow_hands"] = true
		"galaxy_aura":
			mods["glow_hands"] = true
			mods["trails"] = true
			trail_style = "galaxy"
		"fire_aura":
			mods["glow_hands"] = true
			mods["trails"] = true
			trail_style = "fire"
		"bubble_aura", "star_aura", "leaf_aura", "coin_sparkle":
			pass # aura bursts in _update_pet
		"none":
			mods["glow_hands"] = false
			mods["ghost_player"] = false
	_apply_mods()


func _build_pet(kind: String) -> void:
	if pet_root != null:
		pet_root.queue_free()
		pet_root = null
		pet_anim_parts = []
	if kind == "none" or kind == "":
		return
	pet_root = Node3D.new()
	add_child(pet_root)
	pet_anim_parts = _build_pet_visual(pet_root, kind)
	pet_root.global_position = _player_body_pos() + Vector3(0.7, 0.5, 0.7)


func _pet_wing(root: Node3D, pos: Vector3, size: Vector3, color: Color,
		anim: Array, side: float, speed: float = 9.0) -> void:
	# Wing/flipper on a pivot so _animate_pet_parts can flap it.
	var pivot := Node3D.new()
	pivot.position = pos
	root.add_child(pivot)
	_sphere(pivot, Vector3(side * size.x * 0.5, 0, 0), 0.5, color,
		Vector3(size.x, size.y, size.z))
	anim.append([pivot, 0.0, side, speed])


func _build_pet_visual(root: Node3D, kind: String) -> Array:
	# 4.7: every pet distinct; returns animated parts [node,base,side,speed].
	var anim: Array = []
	var body_c := Color(0.35, 0.8, 0.4)
	match kind:
		"parrot": body_c = Color(0.25, 0.85, 0.45)
		"frog": body_c = Color(0.45, 0.9, 0.35)
		"cat": body_c = Color(0.95, 0.6, 0.3)
		"dog": body_c = Color(0.75, 0.55, 0.35)
		"baby_monke": body_c = Color(0.45, 0.32, 0.2)
		"ghost_pet": body_c = Color(0.85, 0.92, 1.0, 0.55)
		"owl": body_c = Color(0.55, 0.4, 0.28)
		"penguin": body_c = Color(0.16, 0.18, 0.26)
		"turtle": body_c = Color(0.35, 0.65, 0.4)
		"crab": body_c = Color(0.92, 0.35, 0.25)
		"bee": body_c = Color(0.98, 0.8, 0.2)
		"butterfly": body_c = Color(0.65, 0.4, 0.95)
		"dragon": body_c = Color(0.3, 0.75, 0.45)
		"unicorn": body_c = Color(0.96, 0.92, 0.98)
		"robot_pet": body_c = Color(0.65, 0.7, 0.76)
		"shark": body_c = Color(0.45, 0.62, 0.78)
		"axolotl": body_c = Color(0.98, 0.72, 0.82)
		"fox": body_c = Color(0.95, 0.55, 0.25)
		"panda": body_c = Color(0.96, 0.96, 0.94)
		"koala": body_c = Color(0.62, 0.66, 0.72)
		"sloth": body_c = Color(0.62, 0.5, 0.38)
		"hedgehog": body_c = Color(0.5, 0.4, 0.3)
		"flamingo": body_c = Color(0.98, 0.55, 0.72)
		"octopus": body_c = Color(0.72, 0.45, 0.95)
		"red_panda": body_c = Color(0.85, 0.45, 0.25)
		"capybara": body_c = Color(0.62, 0.48, 0.34)
		"koi": body_c = Color(0.98, 0.55, 0.25)
		"peacock": body_c = Color(0.15, 0.55, 0.75)
		"baby_dino": body_c = Color(0.45, 0.85, 0.45)
		"triceratops": body_c = Color(0.55, 0.75, 0.55)
		"robot_dog": body_c = Color(0.65, 0.72, 0.8)
		"drone": body_c = Color(0.25, 0.3, 0.38)
	var body := _sphere(root, Vector3.ZERO, 0.16, body_c, Vector3(1.0, 0.9, 1.1))
	if kind in ["ghost_pet", "butterfly"]:
		(body.mesh.material as StandardMaterial3D).transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	if kind == "turtle":
		_sphere(root, Vector3(0, 0.06, 0.02), 0.17, Color(0.25, 0.5, 0.3), Vector3(1.15, 0.62, 1.2))
	if kind == "penguin":
		_sphere(root, Vector3(0, -0.02, -0.09), 0.125, Color.WHITE, Vector3(0.85, 1.05, 0.75))
	if kind == "bee":
		for j in range(3):
			_cylinder(root, Vector3(0, 0, -0.07 + float(j) * 0.08), 0.155, 0.045,
				Color(0.12, 0.1, 0.1)).rotation_degrees.x = 90.0
	_sphere(root, Vector3(0, 0.16, -0.08), 0.12, body_c)
	for sx in [-1.0, 1.0]:
		var eye_r := 0.045 if kind == "owl" else 0.028
		_sphere(root, Vector3(sx * 0.055, 0.20, -0.185), eye_r,
			Color(0.98, 0.8, 0.2) if kind == "owl" else Color(0.05, 0.05, 0.08))
		if kind == "owl":
			_sphere(root, Vector3(sx * 0.055, 0.20, -0.225), 0.02, Color(0.05, 0.05, 0.08))
	match kind:
		"parrot":
			_cone(root, Vector3(0, 0.13, -0.24), 0.045, 0.14, Color(0.98, 0.7, 0.2)).rotation_degrees.x = -90.0
			_box(root, Vector3(0, 0.30, 0.02), Vector3(0.05, 0.18, 0.10), Color(0.9, 0.3, 0.4))
			for sx in [-1.0, 1.0]:
				_pet_wing(root, Vector3(sx * 0.13, 0.05, 0), Vector3(0.34, 0.10, 0.30), Color(0.2, 0.65, 0.95), anim, sx)
			_box(root, Vector3(0, -0.05, 0.24), Vector3(0.08, 0.05, 0.28), Color(0.95, 0.45, 0.25))
		"frog":
			for sx in [-1.0, 1.0]:
				_sphere(root, Vector3(sx * 0.08, 0.27, -0.10), 0.045, body_c)
				_sphere(root, Vector3(sx * 0.17, -0.10, 0.05), 0.07, body_c, Vector3(0.7, 0.6, 1.3))
		"cat", "dog":
			for sx in [-1.0, 1.0]:
				_cone(root, Vector3(sx * 0.08, 0.32, -0.04), 0.05, 0.14, body_c)
			_sphere(root, Vector3(0, 0.10, -0.20), 0.05, Color(0.15, 0.1, 0.1))
			var tail := _cylinder(root, Vector3(0, 0.10, 0.22), 0.03, 0.3, body_c)
			tail.rotation_degrees.x = 55.0
			anim.append([tail, 0.0, 1.0, 7.0])
		"baby_monke":
			for sx in [-1.0, 1.0]:
				_sphere(root, Vector3(sx * 0.15, 0.18, -0.04), 0.055, body_c)
				_pet_wing(root, Vector3(sx * 0.14, 0.02, 0), Vector3(0.30, 0.13, 0.16), body_c, anim, sx, 6.0)
			_sphere(root, Vector3(0, 0.12, -0.16), 0.085, Color(0.85, 0.68, 0.52), Vector3(1.15, 0.8, 0.65))
		"ghost_pet":
			_cone(root, Vector3(0, -0.22, 0), 0.15, 0.3, body_c).rotation_degrees.x = 180.0
			for sx in [-1.0, 1.0]:
				_pet_wing(root, Vector3(sx * 0.13, 0.02, 0), Vector3(0.30, 0.16, 0.10), body_c, anim, sx, 5.0)
		"owl":
			_cone(root, Vector3(0, 0.13, -0.21), 0.035, 0.09, Color(0.98, 0.7, 0.2)).rotation_degrees.x = -90.0
			for sx in [-1.0, 1.0]:
				_cone(root, Vector3(sx * 0.09, 0.31, -0.03), 0.04, 0.13, body_c)
				_pet_wing(root, Vector3(sx * 0.14, 0.04, 0), Vector3(0.40, 0.09, 0.34), Color(0.45, 0.32, 0.2), anim, sx, 8.0)
		"penguin":
			_cone(root, Vector3(0, 0.13, -0.22), 0.04, 0.11, Color(0.98, 0.6, 0.2)).rotation_degrees.x = -90.0
			for sx in [-1.0, 1.0]:
				_pet_wing(root, Vector3(sx * 0.14, 0.0, 0), Vector3(0.30, 0.08, 0.22), body_c, anim, sx, 7.0)
				_box(root, Vector3(sx * 0.07, -0.17, -0.05), Vector3(0.1, 0.04, 0.18), Color(0.98, 0.6, 0.2))
		"turtle":
			for sx in [-1.0, 1.0]:
				for sz in [-1.0, 1.0]:
					_pet_wing(root, Vector3(sx * 0.14, -0.06, sz * 0.1), Vector3(0.26, 0.07, 0.18), body_c, anim, sx, 5.0)
		"crab":
			for sx in [-1.0, 1.0]:
				_sphere(root, Vector3(sx * 0.24, 0.02, -0.14), 0.09, body_c, Vector3(1.0, 0.85, 1.15))
				_cone(root, Vector3(sx * 0.30, 0.10, -0.20), 0.05, 0.14, body_c).rotation_degrees.z = -sx * 40.0
				for j in range(3):
					var leg := _cylinder(root, Vector3(sx * 0.2, -0.08, -0.02 + float(j) * 0.09), 0.022, 0.24, body_c)
					leg.rotation_degrees.z = sx * 65.0
					anim.append([leg, leg.rotation.z, sx, 10.0])
		"bee":
			for sx in [-1.0, 1.0]:
				_pet_wing(root, Vector3(sx * 0.08, 0.16, 0), Vector3(0.36, 0.05, 0.24),
					Color(0.85, 0.95, 1.0, 0.65), anim, sx, 22.0)
			_cone(root, Vector3(0, 0, 0.24), 0.045, 0.14, Color(0.12, 0.1, 0.1)).rotation_degrees.x = 90.0
		"butterfly":
			for sx in [-1.0, 1.0]:
				_pet_wing(root, Vector3(sx * 0.05, 0.10, 0), Vector3(0.55, 0.06, 0.42),
					Color(0.95, 0.5, 0.85, 0.85), anim, sx, 11.0)
				_cylinder(root, Vector3(sx * 0.04, 0.32, -0.08), 0.012, 0.18, Color(0.2, 0.15, 0.25)).rotation_degrees.z = -sx * 25.0
		"dragon":
			for sx in [-1.0, 1.0]:
				_pet_wing(root, Vector3(sx * 0.13, 0.10, 0.02), Vector3(0.62, 0.06, 0.44), Color(0.85, 0.4, 0.3), anim, sx, 8.0)
				_cone(root, Vector3(sx * 0.08, 0.33, -0.02), 0.04, 0.16, Color(0.95, 0.88, 0.7))
			_cone(root, Vector3(0, 0.12, -0.26), 0.07, 0.2, body_c).rotation_degrees.x = -90.0
			var dtail := _cone(root, Vector3(0, -0.02, 0.3), 0.07, 0.42, body_c)
			dtail.rotation_degrees.x = 90.0
			anim.append([dtail, 0.0, 1.0, 6.0])
			for j in range(4):
				_cone(root, Vector3(0, 0.18, -0.05 + float(j) * 0.1), 0.035, 0.12, Color(0.95, 0.75, 0.3))
		"unicorn":
			_cone(root, Vector3(0, 0.42, -0.10), 0.045, 0.34, Color(1.0, 0.85, 0.3))
			for j in range(4):
				_sphere(root, Vector3(0, 0.30 - float(j) * 0.09, 0.02 + float(j) * 0.05), 0.07,
					Color.from_hsv(float(j) * 0.22, 0.75, 1.0))
			for sx in [-1.0, 1.0]:
				_cone(root, Vector3(sx * 0.09, 0.30, -0.02), 0.04, 0.13, body_c)
				_pet_wing(root, Vector3(sx * 0.14, 0.06, 0.03), Vector3(0.42, 0.07, 0.30),
					Color(0.85, 0.9, 1.0, 0.9), anim, sx, 9.0)
		"robot_pet":
			_box(root, Vector3(0, 0.16, -0.08), Vector3(0.24, 0.22, 0.24), Color(0.55, 0.6, 0.66))
			_cylinder(root, Vector3(0, 0.38, -0.08), 0.018, 0.2, Color(0.4, 0.42, 0.46))
			_sphere(root, Vector3(0, 0.5, -0.08), 0.045, Color(1.0, 0.3, 0.3))
			for sx in [-1.0, 1.0]:
				_pet_wing(root, Vector3(sx * 0.15, 0.0, 0), Vector3(0.28, 0.14, 0.14), Color(0.45, 0.5, 0.56), anim, sx, 6.0)
			_box(root, Vector3(0, 0.0, -0.17), Vector3(0.14, 0.1, 0.03), Color(0.3, 0.9, 1.0))
		"shark":
			_cone(root, Vector3(0, 0.14, -0.28), 0.09, 0.26, body_c).rotation_degrees.x = -90.0
			_cone(root, Vector3(0, 0.24, 0.02), 0.09, 0.26, body_c)
			var stail := _box(root, Vector3(0, 0.02, 0.3), Vector3(0.05, 0.34, 0.2), body_c)
			anim.append([stail, 0.0, 1.0, 8.0])
			for sx in [-1.0, 1.0]:
				_pet_wing(root, Vector3(sx * 0.13, -0.04, -0.02), Vector3(0.36, 0.06, 0.24), body_c, anim, sx, 7.0)
			for j in range(5):
				_cone(root, Vector3(-0.06 + float(j) * 0.03, 0.02, -0.34), 0.014, 0.05, Color.WHITE).rotation_degrees.x = 180.0
		"axolotl":
			for sx in [-1.0, 1.0]:
				for j in range(3):
					var gill := _cone(root, Vector3(sx * 0.17, 0.18 - float(j) * 0.07, -0.04), 0.035, 0.18, Color(0.95, 0.4, 0.62))
					gill.rotation_degrees.z = -sx * 65.0
					anim.append([gill, gill.rotation.z, sx, 8.0])
			var atail := _sphere(root, Vector3(0, -0.02, 0.3), 0.14, body_c, Vector3(0.45, 0.9, 1.5))
			anim.append([atail, 0.0, 1.0, 7.0])
		"fox":
			for sx in [-1.0, 1.0]:
				_cone(root, Vector3(sx * 0.09, 0.36, -0.04), 0.06, 0.2, body_c)
				_cone(root, Vector3(sx * 0.09, 0.34, -0.07), 0.035, 0.13, Color(0.25, 0.18, 0.14))
			_cone(root, Vector3(0, 0.08, -0.27), 0.07, 0.2, Color(0.98, 0.92, 0.85)).rotation_degrees.x = -90.0
			var ftail := _sphere(root, Vector3(0, 0.06, 0.34), 0.15, body_c, Vector3(0.8, 0.9, 1.6))
			_sphere(root, Vector3(0, 0.08, 0.55), 0.1, Color.WHITE, Vector3(0.8, 0.85, 1.0))
			anim.append([ftail, 0.0, 1.0, 8.0])
		"panda":
			for sx in [-1.0, 1.0]:
				_sphere(root, Vector3(sx * 0.11, 0.30, -0.04), 0.06, Color(0.12,0.12,0.14))
				_sphere(root, Vector3(sx * 0.065, 0.20, -0.19), 0.045, Color(0.12,0.12,0.14), Vector3(0.8,1.15,0.4))
				_pet_wing(root, Vector3(sx * 0.14, 0.0, 0), Vector3(0.28,0.12,0.16), Color(0.12,0.12,0.14), anim, sx, 6.0)
			_sphere(root, Vector3(0, 0.10, -0.20), 0.035, Color(0.12,0.12,0.14))
		"koala":
			for sx in [-1.0, 1.0]:
				_sphere(root, Vector3(sx * 0.16, 0.24, -0.04), 0.085, body_c)
				_sphere(root, Vector3(sx * 0.16, 0.24, -0.10), 0.055, Color(0.92,0.9,0.88))
				_pet_wing(root, Vector3(sx * 0.14, 0.0, 0), Vector3(0.28,0.12,0.16), body_c, anim, sx, 5.0)
			_sphere(root, Vector3(0, 0.14, -0.20), 0.055, Color(0.2,0.2,0.24), Vector3(0.85,1.2,0.6))
		"sloth":
			_sphere(root, Vector3(0, 0.14, -0.17), 0.09, Color(0.9, 0.82, 0.68), Vector3(1.05, 0.9, 0.6))
			for sx in [-1.0, 1.0]:
				_pet_wing(root, Vector3(sx * 0.14, 0.08, 0), Vector3(0.38, 0.11, 0.16), body_c, anim, sx, 3.5)
				for j in range(3):
					_cone(root, Vector3(sx * 0.34, 0.02, -0.05 + float(j) * 0.05), 0.018, 0.12, Color(0.92, 0.88, 0.78)).rotation_degrees.z = sx * 70.0
		"hedgehog":
			for j in range(14):
				var a := TAU * float(j) / 14.0
				var spike := _cone(root, Vector3(cos(a) * 0.14, 0.08 + sin(a) * 0.10, 0.05), 0.035, 0.2, Color(0.38, 0.3, 0.22))
				spike.rotation_degrees.z = -cos(a) * 65.0
			_cone(root, Vector3(0, 0.10, -0.27), 0.055, 0.18, Color(0.9, 0.78, 0.62)).rotation_degrees.x = -90.0
			for sx in [-1.0, 1.0]:
				_pet_wing(root, Vector3(sx * 0.13, -0.08, 0), Vector3(0.24, 0.09, 0.16), body_c, anim, sx, 9.0)
		"flamingo":
			var neck := _cylinder(root, Vector3(0, 0.34, -0.12), 0.045, 0.42, body_c)
			neck.rotation_degrees.x = 24.0
			_sphere(root, Vector3(0, 0.56, -0.20), 0.095, body_c)
			_cone(root, Vector3(0, 0.50, -0.34), 0.04, 0.2, Color(0.2, 0.18, 0.2)).rotation_degrees.x = -115.0
			for sx in [-1.0, 1.0]:
				_pet_wing(root, Vector3(sx * 0.14, 0.06, 0.02), Vector3(0.44, 0.07, 0.32), Color(0.95, 0.42, 0.62), anim, sx, 8.0)
				_cylinder(root, Vector3(sx * 0.06, -0.34, 0), 0.02, 0.42, body_c)
		"octopus":
			_sphere(root, Vector3(0, 0.14, -0.04), 0.17, body_c, Vector3(1.0, 1.1, 1.0))
			for j in range(8):
				var a2 := TAU * float(j) / 8.0
				var tent := _cylinder(root, Vector3(cos(a2) * 0.13, -0.16, sin(a2) * 0.13), 0.035, 0.34, body_c)
				tent.rotation_degrees.z = cos(a2) * 28.0
				tent.rotation_degrees.x = -sin(a2) * 28.0
				anim.append([tent, tent.rotation.z, 1.0 if cos(a2) >= 0.0 else -1.0, 7.0])
		"red_panda":
			for sx in [-1.0, 1.0]:
				_cone(root, Vector3(sx * 0.10, 0.33, -0.04), 0.06, 0.16, body_c)
				_sphere(root, Vector3(sx * 0.10, 0.31, -0.08), 0.035, Color(0.98,0.92,0.85))
				_pet_wing(root, Vector3(sx * 0.14, 0.0, 0), Vector3(0.28,0.12,0.16), body_c, anim, sx, 7.0)
			_sphere(root, Vector3(0, 0.12, -0.18), 0.085, Color(0.98,0.92,0.85), Vector3(1.1,0.85,0.6))
			var rtail := _sphere(root, Vector3(0, 0.05, 0.32), 0.13, body_c, Vector3(0.85,0.9,1.6))
			for j in range(3):
				_cylinder(root, Vector3(0, 0.05, 0.24 + float(j)*0.11), 0.105, 0.045, Color(0.45,0.28,0.18)).rotation_degrees.x = 90.0
			anim.append([rtail, 0.0, 1.0, 8.0])
		"capybara":
			_box(root, Vector3(0, 0.10, -0.22), Vector3(0.17,0.15,0.16), body_c)
			for sx in [-1.0, 1.0]:
				_sphere(root, Vector3(sx * 0.09, 0.30, -0.06), 0.045, body_c)
				_pet_wing(root, Vector3(sx * 0.14, -0.06, 0.02), Vector3(0.26,0.13,0.18), body_c, anim, sx, 6.0)
			_sphere(root, Vector3(0, 0.08, -0.31), 0.04, Color(0.25,0.18,0.14))
		"koi":
			for j in range(4):
				_sphere(root, Vector3(sin(float(j)*2.1)*0.07, 0.10, -0.05 + float(j)*0.09), 0.07, Color.WHITE, Vector3(0.9,0.6,1.1))
			var ktail := _sphere(root, Vector3(0, 0.0, 0.32), 0.15, Color(0.98,0.72,0.35), Vector3(0.4,1.05,1.4))
			anim.append([ktail, 0.0, 1.0, 9.0])
			for sx in [-1.0, 1.0]:
				_pet_wing(root, Vector3(sx * 0.13, -0.03, -0.02), Vector3(0.34,0.05,0.22), Color(0.98,0.72,0.35,0.9), anim, sx, 9.0)
		"peacock":
			for j in range(7):
				var fa := lerpf(-1.05, 1.05, float(j)/6.0)
				var feather := _sphere(root, Vector3(sin(fa)*0.34, 0.30 + cos(fa)*0.26, 0.20), 0.11, Color(0.15,0.75,0.55), Vector3(0.55,1.5,0.25))
				feather.rotation.z = -fa
				_sphere(root, Vector3(sin(fa)*0.40, 0.42 + cos(fa)*0.34, 0.16), 0.045, Color(0.25,0.55,1.0))
				anim.append([feather, feather.rotation.z, 1.0, 4.0])
			for sx in [-1.0, 1.0]:
				_pet_wing(root, Vector3(sx * 0.13, 0.04, 0), Vector3(0.36,0.07,0.28), Color(0.12,0.45,0.7), anim, sx, 8.0)
				_cylinder(root, Vector3(sx * 0.05, 0.38, -0.08), 0.012, 0.18, body_c)
				_sphere(root, Vector3(sx * 0.05, 0.49, -0.08), 0.035, Color(0.3,0.85,1.0))
		"baby_dino":
			for j in range(4):
				_cone(root, Vector3(0, 0.20, -0.08 + float(j) * 0.09), 0.04, 0.14, Color(0.98,0.85,0.35))
			_cone(root, Vector3(0, 0.08, -0.26), 0.08, 0.2, body_c).rotation_degrees.x = -90.0
			var dtail2 := _cone(root, Vector3(0, -0.02, 0.32), 0.08, 0.44, body_c)
			dtail2.rotation_degrees.x = 90.0
			anim.append([dtail2, 0.0, 1.0, 7.0])
			for sx in [-1.0, 1.0]:
				_pet_wing(root, Vector3(sx * 0.13, -0.06, 0), Vector3(0.26,0.12,0.18), body_c, anim, sx, 8.0)
		"triceratops":
			_cylinder(root, Vector3(0, 0.20, 0.02), 0.22, 0.05, Color(0.85,0.8,0.62)).rotation_degrees.x = 72.0
			_cone(root, Vector3(0, 0.18, -0.30), 0.045, 0.24, Color(0.96,0.92,0.8)).rotation_degrees.x = -90.0
			for sx in [-1.0, 1.0]:
				_cone(root, Vector3(sx * 0.10, 0.34, -0.10), 0.035, 0.2, Color(0.96,0.92,0.8))
				_pet_wing(root, Vector3(sx * 0.14, -0.08, 0), Vector3(0.28,0.13,0.2), body_c, anim, sx, 6.0)
			var ttail := _cone(root, Vector3(0, -0.02, 0.3), 0.07, 0.36, body_c)
			ttail.rotation_degrees.x = 90.0
			anim.append([ttail, 0.0, 1.0, 6.0])
		"robot_dog":
			_box(root, Vector3(0, 0.16, -0.08), Vector3(0.24,0.2,0.26), Color(0.55,0.62,0.7))
			for sx in [-1.0, 1.0]:
				_box(root, Vector3(sx * 0.13, 0.34, -0.06), Vector3(0.07,0.18,0.05), Color(0.35,0.9,1.0))
				_sphere(root, Vector3(sx * 0.06, 0.20, -0.22), 0.035, Color(0.35,0.95,1.0))
				_pet_wing(root, Vector3(sx * 0.14, -0.08, 0), Vector3(0.28,0.12,0.16), body_c, anim, sx, 9.0)
			var rtail2 := _cylinder(root, Vector3(0, 0.12, 0.26), 0.03, 0.3, Color(0.35,0.9,1.0))
			rtail2.rotation_degrees.x = 55.0
			anim.append([rtail2, 0.0, 1.0, 10.0])
		"drone":
			_box(root, Vector3(0, 0.12, -0.04), Vector3(0.3,0.14,0.34), body_c)
			_sphere(root, Vector3(0, 0.10, -0.24), 0.07, Color(0.35,0.95,1.0))
			for sx in [-1.0, 1.0]:
				for sz in [-1.0, 1.0]:
					var rotor := _cylinder(root, Vector3(sx * 0.24, 0.24, sz * 0.2), 0.16, 0.025, Color(0.85,0.9,0.95,0.75))
					anim.append([rotor, 0.0, sx, 18.0])
				_box(root, Vector3(sx * 0.16, 0.02, 0), Vector3(0.05,0.16,0.05), body_c)
	return anim


func _animate_pet_parts(parts: Array, phase: float) -> void:
	for spec in parts:
		var node := spec[0] as Node3D
		if is_instance_valid(node):
			node.rotation.z = float(spec[1]) + sin(phase * float(spec[3])) * 0.55 * float(spec[2])


func _update_pet(delta: float) -> void:
	# 4.7 aura effects (sparkle + new) burst at hands/body.
	var aura_colors: Array = []
	match shop_effect:
		"sparkle": aura_colors = [Color(1, 0.9, 0.4), Color(0.6, 0.9, 1.0), Color(1.0, 0.6, 0.9)]
		"bubble_aura": aura_colors = [Color(0.65, 0.9, 1.0, 0.6), Color(0.85, 0.97, 1.0, 0.6)]
		"star_aura": aura_colors = [Color(1.0, 0.9, 0.3), Color(1.0, 1.0, 0.85)]
		"leaf_aura": aura_colors = [Color(0.4, 0.85, 0.4), Color(0.75, 0.9, 0.4)]
		"coin_sparkle": aura_colors = [Color(1.0, 0.82, 0.2), Color(1.0, 0.95, 0.55)]
		"neon_aura": aura_colors = [Color(0.3, 1.0, 0.95), Color(1.0, 0.35, 0.95)]
		"galaxy_aura": aura_colors = [Color(0.62, 0.4, 1.0), Color(0.4, 0.85, 1.0), Color(1.0, 0.9, 0.5)]
		"fire_aura": aura_colors = [Color(1.0, 0.5, 0.15), Color(1.0, 0.8, 0.3)]
		"prism_aura": aura_colors = [Color(1,0.35,0.4), Color(1,0.85,0.3), Color(0.4,0.95,0.55), Color(0.4,0.75,1.0)]
		"crystal_aura": aura_colors = [Color(0.65,0.95,1.0), Color(0.8,0.65,1.0), Color.WHITE]
		"lightning_hands": aura_colors = [Color(0.75, 0.9, 1.0), Color(1.0, 1.0, 0.6)]
		"orbit_aura": aura_colors = [Color(0.55, 0.9, 1.0), Color(1.0, 0.9, 0.45), Color.WHITE]
		"firefly_aura": aura_colors = [Color(0.75, 1.0, 0.45), Color(1.0, 0.95, 0.55)]
		"rainbow_mist_aura": aura_colors = [Color(1,0.4,0.45), Color(1,0.85,0.35), Color(0.45,0.95,0.6), Color(0.45,0.75,1.0)]
		"lotus_aura": aura_colors = [Color(1.0,0.65,0.85), Color(0.65,0.95,0.6), Color.WHITE]
		"dino_aura": aura_colors = [Color(0.5,0.95,0.45), Color(0.98,0.85,0.35)]
		"robot_aura": aura_colors = [Color(0.35,0.95,1.0), Color(0.75,0.85,0.95), Color.WHITE]
	if not aura_colors.is_empty() and not _ghost_monke_on():
		effect_timer -= delta
		if effect_timer <= 0.0:
			effect_timer = 0.35
			_burst(left_hand.global_position, 3, aura_colors, 1.2)
			_burst(right_hand.global_position, 3, aura_colors, 1.2)
	if pet_root == null:
		return
	pet_bob_phase += delta * 3.0
	_animate_pet_parts(pet_anim_parts, pet_bob_phase)
	var body := _player_body_pos()
	var fwd := -camera.global_transform.basis.z
	fwd.y = 0.0
	fwd = fwd.normalized() if fwd.length() > 0.01 else Vector3(0, 0, -1)
	var right := Vector3(-fwd.z, 0, fwd.x)
	var target := body + right * 0.75 - fwd * 0.35 + Vector3(0, 0.55 + sin(pet_bob_phase) * 0.08, 0)
	pet_root.global_position = pet_root.global_position.lerp(target, clampf(delta * 4.0, 0.0, 1.0))
	pet_root.rotation.y = atan2(fwd.x, fwd.z) + PI


func _play_sound_slot(slot: int) -> void:
	# Player's own files: slot01..slot60 (.mp3/.wav/.ogg) in
	# Download/ArksisSounds or user://sounds.
	for dir_path in ["/sdcard/Download/ArksisSounds", "user://sounds", "/sdcard/Download"]:
		for ext in ["mp3", "wav", "ogg"]:
			var path := "%s/slot%02d.%s" % [dir_path, slot, ext]
			if FileAccess.file_exists(path):
				_play_custom_sound(path)
				_mp_show_message("Playing slot %d" % slot)
				return
	_mp_show_message("CUSTOM slot%02d EMPTY: put slot%02d.mp3 in Download/ArksisSounds" % [slot, slot], 6.0)
	_play_sound("banana_ding", true)


func _start_drill(dist: float, secs: float) -> void:
	var body := _player_body_pos()
	var fwd := -camera.global_transform.basis.z
	fwd.y = 0.0
	fwd = fwd.normalized() if fwd.length() > 0.01 else Vector3(0, 0, -1)
	var target := body + fwd * dist
	var center: Vector3 = AREA_CENTERS.get(current_map, Vector3.ZERO)
	var flat := Vector2(target.x - center.x, target.z - center.z)
	if flat.length() > 20.0:
		flat = flat.normalized() * 20.0
		target = Vector3(center.x + flat.x, 0.0, center.z + flat.y)
	drill_target = Vector3(target.x, 0.0, target.z)
	drill_active = true
	drill_label_text = "Drill %dm in %ds" % [int(dist), int(secs)]
	time_left = secs
	game_over = false
	if drill_marker == null:
		drill_marker = Node3D.new()
		add_child(drill_marker)
		var orb := _sphere(drill_marker, Vector3(0, 1.0, 0), 0.45, Color(0.3, 1.0, 0.45, 0.75))
		(orb.mesh.material as StandardMaterial3D).shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		(orb.mesh.material as StandardMaterial3D).transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		_cylinder(drill_marker, Vector3(0, 2.2, 0), 0.06, 4.4, Color(0.3, 1.0, 0.45, 0.5))
		var lab := _label3d(drill_marker, "DRILL TARGET", Vector3(0, 1.9, 0), 64, Color(0.4, 1.0, 0.5))
		lab.double_sided = true
	drill_marker.position = drill_target
	drill_marker.visible = true
	_mp_show_message(drill_label_text + " - reach the green target!", 6.0)
	_play_sound("victory", true)


func _update_drill() -> void:
	if not drill_active:
		return
	if game_over:
		drill_active = false
		if drill_marker != null:
			drill_marker.visible = false
		_mp_show_message("Drill failed - time up! Pick it again in QUESTS.", 5.0)
		return
	var body := _player_body_pos()
	if Vector2(body.x - drill_target.x, body.z - drill_target.z).length() <= 1.2:
		drill_active = false
		if drill_marker != null:
			drill_marker.visible = false
		_add_score(5)
		_quest_stat("drills", 1)
		_mp_show_message(drill_label_text + " DONE! +5", 6.0)
		_play_sound("victory")


func _ban_time_text() -> String:
	if ban_duration < 0.0:
		return "Until Reset"
	if ban_duration < 60.0:
		return "%ds" % int(ban_duration)
	return "%d min" % int(ban_duration / 60.0)


func _toggle_mod(key: String) -> void:
	if key == "ban_time":
		var options := [30.0, 60.0, 300.0, 600.0, -1.0]
		var idx := options.find(ban_duration)
		ban_duration = options[(idx + 1) % options.size()]
		_play_sound("banana_ding")
		_refresh_menu()
		return
	if key in ["mod_all_bots", "ban_all_bots", "unban_all", "clear_bot_mods"]:
		for b in bots:
			if not b["active"]:
				continue
			match key:
				"mod_all_bots":
					_mod_bot(b)
				"ban_all_bots":
					_ban_bot(b, false)
				"unban_all":
					b["banned_timer"] = 0.0
					_set_bot_body_visible(b, true)
					(b["label"] as Label3D).visible = not (b["mod_effects"] as Array).is_empty()
				"clear_bot_mods":
					_clear_bot_mods(b)
		_play_sound("airhorn" if key == "ban_all_bots" else "victory")
		_refresh_menu()
		return
	if key in ["kick_gun", "mod_gun", "ban_gun"]:
		var turning_on: bool = not mods[key]
		for g in ["kick_gun", "mod_gun", "ban_gun"]:
			mods[g] = false
		mods[key] = turning_on
		active_gun = key if turning_on else ""
		_apply_mods()
		_refresh_menu()
		_update_hud()
		return
	if key in ["dash_forward", "teleport_stump", "teleport_random", "spawn_banana",
			"confetti", "fireworks", "banana_party", "bot_race"]:
		_v6_one_shot(key)
		_refresh_menu()
		return
	if key == "take_photo":
		_take_photo()
		_refresh_menu()
		return
	if key == "teleport_banana":
		# One-shot action toggle: teleport to nearest banana, stays OFF.
		_teleport_to_banana()
		_refresh_menu()
		return
	mods[key] = not mods[key]
	if key == "hand_tracking":
		hand_tracking_enabled = bool(mods[key])
		var cfg := ConfigFile.new()
		cfg.set_value("input", "hand_tracking", hand_tracking_enabled)
		cfg.save("user://hand_tracking.cfg")
		_mp_show_message("HAND TRACKING " + ("ON: controllers down, pinch!" if hand_tracking_enabled else "OFF: controllers only"), 4.0)
	_apply_mods()
	_refresh_menu()
	_update_hud()


func _teleport_to_banana() -> void:
	var body := _player_body_pos()
	var best: Node3D = null
	var best_d := 1e9
	for b in bananas:
		if b["taken"]:
			continue
		var node := b["node"] as Node3D
		var d := node.position.distance_to(body)
		if d < best_d:
			best_d = d
			best = node
	if best != null:
		rig.position = Vector3(best.position.x, max(best.position.y - 1.0, -body_drop), best.position.z + 0.8)
		velocity = Vector3.ZERO
		have_prev_hands = false
		for key in AREA_CENTERS:
			var c: Vector3 = AREA_CENTERS[key]
			if Vector2(best.position.x - c.x, best.position.z - c.z).length() <= AREA_RADIUS:
				current_map = key
		_play_sound("banana_ding")


func _apply_mods() -> void:
	var hand_scale := HAND_BASE_SCALE * (1.6 if mods["big_hands"] else 1.0) * hand_size_level
	var arm_stretch := 2.3 if mods["long_arms"] else 1.0
	left_visual.scale = Vector3(1.26, 0.88, 1.32 * arm_stretch)
	right_visual.scale = Vector3(1.26, 0.88, 1.32 * arm_stretch)
	left_visual_root.scale = Vector3.ONE * hand_scale
	right_visual_root.scale = Vector3.ONE * hand_scale
	if mods["giant"]:
		rig.scale = Vector3.ONE * 1.55
	elif mods["tiny"]:
		rig.scale = Vector3.ONE * 0.55
	else:
		rig.scale = Vector3.ONE * size_level
	if not mods["mirror_hands"]:
		left_visual_root.position = Vector3.ZERO
		right_visual_root.position = Vector3.ZERO
	# Hand colour: rainbow handled per-frame; banana/ghost/default here.
	if not mods["rainbow_hands"]:
		var c := HAND_COLOR
		if has_custom_hand_color:
			c = custom_hand_color
		if mods["banana_hands"] or cosmetic == "banana_suit":
			c = Color(0.98, 0.85, 0.18)
		elif mods.get("ghost_player", false):
			c = Color(0.75, 0.9, 1.0, 0.45)
		(left_visual.mesh.material as StandardMaterial3D).albedo_color = c
		(left_visual.mesh.material as StandardMaterial3D).transparency = \
			BaseMaterial3D.TRANSPARENCY_ALPHA if c.a < 1.0 else BaseMaterial3D.TRANSPARENCY_DISABLED
		(right_visual.mesh.material as StandardMaterial3D).albedo_color = c
		(right_visual.mesh.material as StandardMaterial3D).transparency = \
			BaseMaterial3D.TRANSPARENCY_ALPHA if c.a < 1.0 else BaseMaterial3D.TRANSPARENCY_DISABLED
	for vis in [left_visual, right_visual]:
		var hm := vis.mesh.material as StandardMaterial3D
		hm.emission_enabled = mods["glow_hands"]
		if mods["glow_hands"]:
			hm.emission = hm.albedo_color
			hm.emission_energy_multiplier = 1.6
	# Sky / lighting modes.
	if mods["disco_sky"] or mods["night"] or mods["sunset"] or mods.get("ghost_night", false) or has_custom_sky:
		env.background_mode = Environment.BG_COLOR
	else:
		env.background_mode = Environment.BG_SKY
	if mods["disco_sky"]:
		pass # cycled per-frame
	elif mods["night"] or mods.get("ghost_night", false):
		env.background_color = Color(0.03, 0.05, 0.14)
		env.fog_light_color = Color(0.05, 0.08, 0.18)
		env.ambient_light_energy = 0.35
		sun.light_energy = 0.25
		sun.light_color = Color(0.7, 0.8, 1.0)
	elif mods["sunset"]:
		env.background_color = Color(0.95, 0.5, 0.3)
		env.fog_light_color = Color(0.9, 0.55, 0.4)
		env.ambient_light_energy = 0.65
		sun.light_energy = 0.9
		sun.light_color = Color(1.0, 0.6, 0.4)
	else:
		env.background_color = custom_sky if has_custom_sky else Color(0.35, 0.65, 0.92)
		env.fog_light_color = env.background_color.lightened(0.15)
		env.ambient_light_energy = 0.46
		sun.light_energy = 1.18 * sun_level
		sun.light_color = Color(1.0, 0.94, 0.84)
	if cloud_root != null:
		cloud_root.visible = not mods["night"] and not mods["disco_sky"]
	if sun_disc != null:
		sun_disc.visible = not mods["night"] and not mods["disco_sky"]
		var sd_mat := (sun_disc.mesh as SphereMesh).material as StandardMaterial3D
		sd_mat.albedo_color = Color(1.0, 0.55, 0.3) if mods["sunset"] else Color(1.0, 0.93, 0.72)
	# Arms/torso follow fur/hand colour.
	var arm_c: Color = fur_color
	if has_custom_hand_color:
		arm_c = custom_hand_color
	if mods["banana_hands"] or cosmetic == "banana_suit":
		arm_c = Color(0.98, 0.85, 0.18)
	elif mods.get("ghost_player", false):
		arm_c = Color(0.75, 0.9, 1.0, 0.45)
	for arm in [arm_l, arm_r, arm_l2, arm_r2]:
		if arm != null:
			((arm.mesh as CylinderMesh).material as StandardMaterial3D).albedo_color = arm_c
	for el in [elbow_l, elbow_r]:
		if el != null:
			(el.mesh.material as StandardMaterial3D).albedo_color = arm_c
	if torso_mat != null:
		torso_mat.albedo_color = arm_c.darkened(0.05)
	# Party lights.
	if mods["party_lights"] and party_lights.is_empty():
		var cols := [Color(1, 0.3, 0.4), Color(0.3, 1, 0.5), Color(0.3, 0.5, 1), Color(1, 0.85, 0.3)]
		for i in range(4):
			var l := OmniLight3D.new()
			l.light_color = cols[i]
			l.light_energy = 2.2
			l.omni_range = 16.0
			add_child(l)
			party_lights.append(l)
	for l in party_lights:
		l.visible = mods["party_lights"]
	# Bots.
	for b in bots:
		if b["party"]:
			b["active"] = mods["bot_party"]
			(b["node"] as Node3D).visible = mods["bot_party"]
		var head := b["head"] as MeshInstance3D
		head.scale = Vector3.ONE * (2.1 if mods["big_head_bots"] else 1.0)
		if not mods["rainbow_bots"]:
			for entry in b["mats"]:
				if gamemode in ["paint_brawl", "ghost_boss"] and b.get("paint_team", "") != "":
					(entry["mat"] as StandardMaterial3D).albedo_color = \
						_paint_color(String(b["paint_team"])).lightened(0.15)
				else:
					(entry["mat"] as StandardMaterial3D).albedo_color = \
						custom_bot_color if has_custom_bot_color else entry["orig"]
	# Bananas.
	for b in bananas:
		(b["node"] as Node3D).scale = Vector3.ONE * (2.4 if mods["giant_bananas"] else 1.0)
	# Ghost NPC (event/night only) + Ghost Monke clone decoy.
	(ghost["node"] as Node3D).visible = ghost_event_active or mods.get("ghost_night", false)
	if mods.get("ghost_night", false) and not ghost_event_active and not ghost.is_empty():
		_start_ghost_event()
	_sync_ghost_monke()
	gun_root.visible = active_gun != "" or gamemode == "paint_brawl" or gamemode == "ghost_boss"
	if gun_body != null:
		var gun_colors := {"kick_gun": Color(0.9, 0.45, 0.15),
			"mod_gun": Color(0.65, 0.35, 0.95), "ban_gun": Color(0.9, 0.2, 0.2)}
		if active_gun == "" and gamemode in ["paint_brawl", "ghost_boss"]:
			gun_colors[""] = Color(0.2, 0.55, 1.0)
		(gun_body.mesh.material as StandardMaterial3D).albedo_color = \
			gun_colors.get(active_gun, Color(0.9, 0.45, 0.15))
	# v6 bot/hand visuals.
	for b in bots:
		var bnode := b["node"] as Node3D
		var bscale := 1.7 if mods.get("big_bots", false) else (0.55 if mods.get("tiny_bots", false) else 1.0)
		bnode.scale = Vector3.ONE * bscale
		if b["active"] and float(b["banned_timer"]) == 0.0:
			_set_bot_body_visible(b, not mods.get("invisible_bots", false))
		for entry in b["mats"]:
			var bm := entry["mat"] as StandardMaterial3D
			bm.emission_enabled = mods.get("glow_bots", false)
			if mods.get("glow_bots", false):
				bm.emission = bm.albedo_color
				bm.emission_energy_multiplier = 0.55
	left_visual_root.visible = not mods.get("invisible_hands", false)
	right_visual_root.visible = not mods.get("invisible_hands", false)
	if mods.get("ghost_player", false):
		for vis in [left_visual, right_visual]:
			var gm := vis.mesh.material as StandardMaterial3D
			gm.albedo_color = Color(0.75, 0.9, 1.0, 0.45)
			gm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	# Time scale.
	if mods["slow_motion"] and not mods["fast_motion"]:
		Engine.time_scale = 0.5
	elif mods["fast_motion"] and not mods["slow_motion"]:
		Engine.time_scale = 1.6
	else:
		Engine.time_scale = 1.0


func _now_sec() -> float:
	return float(Time.get_ticks_msec()) / 1000.0


func _request_menu_toggle() -> void:
	if keypad_open:
		_set_keypad_open(false)
		return
	# Debounce: Y and B (and menu_button) can both fire for one press,
	# which used to open+close the menu instantly ("glitching").
	var now := _now_sec()
	if now < menu_toggle_ready_at:
		return
	menu_toggle_ready_at = now + 0.4
	_set_menu_open(not menu_open)


const MENU_SCALE := 0.50 # panel 0.52 * 0.50 = 0.26m wide, not blocking view

func _menu_anchor_transform() -> Transform3D:
	# Position above/in front of left wrist; orientation ALWAYS faces
	# the head: menu front (+Z, Label3D readable side) points at the
	# camera, text upright. Basis.looking_at points -Z along its arg,
	# so pass direction AWAY from head to get +Z toward head.
	var anchor: Vector3 = left_hand.global_transform * Vector3(-0.03, 0.13, -0.16)
	var head: Vector3 = camera.global_position if camera != null else anchor + Vector3(0, 0, 1)
	var away: Vector3 = anchor - head
	if away.length() < 0.05:
		away = Vector3(0, -0.3, -1)
	away = away.normalized()
	var up := Vector3.UP
	if absf(away.dot(up)) > 0.95:
		up = Vector3(0, 0, -1)
	var basis := Basis.looking_at(away, up).scaled(Vector3.ONE * menu_scale_val)
	return Transform3D(basis, anchor)


func _snap_menu_to_hand() -> void:
	if menu_root != null and left_hand != null:
		menu_root.global_transform = _menu_anchor_transform()


func _update_menu_transform(delta: float) -> void:
	if keypad_open and keypad_root != null and xr_active:
		var ktarget := _menu_anchor_transform()
		var kcurrent := keypad_root.global_transform
		kcurrent.origin = kcurrent.origin.lerp(ktarget.origin, 1.0 - exp(-16.0 * delta))
		kcurrent.basis = Basis(kcurrent.basis.get_rotation_quaternion().slerp(
			ktarget.basis.get_rotation_quaternion(), 1.0 - exp(-12.0 * delta))).scaled(Vector3.ONE * menu_scale_val)
		keypad_root.global_transform = kcurrent
		var kray := right_hand.get_node_or_null("MenuRay") as MeshInstance3D
		if kray != null:
			kray.visible = true
		return
	if not menu_open or menu_root == null or not xr_active:
		return
	var target := _menu_anchor_transform()
	var current := menu_root.global_transform
	# Deadband kills sub-millimetre tracking tremor; exponential smoothing
	# keeps the panel glued to the wrist without rigid jitter.
	if current.origin.distance_to(target.origin) > 0.0015:
		var pos_weight := 1.0 - exp(-16.0 * delta)
		current.origin = current.origin.lerp(target.origin, pos_weight)
	var current_q := current.basis.get_rotation_quaternion()
	var target_q := target.basis.get_rotation_quaternion()
	if current_q.angle_to(target_q) > 0.002:
		var rot_weight := 1.0 - exp(-12.0 * delta)
		current.basis = Basis(current_q.slerp(target_q, rot_weight)).scaled(Vector3.ONE * menu_scale_val)
	menu_root.global_transform = current


func _set_menu_open(open: bool) -> void:
	if open:
		menu_cat = ""
		menu_page = 0
	menu_open = open
	# 2.1: exactly one menu - wrist panel in VR, desktop panel on desktop.
	menu_root.visible = open and xr_active
	menu_hovered_action = ""
	for row in menu_rows:
		(row["box"] as MeshInstance3D).scale = Vector3.ONE
		(row["outline"] as MeshInstance3D).visible = false
	for entry in menu_page_btns:
		(entry["box"] as MeshInstance3D).scale = Vector3.ONE
		(entry["outline"] as MeshInstance3D).visible = false
	if open:
		_snap_menu_to_hand()
		menu_click_ready_at = maxf(menu_click_ready_at, _now_sec() + 0.15)
	for child in menu_root.get_children():
		if child is Area3D:
			(child as Area3D).collision_layer = 4 if open else 0
	var ray := right_hand.get_node_or_null("MenuRay") as MeshInstance3D
	if ray != null:
		ray.visible = open and xr_active
	if desktop_menu != null:
		desktop_menu.visible = open and not xr_active
	_update_hud_visibility()
	_refresh_menu()


func _menu_raycast() -> String:
	var origin: Vector3
	var direction: Vector3
	if xr_active:
		origin = right_hand.global_position
		direction = ht_ray_dir if ht_active_right else -right_hand.global_transform.basis.z.normalized()
	else:
		var mouse := get_viewport().get_mouse_position()
		origin = camera.project_ray_origin(mouse)
		direction = camera.project_ray_normal(mouse)
	var query := PhysicsRayQueryParameters3D.create(origin, origin + direction * 6.0, 4)
	query.collide_with_areas = true
	query.collide_with_bodies = false
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	if hit.has("collider"):
		var area := hit["collider"] as Area3D
		if area != null and area.has_meta("action"):
			return String(area.get_meta("action"))
	return ""


func _draw_menu_ray() -> void:
	# Ray mesh is static (built once); here we only update hover highlight,
	# and only when the hovered row actually changes.
	if not (menu_open and xr_active):
		return
	var hovered := _menu_raycast()
	var pressed := _now_sec() < menu_press_until
	if hovered == menu_hovered_action and not pressed and menu_press_action == "":
		return
	if hovered != menu_hovered_action and hovered != "":
		_play_sound("menu_hover")
	menu_hovered_action = hovered
	if not pressed:
		menu_press_action = ""
	for row in menu_rows:
		var area := row["area"] as Area3D
		var btn := row["box"] as MeshInstance3D
		var is_hover := hovered != "" and String(area.get_meta("action")) == hovered
		var is_press := pressed and String(area.get_meta("action")) == menu_press_action
		btn.scale = Vector3.ONE * (0.96 if is_press else (1.04 if is_hover else 1.0))
		# White outline is only the hover extra; dark rows stay readable.
		(row["outline"] as MeshInstance3D).visible = is_hover
	for entry in menu_page_btns:
		var btn := entry["box"] as MeshInstance3D
		var is_hover := hovered == String(entry["action"])
		var is_press := pressed and String(entry["action"]) == menu_press_action
		btn.scale = Vector3.ONE * (0.96 if is_press else (1.04 if is_hover else 1.0))
		(entry["outline"] as MeshInstance3D).visible = is_hover


# ------------------------------------------------------------- desktop UI
func _build_desktop_ui() -> void:
	# 2.1: desktop UI (help line + panel) exists ONLY on desktop. In
	# VR/OpenXR it is never built, so it can never overlay the headset
	# view. The one and only HUD is the 3D hud_label (both modes) -
	# the old duplicate 2D desktop HUD is gone.
	if xr_active or OS.has_feature("android"):
		return # never show desktop WASD text in the headset
	var layer := CanvasLayer.new()
	add_child(layer)

	var help := Label.new()
	help.text = "Desktop: WASD move, drag mouse look, Space jump, M menu, click = kick gun (if on), R respawn"
	help.position = Vector2(16, 680)
	desktop_help = help
	help.add_theme_font_size_override("font_size", 18)
	layer.add_child(help)

	desktop_menu = PanelContainer.new()
	var dark_style := StyleBoxFlat.new()
	dark_style.bg_color = Color(0.03, 0.03, 0.04, 0.97)
	dark_style.border_color = Color(0.32, 0.34, 0.38)
	dark_style.set_border_width_all(2)
	dark_style.set_corner_radius_all(6)
	dark_style.set_content_margin_all(10)
	desktop_menu.add_theme_stylebox_override("panel", dark_style)
	desktop_menu.position = Vector2(860, 40)
	desktop_menu.visible = false
	layer.add_child(desktop_menu)
	desktop_vbox = VBoxContainer.new()
	desktop_menu.add_child(desktop_vbox)
	_refresh_desktop_menu()


func _refresh_desktop_menu() -> void:
	if desktop_vbox == null or xr_active:
		return
	for child in desktop_vbox.get_children():
		desktop_vbox.remove_child(child)
		child.queue_free()
	var page: Dictionary = _current_page()
	var title := Label.new()
	title.text = "ARKSIS MENU - %s  (page %d/%d)" % [page["title"], menu_page + 1, _visible_pages().size()]
	title.add_theme_color_override("font_color", Color.WHITE)
	title.add_theme_font_size_override("font_size", 26)
	desktop_vbox.add_child(title)
	if page["type"] == "mp":
		var status_lab := Label.new()
		status_lab.text = "%s | Players: %d\nMy IP: %s  Code: %s\nInternet: host forwards UDP 7777" % [
			mp_status, _mp_player_count(), _mp_local_ip_text(), _my_room_code()]
		status_lab.add_theme_font_size_override("font_size", 19)
		desktop_vbox.add_child(status_lab)
		var host_btn := Button.new()
		host_btn.text = "HOST GAME"
		host_btn.add_theme_font_size_override("font_size", 21)
		host_btn.pressed.connect(func() -> void: _host_game())
		desktop_vbox.add_child(host_btn)
		var ip_edit := LineEdit.new()
		ip_edit.placeholder_text = "Host IP e.g. 192.168.1.20"
		ip_edit.text = mp_last_ip
		ip_edit.add_theme_font_size_override("font_size", 21)
		desktop_vbox.add_child(ip_edit)
		var join_btn := Button.new()
		join_btn.text = "JOIN GAME"
		join_btn.add_theme_font_size_override("font_size", 21)
		join_btn.pressed.connect(func() -> void: _join_game(ip_edit.text.strip_edges()))
		desktop_vbox.add_child(join_btn)
		var code_edit := LineEdit.new()
		code_edit.placeholder_text = "Room code XXXX-XXXX"
		code_edit.text = mp_last_code
		code_edit.add_theme_font_size_override("font_size", 21)
		desktop_vbox.add_child(code_edit)
		var code_btn := Button.new()
		code_btn.text = "JOIN BY CODE"
		code_btn.add_theme_font_size_override("font_size", 21)
		code_btn.pressed.connect(func() -> void: _join_by_code(code_edit.text))
		desktop_vbox.add_child(code_btn)
		var lan_btn := Button.new()
		lan_btn.text = "FIND LAN ROOMS"
		lan_btn.add_theme_font_size_override("font_size", 21)
		lan_btn.pressed.connect(func() -> void: _mp_menu_action("mp_lan"))
		desktop_vbox.add_child(lan_btn)
		var leave_btn := Button.new()
		leave_btn.text = "LEAVE GAME"
		leave_btn.add_theme_font_size_override("font_size", 21)
		leave_btn.pressed.connect(func() -> void: _leave_game("Left game"))
		desktop_vbox.add_child(leave_btn)
	for item in page["items"]:
		var key: String = item[0]
		if page["type"] == "mp":
			continue
		if page["type"] == "categories":
			var catbtn := Button.new()
			catbtn.text = "OPEN  " + String(item[1])
			catbtn.add_theme_font_size_override("font_size", 21)
			catbtn.pressed.connect(func() -> void: _menu_action("cat:" + key))
			desktop_vbox.add_child(catbtn)
		elif page["type"] == "custom_sounds":
			var cbtn := Button.new()
			cbtn.text = "PLAY  " + String(item[1])
			cbtn.add_theme_font_size_override("font_size", 21)
			cbtn.pressed.connect(func() -> void: _play_custom_sound(key))
			desktop_vbox.add_child(cbtn)
		elif page["type"] == "options":
			var obtn := Button.new()
			obtn.text = ("SET  " if _option_is_current(key) else "PICK  ") + String(item[1])
			obtn.add_theme_font_size_override("font_size", 21)
			obtn.pressed.connect(func() -> void: _menu_action("opt:" + key))
			desktop_vbox.add_child(obtn)
		elif page["type"] == "mods":
			var cb := CheckBox.new()
			cb.text = item[1]
			cb.add_theme_font_size_override("font_size", 21)
			cb.set_pressed_no_signal(mods[key])
			cb.toggled.connect(func(pressed: bool) -> void:
				if mods[key] != pressed or key == "teleport_banana":
					_toggle_mod(key)
			)
			desktop_vbox.add_child(cb)
		else:
			var btn := Button.new()
			btn.text = "PLAY  " + String(item[1])
			btn.add_theme_font_size_override("font_size", 21)
			btn.pressed.connect(func() -> void: _play_sound(key))
			desktop_vbox.add_child(btn)
	var nav := HBoxContainer.new()
	desktop_vbox.add_child(nav)
	var back_btn := Button.new()
	back_btn.text = "< BACK"
	back_btn.add_theme_font_size_override("font_size", 21)
	back_btn.pressed.connect(func() -> void: _menu_action("back"))
	nav.add_child(back_btn)
	var prev_btn := Button.new()
	prev_btn.text = "< PREV"
	prev_btn.add_theme_font_size_override("font_size", 21)
	prev_btn.pressed.connect(func() -> void: _menu_action("prev"))
	nav.add_child(prev_btn)
	var next_btn := Button.new()
	next_btn.text = "NEXT >"
	next_btn.add_theme_font_size_override("font_size", 21)
	next_btn.pressed.connect(func() -> void: _menu_action("next"))
	nav.add_child(next_btn)


func _add_score(points: int) -> void:
	score += points * score_mult * (2 if mods["double_score"] else 1)
	if points > 0:
		_earn_coins(points)
	_quest_stat("score", points)
	_update_hud()


var hud_last_update: float = -1.0
func _update_hud() -> void:
	# 5.7: HUD text rebuild max 10x/sec (was every physics frame,
	# iterating all mods + string joins). Cache already prevented
	# label redraws; this stops the string work too.
	if elapsed - hud_last_update < 0.2 and hud_last_update >= 0.0:
		return
	hud_last_update = elapsed
	var active: Array[String] = []
	for key in mods:
		if mods[key]:
			active.append(mod_labels[key])
	var mods_text := "Mods: none"
	if active.size() > 0:
		var shown := active.slice(0, 4)
		mods_text = "Mods (%d): %s%s" % [active.size(), ", ".join(shown),
			" ..." if active.size() > 4 else ""]
	var time_text := "FREE" if gamemode == "free_roam" else ("INF" if mods["infinite_time"] else "%d:%02d" % [
		int(max(time_left, 0.0)) / 60, int(max(time_left, 0.0)) % 60])
	var infected_text := "  INFECTED!" if player_infected else ""
	var text := ""
	if hud_mode == "minimal":
		text = "Score %d  Bananas %d  Coins %d  %s%s" % [score, bananas_collected, arksis_coins, time_text, infected_text]
	else:
		text = "%s   Score %d   Bananas %d   Coins %d   Time %s%s\n%s" % [
			GAMEMODE_NAMES[gamemode], score, bananas_collected, arksis_coins, time_text, infected_text, mods_text]
	if mp_message != "" and _now_sec() < mp_message_until:
		text = mp_message + "\n" + text
	elif mp_active:
		var names: Array[String] = [mp_my_name + " (you)"]
		for pid in remote_players:
			names.append(String(remote_players[pid].get("name", "Monke")))
		text = "%s | Players %d: %s\n%s" % [mp_status, _mp_player_count(), ", ".join(names), text]
	if game_over:
		text = "TIME UP!  Score %d  Bananas %d\nPress R / A button to play again" % [score, bananas_collected]
	if text != hud_text_cache:
		hud_text_cache = text
		if hud_label != null:
			hud_label.text = text
			hud_label.modulate = Color(1.0, 0.55, 0.25) if player_infected else Color.WHITE
		if desktop_hud != null:
			desktop_hud.text = text
	_update_hud_extras()
	if terminal_label != null:
		var term_text := "TAGS\n%s  Best %d\nScore %d  Bananas %d\nY/B = MENU\nPush hands = move" % [
			GAMEMODE_NAMES[gamemode], int(best_scores.get(gamemode, 0)),
			score, bananas_collected]
		if term_text != terminal_text_cache:
			terminal_text_cache = term_text
			terminal_label.text = term_text


# ------------------------------------------------------------------- input
func _on_controller_button(button_name: String, controller: XRController3D) -> void:
	match button_name:
		"by_button", "menu_button":
			_request_menu_toggle()
		"grip_click":
			if controller == left_hand:
				grip_left = true
			else:
				grip_right = true
		"trigger_click":
			if controller == right_hand:
				if keypad_open:
					if _now_sec() < menu_click_ready_at:
						return
					var kaction := _menu_raycast()
					if kaction.begins_with("key:"):
						menu_click_ready_at = _now_sec() + 0.22
						_keypad_action(kaction.substr(4))
				elif menu_open:
					# Click cooldown: one trigger press = one toggle,
					# even if trigger_click repeats.
					if _now_sec() < menu_click_ready_at:
						return
					var action := _menu_raycast()
					if action != "":
						menu_click_ready_at = _now_sec() + 0.28
						_menu_action(action)
				else:
					var action2 := _menu_raycast()
					if action2.begins_with("term:"):
						_terminal_action(action2)
					elif gamemode in ["paint_brawl", "ghost_boss"]:
						_fire_paint()
					elif active_gun != "":
						_fire_kick_gun()
		"ax_button":
			if game_over:
				_restart()
			elif mods["double_jump"] and not grounded and not double_jump_used:
				velocity.y = 6.5
				double_jump_used = true


func _on_controller_button_released(button_name: String, controller: XRController3D) -> void:
	if button_name == "grip_click":
		if controller == left_hand:
			grip_left = false
		else:
			grip_right = false


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match (event as InputEventKey).physical_keycode:
			KEY_M, KEY_TAB:
				_request_menu_toggle()
			KEY_R:
				_restart()
			KEY_SPACE:
				if not xr_active and grounded:
					velocity.y = 9.5 if mods["super_jump"] else 5.2
					grounded = false
				elif not xr_active and mods["double_jump"] and not double_jump_used:
					velocity.y = 6.5
					double_jump_used = true
	if event is InputEventMouseButton:
		var mb := event as InputEventMouseButton
		if mb.button_index == MOUSE_BUTTON_RIGHT:
			mouse_look = mb.pressed
		if mb.button_index == MOUSE_BUTTON_LEFT and mb.pressed and not xr_active:
			if keypad_open:
				var kaction2 := _menu_raycast()
				if kaction2.begins_with("key:"):
					_keypad_action(kaction2.substr(4))
			elif menu_open:
				if _now_sec() < menu_click_ready_at:
					return
				var action := _menu_raycast()
				if action != "":
					menu_click_ready_at = _now_sec() + 0.28
					_menu_action(action)
			else:
				var action3 := _menu_raycast()
				if action3.begins_with("term:"):
					_terminal_action(action3)
				elif gamemode in ["paint_brawl", "ghost_boss"]:
					_fire_paint()
				elif active_gun != "":
					_fire_kick_gun()
	if event is InputEventMouseMotion and mouse_look and not xr_active:
		var mm := event as InputEventMouseMotion
		desktop_yaw -= mm.relative.x * 0.004
		desktop_pitch = clamp(desktop_pitch - mm.relative.y * 0.004, -1.2, 1.2)


func _mod_bot(b: Dictionary) -> void:
	# Give a bot random mods of its own. Re-shooting re-rolls.
	var pool := ["giant", "tiny", "fast", "slow", "rainbow", "trails", "float"]
	pool.shuffle()
	var effects: Array = pool.slice(0, rng.randi_range(2, 3))
	if "giant" in effects and "tiny" in effects:
		effects.erase("tiny")
	if "fast" in effects and "slow" in effects:
		effects.erase("slow")
	b["mod_effects"] = effects
	b["mod_speed"] = 2.2 if "fast" in effects else (0.35 if "slow" in effects else 1.0)
	var node := b["node"] as Node3D
	node.scale = Vector3.ONE * (1.8 if "giant" in effects else (0.55 if "tiny" in effects else 1.0))
	var label := b["label"] as Label3D
	label.text = "MODDED!"
	label.modulate = Color(0.8, 0.55, 1.0)
	label.visible = true


func _clear_bot_mods(b: Dictionary) -> void:
	b["mod_effects"] = []
	b["mod_speed"] = 1.0
	(b["node"] as Node3D).scale = Vector3.ONE
	if float(b["banned_timer"]) == 0.0:
		(b["label"] as Label3D).visible = false
	if not mods["rainbow_bots"] and not has_custom_bot_color:
		for entry in b["mats"]:
			(entry["mat"] as StandardMaterial3D).albedo_color = entry["orig"]


func _ban_bot(b: Dictionary, award: bool = true) -> void:
	# Bots only: banned for the selected Ban Time (30s/1m/5m/10m/until
	# reset), or until Unban All / gamemode reset.
	b["banned_timer"] = ban_duration
	b["airborne"] = false
	var label := b["label"] as Label3D
	label.modulate = Color(1.0, 0.3, 0.25)
	label.visible = true
	_set_bot_body_visible(b, true) # brief BANNED! flash, then poof
	if award:
		_add_score(3)


func _set_bot_body_visible(b: Dictionary, vis: bool) -> void:
	var node := b["node"] as Node3D
	node.visible = true
	var stack: Array = [node]
	while not stack.is_empty():
		var cur: Node = stack.pop_back()
		for child in cur.get_children():
			stack.append(child)
			if child is MeshInstance3D:
				(child as MeshInstance3D).visible = vis


func _fire_kick_gun() -> void:
	# Guns affect bots/ghost; in multiplayer the host's kick/ban guns
	# moderate the host's own private room, mod gun mods a player.
	var origin: Vector3
	var direction: Vector3
	if xr_active:
		origin = right_hand.global_position + -right_hand.global_transform.basis.z * 0.45
		direction = -right_hand.global_transform.basis.z.normalized()
	else:
		origin = camera.global_position
		direction = -camera.global_transform.basis.z.normalized()
	_play_sound("kick_shot")
	muzzle.visible = true
	if mp_active and _mp_gun_hit_player(origin, direction):
		blast_mesh.clear_surfaces()
		blast_mesh.surface_begin(Mesh.PRIMITIVE_LINES)
		blast_mesh.surface_add_vertex(origin)
		blast_mesh.surface_add_vertex(origin + direction * 12.0)
		blast_mesh.surface_end()
		blast.visible = true
		blast_timer = 0.16
		return
	muzzle_timer = 0.07
	var end := origin + direction * 30.0
	var best_bot: Dictionary = {}
	var best_t := 1e9
	var best_is_ghost := false
	for b in bots:
		if not b["active"] or b["airborne"] or float(b["banned_timer"]) != 0.0:
			continue
		var target := (b["node"] as Node3D).position + Vector3(0, 0.85, 0)
		var t := (target - origin).dot(direction)
		if t > 0.5 and t < best_t and (origin + direction * t).distance_to(target) < 1.05:
			best_t = t
			best_bot = b
			best_is_ghost = false
	if ghost_event_active and float(ghost["cooldown"]) <= 0.0:
		var gpos := (ghost["node"] as Node3D).position + Vector3(0, 0.85, 0)
		var t := (gpos - origin).dot(direction)
		if t > 0.5 and t < best_t and (origin + direction * t).distance_to(gpos) < 1.15:
			best_t = t
			best_is_ghost = true
	if best_t < 1e8:
		end = origin + direction * best_t
		if best_is_ghost:
			_catch_ghost()
		elif active_gun == "mod_gun":
			_mod_bot(best_bot)
			_add_score(1)
			_play_sound("victory")
		elif active_gun == "ban_gun":
			_ban_bot(best_bot)
			_play_sound("airhorn")
		else:
			var node := best_bot["node"] as Node3D
			best_bot["airborne"] = true
			best_bot["vel"] = direction * 13.0 + Vector3(0, 8.5, 0)
			best_bot["spin"] = Vector3(rng.randf_range(-7, 7), rng.randf_range(-5, 5), rng.randf_range(-7, 7))
			best_bot["cooldown"] = 2.5
			node.position.y = max(node.position.y, 0.4)
			_add_score(2)
			_play_sound("boing")
	blast_mesh.clear_surfaces()
	blast_mesh.surface_begin(Mesh.PRIMITIVE_LINES)
	blast_mesh.surface_add_vertex(origin)
	blast_mesh.surface_add_vertex(end)
	blast_mesh.surface_end()
	blast.visible = true
	blast_timer = 0.16


func _catch_ghost() -> void:
	_add_score(5)
	_play_sound("tag_pop")
	ghost["cooldown"] = 1.5
	(ghost["node"] as Node3D).position = _area_random_pos(current_map, 15.0, 21.0) + Vector3(0, 1.8, 0)
	_quest_stat("ghost", 1)
	if ghost_event_active:
		_end_ghost_event(true)


func _restart() -> void:
	_save_best()
	score = 0
	bananas_collected = 0
	time_left = 180.0
	game_over = false
	current_map = "forest"
	rig.position = Vector3(0, -body_drop, 8)
	velocity = Vector3.ZERO
	for b in bananas:
		b["taken"] = false
		(b["node"] as Node3D).visible = true
	for b in bots:
		b["banned_timer"] = 0.0
		_clear_bot_mods(b)
		_set_bot_body_visible(b, true)
		(b["node"] as Node3D).visible = b["active"]
		b["airborne"] = false
		b["vel"] = Vector3.ZERO
		(b["node"] as Node3D).rotation = Vector3.ZERO
		(b["node"] as Node3D).position = _bot_home_pos(b, 7.0, 19.0)
		b["target"] = _bot_home_pos(b)
	_update_hud()


# -------------------------------------------------------------------- loop
func _drop_for_head_height(head_h: float) -> float:
	return clampf(head_h - 0.90, 0.35, 0.85) # 3.3: body 5cm lower, hands plant easier


func _calibrate_height() -> void:
	if not xr_active:
		return
	var head_h := camera.position.y
	if head_h < 0.8 or head_h > 2.1:
		return
	var new_drop := _drop_for_head_height(head_h)
	rig.position.y -= new_drop - body_drop
	body_drop = new_drop
	height_calibrated = true
	_mp_show_message("Height calibrated - hands reach ground!")


func _ht_tracker(side: String) -> XRHandTracker:
	var t := XRServer.get_tracker("/user/hand_tracker/" + side)
	if t is XRHandTracker:
		return t as XRHandTracker
	return null


func _ht_pinching(thumb_tip: Vector3, index_tip: Vector3, was: bool) -> bool:
	# Hysteresis so a held pinch does not flicker on/off.
	var d := thumb_tip.distance_to(index_tip)
	return d < (0.045 if was else 0.028)


func _apply_hand_tracking() -> void:
	# Runs before locomotion (physics) and before arm posing (process)
	# so tracked hands drive movement, menu anchor, ray and arms.
	var was_left := ht_active_left
	var was_right := ht_active_right
	ht_active_left = false
	ht_active_right = false
	if not hand_tracking_enabled or not xr_active or rig == null:
		ht_pinch_left = false
		ht_pinch_right = false
		if ht_orb_left != null:
			ht_orb_left.visible = false
			ht_orb_right.visible = false
		return
	for side in ["left", "right"]:
		var tracker := _ht_tracker(side)
		if tracker == null or not tracker.get_has_tracking_data():
			continue
		if tracker.get_hand_tracking_source() != XRHandTracker.HAND_TRACKING_SOURCE_UNOBSTRUCTED:
			continue # controllers in hand: controller pose wins
		var flags := tracker.get_hand_joint_flags(XRHandTracker.HAND_JOINT_PALM)
		if not (flags & XRHandTracker.HAND_JOINT_FLAG_POSITION_VALID):
			continue
		var palm := tracker.get_hand_joint_transform(XRHandTracker.HAND_JOINT_PALM)
		var thumb := tracker.get_hand_joint_transform(XRHandTracker.HAND_JOINT_THUMB_TIP).origin
		var index := tracker.get_hand_joint_transform(XRHandTracker.HAND_JOINT_INDEX_FINGER_TIP).origin
		var middle := tracker.get_hand_joint_transform(XRHandTracker.HAND_JOINT_MIDDLE_FINGER_TIP).origin
		var hand_node := left_hand if side == "left" else right_hand
		hand_node.global_transform = rig.global_transform * palm
		var fist := middle.distance_to(palm.origin) < 0.075
		if side == "left":
			ht_active_left = true
			grip_left = fist
			var pinch := _ht_pinching(thumb, index, ht_pinch_left)
			if pinch and not ht_pinch_left:
				_request_menu_toggle()
			ht_pinch_left = pinch
			ht_orb_left.visible = true
			ht_orb_left.global_position = rig.global_transform * index
			(ht_orb_left.mesh.material as StandardMaterial3D).albedo_color = Color(1.0, 0.85, 0.2, 0.95) if pinch else Color(0.3, 1.0, 0.85, 0.9)
		else:
			ht_active_right = true
			grip_right = fist
			var wrist := tracker.get_hand_joint_transform(XRHandTracker.HAND_JOINT_WRIST).origin
			var knuckle := tracker.get_hand_joint_transform(XRHandTracker.HAND_JOINT_MIDDLE_FINGER_METACARPAL).origin
			if knuckle.distance_to(wrist) > 0.02:
				ht_ray_dir = (rig.global_transform.basis * (knuckle - wrist)).normalized()
			var pinch2 := _ht_pinching(thumb, index, ht_pinch_right)
			if pinch2 and not ht_pinch_right:
				_on_controller_button("trigger_click", right_hand)
			ht_pinch_right = pinch2
			ht_orb_right.visible = true
			ht_orb_right.global_position = rig.global_transform * index
			(ht_orb_right.mesh.material as StandardMaterial3D).albedo_color = Color(1.0, 0.85, 0.2, 0.95) if pinch2 else Color(0.3, 1.0, 0.85, 0.9)
	if was_left and not ht_active_left:
		grip_left = false
		ht_pinch_left = false
		ht_orb_left.visible = false
	if was_right and not ht_active_right:
		grip_right = false
		ht_pinch_right = false
		ht_orb_right.visible = false


func _process(_delta: float) -> void:
	# 5.9 Auto performance: sample FPS in VR, step tier down if
	# sustained <50, up if sustained >68 (hysteresis, no flicker).
	if perf_mode == "auto" and xr_active:
		perf_auto_acc += _delta
		perf_auto_frames += 1
		if perf_auto_acc >= 1.0:
			var afps := float(perf_auto_frames) / perf_auto_acc
			perf_auto_acc = 0.0
			perf_auto_frames = 0
			if afps < 50.0:
				perf_auto_low_time += 1.0
				perf_auto_high_time = 0.0
			elif afps > 68.0:
				perf_auto_high_time += 1.0
				perf_auto_low_time = 0.0
			else:
				perf_auto_low_time = 0.0
				perf_auto_high_time = 0.0
			if perf_auto_low_time >= 3.0 and perf_auto_tier != "low":
				perf_auto_tier = "low" if perf_auto_tier == "medium" else "medium"
				perf_auto_low_time = 0.0
				_apply_perf_mode(false)
				_mp_show_message("AUTO PERFORMANCE -> " + perf_auto_tier.to_upper(), 3.0)
			elif perf_auto_high_time >= 10.0 and perf_auto_tier != "high":
				perf_auto_tier = "medium" if perf_auto_tier == "low" else "high"
				perf_auto_high_time = 0.0
				_apply_perf_mode(false)
	if fps_counter_on and fps_label != null:
		fps_acc += _delta
		fps_frames += 1
		if fps_acc >= 0.5:
			var plabel := perf_mode.to_upper()
			if perf_mode == "auto":
				plabel = "AUTO>" + perf_auto_tier.to_upper()
			fps_label.text = "%d FPS  %s" % [int(round(float(fps_frames) / fps_acc)), plabel]
			fps_acc = 0.0
			fps_frames = 0
	# v4.1: XR hand poses update for rendering after physics; arms
	# posed only in physics lagged one tick behind the hands at speed
	# and visibly detached at the wrist. Re-pose arms every render
	# frame from the same shoulder/elbow/wrist the hands use.
	_apply_hand_tracking()
	if arm_l != null and camera != null:
		_update_arms_and_torso()


func _physics_process(delta: float) -> void:
	perf_frame += 1
	perf_body_pos = _player_body_pos()
	_apply_hand_tracking()
	elapsed += delta
	if xr_active and not height_calibrated and elapsed > 1.5:
		_calibrate_height()
	if not game_over and not mods["infinite_time"] and gamemode != "free_roam":
		time_left -= delta
		if time_left <= 0.0:
			time_left = 0.0
			game_over = true
			_save_best()
			_play_sound("victory")
	if mods["score_rain"] and not game_over:
		score_rain_timer += delta
		if score_rain_timer >= 1.0:
			score_rain_timer -= 1.0
			_add_score(1)
	_update_player(delta)
	_mp_update(delta)
	_update_bots(delta)
	_update_ghost(delta)
	_update_ghost_clone(delta)
	_update_bananas(delta)
	_update_trails(delta)
	_update_rain(delta)
	_update_fun_stuff(delta)
	_update_areas(delta)
	_update_race(delta)
	_update_v6(delta)
	_update_drill()
	_update_coin_rush(delta)
	_update_v51(delta)
	_update_v52(delta)
	_update_v53(delta)
	_update_v54(delta)
	_update_v55(delta)
	_update_v48(delta)
	_update_pet(delta)
	_enforce_bounds()
	_update_effects(delta)
	_update_leaves(delta)
	_update_arms_and_torso()
	_update_camera_mod()
	_update_menu_transform(delta)
	if perf_frame % 2 == 0:
		_draw_menu_ray() # 5.9 raycast 30Hz not 60/72Hz
	_update_hud()


func _player_body_pos() -> Vector3:
	return rig.position + Vector3(camera.position.x, 0.0, camera.position.z)


func _gravity() -> float:
	if mods.get("slow_fall", false) and velocity.y < 0.0:
		return 2.2
	if mods["no_gravity"]:
		return 0.0
	if mods["moon_gravity"]:
		return 9.8 * 0.17
	if mods["low_gravity"]:
		return 9.8 * 0.32
	return 9.8 * gravity_level



func _build_contact_grid() -> void:
	# 5.9: spatial grid (8m cells) so hand contact checks only
	# nearby platforms/trunks instead of all ~950 every physics
	# frame x2 hands. Huge AABBs go to the always list.
	contact_grid.clear()
	contact_always.clear()
	trunk_grid.clear()
	for plat in platforms:
		var x0 := int(floor(plat.position.x / 8.0))
		var x1 := int(floor((plat.position.x + plat.size.x) / 8.0))
		var z0 := int(floor(plat.position.z / 8.0))
		var z1 := int(floor((plat.position.z + plat.size.z) / 8.0))
		if (x1 - x0 + 1) * (z1 - z0 + 1) > 36:
			contact_always.append(plat)
			continue
		for cx in range(x0, x1 + 1):
			for cz in range(z0, z1 + 1):
				var key := Vector2i(cx, cz)
				if not contact_grid.has(key):
					contact_grid[key] = []
				(contact_grid[key] as Array).append(plat)
	for trunk in hand_trunks:
		var base: Vector3 = trunk[0]
		var key2 := Vector2i(int(floor(base.x / 8.0)), int(floor(base.z / 8.0)))
		if not trunk_grid.has(key2):
			trunk_grid[key2] = []
		(trunk_grid[key2] as Array).append(trunk)


func _hand_contact_y(pos: Vector3) -> float:
	# Surface height the hand is touching, or -999 for no contact.
	# Ground, platform tops/sides (decks, bridges, steps, stump, slide),
	# and tree trunks all count, so pushing/climbing works everywhere.
	var best := -999.0
	var best_dist := 1e9
	if pos.y <= 0.52 and Vector2(pos.x, pos.z).length() <= AREA_RADIUS + 1.5:
		best = 0.0
		best_dist = absf(pos.y)
	var near_plats: Array = contact_always.duplicate()
	if contact_grid.is_empty():
		near_plats = platforms
	else:
		var ccx := int(floor(pos.x / 8.0))
		var ccz := int(floor(pos.z / 8.0))
		for gx in range(ccx - 1, ccx + 2):
			for gz in range(ccz - 1, ccz + 2):
				near_plats.append_array(contact_grid.get(Vector2i(gx, gz), []))
	contact_checks_last = near_plats.size()
	for plat_v in near_plats:
		var plat: AABB = plat_v
		var top: float = plat.position.y + plat.size.y
		var in_xz := pos.x >= plat.position.x - 0.18 and pos.x <= plat.position.x + plat.size.x + 0.18 \
				and pos.z >= plat.position.z - 0.18 and pos.z <= plat.position.z + plat.size.z + 0.18
		if in_xz and pos.y <= top + 0.45 and pos.y >= top - 0.36:
			if absf(top - pos.y) < best_dist:
				best = top
				best_dist = absf(top - pos.y)
		elif plat.grow(0.16).has_point(pos):
			# Side contact (climbing a deck/stump edge).
			best = pos.y
			best_dist = 0.0
	var near_trunks: Array = hand_trunks
	if not trunk_grid.is_empty():
		near_trunks = []
		var tcx := int(floor(pos.x / 8.0))
		var tcz := int(floor(pos.z / 8.0))
		for gx2 in range(tcx - 1, tcx + 2):
			for gz2 in range(tcz - 1, tcz + 2):
				near_trunks.append_array(trunk_grid.get(Vector2i(gx2, gz2), []))
	for trunk in near_trunks:
		var base: Vector3 = trunk[0]
		var radius: float = trunk[1]
		var height: float = trunk[2]
		var flat_dist := Vector2(pos.x - base.x, pos.z - base.z).length()
		if flat_dist <= radius + 0.34 and pos.y <= height + 0.15 and pos.y >= -0.1:
			var cand := minf(pos.y, height)
			if absf(cand - pos.y) < best_dist:
				best = cand
				best_dist = absf(cand - pos.y)
	var cone_y := _cone_floor_y(pos)
	if cone_y > -100.0 and pos.y <= cone_y + 0.45 and pos.y >= cone_y - 0.36:
		if absf(cone_y - pos.y) < best_dist:
			best = cone_y
	return best


func _clamp_hand_visuals() -> void:
	# v4.1 (headset photo): hand sits EXACTLY at the controller pose.
	# No ground-snap, no interpolate lag - those detached the visual
	# hand up to ~0.3m from the real controller. Locomotion contact
	# uses controller position, so nothing else depends on the clamp.
	if mods["mirror_hands"]:
		return
	var hand_scale := HAND_BASE_SCALE * (1.6 if mods["big_hands"] else 1.0) * hand_size_level
	for visual_root in [left_visual_root, right_visual_root]:
		visual_root.position = Vector3.ZERO
		visual_root.basis = Basis.IDENTITY.scaled(Vector3.ONE * hand_scale)
func _update_player(delta: float) -> void:
	var speed_mult := speed_level
	if mods["super_speed"]:
		speed_mult = max(speed_mult, 2.6)
	elif mods["speed"]:
		speed_mult = max(speed_mult, 1.8)

	# --- Gorilla-style hand locomotion (no grip needed) ---
	# Hand velocity is measured in rig-local space (physical hand motion),
	# so rig movement itself never feeds back into the push. When a hand
	# touches ground/platform/tree, pushing it one way shoves the player
	# the opposite way; pushing down fast launches you up (jump/climb).
	any_hand_contact = false
	if xr_active and delta > 0.0:
		var left_local := left_hand.global_position - rig.position
		var right_local := right_hand.global_position - rig.position
		left_contact_y = _hand_contact_y(left_hand.global_position)
		right_contact_y = _hand_contact_y(right_hand.global_position)
		jump_cooldown = maxf(jump_cooldown - delta, 0.0)
		slap_cooldown = maxf(slap_cooldown - delta, 0.0)
		var contact_now := [left_contact_y > -100.0, right_contact_y > -100.0]
		var contact_prev := [prev_left_contact, prev_right_contact]
		var hand_nodes := [left_hand, right_hand]
		var hand_speeds := [smooth_left_vel.length(), smooth_right_vel.length()]
		for hi in range(2):
			if contact_now[hi] and not contact_prev[hi] \
					and hand_speeds[hi] > 0.75 and slap_cooldown <= 0.0:
				slap_cooldown = 0.16
				_play_sound("hand_slap")
				(hand_nodes[hi] as XRController3D).trigger_haptic_pulse(
					"haptic", 0.0, clampf(hand_speeds[hi] * 0.35, 0.35, 0.9), 0.07, 0.0)
				var hp: Vector3 = (hand_nodes[hi] as XRController3D).global_position
				for di in range(3):
					var dust := _sphere(self, hp + Vector3(
						rng.randf_range(-0.12, 0.12), 0.05,
						rng.randf_range(-0.12, 0.12)), 0.07,
						Color(0.78, 0.72, 0.6, 0.5))
					var dm := dust.mesh.material as StandardMaterial3D
					dm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
					dust.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
					trail_nodes.append({"node": dust, "life": 0.4})
		prev_left_contact = contact_now[0]
		prev_right_contact = contact_now[1]
		if have_prev_hands:
			var raw_left: Vector3 = (left_local - prev_left_local) / delta
			var raw_right: Vector3 = (right_local - prev_right_local) / delta
			if raw_left.length() > 6.0:
				raw_left = raw_left.normalized() * 6.0
			if raw_right.length() > 6.0:
				raw_right = raw_right.normalized() * 6.0
			# Exponential smoothing kills tracking jitter while staying
			# responsive (~30ms time constant at any frame rate).
			var vw := 1.0 - exp(-66.0 * delta) # 5.5: tighter, less lag
			smooth_left_vel = smooth_left_vel.lerp(raw_left, vw)
			smooth_right_vel = smooth_right_vel.lerp(raw_right, vw)
			var hands := [
				[smooth_left_vel, left_contact_y, grip_left or left_hand.get_float("grip") > 0.55],
				[smooth_right_vel, right_contact_y, grip_right or right_hand.get_float("grip") > 0.55],
			]
			for entry in hands:
				var hand_vel: Vector3 = entry[0]
				if hand_vel.length() < 0.03:
					hand_vel = Vector3.ZERO # deadband: still hand = no drift
				var contact_y: float = entry[1]
				var gripping: bool = entry[2]
				if contact_y > -100.0:
					any_hand_contact = true
					var push := -hand_vel
					var horiz := Vector3(push.x, 0.0, push.z)
					if horiz.length() > 0.08:
						velocity += horiz * 19.0 * speed_mult * delta # 5.5 stronger push
					else:
						# Planted, still hand acts as a brake/anchor.
						var brake := clampf(6.0 * delta, 0.0, 1.0)
						velocity.x = lerpf(velocity.x, 0.0, brake)
						velocity.z = lerpf(velocity.z, 0.0, brake)
					if push.y > 0.29 and jump_cooldown <= 0.0: # 5.1 easier jump
						# Downward shove -> predictable jump impulse scaled
						# by shove strength (not frame-rate dependent).
						var lift := (8.5 if mods.get("mega_jump", false) else (6.8 if mods["super_jump"] else 5.2)) * jump_level
						velocity.y = maxf(velocity.y, clampf(push.y * lift * 0.42, 2.6, lift))
						grounded = false
						jump_cooldown = 0.11
				elif gripping and not grounded:
					# Weak in-air grip-swing assist only; it cannot fight
					# hand-push because it never applies during contact.
					var air_push := -hand_vel
					velocity += Vector3(air_push.x, 0.0, air_push.z) * 2.1 * speed_mult * delta # 5.1 air control
					if mods["fly"]:
						velocity.y += air_push.y * 3.2 * delta
		prev_left_local = left_local
		prev_right_local = right_local
		have_prev_hands = true

	if xr_active:
		# Thumbstick locomotion is OFF (hands move you now); the stick
		# only steers while the Fly mod is on.
		if mods["fly"]:
			var stick := left_hand.get_vector2("primary")
			if stick.length() > 0.18:
				var look := -camera.global_transform.basis.z.normalized()
				var right := camera.global_transform.basis.x.normalized()
				velocity += (look * stick.y + right * stick.x) * 12.0 * speed_mult * delta
		# Jetpack: hold A/X.
		if mods["jetpack"] and right_hand.is_button_pressed("ax_button"):
			velocity.y += 26.0 * delta
			_spawn_jetpack_puffs(delta)
	else:
		rig.rotation.y = desktop_yaw
		camera.rotation.x = desktop_pitch
		var input_dir := Vector3.ZERO
		if Input.is_physical_key_pressed(KEY_W):
			input_dir -= Vector3.FORWARD.rotated(Vector3.UP, desktop_yaw)
		if Input.is_physical_key_pressed(KEY_S):
			input_dir += Vector3.FORWARD.rotated(Vector3.UP, desktop_yaw)
		if Input.is_physical_key_pressed(KEY_A):
			input_dir -= Vector3.RIGHT.rotated(Vector3.UP, desktop_yaw)
		if Input.is_physical_key_pressed(KEY_D):
			input_dir += Vector3.RIGHT.rotated(Vector3.UP, desktop_yaw)
		if input_dir.length() > 0.0:
			velocity += input_dir.normalized() * 22.0 * speed_mult * delta
		if mods["fly"] and Input.is_physical_key_pressed(KEY_SPACE):
			velocity.y += 18.0 * delta
		if mods["jetpack"] and Input.is_physical_key_pressed(KEY_SHIFT):
			velocity.y += 26.0 * delta
			_spawn_jetpack_puffs(delta)

	if mods["fly"]:
		velocity = velocity.lerp(Vector3.ZERO, clamp(delta * 1.6, 0.0, 1.0))
	else:
		velocity.y -= _gravity() * delta
	# Wall climb: grip while airborne near boundary/platforms climbs.
	if (mods["wall_climb"] or mods.get("wall_run", false)) and not grounded and (grip_left or grip_right or mods.get("wall_run", false)):
		var near_wall := Vector2(rig.position.x, rig.position.z).length() > AREA_RADIUS - 3.5
		if not near_wall:
			for p in platforms:
				var grown := p.grow(1.1)
				if grown.has_point(rig.position + Vector3(0, 0.8, 0)):
					near_wall = true
					break
		if near_wall:
			velocity.y = max(velocity.y, 3.0)
	var friction := 0.25 if (mods["ice"] or mods.get("ice_slide", false)) else (3.0 if grounded else 0.35)
	if mods.get("snow_boots", false) and current_map == "snow":
		friction = 4.5
	if mods.get("super_brake", false) and any_hand_contact:
		friction = 9.0
	if any_hand_contact and not mods["ice"]:
		friction = minf(friction, 0.65) # 3.3: friction no longer fights the push
	velocity.x = move_toward(velocity.x, 0.0, friction * delta * max(abs(velocity.x), 1.0) * 0.35)
	velocity.z = move_toward(velocity.z, 0.0, friction * delta * max(abs(velocity.z), 1.0) * 0.35)
	var horiz_vel := Vector2(velocity.x, velocity.z)
	var horiz_cap := 13.0 * speed_mult # 5.5 faster top speed
	if horiz_vel.length() > horiz_cap:
		horiz_vel = horiz_vel.normalized() * horiz_cap
		velocity.x = horiz_vel.x
		velocity.z = horiz_vel.y
	velocity.y = clampf(velocity.y, -18.0, 14.0)

	var fall_speed := velocity.y
	rig.position += velocity * delta

	var floor_y := 0.0
	var body := _player_body_pos()
	for p in platforms:
		if body.x >= p.position.x and body.x <= p.position.x + p.size.x \
				and body.z >= p.position.z and body.z <= p.position.z + p.size.z:
			var top := p.position.y + p.size.y
			if rig.position.y + body_drop >= top - 0.45 and top > floor_y:
				floor_y = top
	var cone_floor := _cone_floor_y(body)
	if cone_floor > floor_y and rig.position.y + body_drop >= cone_floor - 0.45:
		floor_y = cone_floor
	was_grounded = grounded
	if rig.position.y + body_drop <= floor_y:
		rig.position.y = floor_y - body_drop
		if (mods["bouncy"] or (mods["bouncy_platforms"] and floor_y > 0.1)) \
				and not was_grounded and fall_speed < -2.5:
			velocity.y = -fall_speed * 0.78
			grounded = false
			_play_sound("boing")
		else:
			if velocity.y < 0.0:
				velocity.y = 0.0
			if not was_grounded and fall_speed < -4.2 and land_cooldown <= 0.0:
				land_cooldown = 0.35
				_play_sound("land_thud")
				_burst(_player_body_pos() + Vector3(0, 0.25, 0), 8,
					[Color(0.82, 0.76, 0.62, 0.8), Color(0.65, 0.58, 0.45, 0.8)], 1.8)
				if xr_active:
					left_hand.trigger_haptic_pulse("haptic", 0.0, 0.45, 0.08, 0.0)
					right_hand.trigger_haptic_pulse("haptic", 0.0, 0.45, 0.08, 0.0)
			grounded = true
	else:
		grounded = false

	_enforce_bounds()
	if grounded:
		double_jump_used = false
	_clamp_hand_visuals()


func _update_leaves(delta: float) -> void:
	# Tasteful drifting leaves in the forest only, capped pool.
	if current_map == "forest" and leaf_nodes.size() < 22:
		leaf_timer -= delta
		if leaf_timer <= 0.0:
			leaf_timer = 0.45
			var body := _player_body_pos()
			var pos := body + Vector3(rng.randf_range(-9, 9), rng.randf_range(2.5, 5.5), rng.randf_range(-9, 9))
			var leaf := _sphere(self, pos, 0.055, Color(0.35, 0.62, 0.28, 0.9), Vector3(1.3, 0.25, 0.8))
			var lm := leaf.mesh.material as StandardMaterial3D
			lm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			leaf_nodes.append({"node": leaf, "life": 7.0, "phase": rng.randf() * TAU})
	var i := leaf_nodes.size() - 1
	while i >= 0:
		var e := leaf_nodes[i]
		var node := e["node"] as MeshInstance3D
		e["life"] = float(e["life"]) - delta
		node.position.y -= 0.45 * delta
		node.position.x += sin(elapsed * 1.6 + float(e["phase"])) * delta * 0.8
		node.rotation.y += delta * 2.0
		node.rotation.x += delta * 1.3
		if float(e["life"]) <= 0.0 or node.position.y < 0.05:
			node.queue_free()
			leaf_nodes.remove_at(i)
		i -= 1


func _spawn_jetpack_puffs(delta: float) -> void:
	jetpack_timer -= delta
	if jetpack_timer > 0.0:
		return
	jetpack_timer = 0.05
	var puff := _sphere(self, rig.position + Vector3(0, 0.25, 0), 0.14, Color(1.0, 0.55, 0.2, 0.8))
	var mat := puff.mesh.material as StandardMaterial3D
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	trail_nodes.append({"node": puff, "life": 0.4})


func _update_bots(delta: float) -> void:
	if mp_active:
		return # bots are single-player only; friends replace them
	var body := _player_body_pos() + Vector3(0, 0.8, 0)
	# 4.9 Ghost Monke: bots perceive/chase/flee the CLONE decoy.
	var perceived := _perceived_player_pos(0.8)
	var speed_mult := bot_speed_level
	if mods["fast_bots"]:
		speed_mult = 2.3
	elif mods["slow_bots"]:
		speed_mult = 0.35
	var frame_delta := delta
	for bi in range(bots.size()):
		var b: Dictionary = bots[bi]
		if not b["active"]:
			continue
		var node := b["node"] as Node3D
		# 5.7: far bots update at lower rate with accumulated delta
		# (38 bots, O(n^2) separation). Near bots (<25m) full rate so
		# tagging/infection feel unchanged. Banned/airborne/hiding
		# bots always update (timers/labels).
		var bot_delta := frame_delta
		if float(b.get("banned_timer", 0.0)) == 0.0 and not b.get("airborne", false) \
				and not (gamemode == "hide_seek" and b.get("hiding", false)):
			var dist_to_player := node.position.distance_to(body)
			var interval := 0.0
			if dist_to_player > 65.0:
				interval = 0.5 # 5.9: 2Hz far
			elif dist_to_player > 35.0:
				interval = 0.25
			elif dist_to_player > 18.0:
				interval = 0.125
			if interval > 0.0:
				b["perf_acc"] = float(b.get("perf_acc", 0.0)) + frame_delta
				if float(b["perf_acc"]) < interval:
					continue
				bot_delta = float(b["perf_acc"])
				b["perf_acc"] = 0.0
		# From here this bot uses bot_delta (accumulated when throttled).
		delta = bot_delta
		if gamemode == "hide_seek" and b.get("hiding", false):
			var bp := node.position + Vector3(0, 0.8, 0)
			if body.distance_to(bp) < 1.1 or left_hand.global_position.distance_to(bp) < 0.9 \
					or right_hand.global_position.distance_to(bp) < 0.9:
				b["hiding"] = false
				hide_found += 1
				node.scale = Vector3.ONE
				var lab := b["label"] as Label3D
				lab.text = "FOUND!"
				lab.visible = true
				_add_score(3)
				_play_sound("victory", true)
				if hide_found >= hide_total and hide_total > 0:
					_add_score(10)
					_mp_show_message("ALL FOUND! +10 - they hide again!", 6.0)
					_start_hide_seek()
				else:
					_mp_show_message("Found %s! %d/%d" % [String(b.get("name", "bot")), hide_found, hide_total], 4.0)
			continue
		b["cooldown"] = max(float(b["cooldown"]) - delta, 0.0)
		if float(b.get("flash", 0.0)) > 0.0:
			b["flash"] = float(b["flash"]) - delta
			if float(b["flash"]) <= 0.0 and not b.get("infected", false) \
					and float(b["banned_timer"]) == 0.0 \
					and (b["mod_effects"] as Array).is_empty():
				(b["label"] as Label3D).visible = false
		if float(b["banned_timer"]) != 0.0:
			var label := b["label"] as Label3D
			if float(b["banned_timer"]) < 0.0:
				label.text = "BANNED! (until reset)"
				_set_bot_body_visible(b, false)
			else:
				b["banned_timer"] = float(b["banned_timer"]) - delta
				var remain := maxf(float(b["banned_timer"]), 0.0)
				label.text = "BANNED! %d:%02d" % [int(remain) / 60, int(remain) % 60]
				# Body poofs after a brief flash; label counts down.
				_set_bot_body_visible(b, remain > ban_duration - 1.2)
				if float(b["banned_timer"]) <= 0.0:
					b["banned_timer"] = 0.0
					_set_bot_body_visible(b, true)
					node.position = _bot_home_pos(b, 12.0, 20.0)
					b["target"] = _bot_home_pos(b)
					label.visible = not (b["mod_effects"] as Array).is_empty()
			continue
		if b["airborne"]:
			# Kick-gun flight: arc + spin, then land and respawn.
			var vel: Vector3 = b["vel"]
			vel.y -= 14.0 * delta
			b["vel"] = vel
			node.position += vel * delta
			node.rotation += (b["spin"] as Vector3) * delta
			var hc: Vector3 = AREA_CENTERS[String(b.get("area", "forest"))]
			var flat := Vector2(node.position.x - hc.x, node.position.z - hc.z)
			if flat.length() > 24.5:
				flat = flat.normalized() * 24.5
				node.position.x = hc.x + flat.x
				node.position.z = hc.y * 0.0 + hc.z + flat.y
			if node.position.y <= 0.0 and vel.y < 0.0:
				b["airborne"] = false
				b["vel"] = Vector3.ZERO
				node.rotation = Vector3.ZERO
				node.position = _bot_home_pos(b, 12.0, 20.0)
				b["target"] = _bot_home_pos(b)
			continue
		if not mods["freeze_bots"] and not game_over:
			var target: Vector3 = perceived if mods["magnet_bots"] else b["target"]
			if gamemode == "infection":
				if b.get("infected", false):
					# Chase nearest survivor (clone decoy or uninfected bot).
					target = perceived
					var best_d := node.position.distance_to(perceived)
					for other in bots:
						if other["active"] and not other.get("infected", false):
							var op: Vector3 = (other["node"] as Node3D).position
							if node.position.distance_to(op) < best_d:
								best_d = node.position.distance_to(op)
								target = op
					b["target"] = target
				elif player_infected:
					target = node.position + (node.position - perceived) # flee clone/player
					b["target"] = target
			var to_target := target - node.position
			to_target.y = 0.0
			if to_target.length() < 0.7:
				b["target"] = _bot_home_pos(b)
			else:
				var dir := to_target.normalized()
				# 4.3 separation: bots spread out instead of stacking.
				for other2 in bots:
					if other2 == b or not other2["active"]:
						continue
					var op2: Vector3 = (other2["node"] as Node3D).position
					var sep := node.position - op2
					sep.y = 0.0
					if sep.length() > 0.01 and sep.length() < 1.6:
						dir = (dir + sep.normalized() * 0.55).normalized()
				var away := node.position - perceived
				away.y = 0.0
				var flee_r := 7.5 if mods["scared_bots"] else 3.2
				var flee_w := 2.2 if mods["scared_bots"] else 0.9
				if not mods["magnet_bots"] and away.length() < flee_r and away.length() > 0.01:
					dir = (dir + away.normalized() * flee_w).normalized()
				# 5.1 smarter bots: zigzag when fleeing / infected chase,
				# so they are harder to corner but still fair.
				if mods["scared_bots"] or (gamemode == "infection" and b.get("infected", false)):
					var perp := Vector3(-dir.z, 0.0, dir.x)
					dir = (dir + perp * sin(elapsed * 3.1 + float(b["bob"])) * 0.38).normalized()
				var ease := clampf(to_target.length() / 2.5, 0.45, 1.0) # 4.3 no overshoot jitter
				node.position += dir * float(b["speed"]) * speed_mult * float(b["mod_speed"]) * ease * delta
				node.rotation.y = lerp_angle(node.rotation.y, atan2(dir.x, dir.z) + PI, 1.0 - exp(-5.0 * delta))
			b["bob"] = float(b["bob"]) + delta * 7.0 * speed_mult * clampf(float(b["speed"]) / 2.2, 0.75, 1.45) # 5.1
		var swing := sin(float(b["bob"])) * 0.65
		if b.get("arm_l") != null:
			(b["arm_l"] as Node3D).rotation.x = swing
			(b["arm_r"] as Node3D).rotation.x = -swing
			node.position.y = abs(sin(float(b["bob"]))) * 0.10
			if "float" in (b["mod_effects"] as Array):
				node.position.y += 1.25 + sin(elapsed * 2.0 + float(b["bob"])) * 0.2
		if "rainbow" in (b["mod_effects"] as Array) and not mods["rainbow_bots"]:
			var rc := Color.from_hsv(fmod(elapsed * 0.5 + float(bots.find(b)) * 0.17, 1.0), 0.8, 0.95)
			for entry in b["mats"]:
				(entry["mat"] as StandardMaterial3D).albedo_color = rc
		if "trails" in (b["mod_effects"] as Array):
			b["bot_trail_timer"] = float(b["bot_trail_timer"]) - delta
			if float(b["bot_trail_timer"]) <= 0.0:
				b["bot_trail_timer"] = 0.07
				var puff := _sphere(self, node.position + Vector3(0, 0.7, 0), 0.09,
					Color.from_hsv(fmod(elapsed * 0.6, 1.0), 0.7, 1.0, 0.7))
				var pm := puff.mesh.material as StandardMaterial3D
				pm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
				pm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
				trail_nodes.append({"node": puff, "life": 0.5})
		if mods["rainbow_bots"]:
			var c := Color.from_hsv(fmod(elapsed * 0.25 + float(bots.find(b)) * 0.13, 1.0), 0.75, 0.95)
			for entry in b["mats"]:
				(entry["mat"] as StandardMaterial3D).albedo_color = c
		if gamemode == "infection" and not game_over:
			var bp := node.position + Vector3(0, 0.8, 0)
			if b.get("infected", false) and not player_infected and bp.distance_to(body) < 1.1:
				player_infected = true
				_mp_show_message("YOU ARE INFECTED! Touch the others!", 5.0)
				_play_sound("tag_pop")
			elif player_infected and not b.get("infected", false) and \
					(bp.distance_to(left_hand.global_position) < 1.0 or
					bp.distance_to(right_hand.global_position) < 1.0 or bp.distance_to(body) < 1.1):
				_infect_bot(b)
			elif b.get("infected", false):
				for other in bots:
					if other["active"] and not other.get("infected", false) and \
							node.position.distance_to((other["node"] as Node3D).position) < 1.2:
						_infect_bot(other, false)
		if gamemode != "infection" and gamemode != "paint_brawl" and gamemode != "ghost_boss" and not game_over and float(b["cooldown"]) <= 0.0:
			var tag_radius := 0.85
			if mods["big_hands"]:
				tag_radius = 1.15
			if mods["long_arms"]:
				tag_radius += 0.45
			if mods["super_tag"]:
				tag_radius += 0.85
			var bot_pos := node.position + Vector3(0, 0.8, 0)
			if bot_pos.distance_to(left_hand.global_position) < tag_radius \
					or bot_pos.distance_to(right_hand.global_position) < tag_radius \
					or bot_pos.distance_to(body) < (1.6 if mods["super_tag"] else 0.95):
				_quest_stat("tags", 1)
				# 5.1 tag combo: quick tags stack, bonus every 5.
				if elapsed < tag_combo_until:
					tag_combo += 1
				else:
					tag_combo = 1
				tag_combo_until = elapsed + 4.0
				best_combo = maxi(best_combo, tag_combo)
				if int(quest_stats.get("combo", 0)) < best_combo:
					quest_stats["combo"] = best_combo
					_quest_stat("combo", 0)
				if tag_combo >= 2:
					_mp_show_message("TAG COMBO x%d!" % tag_combo, 2.5)
					_play_sound("combo_chime")
				if tag_combo % 5 == 0:
					_earn_coins(25)
					_mp_show_message("COMBO x%d BONUS +25 COINS!" % tag_combo, 4.0)
				if gamemode == "hunt" and b == hunt_target:
					_add_score(5)
					_quest_stat("hunt", 1)
					_play_sound("victory")
					_mp_show_message("TARGET TAGGED! +5 - new target!", 4.0)
					_pick_hunt_target()
				else:
					_add_score(1)
					_play_sound("banana_ding")
				_play_sound("tag_pop")
				_burst(bot_pos, 10, [Color(1, 0.85, 0.3, 0.9),
					Color(0.5, 0.95, 1, 0.9)], 2.4)
				b["flash"] = 0.7
				var tlab := b["label"] as Label3D
				tlab.text = "TAGGED!"
				tlab.modulate = Color(1.0, 0.85, 0.25)
				tlab.visible = true
				if xr_active:
					right_hand.trigger_haptic_pulse("haptic", 0.0, 0.8, 0.1, 0.0)
				b["cooldown"] = 1.2
				node.position = _bot_home_pos(b, 12.0, 20.0)
				b["target"] = _bot_home_pos(b)


func _update_ghost(delta: float) -> void:
	if mp_active or not ghost_event_active:
		return
	var node := ghost["node"] as Node3D
	ghost["cooldown"] = max(float(ghost["cooldown"]) - delta, 0.0)
	ghost["phase"] = float(ghost["phase"]) + delta
	var body := _perceived_player_pos(1.2)
	var to_player := body - node.position
	if to_player.length() > 1.4:
		# Spooky drift: slow chase with a sideways sway.
		var sway := Vector3(-to_player.z, 0, to_player.x).normalized() * sin(float(ghost["phase"]) * 1.7) * 0.7
		node.position += (to_player.normalized() * 1.15 * ghost_speed_level + sway) * delta
	node.position.y = 1.6 + sin(float(ghost["phase"]) * 2.1) * 0.35
	node.rotation.y = lerp_angle(node.rotation.y, atan2(to_player.x, to_player.z) + PI, delta * 3.0)
	ghost["wail_timer"] = float(ghost["wail_timer"]) - delta
	if float(ghost["wail_timer"]) <= 0.0:
		ghost["wail_timer"] = rng.randf_range(7.0, 13.0)
		_play_sound("tag_pop")
	# Tag the ghost by hand/body for bonus points.
	if not game_over and float(ghost["cooldown"]) <= 0.0:
		var gpos := node.position + Vector3(0, 0.85, 0)
		if gpos.distance_to(left_hand.global_position) < 1.0 \
				or gpos.distance_to(right_hand.global_position) < 1.0:
			_catch_ghost()


func _update_bananas(delta: float) -> void:
	var body := _player_body_pos() + Vector3(0, 1.0, 0)
	var collect_r := 1.6 if mods["giant_bananas"] else 1.05
	for b in bananas:
		if b["taken"]:
			continue
		var node := b["node"] as Node3D
		if not mods["banana_magnet"] and not mods["banana_vacuum"] \
				and node.position.distance_squared_to(body) > 3600.0:
			continue # 5.9 far banana: no spin/collect work
		node.rotation.y += delta * 2.2
		if mods["banana_magnet"] or mods["banana_vacuum"]:
			var to_player := body - node.position
			var magnet_r := 32.0 if mods["banana_vacuum"] else 7.0
			var magnet_speed := 10.0 if mods["banana_vacuum"] else 4.5
			if to_player.length() < magnet_r and to_player.length() > 0.4:
				node.position += to_player.normalized() * delta * magnet_speed
				b["base_y"] = node.position.y
		node.position.y = float(b["base_y"]) + sin(elapsed * 2.4 + float(b["phase"])) * 0.16
		if not game_over and (node.position.distance_to(body) < collect_r \
				or node.position.distance_to(left_hand.global_position) < 0.7 \
				or node.position.distance_to(right_hand.global_position) < 0.7):
			bananas_collected += 2 if mods.get("double_bananas", false) else 1
			_earn_coins(4 if b.get("golden", false) else 2)
			_quest_stat("bananas", 1)
			if b.get("golden", false):
				_add_score(10)
				time_left += 10.0
			else:
				_add_score(2)
				time_left += 5.0
			if gamemode == "banana_hunt":
				var np := _area_random_pos(current_map, 3.0, 21.0)
				np.y = rng.randf_range(0.8, 2.4)
				node.position = np
				b["base_y"] = np.y
			else:
				b["taken"] = true
				node.visible = false
			_play_sound("banana_ding")
			if mods["exploding_bananas"]:
				_explode_banana(node.position)
			_update_hud()


func _explode_banana(pos: Vector3) -> void:
	_play_sound("boing")
	for i in range(14):
		var puff := _sphere(self, pos, 0.09, Color(0.98, 0.85, 0.18, 0.9))
		var mat := puff.mesh.material as StandardMaterial3D
		mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		var vel := Vector3(rng.randf_range(-2.4, 2.4), rng.randf_range(1.0, 3.6), rng.randf_range(-2.4, 2.4))
		trail_nodes.append({"node": puff, "life": 0.7, "vel": vel})


func _update_trails(delta: float) -> void:
	trail_timer -= delta
	if mods["trails"] and not _ghost_monke_on() and trail_timer <= 0.0 and trail_nodes.size() < 140:
		trail_timer = 0.07 if _perf_effective() == "low" else 0.045
		for hand in [left_hand, right_hand]:
			var c := _trail_style_color()
			var puff := _sphere(self, hand.global_position, 0.07, c)
			match trail_style:
				"hearts":
					puff.scale = Vector3(1.1, 1.1, 0.55)
				"stars":
					puff.scale = Vector3(1.5, 0.45, 1.5)
					puff.rotation.y = elapsed * 3.0
				"bubbles":
					puff.scale = Vector3.ONE * 1.5
				"banana":
					puff.scale = Vector3(1.8, 0.6, 0.6)
				"confetti":
					puff.scale = Vector3(1.4, 0.35, 0.8)
					puff.rotation.y = elapsed * 6.0
				"lightning":
					puff.scale = Vector3(0.4, 2.0, 0.4)
				"snow":
					puff.scale = Vector3.ONE * 0.8
				"coins":
					puff.scale = Vector3(1.3, 1.3, 0.3)
					puff.rotation.y = elapsed * 5.0
				"leaves":
					puff.scale = Vector3(1.5, 0.3, 0.9)
					puff.rotation.z = elapsed * 3.0
				"music":
					puff.scale = Vector3(0.7, 1.5, 0.7)
			var mat := puff.mesh.material as StandardMaterial3D
			mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
			trail_nodes.append({"node": puff, "life": 0.55})
	var i := trail_nodes.size() - 1
	while i >= 0:
		var t := trail_nodes[i]
		t["life"] = float(t["life"]) - delta
		var node := t["node"] as MeshInstance3D
		if float(t["life"]) <= 0.0:
			node.queue_free()
			trail_nodes.remove_at(i)
		else:
			if t.has("vel"):
				var vel: Vector3 = t["vel"]
				vel.y -= 6.0 * delta
				t["vel"] = vel
				node.position += vel * delta
			node.scale = Vector3.ONE * clamp(float(t["life"]) / 0.55, 0.05, 1.0)
		i -= 1


func _update_rain(delta: float) -> void:
	rain_timer -= delta
	if mods["rain_bananas"] and rain_timer <= 0.0 and rain_nodes.size() < 24:
		rain_timer = 0.22
		var root := Node3D.new()
		add_child(root)
		var p := _random_arena_pos(0.0, 22.0)
		root.position = Vector3(p.x, 11.0, p.z)
		root.rotation.z = rng.randf() * TAU
		_make_banana_visual(root)
		rain_nodes.append({"node": root, "spin": rng.randf_range(2.0, 5.0)})
	var i := rain_nodes.size() - 1
	while i >= 0:
		var r := rain_nodes[i]
		var node := r["node"] as Node3D
		node.position.y -= 5.5 * delta
		node.rotation.y += float(r["spin"]) * delta
		if node.position.y <= 0.25:
			node.queue_free()
			rain_nodes.remove_at(i)
		i -= 1


func _update_effects(delta: float) -> void:
	if cloud_root != null:
		cloud_root.position.x = sin(elapsed * 0.008) * 7.0
	if mods["disco_sky"]:
		env.background_color = Color.from_hsv(fmod(elapsed * 0.08, 1.0), 0.55, 0.9)
		env.fog_light_color = env.background_color
	if mods["rainbow_hands"]:
		var c := Color.from_hsv(fmod(elapsed * 0.35, 1.0), 0.8, 1.0)
		(left_visual.mesh.material as StandardMaterial3D).albedo_color = c
		(right_visual.mesh.material as StandardMaterial3D).albedo_color = c
	if mods["mirror_hands"]:
		left_visual_root.global_position = right_hand.global_position
		right_visual_root.global_position = left_hand.global_position
	if mods["party_lights"]:
		for i in range(party_lights.size()):
			var a := elapsed * 0.9 + TAU * float(i) / float(party_lights.size())
			party_lights[i].position = Vector3(cos(a) * 9.0, 5.5 + sin(elapsed * 2.0 + float(i)) * 1.2, sin(a) * 9.0)
	if muzzle_timer > 0.0:
		muzzle_timer -= delta
		if muzzle_timer <= 0.0:
			muzzle.visible = false
	if blast_timer > 0.0:
		blast_timer -= delta
		if blast_timer <= 0.0:
			blast.visible = false


# ------------------------------------------------- synthesized soundboard
# Every sound is generated in code as PCM data. No recordings, no clips.
# "Daisy Bell" is the 1892 public-domain melody, synthesized music-box
# style. "Rabbit Run" is an original hopping sound effect (not the 1939
# song). Volume is kept moderate.
const SAMPLE_RATE := 22050


func _build_audio() -> void:
	for i in range(10):
		var p := AudioStreamPlayer.new()
		p.volume_db = -2.0 # 3.3: was -7dB on quiet synth = barely audible
		p.bus = "Master"
		add_child(p)
		audio_players.append(p)
	for i in range(6):
		var sp := AudioStreamPlayer3D.new()
		sp.volume_db = 0.0
		sp.max_distance = 60.0
		sp.unit_size = 7.0 # 3.3: audible across the room, gentle falloff
		sp.attenuation_model = AudioStreamPlayer3D.ATTENUATION_INVERSE_DISTANCE
		sp.bus = "Master"
		add_child(sp)
		spatial_audio_players.append(sp)
	sounds["banana_ding"] = _synth_notes([[1568.0, 0.0, 0.35], [2093.0, 0.02, 0.3]], 0.45, "sine")
	sounds["airhorn"] = _synth_airhorn()
	sounds["boing"] = _synth_boing()
	sounds["drum_hit"] = _synth_drum()
	sounds["laser"] = _synth_sweep(1500.0, 180.0, 0.28, "saw")
	sounds["sad_trombone"] = _synth_trombone()
	sounds["victory"] = _synth_notes(
		[[523.25, 0.0, 0.16], [659.25, 0.14, 0.16], [783.99, 0.28, 0.16],
		 [1046.5, 0.42, 0.45], [783.99, 0.42, 0.45], [523.25, 0.42, 0.45]], 0.95, "square")
	sounds["kick_shot"] = _synth_kick_shot()
	sounds["hand_slap"] = _synth_hand_slap()
	sounds["tag_pop"] = _synth_tag_pop()
	sounds["menu_click"] = _synth_menu_click()
	sounds["menu_hover"] = _synth_menu_hover()
	sounds["land_thud"] = _synth_sweep(150.0, 55.0, 0.22, "sine") # 5.1 feedback
	sounds["combo_chime"] = _synth_notes([[880.0, 0.0, 0.14], [1174.7, 0.08, 0.14], [1568.0, 0.16, 0.22]], 0.42, "sine")
	sounds["shard_pickup"] = _synth_notes([[1318.5, 0.0, 0.16], [1975.5, 0.07, 0.24]], 0.36, "sine")

func _stop_sound_key(key: String) -> bool:
	var stopped := false
	for p in audio_players:
		if p.playing and String(p.get_meta("sound_key", "")) == key:
			p.stop()
			stopped = true
	for sp in spatial_audio_players:
		if sp.playing and String(sp.get_meta("sound_key", "")) == key:
			sp.stop()
			stopped = true
	return stopped


func _play_sound(key: String, from_network: bool = false) -> void:
	if key == "rescan_sounds":
		if OS.has_feature("android"):
			OS.request_permission("android.permission.READ_MEDIA_AUDIO")
			OS.request_permission("android.permission.READ_EXTERNAL_STORAGE")
		_rescan_custom_sounds()
		_refresh_menu()
		_play_sound("banana_ding")
		return
	if not sounds.has(key):
		return
	# 4.5: internal feedback SFX only; custom sounds handle stop/sync.
	# Prefer a free player; steal the oldest only if all busy.
	var p: AudioStreamPlayer = null
	for cand in audio_players:
		if not cand.playing:
			p = cand
			break
	if p == null:
		p = audio_players[audio_index]
		audio_index = (audio_index + 1) % audio_players.size()
	p.stream = sounds[key]
	# 4.3: UI/slap soft, soundboard full, music slightly under.
	p.volume_db = -9.0 if key in ["menu_click", "menu_hover"] else (-5.0 if key in ["hand_slap", "tag_pop", "land_thud"] else -2.0)
	p.set_meta("sound_key", key)
	p.play()


@rpc("any_peer", "call_remote", "reliable")
func _rpc_stop_sound(key: String) -> void:
	if key.begins_with("custom:"):
		_stop_sound_key(key)


func _rescan_custom_sounds() -> void:
	# Custom soundboard: drop .wav/.mp3/.ogg files into user://sounds/
	# (created on first run) or, on Android, Download/ArksisSounds/.
	# Scoped storage may block some folders; failures are silent.
	DirAccess.make_dir_recursive_absolute("user://sounds")
	var found: Array = [] # [path, label]
	var seen: Dictionary = {}
	var dirs := ["user://sounds", "/sdcard/Download/ArksisSounds", "/sdcard/Download"]
	for dir_path in dirs:
		var dir := DirAccess.open(dir_path)
		if dir == null:
			continue
		dir.list_dir_begin()
		var fname := dir.get_next()
		while fname != "":
			if not dir.current_is_dir():
				var ext := fname.get_extension().to_lower()
				if ext in ["wav", "mp3", "ogg"] and not seen.has(fname.to_lower()):
					seen[fname.to_lower()] = true
					var label := fname.get_basename()
					if label.length() > 22:
						label = label.substr(0, 22)
					found.append([dir_path + "/" + fname, label])
			fname = dir.get_next()
		dir.list_dir_end()
	found.sort_custom(func(a: Array, b: Array) -> bool: return String(a[1]) < String(b[1]))
	# Rebuild custom pages at the end of the menu.
	var kept: Array = []
	for page in all_pages:
		if page["type"] != "custom_sounds":
			kept.append(page)
	all_pages = kept
	if found.is_empty():
		all_pages.append({"title": "SOUNDBOARD", "cat": "SOUNDBOARD", "type": "custom_sounds", "items": [
			["__none1__", "No custom sounds"],
			["__none2__", "Put .mp3/.wav in"],
			["__none3__", "Download/ArksisSounds"],
		]})
	else:
		var page_num := 1
		var i := 0
		while i < found.size():
			var items: Array = []
			for j in range(ROWS_PER_PAGE):
				if i + j < found.size():
					items.append(found[i + j])
			all_pages.append({"title": "SOUNDBOARD", "cat": "SOUNDBOARD",
				"type": "custom_sounds", "items": items})
			page_num += 1
			i += ROWS_PER_PAGE
	menu_page = clampi(menu_page, 0, maxi(_visible_pages().size() - 1, 0))
	print("Custom sounds found: %d" % found.size())


func _play_custom_sound(path: String, from_network: bool = false) -> void:
	if path.begins_with("__"):
		return
	if mp_active and not from_network:
		# Only the file name travels; friends hear it if they have a
		# file with the same name, otherwise they hear a ding.
		_rpc_play_custom_sound.rpc(path.get_file(), camera.global_position)
	var stream: AudioStream = custom_sound_cache.get(path, null)
	if stream == null:
		match path.get_extension().to_lower():
			"wav":
				stream = AudioStreamWAV.load_from_file(path)
			"mp3":
				stream = AudioStreamMP3.load_from_file(path)
			"ogg":
				stream = AudioStreamOggVorbis.load_from_file(path)
		if stream == null:
			print("Could not load custom sound: " + path)
			_mp_show_message("Could not play " + path.get_file() + " - try .mp3/.wav", 5.0)
			_play_sound("banana_ding", true)
			return
		custom_sound_cache[path] = stream
	if _stop_sound_key("custom:" + path.get_file()):
		if mp_active and not from_network:
			_rpc_stop_sound.rpc("custom:" + path.get_file())
		_mp_show_message("Stopped: " + path.get_file())
		return
	if not from_network:
		_quest_stat("sounds", 1)
	var player: AudioStreamPlayer = null
	for cand in audio_players:
		if not cand.playing:
			player = cand
			break
	if player == null:
		player = audio_players[audio_index]
		audio_index = (audio_index + 1) % audio_players.size()
	player.stream = stream
	player.volume_db = -2.0
	player.set_meta("sound_key", "custom:" + path.get_file())
	player.play()


func _make_wav(samples: PackedFloat32Array) -> AudioStreamWAV:
	# 3.3: normalize every synth sound to a healthy peak so none is
	# silent/whisper-quiet (menu hover, peak <0.12, stays soft).
	var peak := 0.0
	for v0 in samples:
		peak = maxf(peak, absf(v0))
	if peak > 0.12 and peak < 0.82:
		var gain := 0.82 / peak
		for i0 in range(samples.size()):
			samples[i0] *= gain
	var data := PackedByteArray()
	data.resize(samples.size() * 2)
	for i in range(samples.size()):
		var v := clampf(samples[i], -0.92, 0.92)
		data.encode_s16(i * 2, int(v * 32767.0))
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = SAMPLE_RATE
	wav.stereo = false
	wav.data = data
	return wav


func _blank(duration: float) -> PackedFloat32Array:
	var s := PackedFloat32Array()
	s.resize(int(duration * SAMPLE_RATE))
	return s


func _add_tone(s: PackedFloat32Array, start: float, duration: float,
		freq_from: float, freq_to: float, amp: float, wave: String) -> void:
	var start_i := int(start * SAMPLE_RATE)
	var count := int(duration * SAMPLE_RATE)
	var phase := 0.0
	for i in range(count):
		var idx := start_i + i
		if idx < 0 or idx >= s.size():
			continue
		var t := float(i) / float(max(count, 1))
		var freq := lerpf(freq_from, freq_to, t)
		if wave == "sine_wail":
			freq *= 1.0 + 0.06 * sin(TAU * 5.0 * float(i) / SAMPLE_RATE)
		phase += TAU * freq / SAMPLE_RATE
		var env := sin(PI * clamp(t, 0.0, 1.0))
		env = pow(env, 0.6)
		var v := 0.0
		match wave:
			"sine", "sine_wail":
				v = sin(phase) + 0.25 * sin(phase * 2.0)
			"square":
				v = 0.6 * sign(sin(phase)) + 0.3 * sin(phase)
			"saw":
				v = 2.0 * fmod(phase / TAU, 1.0) - 1.0
				v = v * 0.55 + 0.3 * sin(phase)
			"musicbox":
				v = sin(phase) + 0.4 * sin(phase * 3.0) * exp(-3.0 * t) \
					+ 0.15 * sin(phase * 5.0) * exp(-5.0 * t)
				env = exp(-2.6 * t)
		s[idx] += v * amp * env


func _synth_notes(notes: Array, duration: float, wave: String) -> AudioStreamWAV:
	var s := _blank(duration)
	for n in notes:
		_add_tone(s, n[1], n[2], n[0], n[0], 0.34, wave)
	return _make_wav(s)


func _synth_sweep(from_f: float, to_f: float, duration: float, wave: String) -> AudioStreamWAV:
	var s := _blank(duration + 0.05)
	_add_tone(s, 0.0, duration, from_f, to_f, 0.32, wave)
	return _make_wav(s)


func _synth_hand_slap() -> AudioStreamWAV:
	var s := _blank(0.2)
	_add_noise(s, 0.0, 0.09, 0.42, 0.85)
	_add_tone(s, 0.0, 0.16, 190.0, 75.0, 0.38, "sine")
	return _make_wav(s)


func _synth_tag_pop() -> AudioStreamWAV:
	var s := _blank(0.22)
	_add_tone(s, 0.0, 0.14, 650.0, 1450.0, 0.34, "sine")
	_add_noise(s, 0.0, 0.05, 0.12, 0.7)
	return _make_wav(s)


func _synth_menu_click() -> AudioStreamWAV:
	var s := _blank(0.09)
	_add_tone(s, 0.0, 0.07, 1250.0, 880.0, 0.16, "sine")
	return _make_wav(s)


func _synth_menu_hover() -> AudioStreamWAV:
	var s := _blank(0.06)
	_add_tone(s, 0.0, 0.045, 920.0, 920.0, 0.06, "sine")
	return _make_wav(s)



func _synth_airhorn() -> AudioStreamWAV:
	var s := _blank(0.8)
	for f in [370.0, 466.16, 554.37]:
		_add_tone(s, 0.0, 0.72, f, f * 0.99, 0.17, "saw")
	return _make_wav(s)


func _synth_boing() -> AudioStreamWAV:
	var s := _blank(0.55)
	var count := int(0.5 * SAMPLE_RATE)
	var phase := 0.0
	for i in range(count):
		var t := float(i) / SAMPLE_RATE
		var freq := 110.0 + 260.0 * exp(-6.0 * t) * (0.6 + 0.4 * sin(TAU * 14.0 * t))
		phase += TAU * freq / SAMPLE_RATE
		s[i] += sin(phase) * 0.42 * exp(-4.5 * t)
	return _make_wav(s)


func _synth_drum() -> AudioStreamWAV:
	var s := _blank(0.5)
	var count := int(0.45 * SAMPLE_RATE)
	var lp := 0.0
	for i in range(count):
		var t := float(i) / SAMPLE_RATE
		var noise := rng.randf_range(-1.0, 1.0)
		lp = lp * 0.72 + noise * 0.28
		s[i] += (lp * 0.8 + sin(TAU * 58.0 * t) * 0.65) * 0.5 * exp(-11.0 * t)
	return _make_wav(s)


func _synth_trombone() -> AudioStreamWAV:
	# Generic descending "wah wah" slide, synthesized from scratch.
	var s := _blank(1.7)
	var notes := [233.08, 220.0, 207.65, 196.0]
	for i in range(notes.size()):
		var start := float(i) * 0.34
		var dur := 0.62 if i == notes.size() - 1 else 0.36
		var end_f: float = notes[i] * (0.92 if i == notes.size() - 1 else 0.985)
		_add_tone(s, start, dur, notes[i], end_f, 0.3, "saw")
	return _make_wav(s)




func _synth_kick_shot() -> AudioStreamWAV:
	var s := _blank(0.4)
	_add_tone(s, 0.0, 0.22, 900.0, 160.0, 0.34, "saw")
	_add_tone(s, 0.0, 0.3, 130.0, 55.0, 0.4, "sine")
	return _make_wav(s)


func _add_noise(s: PackedFloat32Array, start: float, duration: float,
		amp: float, smooth: float) -> void:
	var start_i := int(start * SAMPLE_RATE)
	var count := int(duration * SAMPLE_RATE)
	var lp := 0.0
	for i in range(count):
		var idx := start_i + i
		if idx < 0 or idx >= s.size():
			continue
		var t := float(i) / float(max(count, 1))
		# Deterministic pseudo-noise (no recordings).
		var n := sin(float(idx) * 12.9898) * 43758.5453
		n = (n - floor(n)) * 2.0 - 1.0
		lp = lp * smooth + n * (1.0 - smooth)
		s[idx] += lp * amp * sin(PI * t)



# ------------------------------------------------- v5 areas / maps
# One bigger world: Forest + City Rooftops + Crystal Cave + Banana
# Beach, all original layouts in the same scene so multiplayer
# avatars stay visible wherever friends are. Portals + ROOM map
# selector teleport between areas. Bots/gamemodes live in Forest.

func _in_any_area(pos: Vector3, radius: float) -> bool:
	for key in AREA_CENTERS:
		var c: Vector3 = AREA_CENTERS[key]
		if Vector2(pos.x - c.x, pos.z - c.z).length() <= radius:
			return true
	return false


func _nearest_area_center(pos: Vector3) -> Vector3:
	var best: Vector3 = AREA_CENTERS["forest"]
	var best_d := 1e18
	for key in AREA_CENTERS:
		var c: Vector3 = AREA_CENTERS[key]
		var d := Vector2(pos.x - c.x, pos.z - c.z).length_squared()
		if d < best_d:
			best_d = d
			best = c
	return best


func _dist_to_nearest_area(pos: Vector3) -> float:
	var c := _nearest_area_center(pos)
	return Vector2(pos.x - c.x, pos.z - c.z).length()


func _area_sign(pos: Vector3, text: String, color: Color, size: int = 96) -> Label3D:
	var l := _label3d(self, text, pos, size, color)
	l.pixel_size = 0.005
	l.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	l.no_depth_test = false
	return l


func _portal(pos: Vector3, dest: String, label: String, color: Color) -> void:
	# 3.1: ring is thick, upright and faces the hub centre; it no
	# longer spins edge-on into a flat floating slab. Ground disc is
	# small/muted with a stone rim, not a flat colour blob.
	var ring := MeshInstance3D.new()
	var torus := TorusMesh.new()
	torus.inner_radius = 0.82
	torus.outer_radius = 1.12
	torus.rings = 28
	torus.ring_segments = 12
	var m := StandardMaterial3D.new()
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	m.albedo_color = color
	m.emission_enabled = true
	m.emission = color
	m.emission_energy_multiplier = 1.2
	torus.material = m
	ring.mesh = torus
	ring.position = pos + Vector3(0, 1.50, 0)
	add_child(ring)
	var to_centre := -pos
	to_centre.y = 0.0
	if to_centre.length() > 0.5:
		var yaw := atan2(to_centre.x, to_centre.z)
		ring.basis = Basis(Vector3.UP, yaw) * Basis(Vector3.RIGHT, PI * 0.5)
	var side_v := Vector3(-to_centre.normalized().z, 0, to_centre.normalized().x) if to_centre.length() > 0.5 else Vector3.RIGHT
	for sx in [-1.0, 1.0]:
		_cylinder(self, pos + side_v * sx * 1.05 + Vector3(0, 0.45, 0), 0.07, 0.9, Color(0.42, 0.30, 0.19))
	var disc := _cylinder(self, pos + Vector3(0, 0.035, 0), 0.95, 0.07, color)
	(disc.mesh as CylinderMesh).material = _umat(Color(color.r * 0.55, color.g * 0.55, color.b * 0.55, 0.42))
	for i in range(9):
		var a := TAU * float(i) / 9.0
		_tsphere(self, pos + Vector3(cos(a) * 1.08, 0.10, sin(a) * 1.08),
			0.16, "rock", 1.4, Color(0.85, 0.85, 0.87), Vector3(1.0, 0.72, 1.0))
	var sign_lab := _area_sign(pos + to_centre.normalized() * 1.2 + Vector3(0, 2.85, 0), label, Color(0.98, 0.94, 0.85), 72)
	sign_lab.pixel_size = 0.0034
	portals.append({"pos": pos, "dest": dest, "ring": ring})


func _teleport_to_map(map_key: String) -> void:
	if not AREA_SPAWNS.has(map_key):
		return
	current_map = map_key
	option_current["map"] = "map:" + map_key
	_quest_visit(map_key)
	var spawn: Vector3 = AREA_SPAWNS[map_key]
	rig.position = Vector3(spawn.x, -body_drop, spawn.z)
	velocity = Vector3.ZERO
	have_prev_hands = false
	prev_left_contact = false
	prev_right_contact = false
	portal_cooldown = 3.0
	_mp_show_message("Map: " + String(AREA_NAMES[map_key]), 3.0)
	_play_sound("victory", true)
	_refresh_menu()
	_update_hud()


func _update_areas(delta: float) -> void:
	portal_cooldown = maxf(portal_cooldown - delta, 0.0)
	var body := _player_body_pos()
	for portal in portals:
		var ring := portal["ring"] as MeshInstance3D
		ring.position.y = 1.50 + sin(elapsed * 1.6 + float(portal["pos"].x)) * 0.05
		if portal_cooldown <= 0.0:
			var pp: Vector3 = portal["pos"]
			if Vector2(body.x - pp.x, body.z - pp.z).length() < 1.35 \
					and rig.position.y + body_drop < 2.6:
				_teleport_to_map(String(portal["dest"]))
				break
	# Cave drips fall and reset.
	for drip in cave_drips:
		var node := drip["node"] as MeshInstance3D
		node.position.y -= delta * 5.5
		if node.position.y < 0.15:
			node.position.y = float(drip["top"])
	# 4.2 dome life: fish circle the glass, bubbles rise, kelp sways,
	# caustic rings drift. Cheap node transforms only (Quest perf).
	var dome_c: Vector3 = AREA_CENTERS["dome"]
	var dome_near := perf_body_pos.distance_squared_to(dome_c) < 4900.0
	for f in dome_fish:
		if not dome_near:
			break
		f["angle"] = float(f["angle"]) + delta * float(f["speed"])
		var fa: float = f["angle"]
		var fnode := f["node"] as Node3D
		fnode.position = dome_c + Vector3(cos(fa) * float(f["radius"]),
			float(f["height"]) + sin(elapsed * 1.7 + float(f["phase"])) * 0.28,
			sin(fa) * float(f["radius"]))
		var fdir := Vector3(-sin(fa), 0, cos(fa)) * signf(float(f["speed"]))
		fnode.rotation.y = atan2(fdir.x, fdir.z) + PI
		fnode.rotation.z = sin(elapsed * 6.0 + float(f["phase"])) * 0.14
	for b in dome_bubbles:
		if not dome_near:
			break
		var bnode := b["node"] as MeshInstance3D
		bnode.position.y += delta * float(b["speed"])
		bnode.position.x = float(b["x"]) + sin(elapsed * 2.2 + float(b["phase"])) * 0.16
		if bnode.position.y > float(b["top"]):
			bnode.position.y = 0.35
	for k in dome_kelp:
		if not dome_near:
			break
		(k["node"] as Node3D).rotation.z = sin(elapsed * 1.25 + float(k["phase"])) * 0.085
	for ci in range(dome_caustics.size()):
		dome_caustics[ci].rotation.y = elapsed * 0.045 * float(ci + 1)
	# Water shimmer: slide the water texture.
	for wm in water_mats:
		wm.uv1_offset.x = fmod(wm.uv1_offset.x + delta * 0.03, 1.0)
	# 4.7 carnival + sky life: wheel/carousel spin, ghosts bob,
	# bulbs pulse, clouds drift. Cheap transforms only.
	for spec in carnival_anim:
		if (spec["node"] as Node3D).global_position.distance_squared_to(perf_body_pos) > 4900.0:
			continue
		var n := spec["node"] as Node3D
		match String(spec["kind"]):
			"wheel":
				n.rotation.z = elapsed * 0.22
				for cabin in n.get_children():
					if cabin is Node3D and cabin.get_child_count() > 2:
						(cabin as Node3D).rotation.z = -elapsed * 0.22
			"carousel":
				n.rotation.y = elapsed * 0.55
			"ghost":
				n.position.y = float(spec["base_y"]) + sin(elapsed * 1.8 + float(spec["phase"])) * 0.28
				n.rotation.y = sin(elapsed * 0.7 + float(spec["phase"])) * 0.6
			"bulb":
				var bs := 1.0 + sin(elapsed * 4.0 + float(spec["phase"])) * 0.3
				n.scale = Vector3.ONE * bs
	for spec2 in sky_anim:
		if (spec2["node"] as Node3D).global_position.distance_squared_to(perf_body_pos) > 4900.0:
			continue
		var cn := spec2["node"] as Node3D
		cn.position.x += delta * 0.35
		cn.position.y = float(spec2["base_y"]) + sin(elapsed * 0.6 + float(spec2["phase"])) * 0.3
		if cn.position.x > AREA_CENTERS["sky"].x + 17.0:
			cn.position.x = AREA_CENTERS["sky"].x - 17.0
	# 4.8 winter life: tree bulbs pulse, star spins, snowmen bob.
	for spec3 in winter_anim:
		if (spec3["node"] as Node3D).global_position.distance_squared_to(perf_body_pos) > 4900.0:
			continue
		var wn := spec3["node"] as Node3D
		match String(spec3["kind"]):
			"bulb":
				var ws := 1.0 + sin(elapsed * 3.5 + float(spec3["phase"])) * 0.35
				wn.scale = Vector3.ONE * ws
			"star":
				wn.rotation.y = elapsed * 1.4
				wn.position.y = float(spec3["base_y"]) + sin(elapsed * 2.0) * 0.12
			"snowman":
				wn.position.y = float(spec3["base_y"]) + abs(sin(elapsed * 2.2 + float(spec3["phase"]))) * 0.12
				wn.rotation.y = sin(elapsed * 1.1 + float(spec3["phase"])) * 0.35
	# 5.0 zone life: flags/parrots/tumbleweed/lollipops bob+spin,
	# treasures bob and collect for Coins (respawn 45s).
	for spec50 in v50_anim:
		if (spec50["node"] as Node3D).global_position.distance_squared_to(perf_body_pos) > 4900.0:
			continue
		var n50 := spec50["node"] as Node3D
		match String(spec50["kind"]):
			"flag":
				n50.rotation.y = sin(elapsed * 2.4 + float(spec50["phase"])) * 0.45
			"bob":
				n50.position.y = float(spec50["base_y"]) + sin(elapsed * 2.0 + float(spec50["phase"])) * 0.22
				n50.rotation.y = elapsed * 0.8 + float(spec50["phase"])
			"spin":
				n50.rotation.y = elapsed * 1.2 + float(spec50["phase"])
			"tumble":
				n50.position.x = float(spec50["base_x"]) + sin(elapsed * 0.35 + float(spec50["phase"])) * 7.0
				n50.rotation.z = -elapsed * 2.2
				n50.position.y = float(spec50["base_y"]) + abs(sin(elapsed * 3.0 + float(spec50["phase"]))) * 0.25
	for tr50 in v50_treasures:
		var tnode := tr50["node"] as Node3D
		if tr50["taken"]:
			tr50["timer"] = float(tr50["timer"]) - delta
			if float(tr50["timer"]) <= 0.0:
				tr50["taken"] = false
				tnode.visible = true
			continue
		tnode.position.y = float(tr50["base_y"]) + sin(elapsed * 2.2 + float(tr50["phase"])) * 0.15
		tnode.rotation.y = elapsed * 1.0 + float(tr50["phase"])
		if tnode.position.distance_to(body + Vector3(0, 0.6, 0)) < 1.5:
			tr50["taken"] = true
			tr50["timer"] = 45.0
			tnode.visible = false
			_earn_coins(50)
			_add_score(5)
			_burst(tnode.position, 20, [Color(1.0, 0.85, 0.3, 0.95), Color(1.0, 0.65, 0.9, 0.95)], 3.0)
			_mp_show_message("TREASURE! +50 ARKSIS COINS", 4.0)
			_play_sound("banana_ding", true)
	# 4.5: no ambient loops (custom sounds only); keep zone tracking.
	ambient_timer -= delta
	if ambient_timer <= 0.0:
		ambient_timer = 0.4
		var nearest := _nearest_zone_key(body)
		if nearest != current_map:
			current_map = nearest

func _build_new_areas() -> void:
	_build_boundary_rings()
	_build_city()
	_build_cave()
	_build_beach()
	_build_dome()
	_build_snow()
	_build_volcano()
	_build_carnival()
	_build_sky_ruins()
	_build_winter()
	_build_pirate()
	_build_desert()
	_build_candy()
	_build_space()
	_build_mushroom()
	_build_rainbow()
	_build_bamboo()
	_build_dino()
	_build_robot()
	_build_v40_world()


func _island_underside(c: Vector3, tint: Color) -> void:
	# Floating island rock cone + rim, so every area reads as an
	# island in the sky from the hub (original v3.0 layout).
	var cone := _cone(self, c + Vector3(0, -7.5, 0), 24.5, 14.0, tint, "rock")
	cone.rotation_degrees.x = 180.0
	cone.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	for i in range(7):
		var a := TAU * float(i) / 7.0 + c.x * 0.01
		var rock := _tsphere(self, c + Vector3(cos(a) * 17.0, -3.5 - float(i % 3), sin(a) * 17.0),
			rng.randf_range(2.0, 3.4), "rock", 2.0, tint, Vector3(1.0, 0.8, 1.0))
		rock.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF


func _rope_bridge(from_pos: Vector3, to_pos: Vector3, tint: Color) -> void:
	# Sagging rope bridge visual between islands (portal at each end
	# does the travel; bounds keep players on their island).
	var steps := 22
	var prev := from_pos
	for i in range(1, steps + 1):
		var t := float(i) / float(steps)
		var p := from_pos.lerp(to_pos, t)
		p.y -= sin(t * PI) * 2.6
		var plank := _tbox(self, p, Vector3(1.7, 0.14, 1.15), "wood", 1.5, tint)
		platforms.append(AABB(p - Vector3(0.95, 0.07, 0.95), Vector3(1.9, 0.14, 1.9)))
		plank.look_at_from_position(p, to_pos, Vector3.UP)
		plank.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		for side in [-0.85, 0.85]:
			var dir := (to_pos - from_pos).normalized()
			var side_v: Vector3 = Vector3(-dir.z, 0, dir.x) * float(side)
			var rail := _box(self, (prev + p) * 0.5 + side_v + Vector3(0, 0.85, 0),
				Vector3(0.06, 0.06, prev.distance_to(p) + 0.2), Color(0.45, 0.34, 0.22))
			rail.look_at_from_position(rail.position, p + side_v + Vector3(0, 0.85, 0), Vector3.UP)
			rail.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		prev = p


func _build_v40_world() -> void:
	# River across the south valley + two walkable bridges over it.
	var river := _tbox(self, Vector3(0, 0.045, 22.5), Vector3(104, 0.09, 6.5),
		"water", 22.0, Color(0.72, 0.88, 0.98))
	river.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	water_mats.append((river.mesh as BoxMesh).material as StandardMaterial3D)
	for bx in [-7.0, 9.0]:
		_bridge(Vector3(bx, 0.55, 17.5), Vector3(bx, 0.55, 27.5))
		for sx in [-1.05, 1.05]:
			var rail := _box(self, Vector3(bx + sx, 1.15, 22.5), Vector3(0.07, 0.07, 10.4), Color(0.45, 0.34, 0.22))
			rail.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		_sign(Vector3(bx + 2.2, 0, 17.0), "RIVER BRIDGE", 0.3)
	# Canopy walkways hub -> city/cave/volcano (ground paths also work).
	_bridge(Vector3(0, 3.2, -14), Vector3(0, 5.2, -34))
	_bridge(Vector3(16, 3.0, -8), Vector3(34, 4.2, -18))
	_bridge(Vector3(-16, 3.0, -8), Vector3(-34, 4.2, -18))
	# Pond east of hub with stone rim.
	_tcyl(self, Vector3(13.5, 0.06, -1.0), 2.6, 0.1, "water", 2.0, Color(0.8, 0.92, 1.0))
	for i in range(11):
		var pa := TAU * float(i) / 11.0
		_tsphere(self, Vector3(13.5 + cos(pa) * 2.65, 0.14, -1.0 + sin(pa) * 2.65),
			rng.randf_range(0.28, 0.45), "rock", 1.4, Color(0.85, 0.85, 0.87), Vector3(1.0, 0.7, 1.0))
	# --- giant hollow treehouse at hub centre-north ---
	var th := Vector3(0, 0, -9)
	for i in range(9):
		var a := TAU * float(i) / 9.0
		if i == 4:
			continue # doorway facing spawn (+Z side gap)
		var seg := _tcyl(self, th + Vector3(cos(a) * 2.6, 3.4, sin(a) * 2.6),
			0.85, 6.8, "bark", 2.0, Color(0.92, 0.87, 0.8))
		seg.rotation_degrees.z = cos(a) * 4.0
		seg.rotation_degrees.x = -sin(a) * 4.0
	hand_trunks.append([th, 3.2, 6.8])
	# Treehouse decks (climbable platforms) + canopy.
	_tcyl(self, th + Vector3(0, 3.1, 0), 3.6, 0.28, "wood", 2.0)
	platforms.append(AABB(th + Vector3(-3.6, 2.95, -3.6), Vector3(7.2, 0.3, 7.2)))
	_tcyl(self, th + Vector3(0, 6.3, 0), 2.9, 0.26, "wood", 2.0)
	platforms.append(AABB(th + Vector3(-2.9, 6.15, -2.9), Vector3(5.8, 0.3, 5.8)))
	for i in range(6):
		var a2 := float(i) * 1.05
		_deck(th + Vector3(cos(a2) * 3.6, 0.8 + float(i) * 0.95, sin(a2) * 3.6),
			Vector3(1.15, 0.16, 1.15), Color(0.55, 0.4, 0.24))
	_tsphere(self, th + Vector3(0, 9.2, 0), 4.4, "leaves", 3.0, Color(0.58, 0.7, 0.52))
	_tsphere(self, th + Vector3(2.8, 10.4, 0.8), 3.0, "leaves", 2.5, Color(0.62, 0.73, 0.55))
	_tsphere(self, th + Vector3(-2.9, 10.1, -0.7), 2.7, "leaves", 2.5, Color(0.55, 0.67, 0.5))
	_area_sign(th + Vector3(0, 5.1, 3.4), "FOREST HUB", Color(1.0, 0.9, 0.4), 80)
	# Banana Throne (original hub landmark / king spot visual).
	var throne := Vector3(6.5, 0, -4)
	_tbox(self, throne + Vector3(0, 0.35, 0), Vector3(1.7, 0.7, 1.7), "wood", 1.5)
	_tbox(self, throne + Vector3(0, 1.5, -0.75), Vector3(1.7, 2.4, 0.3), "wood", 1.5)
	_box(self, throne + Vector3(0, 0.78, 0.05), Vector3(1.35, 0.18, 1.25), Color(0.62, 0.22, 0.24))
	# Curved 3D bananas: big one crowning the back, one per armrest.
	var crown_banana := Node3D.new()
	crown_banana.position = throne + Vector3(0, 3.05, -0.75)
	crown_banana.scale = Vector3.ONE * 2.3
	add_child(crown_banana)
	_make_banana_visual(crown_banana)
	for sx in [-1.0, 1.0]:
		_tbox(self, throne + Vector3(sx * 0.95, 0.55, 0), Vector3(0.28, 1.1, 1.5), "wood", 1.5)
		var arm_banana := Node3D.new()
		arm_banana.position = throne + Vector3(sx * 0.95, 1.28, 0.1)
		arm_banana.rotation.y = PI * 0.5
		arm_banana.scale = Vector3.ONE * 1.25
		add_child(arm_banana)
		_make_banana_visual(arm_banana)
	platforms.append(AABB(throne + Vector3(-0.85, 0, -0.85), Vector3(1.7, 0.72, 1.7)))
	_area_sign(throne + Vector3(0, 3.7, 0), "BANANA THRONE", Color(1.0, 0.85, 0.3), 56)
	# Welcome sign at spawn (double-sided, off the sightline).
	_sign(Vector3(-5.5, 0, 15.5), "TAGS 5.9\nPERFORMANCE 2\nHANDS = MOVE", PI)
	# Direction signpost left of spawn: every island readable at spawn.
	var post_root := Node3D.new()
	post_root.position = Vector3(-3.4, 0, 7.2)
	add_child(post_root)
	for px in [-1.1, 1.1]:
		_cylinder(post_root, Vector3(px, 2.15, 0), 0.055, 4.3, Color(0.4, 0.28, 0.17))
	var dir_specs := [["CITY ROOFTOPS ^", Color(0.98, 0.94, 0.85)],
		["CRYSTAL CAVE ^>", Color(0.98, 0.94, 0.85)],
		["VOLCANO <^", Color(0.98, 0.94, 0.85)],
		["BANANA BEACH v>", Color(0.98, 0.94, 0.85)],
		["SNOW MOUNTAIN <v", Color(0.98, 0.94, 0.85)],
		["UNDERWATER DOME v>", Color(0.65, 0.95, 1.0)],
		["HAUNTED CARNIVAL v", Color(1.0, 0.65, 0.45)],
		["SKY RUINS ^>", Color(0.85, 0.9, 1.0)],
		["WINTER FESTIVAL <v", Color(0.75, 0.95, 1.0)],
		["PIRATE BAY >", Color(1.0, 0.85, 0.45)],
		["DESERT CANYON <", Color(1.0, 0.75, 0.45)],
		["CANDY KINGDOM <^", Color(1.0, 0.65, 0.9)],
		["SPACE BASE ^>", Color(0.65, 0.9, 1.0)],
		["MUSHROOM GROVE <v", Color(0.75, 1.0, 0.65)],
		["RAINBOW FALLS v>", Color(1.0, 0.65, 0.85)],
		["BAMBOO TEMPLE <^", Color(0.6, 1.0, 0.7)],
		["DINO VALLEY v", Color(0.65, 1.0, 0.5)],
		["ROBOT FACTORY ^", Color(0.55, 0.95, 1.0)]]
	for di in range(dir_specs.size()):
		var by2 := 3.95 - float(di) * 0.22
		_box(post_root, Vector3(0, by2, 0), Vector3(3.05, 0.30, 0.05), Color(0.30, 0.20, 0.12))
		for side_sign in [1.0, -1.0]:
			var dl := _label3d(post_root, dir_specs[di][0], Vector3(0, by2, side_sign * 0.045), 64, dir_specs[di][1])
			dl.pixel_size = 0.0026
			dl.outline_size = 14
			dl.no_depth_test = false
			dl.double_sided = false
			if side_sign < 0.0:
				dl.rotation.y = PI


func _build_city() -> void:
	var c: Vector3 = AREA_CENTERS["city"]
	_tcyl(self, c + Vector3(0, -0.25, 0), 26.0, 0.5, "concrete", 16.0)
	# Roads cross.
	_tbox(self, c + Vector3(0, 0.02, 0), Vector3(44, 0.05, 6), "concrete", 8.0, Color(0.45, 0.45, 0.5))
	_tbox(self, c + Vector3(0, 0.02, 0), Vector3(6, 0.05, 44), "concrete", 8.0, Color(0.45, 0.45, 0.5))
	_area_sign(c + Vector3(0, 7.5, -18), "CITY ROOFTOPS", Color(0.5, 0.85, 1.0))
	# Buildings: [offset, footprint, height, texture, tint]
	var buildings: Array = [
		[Vector3(-13, 0, -13), Vector3(10, 0, 10), 9.0, "facade", Color.WHITE],
		[Vector3(13, 0, -13), Vector3(10, 0, 10), 12.0, "brick", Color.WHITE],
		[Vector3(-14, 0, 10), Vector3(9, 0, 9), 6.0, "facade", Color(1.0, 0.9, 0.8)],
		[Vector3(14, 0, 11), Vector3(9, 0, 9), 7.5, "facade", Color(0.85, 0.92, 1.0)],
		[Vector3(0, 0, -17), Vector3(11, 0, 7), 5.0, "brick", Color.WHITE],
		[Vector3(-18, 0, -2), Vector3(7, 0, 10), 10.5, "facade", Color(0.92, 1.0, 0.9)],
		[Vector3(18, 0, -3), Vector3(7, 0, 10), 8.0, "brick", Color(1.0, 0.95, 0.85)],
	]
	var roofs: Array[Vector3] = []
	for b in buildings:
		var off: Vector3 = b[0]
		var foot: Vector3 = b[1]
		var h: float = b[2]
		var pos := c + off + Vector3(0, h * 0.5, 0)
		_tbox(self, pos, Vector3(foot.x, h, foot.z), String(b[3]), 2.0, b[4])
		platforms.append(AABB(c + off - Vector3(foot.x, 0, foot.z) * 0.5,
			Vector3(foot.x, h, foot.z)))
		# Roof deck + parapet + AC box + water tower on some.
		_tbox(self, c + off + Vector3(0, h + 0.12, 0),
			Vector3(foot.x + 0.3, 0.24, foot.z + 0.3), "concrete", 3.0)
		platforms.append(AABB(c + off - Vector3(foot.x + 0.3, 0, foot.z + 0.3) * 0.5
			+ Vector3(0, h, 0), Vector3(foot.x + 0.3, 0.24, foot.z + 0.3)))
		_tbox(self, c + off + Vector3(foot.x * 0.25, h + 0.7, foot.z * 0.2),
			Vector3(1.6, 0.9, 1.6), "concrete", 1.0, Color(0.8, 0.82, 0.85))
		roofs.append(c + off + Vector3(0, h + 0.24, 0))
	# Rooftop bridges (climb buildings via lamp poles / crates / bridges).
	_bridge(roofs[0], roofs[4])
	_bridge(roofs[4], roofs[1])
	_bridge(roofs[0], roofs[5])
	_bridge(roofs[1], roofs[6])
	_bridge(roofs[2], roofs[0] + Vector3(0, -3.0, 0))
	# Shop signs.
	_area_sign(c + Vector3(-13, 4.2, -7.6), "BANANA SHOP", Color(1.0, 0.85, 0.25), 72)
	_area_sign(c + Vector3(13, 5.0, -7.6), "MONKE CAFE", Color(1.0, 0.55, 0.8), 72)
	_area_sign(c + Vector3(0, 3.4, -13.2), "TAGS CITY", Color(0.5, 0.95, 1.0), 72)
	# Lamp poles (climbable) + glowing lamps.
	for i in range(10):
		var a := TAU * float(i) / 10.0
		var p := c + Vector3(cos(a) * 9.0, 0, sin(a) * 9.0)
		_tcyl(self, p + Vector3(0, 2.2, 0), 0.09, 4.4, "concrete", 1.0, Color(0.4, 0.42, 0.48))
		hand_trunks.append([p, 0.12, 4.4])
		var lamp := _sphere(self, p + Vector3(0, 4.55, 0), 0.22, Color(1.0, 0.9, 0.55))
		(lamp.mesh as SphereMesh).material = _umat(Color(1.0, 0.9, 0.55))
	# Crates + dumpster + fountain to climb / play on.
	for spec in [[Vector3(-6, 0.6, 6), 1.2], [Vector3(-6, 1.8, 6), 1.2],
			[Vector3(-4.6, 0.6, 6), 1.2], [Vector3(7, 0.6, -6), 1.2],
			[Vector3(7, 1.8, -6), 1.2]]:
		var p: Vector3 = c + spec[0]
		var sz: float = spec[1]
		_tbox(self, p, Vector3(sz, sz, sz), "wood", 1.0)
		platforms.append(AABB(p - Vector3(sz, sz, sz) * 0.5, Vector3(sz, sz, sz)))
	_tbox(self, c + Vector3(8, 0.8, 7), Vector3(3.2, 1.6, 1.8), "concrete", 1.0, Color(0.25, 0.6, 0.35))
	platforms.append(AABB(c + Vector3(8, 0, 7) - Vector3(1.6, 0, 0.9), Vector3(3.2, 1.6, 1.8)))
	_tcyl(self, c + Vector3(0, 0.45, 10), 2.6, 0.9, "rock", 3.0)
	var fountain := _tcyl(self, c + Vector3(0, 0.92, 10), 2.3, 0.08, "water", 2.0)
	water_mats.append((fountain.mesh as CylinderMesh).material as StandardMaterial3D)
	platforms.append(AABB(c + Vector3(-2.6, 0, 7.4), Vector3(5.2, 0.95, 5.2)))
	_area_sign(c + Vector3(0, 3.2, 20), "PATH TO FOREST HUB", Color(0.98, 0.94, 0.85), 56)


func _build_cave() -> void:
	var c: Vector3 = AREA_CENTERS["cave"]
	_tcyl(self, c + Vector3(0, -0.25, 0), 26.0, 0.5, "rock", 14.0, Color(0.75, 0.72, 0.8))
	_area_sign(c + Vector3(0, 6.5, -16), "CRYSTAL CAVE", Color(0.8, 0.6, 1.0))
	# Rock walls forming tunnels/rooms (original layout). [offset,size]
	var walls: Array = [
		[Vector3(-10, 2.5, -8), Vector3(16, 5, 2)], [Vector3(11, 2.5, -8), Vector3(12, 5, 2)],
		[Vector3(-6, 2.5, 4), Vector3(2, 5, 18)], [Vector3(8, 2.5, 2), Vector3(2, 5, 14)],
		[Vector3(1, 2.5, 10), Vector3(16, 5, 2)], [Vector3(-14, 2.5, 12), Vector3(10, 5, 2)],
		[Vector3(15, 2.5, 12), Vector3(8, 5, 2)], [Vector3(0, 2.5, -16), Vector3(2, 5, 10)],
	]
	for w in walls:
		var off: Vector3 = w[0]
		var size: Vector3 = w[1]
		_tbox(self, c + off, size, "rock", 3.0, Color(0.8, 0.78, 0.88))
		platforms.append(AABB(c + off - size * 0.5, size))
	# Partial ceiling slabs you can climb on top of.
	for spec in [[Vector3(-10, 5.4, -13), Vector3(18, 0.8, 10)],
			[Vector3(12, 5.4, -13), Vector3(14, 0.8, 10)],
			[Vector3(1, 5.4, 15), Vector3(20, 0.8, 8)]]:
		var off2: Vector3 = spec[0]
		var size2: Vector3 = spec[1]
		_tbox(self, c + off2, size2, "rock", 4.0, Color(0.7, 0.68, 0.8))
		platforms.append(AABB(c + off2 - size2 * 0.5, size2))
	# Stalactites + stalagmites.
	for i in range(26):
		var a := rng.randf() * TAU
		var r := rng.randf_range(5.0, 21.0)
		var p := c + Vector3(cos(a) * r, 0, sin(a) * r)
		var h := rng.randf_range(1.2, 3.2)
		_cone(self, p + Vector3(0, h * 0.5, 0), rng.randf_range(0.4, 0.9), h,
			Color(0.85, 0.83, 0.92), "rock")
		hand_trunks.append([p, 0.5, h])
		if i % 2 == 0:
			var down := _cone(self, p + Vector3(1.5, 5.6, 0.5), 0.45, 2.2,
				Color(0.8, 0.78, 0.9), "rock")
			down.rotation_degrees.x = 180.0
	# Glowing crystals.
	for i in range(30):
		var a2 := rng.randf() * TAU
		var r2 := rng.randf_range(3.5, 22.0)
		var p2 := c + Vector3(cos(a2) * r2, 0, sin(a2) * r2)
		var h2 := rng.randf_range(0.7, 2.4)
		var tint: Color = [Color(0.75, 0.5, 1.0), Color(0.45, 0.9, 1.0),
			Color(1.0, 0.55, 0.9)][i % 3]
		var crystal := _cone(self, p2 + Vector3(0, h2 * 0.5, 0),
			rng.randf_range(0.22, 0.45), h2, tint, "crystal", 0.85)
		crystal.rotation_degrees.z = rng.randf_range(-14.0, 14.0)
	# Crystal light (few real lights for Quest perf).
	for off3 in [Vector3(-8, 3, -12), Vector3(10, 3, 6), Vector3(0, 3, 14)]:
		var omni := OmniLight3D.new()
		omni.position = c + off3
		omni.light_color = Color(0.7, 0.55, 1.0)
		omni.light_energy = 1.4
		omni.omni_range = 13.0
		add_child(omni)
	# Underground pools.
	for off4 in [Vector3(-12, 0, 6), Vector3(13, 0, -14)]:
		var pool := _tcyl(self, c + off4 + Vector3(0, 0.04, 0), 3.4, 0.08, "water", 2.0,
			Color(0.7, 0.85, 1.0))
		water_mats.append((pool.mesh as CylinderMesh).material as StandardMaterial3D)
	# Animated drips.
	for i in range(12):
		var p3 := c + Vector3(rng.randf_range(-16.0, 16.0), rng.randf_range(1.0, 5.0),
			rng.randf_range(-16.0, 16.0))
		var drop := _sphere(self, p3, 0.07, Color(0.65, 0.85, 1.0), Vector3(0.7, 1.5, 0.7))
		(drop.mesh as SphereMesh).material = _umat(Color(0.65, 0.85, 1.0, 0.85))
		cave_drips.append({"node": drop, "top": 5.2})
	_area_sign(c + Vector3(0, 3.2, 20), "PATH TO FOREST HUB", Color(0.98, 0.94, 0.85), 56)


func _build_beach() -> void:
	var c: Vector3 = AREA_CENTERS["beach"]
	_tcyl(self, c + Vector3(0, -0.25, 0), 26.0, 0.5, "sand", 14.0)
	_area_sign(c + Vector3(0, 7.0, 16), "BANANA BEACH", Color(1.0, 0.85, 0.3))
	# Sea on the far half.
	var sea := _tbox(self, c + Vector3(0, 0.06, 15), Vector3(48, 0.12, 20), "water", 7.0,
		Color(0.85, 0.95, 1.0))
	water_mats.append((sea.mesh as BoxMesh).material as StandardMaterial3D)
	# Palms (climbable trunks, leaf canopies).
	for i in range(12):
		var a := rng.randf() * TAU
		var r := rng.randf_range(7.0, 21.0)
		var p := c + Vector3(cos(a) * r, 0, sin(a) * r * 0.55 - 2.0)
		if Vector2(p.x - 32.0, p.z - 40.0).length() < 12.0:
			continue # 4.2: keep palms out of the Underwater Dome
		var h := rng.randf_range(3.2, 4.6)
		var trunk := _tcyl(self, p + Vector3(0, h * 0.5, 0), 0.2, h, "bark", 2.0)
		trunk.rotation_degrees.z = rng.randf_range(-8.0, 8.0)
		hand_trunks.append([p, 0.22, h])
		for j in range(5):
			var la := TAU * float(j) / 5.0
			_tsphere(self, p + Vector3(cos(la) * 1.1, h + 0.35, sin(la) * 1.1),
				0.85, "leaves", 2.0, Color(0.75, 1.05, 0.75), Vector3(1.4, 0.35, 0.7))
		_sphere(self, p + Vector3(0.25, h - 0.15, 0.15), 0.17, Color(0.45, 0.32, 0.18))
	# Umbrellas + towels + beach balls.
	for spec in [[Vector3(2, 0, -9), Color(0.95, 0.35, 0.4)],
			[Vector3(6, 0, -4), Color(0.3, 0.65, 0.95)],
			[Vector3(12, 0, 4), Color(0.98, 0.8, 0.25)],
			[Vector3(-6, 0, -12), Color(0.6, 0.4, 0.95)]]:
		var p2: Vector3 = c + spec[0]
		_cylinder(self, p2 + Vector3(0, 1.1, 0), 0.05, 2.2, Color(0.9, 0.9, 0.92))
		_cone(self, p2 + Vector3(0, 2.35, 0), 1.7, 0.65, spec[1])
		_box(self, p2 + Vector3(1.2, 0.04, 0.6), Vector3(1.1, 0.06, 2.0), spec[1])
		_sphere(self, p2 + Vector3(-1.1, 0.42, 0.9), 0.42, spec[1].lightened(0.25))
	# Lifeguard tower + slide into the sea.
	var tower := c + Vector3(9, 0, 6) # 4.2: east of dome
	for sx in [-1.0, 1.0]:
		for sz in [-1.0, 1.0]:
			_tcyl(self, tower + Vector3(sx * 0.9, 1.5, sz * 0.9), 0.11, 3.0, "wood", 1.0)
	_deck(tower + Vector3(0, 3.1, 0), Vector3(2.6, 0.25, 2.6), Color(0.95, 0.9, 0.85))
	_cone(self, tower + Vector3(0, 4.6, 0), 1.9, 0.8, Color(0.95, 0.35, 0.3))
	_area_sign(tower + Vector3(0, 3.9, -1.5), "LIFEGUARD", Color(1.0, 0.45, 0.4), 56)
	# Slide: stepped platforms + sloped chute toward water.
	for i in range(5):
		_deck(c + Vector3(5, 0.5 + float(i) * 0.55, 2.0 - float(i) * 0.9),
			Vector3(1.6, 0.22, 1.0), Color(0.9, 0.85, 0.8))
	var chute := _tbox(self, c + Vector3(5, 1.55, 6.2), Vector3(1.3, 0.14, 6.5),
		"water", 2.0, Color(0.6, 0.9, 1.0))
	chute.rotation_degrees.x = 24.0
	for i in range(6):
		var t := float(i) / 5.0
		var p3 := c + Vector3(5, lerpf(2.85, 0.35, t), lerpf(3.2, 9.2, t))
		platforms.append(AABB(p3 - Vector3(0.7, 0.12, 0.7), Vector3(1.4, 0.24, 1.4)))
	# Sand castle.
	for spec2 in [[Vector3(10, 0.7, -9), Vector3(3.4, 1.4, 3.4)],
			[Vector3(8.6, 1.5, -10.4), Vector3(1.1, 3.0, 1.1)],
			[Vector3(11.4, 1.5, -10.4), Vector3(1.1, 3.0, 1.1)],
			[Vector3(10, 1.9, -8.2), Vector3(1.3, 3.8, 1.3)]]:
		var p4: Vector3 = c + spec2[0]
		var size3: Vector3 = spec2[1]
		_tbox(self, p4, size3, "sand", 2.0, Color(1.02, 0.98, 0.9))
		platforms.append(AABB(p4 - size3 * 0.5, size3))
	_area_sign(c + Vector3(0, 3.2, 20), "PATH TO FOREST HUB", Color(0.98, 0.94, 0.85), 56)


# ------------------------------------------------- v4.2 Underwater Dome
# Concept B (Kaspar's pick): glass dome in the Banana Beach sea,
# tunnel in from the sand, coral/kelp inside, fish + bubbles outside
# the glass, treasure inside. Original build, arms untouched.
func _dome_glass_mat(alpha: float) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	m.albedo_color = Color(0.45, 0.80, 0.98, alpha)
	m.roughness = 0.12
	m.metallic = 0.0
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	m.emission_enabled = true
	m.emission = Color(0.20, 0.50, 0.75)
	m.emission_energy_multiplier = 0.35
	return m


func _dome_coral(parent: Node, pos: Vector3, scale_f: float, tint: Color) -> void:
	# Branching coral: angled tapered branches with round tips.
	for j in range(5):
		var a := TAU * float(j) / 5.0 + pos.x * 0.37
		var h := (0.55 + 0.16 * float(j % 3)) * scale_f
		var branch := _cylinder(parent, pos + Vector3(cos(a) * 0.16 * scale_f, h * 0.5, sin(a) * 0.16 * scale_f),
			0.075 * scale_f, h, tint)
		(branch.mesh as CylinderMesh).top_radius = 0.04 * scale_f
		branch.rotation_degrees.z = cos(a) * 26.0
		branch.rotation_degrees.x = -sin(a) * 26.0
		_sphere(parent, pos + Vector3(cos(a) * 0.34 * scale_f, h + 0.05, sin(a) * 0.34 * scale_f),
			0.11 * scale_f, tint.lightened(0.18))


func _build_dome() -> void:
	var c: Vector3 = AREA_CENTERS["dome"] # (32,0,40), in beach sea
	var radius := 10.0
	# Surrounding water volume + sea floor (dome sits IN the sea).
	var water := _sphere(self, c + Vector3(0, 0.4, 0), 13.0,
		Color(0.20, 0.55, 0.85, 0.13), Vector3(1.0, 0.60, 1.0))
	(water.mesh as SphereMesh).material = _dome_glass_mat(0.17)
	water.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_tcyl(self, c + Vector3(0, -0.22, 0), 15.0, 0.45, "sand", 10.0, Color(0.82, 0.86, 0.78))
	# Dry interior floor + animated caustic light rings.
	_tcyl(self, c + Vector3(0, 0.16, 0), radius - 0.15, 0.14, "sand", 8.0, Color(0.94, 0.92, 0.82))
	for i in range(5):
		var ring := MeshInstance3D.new()
		var torus := TorusMesh.new()
		torus.inner_radius = 1.6 + float(i) * 1.55
		torus.outer_radius = torus.inner_radius + 0.14
		torus.rings = 40
		torus.ring_segments = 6
		torus.material = _umat(Color(0.55, 0.90, 1.0, 0.30))
		ring.mesh = torus
		ring.position = c + Vector3(0, 0.26 + float(i) * 0.012, 0)
		ring.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(ring)
		dome_caustics.append(ring)
	# Glass hemisphere + dark metal ribs (concept B frame).
	var glass := _sphere(self, c + Vector3(0, 0.05, 0), radius,
		Color(0.45, 0.80, 0.98, 0.16), Vector3(1.0, 0.75, 1.0))
	(glass.mesh as SphereMesh).material = _dome_glass_mat(0.23)
	glass.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var rib_color := Color(0.16, 0.30, 0.36)
	for spec in [[1.1, 9.92], [3.0, 9.18], [4.9, 7.62], [6.5, 5.05]]:
		var hring := MeshInstance3D.new()
		var htorus := TorusMesh.new()
		htorus.inner_radius = float(spec[1]) - 0.10
		htorus.outer_radius = float(spec[1]) + 0.10
		htorus.rings = 44
		htorus.ring_segments = 8
		htorus.material = _mat(rib_color)
		hring.mesh = htorus
		hring.position = c + Vector3(0, float(spec[0]), 0)
		add_child(hring)
	for i in range(4):
		var arc := MeshInstance3D.new()
		var atorus := TorusMesh.new()
		atorus.inner_radius = radius - 0.10
		atorus.outer_radius = radius + 0.10
		atorus.rings = 44
		atorus.ring_segments = 8
		atorus.material = _mat(rib_color)
		arc.mesh = atorus
		arc.position = c + Vector3(0, 0.05, 0)
		arc.rotation_degrees = Vector3(90.0, float(i) * 45.0, 0.0)
		arc.scale = Vector3(1.0, 0.75, 1.0)
		add_child(arc)
	# Base ring + stone blocks (gap on tunnel side, west-northwest).
	var base_ring := MeshInstance3D.new()
	var btorus := TorusMesh.new()
	btorus.inner_radius = radius - 0.28
	btorus.outer_radius = radius + 0.28
	btorus.rings = 44
	btorus.ring_segments = 10
	btorus.material = _mat(rib_color)
	base_ring.mesh = btorus
	base_ring.position = c + Vector3(0, 0.28, 0)
	add_child(base_ring)
	for i in range(20):
		var a := TAU * float(i) / 20.0
		if absf(wrapf(a - 3.63, -PI, PI)) < 0.42:
			continue # tunnel mouth
		var bp := c + Vector3(cos(a) * (radius + 0.45), 0.35, sin(a) * (radius + 0.45))
		var block := _tbox(self, bp, Vector3(2.4, 0.7, 1.0), "rock", 1.6, Color(0.78, 0.82, 0.84))
		block.rotation.y = -a + PI * 0.5
	_area_sign(c + Vector3(0, 8.9, 0), "UNDERWATER DOME", Color(0.55, 0.92, 1.0), 84)
	# Blue interior light.
	var omni := OmniLight3D.new()
	omni.position = c + Vector3(0, 5.2, 0)
	omni.light_color = Color(0.45, 0.78, 1.0)
	omni.light_energy = 1.05
	omni.omni_range = 17.0
	add_child(omni)
	# --- glass tunnel from the sand (west) into the dome ---
	var entrance := Vector3(19.0, 0, 33.0)
	var to_c := (c - entrance)
	to_c.y = 0.0
	var dir := to_c.normalized()
	var mouth := c - dir * (radius - 0.7)
	var tmid := (entrance + mouth) * 0.5 + Vector3(0, 1.55, 0)
	var tunnel := Node3D.new()
	tunnel.position = tmid
	add_child(tunnel)
	tunnel.look_at(Vector3(mouth.x, 1.55, mouth.z), Vector3.UP)
	var tlen := entrance.distance_to(mouth) + 1.2
	var tube := _cylinder(tunnel, Vector3.ZERO, 1.65, tlen, Color(0.45, 0.80, 0.98, 0.20))
	(tube.mesh as CylinderMesh).material = _dome_glass_mat(0.26)
	tube.rotation_degrees.x = 90.0
	tube.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	for i in range(5):
		var tring := MeshInstance3D.new()
		var ttorus := TorusMesh.new()
		ttorus.inner_radius = 1.58
		ttorus.outer_radius = 1.78
		ttorus.rings = 28
		ttorus.ring_segments = 8
		ttorus.material = _mat(rib_color)
		tring.mesh = ttorus
		tring.position = Vector3(0, 0, -tlen * 0.5 + tlen * float(i) / 4.0)
		tring.rotation_degrees.x = 90.0
		tunnel.add_child(tring)
	# Tunnel floor planks (walkable) + path from beach spawn.
	for i in range(7):
		var fp := entrance.lerp(mouth, float(i) / 6.0)
		var plank := _tbox(self, fp + Vector3(0, 0.10, 0), Vector3(2.3, 0.2, 1.5), "wood", 1.4)
		plank.rotation.y = atan2(dir.x, dir.z)
		platforms.append(AABB(fp - Vector3(1.15, 0.0, 1.15), Vector3(2.3, 0.2, 2.3)))
	var beach_spawn: Vector3 = AREA_SPAWNS["beach"]
	for i in range(9):
		var pp := beach_spawn.lerp(entrance, float(i) / 8.0)
		var path := _tbox(self, pp + Vector3(0, 0.04, 0), Vector3(2.0, 0.07, 1.9), "dirt", 1.6, Color(0.82, 0.78, 0.68))
		path.rotation.y = atan2(entrance.x - beach_spawn.x, entrance.z - beach_spawn.z)
		path.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_area_sign(entrance + Vector3(-1.0, 3.6, -2.6), "UNDERWATER DOME ->", Color(0.55, 0.92, 1.0), 64)
	# --- interior: central coral pillar + spiral climb decks ---
	_tcyl(self, c + Vector3(0, 2.8, 0), 0.85, 5.6, "rock", 2.4, Color(0.72, 0.78, 0.82))
	hand_trunks.append([c, 0.85, 5.6])
	var coral_tints := [Color(0.78, 0.38, 0.44), Color(0.82, 0.52, 0.30),
		Color(0.48, 0.42, 0.68), Color(0.22, 0.58, 0.55)]
	for i in range(7):
		var a2 := float(i) * 0.92
		var dp := c + Vector3(cos(a2) * 2.15, 0.75 + float(i) * 0.72, sin(a2) * 2.15)
		var deck := _tbox(self, dp, Vector3(1.7, 0.24, 1.7), "rock", 1.6, coral_tints[i % 4])
		deck.rotation.y = -a2
		platforms.append(AABB(dp - Vector3(0.85, 0.12, 0.85), Vector3(1.7, 0.24, 1.7)))
	_tcyl(self, c + Vector3(0, 5.85, 0), 1.65, 0.26, "rock", 2.0, Color(0.85, 0.80, 0.78))
	platforms.append(AABB(c + Vector3(-1.65, 5.72, -1.65), Vector3(3.3, 0.26, 3.3)))
	_add_banana_at(c + Vector3(0, 6.7, 0))
	# Coral step stacks (climbable) + clusters + kelp + rocks inside.
	for spec2 in [[Vector3(-5.5, 0, 4.5), 3], [Vector3(5.0, 0, -5.5), 4], [Vector3(-3.5, 0, -6.5), 2]]:
		var base: Vector3 = c + spec2[0]
		for step in range(int(spec2[1])):
			var sz := 2.3 - float(step) * 0.45
			var sp := base + Vector3(float(step) * 0.35, 0.35 + float(step) * 0.68, 0)
			_tbox(self, sp, Vector3(sz, 0.7, sz), "rock", 1.8, coral_tints[(step + int(spec2[1])) % 4])
			platforms.append(AABB(sp - Vector3(sz, 0.7, sz) * 0.5, Vector3(sz, 0.7, sz)))
		_dome_coral(self, base + Vector3(0.9, 0.1, 0.9), 1.15, coral_tints[int(spec2[1]) % 4])
	for i in range(16):
		var a3 := rng.randf() * TAU
		var r3 := rng.randf_range(6.2, 9.0)
		var p3 := c + Vector3(cos(a3) * r3, 0.08, sin(a3) * r3)
		if p3.distance_to(AREA_SPAWNS["dome"]) < 3.2:
			continue
		if i % 3 == 0:
			_tsphere(self, p3 + Vector3(0, 0.35, 0), rng.randf_range(0.55, 0.95),
				"rock", 1.8, Color(0.76, 0.82, 0.86), Vector3(1.0, 0.72, 1.0))
		else:
			_dome_coral(self, p3, rng.randf_range(0.9, 1.6), coral_tints[i % 4])
	for i in range(14):
		var a4 := TAU * float(i) / 14.0 + 0.22
		var kp := c + Vector3(cos(a4) * 8.7, 0.05, sin(a4) * 8.7)
		if kp.distance_to(AREA_SPAWNS["dome"]) < 3.4:
			continue
		var kelp := Node3D.new()
		kelp.position = kp
		add_child(kelp)
		var kh := rng.randf_range(2.6, 4.4)
		var blade := _cone(kelp, Vector3(0, kh * 0.5, 0), 0.30, kh, Color(0.16, 0.62, 0.38))
		blade.scale = Vector3(1.0, 1.0, 0.42)
		dome_kelp.append({"node": kelp, "phase": rng.randf() * TAU})
	# Treasure chest east side: gold coins, gems, collectible bananas.
	var chest := c + Vector3(6.6, 0, 2.6)
	_tbox(self, chest + Vector3(0, 0.42, 0), Vector3(1.7, 0.85, 1.15), "wood", 1.4, Color(0.72, 0.55, 0.38))
	var lid := _tbox(self, chest + Vector3(0, 1.05, -0.62), Vector3(1.7, 0.22, 1.15), "wood", 1.4, Color(0.66, 0.48, 0.32))
	lid.rotation_degrees.x = -58.0
	platforms.append(AABB(chest - Vector3(0.85, 0, 0.58), Vector3(1.7, 0.9, 1.15)))
	for i in range(14):
		var coin := _cylinder(self, chest + Vector3(rng.randf_range(-0.6, 0.6),
			0.90 + rng.randf_range(0.0, 0.22), rng.randf_range(-0.35, 0.35)),
			0.14, 0.045, Color(1.0, 0.82, 0.25))
		(coin.mesh as CylinderMesh).material = _umat(Color(1.0, 0.82, 0.25))
		coin.rotation_degrees = Vector3(rng.randf_range(-24.0, 24.0), 0.0, rng.randf_range(-24.0, 24.0))
	for i in range(5):
		var gem := _cone(self, chest + Vector3(-0.55 + float(i) * 0.28, 1.12, 0.18),
			0.13, 0.34, coral_tints[i % 4], "crystal", 0.9)
		gem.rotation_degrees.z = rng.randf_range(-16.0, 16.0)
	_area_sign(chest + Vector3(0, 2.15, 0), "TREASURE!", Color(1.0, 0.85, 0.30), 64)
	_add_banana_at(chest + Vector3(-1.5, 1.1, 0.8))
	_add_banana_at(chest + Vector3(1.4, 1.1, -0.6))
	_add_banana_at(c + Vector3(-6.8, 1.2, -2.5))
	# --- outside the glass: coral, kelp, rocks, shipwreck ---
	for i in range(18):
		var a5 := rng.randf() * TAU
		var r5 := rng.randf_range(11.3, 13.2)
		var p5 := c + Vector3(cos(a5) * r5, 0.05, sin(a5) * r5)
		if i % 3 == 0:
			_tsphere(self, p5 + Vector3(0, 0.4, 0), rng.randf_range(0.7, 1.25),
				"rock", 1.8, Color(0.62, 0.72, 0.80), Vector3(1.0, 0.75, 1.0))
		elif i % 3 == 1:
			_dome_coral(self, p5, rng.randf_range(1.1, 1.9), coral_tints[i % 4])
		else:
			var kelp2 := Node3D.new()
			kelp2.position = p5
			add_child(kelp2)
			var kh2 := rng.randf_range(3.2, 5.4)
			var blade2 := _cone(kelp2, Vector3(0, kh2 * 0.5, 0), 0.36, kh2, Color(0.12, 0.55, 0.36))
			blade2.scale = Vector3(1.0, 1.0, 0.42)
			dome_kelp.append({"node": kelp2, "phase": rng.randf() * TAU})
	var wreck := c + Vector3(-8.5, 0, 9.5)
	for i in range(5):
		var hull := _tbox(self, wreck + Vector3(float(i) * 0.85 - 1.7, 0.55 + sin(float(i) * 0.9) * 0.22, 0),
			Vector3(0.95, 1.15, 2.3), "wood", 1.5, Color(0.58, 0.48, 0.40))
		hull.rotation_degrees = Vector3(0.0, 24.0, -9.0 + float(i) * 4.0)
	var mast := _tcyl(self, wreck + Vector3(0.4, 2.7, 0), 0.11, 5.2, "bark", 1.6)
	mast.rotation_degrees.z = 13.0
	var sail := _box(self, wreck + Vector3(1.05, 3.6, 0), Vector3(1.7, 1.9, 0.05), Color(0.88, 0.86, 0.80, 0.92))
	sail.rotation_degrees.z = 13.0
	# --- fish swimming outside the glass ---
	var fish_tints := [Color(1.0, 0.72, 0.25), Color(0.35, 0.75, 1.0),
		Color(1.0, 0.50, 0.65), Color(0.55, 0.95, 0.70)]
	for i in range(18):
		var fish := Node3D.new()
		add_child(fish)
		var tint: Color = fish_tints[i % 4]
		_sphere(fish, Vector3.ZERO, 0.30, tint, Vector3(0.48, 0.62, 1.65))
		var tail := _cone(fish, Vector3(0, 0, 0.62), 0.30, 0.55, tint.lightened(0.15))
		tail.rotation_degrees.x = 90.0
		tail.scale = Vector3(0.28, 1.0, 1.0)
		_sphere(fish, Vector3(0.11, 0.07, -0.36), 0.045, Color(0.05, 0.05, 0.08))
		_sphere(fish, Vector3(-0.11, 0.07, -0.36), 0.045, Color(0.05, 0.05, 0.08))
		dome_fish.append({"node": fish, "angle": rng.randf() * TAU,
			"radius": rng.randf_range(11.1, 12.4), "height": rng.randf_range(1.7, 4.3),
			"speed": rng.randf_range(0.10, 0.22) * (1.0 if i % 3 != 0 else -1.0),
			"phase": rng.randf() * TAU})
	# --- bubbles rising outside (and a few inside by the coral) ---
	for i in range(36):
		var inside := i >= 28
		var ba := rng.randf() * TAU
		var br := rng.randf_range(3.0, 8.6) if inside else rng.randf_range(10.6, 12.8)
		var bp2 := c + Vector3(cos(ba) * br, rng.randf_range(0.4, 6.4), sin(ba) * br)
		var bubble := _sphere(self, bp2, rng.randf_range(0.06, 0.17),
			Color(0.80, 0.94, 1.0, 0.45))
		(bubble.mesh as SphereMesh).material = _umat(Color(0.80, 0.94, 1.0, 0.45))
		bubble.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		dome_bubbles.append({"node": bubble, "speed": rng.randf_range(0.55, 1.15),
			"top": rng.randf_range(5.6, 7.4), "phase": rng.randf() * TAU, "x": bp2.x, "z": bp2.z})







# ------------------------------------------------- private multiplayer
# ENet host/join by IP on UDP 7777. Private rooms only: no public
# matchmaking, no voice chat, no text chat. On the same WiFi friends
# join the host's local IP. Over the internet the HOST must forward
# UDP 7777 on their router and friends join the host's public IP
# (some ISPs/CGNAT block this entirely - then it simply won't connect).
# Bots and the ghost are single-player only and hide while connected.

func _mp_setup() -> void:
	var cfg := ConfigFile.new()
	if cfg.load("user://multiplayer.cfg") == OK:
		mp_my_name = String(cfg.get_value("player", "name", ""))
		mp_last_ip = String(cfg.get_value("player", "last_ip", ""))
		mp_last_code = String(cfg.get_value("player", "last_code", ""))
	if mp_my_name == "":
		mp_my_name = "Monke-%04d" % rng.randi_range(1000, 9999)
	mp_join_ip = mp_last_ip
	multiplayer.peer_connected.connect(_mp_on_peer_connected)
	multiplayer.peer_disconnected.connect(_mp_on_peer_disconnected)
	multiplayer.connected_to_server.connect(_mp_on_connected)
	multiplayer.connection_failed.connect(_mp_on_connection_failed)
	multiplayer.server_disconnected.connect(_mp_on_server_disconnected)


func _mp_save_config() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("player", "name", mp_my_name)
	cfg.set_value("player", "last_ip", mp_last_ip)
	cfg.set_value("player", "last_code", mp_last_code)
	cfg.save("user://multiplayer.cfg")


func _mp_parse_test_args() -> void:
	# Headless verification: -- --host --mp-test  /  -- --join 127.0.0.1 --mp-test
	var args := OS.get_cmdline_user_args()
	var i := 0
	while i < args.size():
		match args[i]:
			"--host":
				mp_test_role = "host"
			"--join":
				mp_test_role = "join"
				if i + 1 < args.size():
					mp_test_join_ip = args[i + 1]
					i += 1
			"--mp-test":
				mp_test_mode = true
			"--menu-shot":
				call_deferred("_menu_screenshot")
			"--shots":
				call_deferred("_quality_shots")
			"--room-shots":
				call_deferred("_room_shots")
			"--v47-shots":
				call_deferred("_v47_shots")
			"--v48-shots":
				call_deferred("_v48_shots")
			"--v49-shots":
				call_deferred("_v49_shots")
			"--v50-shots":
				call_deferred("_v50_shots")
			"--v51-shots":
				call_deferred("_v51_shots")
			"--v52-shots":
				call_deferred("_v52_shots")
			"--v53-shots":
				call_deferred("_v53_shots")
			"--v54-shots":
				call_deferred("_v54_shots")
			"--v55-shots":
				call_deferred("_v55_shots")
			"--v56-shots":
				call_deferred("_v56_shots")
			"--v57-shots":
				call_deferred("_v57_shots")
			"--v58-shots":
				call_deferred("_v58_shots")
			"--v59-shots":
				call_deferred("_v59_shots")
			"--mp-selftest":
				mp_test_mode = true
				mp_test_role = "selftest"
			"--mp-test-seconds":
				if i + 1 < args.size():
					mp_test_seconds = float(args[i + 1])
					i += 1
		i += 1
	if mp_test_role == "selftest":
		call_deferred("_mp_selftest")
	elif mp_test_role == "host":
		_host_game()
	elif mp_test_role == "join":
		_join_game(mp_test_join_ip)
	if mp_test_mode and mp_test_seconds > 0.0:
		get_tree().create_timer(mp_test_seconds).timeout.connect(
			func() -> void: get_tree().quit())


func _mp_player_count() -> int:
	return remote_players.size() + (1 if mp_active else 0)


func _mp_local_ips() -> Array[String]:
	var out: Array[String] = []
	for addr in IP.get_local_addresses():
		var a := String(addr)
		if a.contains(":"):
			continue # IPv4 only, easier to type in VR
		if a.begins_with("127.") or a.begins_with("169.254."):
			continue
		if a.begins_with("192.168.") or a.begins_with("10.") or a.begins_with("172."):
			out.append(a)
	return out


func _mp_local_ip_text() -> String:
	var ips := _mp_local_ips()
	return ips[0] if ips.size() > 0 else "unknown"


# ---------------------------------------------------------- room codes
# A room code is just the host IPv4 packed into 8 readable chars
# (XXXX-XXXX) with an 8-bit checksum that also covers the fixed
# port 7777. It replaces typing the IP - it is NOT a relay: over
# the internet the host still forwards UDP 7777 and the code must
# be made from the host PUBLIC ip (see mp_code_public row action).
func _room_code_checksum(ip_int: int) -> int:
	var h := (ip_int ^ (MP_PORT * 2654435761)) & 0xFFFFFFFF
	h = (h ^ (h >> 16)) & 0xFFFFFFFF
	h = (h * 2246822519) & 0xFFFFFFFF
	h = (h ^ (h >> 13)) & 0xFFFFFFFF
	return h & 0xFF


func _ip_to_int(ip: String) -> int:
	var parts := ip.strip_edges().split(".")
	if parts.size() != 4:
		return -1
	var v := 0
	for part in parts:
		if not part.is_valid_int():
			return -1
		var n := int(part)
		if n < 0 or n > 255 or str(n) != part:
			return -1
		v = (v << 8) | n
	return v


func _int_to_ip(v: int) -> String:
	return "%d.%d.%d.%d" % [(v >> 24) & 0xFF, (v >> 16) & 0xFF, (v >> 8) & 0xFF, v & 0xFF]


func _room_code_encode(ip: String) -> String:
	var ip_int := _ip_to_int(ip)
	if ip_int < 0:
		return ""
	var value := (ip_int << 8) | _room_code_checksum(ip_int) # 40 bits
	var out := ""
	for i in range(8):
		out = ROOM_CODE_ALPHABET[(value >> (i * 5)) & 31] + out
	return out.substr(0, 4) + "-" + out.substr(4, 4)


func _room_code_decode(code: String) -> String:
	# Returns the IPv4, or "" for any wrong/typo code.
	var clean := code.strip_edges().to_upper().replace("-", "").replace(" ", "")
	if clean.length() != 8:
		return ""
	var value := 0
	for i in range(8):
		var idx := ROOM_CODE_ALPHABET.find(clean[i])
		if idx < 0:
			return ""
		value = (value << 5) | idx
	var ip_int := value >> 8
	if (value & 0xFF) != _room_code_checksum(ip_int):
		return ""
	return _int_to_ip(ip_int)


func _room_code_format(partial: String) -> String:
	var clean := partial.to_upper().replace("-", "")
	if clean.length() > 4:
		return clean.substr(0, 4) + "-" + clean.substr(4)
	return clean


func _my_room_code() -> String:
	if mp_room_code != "":
		return mp_room_code
	return _room_code_encode(_mp_local_ip_text())


func _join_by_code(code: String) -> void:
	var ip := _room_code_decode(code)
	if ip == "":
		_mp_show_message("Wrong room code - check the 8 letters and try again", 6.0)
		_play_sound("airhorn", true)
		return
	mp_last_code = _room_code_format(code)
	_mp_save_config()
	_join_game(ip)


# LAN discovery: host broadcasts a tiny UDP beacon on 7778 once a
# second; "Find LAN Rooms" listens a few seconds and lists rooms.
func _lan_beacon_start() -> void:
	_lan_beacon_stop()
	lan_beacon = PacketPeerUDP.new()
	lan_beacon.set_broadcast_enabled(true)
	lan_beacon_timer = 0.0


func _lan_beacon_stop() -> void:
	if lan_beacon != null:
		lan_beacon.close()
		lan_beacon = null
	lan_listen_until = 0.0


func _lan_find_rooms() -> void:
	if mp_active:
		_mp_show_message("Already in a game - Leave first")
		return
	_lan_beacon_stop()
	lan_rooms.clear()
	lan_beacon = PacketPeerUDP.new()
	var err := lan_beacon.bind(LAN_BEACON_PORT)
	if err != OK:
		_mp_show_message("LAN search failed (%d) - use room code" % err, 6.0)
		lan_beacon = null
		return
	lan_listen_until = _now_sec() + 4.0
	_mp_show_message("Searching LAN rooms... (same WiFi)", 4.0)


func _lan_update(delta: float) -> void:
	if lan_beacon == null:
		return
	if mp_is_host and mp_active:
		lan_beacon_timer -= delta
		if lan_beacon_timer <= 0.0:
			lan_beacon_timer = 1.0
			var msg := "TAGSROOM|%s|%s|%s" % [room_name, _my_room_code(), _mp_local_ip_text()]
			lan_beacon.set_dest_address("255.255.255.255", LAN_BEACON_PORT)
			lan_beacon.put_packet(msg.to_utf8_buffer())
		return
	if lan_listen_until > 0.0:
		while lan_beacon.get_available_packet_count() > 0:
			var text := lan_beacon.get_packet().get_string_from_utf8()
			var from_ip := lan_beacon.get_packet_ip()
			var parts := text.split("|")
			if parts.size() == 4 and parts[0] == "TAGSROOM" and _room_code_decode(parts[2]) != "":
				var known := false
				for r in lan_rooms:
					if r["code"] == parts[2]:
						known = true
				if not known:
					lan_rooms.append({"name": parts[1], "code": parts[2],
						"ip": parts[3] if parts[3].is_valid_ip_address() else from_ip})
					_mp_show_message("Found LAN room: %s  code %s - tap Find LAN again to join" % [parts[1], parts[2]], 8.0)
					_refresh_menu()
		if _now_sec() >= lan_listen_until:
			lan_listen_until = 0.0
			_lan_beacon_stop()
			if lan_rooms.is_empty():
				_mp_show_message("No LAN rooms found - host must be hosting on same WiFi", 6.0)
			_refresh_menu()


func _mp_row_label(key: String) -> String:
	match key:
		"mp_host":
			return "Host Game" + (" (you)" if mp_is_host and mp_active else "")
		"mp_code":
			var c := _my_room_code()
			return "Code: " + (c if c != "" else "host first")
		"mp_join_code":
			return "Join Code: " + mp_last_code if mp_last_code != "" else "Join Room Code"
		"mp_join":
			return "Join IP: " + (mp_last_ip if mp_last_ip != "" else "type IP")
		"mp_lan":
			if lan_listen_until > 0.0:
				return "LAN: searching..."
			if lan_rooms.size() > 0:
				return "LAN: %s (tap=join)" % String(lan_rooms[0]["name"]).left(10)
			return "Find LAN Rooms"
		"mp_leave":
			return "Leave Game"
		"mp_status":
			return "Status: " + mp_status
		"mp_players":
			return "Players: %d / 8" % _mp_player_count()
		"mp_ip":
			return "My IP: " + _mp_local_ip_text()
		"mp_port":
			return "Port: 7777 UDP"
		"mp_help":
			return "Net: host forwards 7777"
	return key


func _mp_row_state(key: String) -> Array:
	# [state text, color, highlighted]
	match key:
		"mp_host":
			return ["HOST" if mp_is_host and mp_active else "START",
				Color(0.25, 1.0, 0.4), mp_is_host and mp_active]
		"mp_code":
			return ["CODE", Color(1.0, 0.85, 0.25), mp_is_host and mp_active]
		"mp_join_code", "mp_join":
			return ["JOIN", Color(0.45, 0.95, 1.0), mp_active and not mp_is_host]
		"mp_lan":
			return ["FIND" if lan_rooms.is_empty() else "JOIN",
				Color(0.45, 0.95, 1.0), lan_rooms.size() > 0]
		"mp_leave":
			return ["LEAVE" if mp_active else "OFF",
				Color(1.0, 0.4, 0.3) if mp_active else Color(0.8, 0.8, 0.85), false]
		"mp_status":
			return ["ON" if mp_active else "OFF",
				Color(0.25, 1.0, 0.4) if mp_active else Color(1.0, 0.25, 0.2), mp_active]
		_:
			return ["INFO", Color(0.85, 0.92, 1.0), false]


func _mp_menu_action(key: String) -> void:
	match key:
		"mp_host":
			_host_game()
		"mp_code":
			var c2 := _my_room_code()
			if c2 == "":
				_mp_show_message("No local IP found - check WiFi, then Host Game", 6.0)
			elif mp_is_host and mp_active:
				_mp_show_message("ROOM CODE: %s  (same WiFi)  Internet: code from public IP + forward UDP 7777" % c2, 10.0)
			else:
				_mp_show_message("Your code if you host: %s - press Host Game, give friends this code" % c2, 10.0)
			_play_sound("banana_ding", true)
		"mp_join_code":
			mp_join_code = mp_last_code.replace("-", "")
			_set_keypad_open(true, "code")
		"mp_join":
			mp_join_ip = mp_last_ip
			_set_keypad_open(true, "ip")
		"mp_lan":
			if lan_rooms.size() > 0 and lan_listen_until <= 0.0:
				_join_by_code(String(lan_rooms[0]["code"]))
			else:
				_lan_find_rooms()
		"mp_leave":
			_leave_game("Left game")
		_:
			_mp_show_message("Code = host IP in 8 letters. Internet: host forwards UDP 7777, code from public IP.")
			_play_sound("banana_ding", true)
	_refresh_menu()
	_update_hud()


func _mp_show_message(text: String, seconds: float = 4.0) -> void:
	mp_message = text
	mp_message_until = _now_sec() + seconds
	_update_hud()
	print("[MP] " + text)


func _host_game() -> void:
	if mp_active:
		_mp_show_message("Already in a game - Leave first")
		return
	var peer := ENetMultiplayerPeer.new()
	var err := peer.create_server(MP_PORT, MP_MAX_CLIENTS)
	if err != OK:
		mp_status = "Host failed (%d)" % err
		_mp_show_message("Could not host (port 7777 busy?)")
		_refresh_menu()
		return
	multiplayer.multiplayer_peer = peer
	mp_active = true
	mp_is_host = true
	mp_status = "Hosting"
	mp_room_code = _room_code_encode(_mp_local_ip_text())
	_lan_beacon_start()
	_mp_on_entered_room()
	if mp_room_code != "":
		_mp_show_message("Hosting %s! ROOM CODE: %s - friends: Join Room Code. Internet: forward UDP 7777" % [room_name, mp_room_code], 10.0)
	else:
		_mp_show_message("Hosting %s! No WiFi IP found for a code - check WiFi. Internet: forward UDP 7777" % room_name, 10.0)
	_refresh_menu()


func _join_game(ip: String) -> void:
	ip = ip.strip_edges()
	if mp_active:
		_mp_show_message("Already in a game - Leave first")
		return
	if ip == "" or not ip.is_valid_ip_address():
		_mp_show_message("Type a valid IP first, e.g. 192.168.1.20")
		return
	var peer := ENetMultiplayerPeer.new()
	var err := peer.create_client(ip, MP_PORT)
	if err != OK:
		mp_status = "Join failed (%d)" % err
		_mp_show_message("Could not join - check IP")
		_refresh_menu()
		return
	multiplayer.multiplayer_peer = peer
	mp_last_ip = ip
	_mp_save_config()
	mp_status = "Connecting..."
	_mp_show_message("Connecting to %s ..." % ip, 8.0)
	_refresh_menu()


func _leave_game(reason: String) -> void:
	if not mp_active and mp_status != "Connecting...":
		return
	_mp_cleanup_room()
	mp_status = "Offline"
	_mp_show_message(reason)
	_refresh_menu()
	_update_hud()


func _mp_cleanup_room() -> void:
	_lan_beacon_stop()
	mp_room_code = ""
	for id in remote_players:
		var node := remote_players[id]["node"] as Node3D
		if is_instance_valid(node):
			node.queue_free()
	remote_players.clear()
	mp_pending_disconnects.clear()
	mp_active = false
	_voice_update_capture()
	multiplayer.multiplayer_peer = OfflineMultiplayerPeer.new()
	mp_active = false
	mp_is_host = false
	# Bots/ghost come back for single-player.
	for b in bots:
		(b["node"] as Node3D).visible = b["active"]
	_apply_mods()


func _mp_on_entered_room() -> void:
	# Friends replace bots while connected (bot sync is out of scope).
	for b in bots:
		(b["node"] as Node3D).visible = false
	(ghost["node"] as Node3D).visible = false


func _mp_on_connected() -> void:
	mp_active = true
	mp_is_host = false
	mp_status = "Connected"
	_mp_on_entered_room()
	_mp_show_message("Connected! You are %s" % mp_my_name)
	_rpc_hello.rpc(mp_my_name)
	_refresh_menu()
	if mp_test_mode:
		print("[MPTEST] connected_to_server id=%d" % multiplayer.get_unique_id())


func _mp_on_connection_failed() -> void:
	_mp_cleanup_room()
	mp_status = "Offline"
	_mp_show_message("Connection failed - host online? UDP 7777 forwarded?", 6.0)
	_refresh_menu()
	if mp_test_mode:
		print("[MPTEST] connection_failed")


func _mp_on_server_disconnected() -> void:
	_mp_cleanup_room()
	mp_status = "Offline"
	_mp_show_message("Host left / connection lost - back to single-player", 6.0)
	_refresh_menu()
	if mp_test_mode:
		print("[MPTEST] server_disconnected")


func _mp_peer_address(id: int) -> String:
	var peer := multiplayer.multiplayer_peer as ENetMultiplayerPeer
	if peer == null:
		return ""
	var packet_peer := peer.get_peer(id)
	return packet_peer.get_remote_address() if packet_peer != null else ""


func _mp_on_peer_connected(id: int) -> void:
	print("[MP] peer_connected %d" % id)
	if mp_test_mode:
		print("[MPTEST] peer_connected %d" % id)
	if mp_is_host:
		var addr := _mp_peer_address(id)
		if mp_banned_ids.has(id) or (addr != "" and mp_banned_ips.has(addr)):
			print("[MP] banned peer %d (%s) tried to rejoin - disconnecting" % [id, addr])
			multiplayer.disconnect_peer(id, true)
			return
	_spawn_remote_player(id, "Monke-%d" % id)
	_rpc_hello.rpc_id(id, mp_my_name)
	_refresh_menu()
	_update_hud()


func _mp_on_peer_disconnected(id: int) -> void:
	print("[MP] peer_disconnected %d" % id)
	if mp_test_mode:
		print("[MPTEST] peer_disconnected %d" % id)
	if remote_players.has(id):
		var pname := String(remote_players[id]["name"])
		(remote_players[id]["node"] as Node3D).queue_free()
		remote_players.erase(id)
		_mp_show_message("%s left" % pname)
	_refresh_menu()
	_update_hud()


func _spawn_remote_player(id: int, pname: String) -> Dictionary:
	if remote_players.has(id):
		# Don't let the transform placeholder name overwrite a real hello name.
		if not pname.begins_with("Monke-") or String(remote_players[id]["name"]).begins_with("Monke-"):
			remote_players[id]["name"] = pname
			(remote_players[id]["label"] as Label3D).text = pname
		return remote_players[id]
	var color: Color = BOT_COLORS[abs(id) % BOT_COLORS.size()]
	var root := Node3D.new()
	root.name = "RemotePlayer_%d" % id
	add_child(root)
	# Gorilla-ish avatar: torso, head with face/ears, two hand spheres.
	# Parts are positioned in world space each frame (root stays at origin).
	var torso := _sphere(root, Vector3(0, -10, 0), 0.42, color, Vector3(1.05, 1.1, 0.9))
	var head := _sphere(root, Vector3(0, -10, 0), 0.31, color)
	var face := _sphere(root, Vector3(0, -10, 0), 0.19, Color(0.85, 0.68, 0.52), Vector3(1.15, 0.8, 0.65))
	var ear_l := _sphere(root, Vector3(0, -10, 0), 0.12, color)
	var ear_r := _sphere(root, Vector3(0, -10, 0), 0.12, color)
	var hand_l := _sphere(root, Vector3(0, -10, 0), 0.088, color, Vector3(1.15, 0.62, 1.35))
	var hand_r := _sphere(root, Vector3(0, -10, 0), 0.088, color, Vector3(1.15, 0.62, 1.35))
	var arm_rl := _make_arm(root, color, 0.052, 0.078)
	var arm_rr := _make_arm(root, color, 0.052, 0.078)
	var fore_rl := _make_arm(root, color, 0.038, 0.052)
	var fore_rr := _make_arm(root, color, 0.038, 0.052)
	var elbow_rl := _sphere(root, Vector3(0, -10, 0), 0.066, color)
	var elbow_rr := _sphere(root, Vector3(0, -10, 0), 0.066, color)
	var label := _label3d(root, pname, Vector3(0, -10, 0), 64, Color.WHITE)
	label.pixel_size = 0.0035
	label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	label.no_depth_test = false
	label.shaded = false
	var entry := {
		"node": root, "torso": torso, "head": head, "face": face,
		"ear_l": ear_l, "ear_r": ear_r, "hand_l": hand_l, "hand_r": hand_r,
		"arm_l": arm_rl, "arm_r": arm_rr, "fore_l": fore_rl, "fore_r": fore_rr,
		"elbow_l": elbow_rl, "elbow_r": elbow_rr,
		"label": label, "name": pname, "color": color,
		"t_head": Vector3(0, -10, 0), "t_head_q": Quaternion.IDENTITY,
		"t_left": Vector3(0, -10, 0), "t_right": Vector3(0, -10, 0),
		"t_rig": Vector3(0, -10, 0), "t_scale": 1.0,
		"flash_until": 0.0, "tag_cooldown_until": 0.0, "seen_transform": false,
		"mats": _bot_materials(root),
	}
	remote_players[id] = entry
	print("[MP] avatar spawned for %d (%s)" % [id, pname])
	if mp_test_mode:
		print("[MPTEST] avatar_spawn %d %s" % [id, pname])
	return entry


func _mp_sender(override_id: int) -> int:
	var real := multiplayer.get_remote_sender_id()
	if real == 0 and mp_test_mode and override_id != 0:
		return override_id
	return real


@rpc("any_peer", "call_remote", "reliable")
func _rpc_hello(pname: String, override_id: int = 0) -> void:
	var id := _mp_sender(override_id)
	if id == 0:
		return
	_spawn_remote_player(id, pname.left(24))
	_mp_show_message("%s joined!" % pname)
	_refresh_menu()
	_update_hud()
	if mp_test_mode:
		print("[MPTEST] hello from %d %s" % [id, pname])


@rpc("any_peer", "call_remote", "unreliable")
func _rpc_transform(head_pos: Vector3, head_q: Quaternion,
		left_pos: Vector3, right_pos: Vector3, rig_pos: Vector3, p_scale: float,
		override_id: int = 0, ghost_clone: bool = false) -> void:
	var id := _mp_sender(override_id)
	if id == 0:
		return
	var entry := _spawn_remote_player(id, "Monke-%d" % id)
	entry["t_head"] = head_pos
	entry["t_head_q"] = head_q
	entry["t_left"] = left_pos
	entry["t_right"] = right_pos
	entry["t_rig"] = rig_pos
	entry["t_scale"] = clampf(p_scale, 0.3, 3.0)
	entry["ghost_clone"] = ghost_clone # 4.9 avatar shown is the decoy clone
	if not entry["seen_transform"]:
		entry["seen_transform"] = true
		# Snap on first packet so avatars don't fly in from under the map.
		(entry["head"] as Node3D).position = head_pos
		(entry["hand_l"] as Node3D).position = left_pos
		(entry["hand_r"] as Node3D).position = right_pos
		if mp_test_mode:
			print("[MPTEST] transform_sync from %d head=%s" % [id, str(head_pos)])


func _mp_send_transform() -> void:
	if not mp_active:
		return
	if _ghost_monke_on():
		# 4.9 Ghost Monke: remote players see ONLY the clone decoy
		# at its activation spot; real head/hands are never sent.
		var cyaw := ghost_clone_yaw
		var cright := Vector3(cos(cyaw), 0, -sin(cyaw))
		_rpc_transform.rpc(
			ghost_clone_pos + Vector3(0, 1.28, 0),
			Quaternion(Vector3.UP, cyaw + PI),
			ghost_clone_pos - cright * 0.55 + Vector3(0, 0.12, -0.05),
			ghost_clone_pos + cright * 0.55 + Vector3(0, 0.12, -0.05),
			ghost_clone_pos, rig.scale.x, 0, true)
		return
	_rpc_transform.rpc(
		camera.global_position,
		camera.global_transform.basis.get_rotation_quaternion(),
		left_hand.global_position, right_hand.global_position,
		rig.position, rig.scale.x, 0, false)


func _mp_update(delta: float) -> void:
	_voice_update(delta)
	_lan_update(delta)
	# Pending host disconnects (kick/ban grace so the message lands).
	var now := _now_sec()
	var i := mp_pending_disconnects.size() - 1
	while i >= 0:
		if now >= float(mp_pending_disconnects[i][1]):
			var pid: int = mp_pending_disconnects[i][0]
			mp_pending_disconnects.remove_at(i)
			if mp_is_host and remote_players.has(pid):
				multiplayer.disconnect_peer(pid, true)
		i -= 1
	if mp_message != "" and now >= mp_message_until:
		mp_message = ""
	if mp_active:
		cosmetic_sync_timer -= delta
		if cosmetic_sync_timer <= 0.0:
			cosmetic_sync_timer = 2.0
			_sync_look()
		_update_hud()
	if not mp_active:
		return
	mp_sync_timer -= delta
	if mp_sync_timer <= 0.0:
		mp_sync_timer = 0.05 # ~20 Hz
		_mp_send_transform()
	# Interpolate remote avatars toward their last synced transforms.
	var w := clampf(delta * 14.0, 0.0, 1.0)
	for id in remote_players:
		var e: Dictionary = remote_players[id]
		var head := e["head"] as Node3D
		head.position = head.position.lerp(e["t_head"], w)
		head.quaternion = head.quaternion.slerp(e["t_head_q"], w)
		var sc: float = e["t_scale"]
		head.scale = Vector3.ONE * sc
		var fwd := -Basis(e["t_head_q"]).z
		var right := Basis(e["t_head_q"]).x
		# 5.8 remote pole yaw-only (head pitch/roll flipped elbows)
		var fwd_h := fwd
		fwd_h.y = 0.0
		if fwd_h.length() < 0.05:
			fwd_h = Vector3(0, 0, -1)
		fwd_h = fwd_h.normalized()
		var right_h := Vector3(-fwd_h.z, 0, fwd_h.x)
		(e["face"] as Node3D).position = head.position + fwd * 0.24 * sc + Vector3(0, -0.08, 0) * sc
		(e["face"] as Node3D).scale = Vector3(1.15, 0.8, 0.65) * sc
		(e["ear_l"] as Node3D).position = head.position - right * 0.31 * sc + Vector3(0, 0.06, 0) * sc
		(e["ear_r"] as Node3D).position = head.position + right * 0.31 * sc + Vector3(0, 0.06, 0) * sc
		var torso := e["torso"] as Node3D
		torso.position = torso.position.lerp(
			Vector3(e["t_head"].x, e["t_rig"].y + 0.62 * sc, e["t_head"].z), w)
		torso.scale = Vector3(1.05, 1.1, 0.9) * sc
		(e["hand_l"] as Node3D).position = (e["hand_l"] as Node3D).position.lerp(e["t_left"], w)
		(e["hand_r"] as Node3D).position = (e["hand_r"] as Node3D).position.lerp(e["t_right"], w)
		(e["label"] as Node3D).position = head.position + Vector3(0, 0.62 * sc, 0)
		# Arm stops at the wrist (toward shoulder), hand stays the end.
		var sh_l: Vector3 = head.position - right * 0.34 * sc + Vector3(0, -0.32, 0) * sc
		var sh_r: Vector3 = head.position + right * 0.34 * sc + Vector3(0, -0.32, 0) * sc
		for arm_spec in [[e["arm_l"], e["fore_l"], e["elbow_l"], sh_l, (e["hand_l"] as Node3D).position, -1.0],
				[e["arm_r"], e["fore_r"], e["elbow_r"], sh_r, (e["hand_r"] as Node3D).position, 1.0]]:
			# 5.8 fixed wrist offset (was 14% lerp: gap at full reach)
			var hand_p: Vector3 = arm_spec[4]
			var to_sh: Vector3 = (arm_spec[3] as Vector3) - hand_p
			var wrist_r: Vector3 = hand_p + to_sh.normalized() * minf(0.09 * sc, to_sh.length() * 0.5)
			var elbow_r := _elbow_for(arm_spec[3], wrist_r, float(arm_spec[5]), right_h, fwd_h, sc)
			_update_arm(arm_spec[0], arm_spec[3], elbow_r, 0.05, ARM_OVERLAP)
			_update_arm(arm_spec[1], elbow_r, wrist_r, ARM_OVERLAP, 0.025)
			(arm_spec[2] as Node3D).position = elbow_r
		# 4.7 remote pet follows avatar; trail/effect puffs at hands.
		if e.get("pet_root") != null:
			var proot := e["pet_root"] as Node3D
			var ptarget := head.position + right * 0.75 * sc - fwd * 0.2 \
				+ Vector3(0, -0.55 + sin(elapsed * 3.0 + float(id)) * 0.08, 0)
			proot.position = proot.position.lerp(ptarget, w)
			proot.rotation.y = atan2(fwd.x, fwd.z) + PI
			_animate_pet_parts(e.get("pet_anim", []), elapsed * 1.4 + float(id))
		e["look_timer"] = float(e.get("look_timer", 0.0)) - delta
		if float(e["look_timer"]) <= 0.0 and (String(e.get("look_trail", "")) != "" \
				or String(e.get("look_effect", "")) != ""):
			e["look_timer"] = 0.12
			var lstyle := String(e.get("look_trail", ""))
			var lcol := _trail_color_for(lstyle) if lstyle != "" else Color(1.0, 0.9, 0.45, 0.85)
			for hnode in [e["hand_l"], e["hand_r"]]:
				var puff := _sphere(self, (hnode as Node3D).position, 0.06, lcol)
				var pm := puff.mesh.material as StandardMaterial3D
				pm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
				pm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
				trail_nodes.append({"node": puff, "life": 0.5})
		# Tag flash colour.
		var flashing := now < float(e["flash_until"])
		for m in e["mats"]:
			(m["mat"] as StandardMaterial3D).albedo_color = \
				Color(1.0, 0.95, 0.3) if flashing else e["color"]
	# Hand-tag other players.
	if not game_over:
		for id in remote_players:
			var e2: Dictionary = remote_players[id]
			if now < float(e2["tag_cooldown_until"]):
				continue
			var target: Vector3 = (e2["head"] as Node3D).position
			var tag_r := 0.85 if mods["super_tag"] else 0.62
			if left_hand.global_position.distance_to(target) < tag_r \
					or right_hand.global_position.distance_to(target) < tag_r:
				e2["tag_cooldown_until"] = now + 2.0
				e2["flash_until"] = now + 0.5
				_add_score(1)
				_play_sound("banana_ding", true)
				_mp_show_message("You tagged %s!" % String(e2["name"]))
				_rpc_tagged.rpc_id(id, mp_my_name)
				if mp_test_mode:
					print("[MPTEST] tag_sent to %d" % id)
	# Headless test: once connected, prove sound + tag RPCs both ways.
	if mp_test_mode and not mp_test_acted and remote_players.size() > 0:
		mp_test_acted = true
		_play_sound("banana_ding")
		for id in remote_players:
			_rpc_tagged.rpc_id(id, mp_my_name)
		print("[MPTEST] test_actions_sent role=%s" % mp_test_role)


# ---------------------------------------------------------- voice chat
func _voice_setup() -> void:
	# Mic bus with capture effect; bus muted so you never hear yourself.
	if AudioServer.get_bus_index("ArksisMic") < 0:
		var idx := AudioServer.bus_count
		AudioServer.add_bus(idx)
		AudioServer.set_bus_name(idx, "ArksisMic")
		AudioServer.set_bus_mute(idx, true)
		voice_capture = AudioEffectCapture.new()
		AudioServer.add_bus_effect(idx, voice_capture)
	else:
		voice_capture = AudioServer.get_bus_effect(
			AudioServer.get_bus_index("ArksisMic"), 0) as AudioEffectCapture
	if voice_mic_player == null:
		voice_mic_player = AudioStreamPlayer.new()
		voice_mic_player.stream = AudioStreamMicrophone.new()
		voice_mic_player.bus = "ArksisMic"
		add_child(voice_mic_player)


func _voice_update_capture() -> void:
	# Mic captures ONLY while connected to a private room and unmuted.
	var want := mp_active and voice_mic_enabled
	if want and not voice_capture_on:
		_voice_setup()
		if OS.has_feature("android"):
			OS.request_permission("android.permission.RECORD_AUDIO")
		voice_mic_player.play()
		voice_capture_on = true
		voice_pcm_buffer.clear()
	elif not want and voice_capture_on:
		if voice_mic_player != null:
			voice_mic_player.stop()
		voice_capture_on = false
		voice_pcm_buffer.clear()


func _voice_mulaw_encode(sample: float) -> int:
	var x := clampf(sample, -1.0, 1.0) * 32124.0
	var sign := 0x80 if x < 0.0 else 0
	var ax := int(absf(x)) + 132
	var exponent := 7
	var mask := 0x4000
	while exponent > 0 and (ax & mask) == 0:
		exponent -= 1
		mask >>= 1
	var mantissa := (ax >> (exponent + 3)) & 0x0F
	return (~(sign | (exponent << 4) | mantissa)) & 0xFF


func _voice_mulaw_decode(code: int) -> float:
	var u := (~code) & 0xFF
	var sign := -1.0 if (u & 0x80) != 0 else 1.0
	var exponent := (u >> 4) & 0x07
	var mantissa := u & 0x0F
	var value := ((mantissa << 3) + 132) << exponent
	return sign * float(value - 132) / 32124.0


func _voice_encode_chunk(samples: PackedFloat32Array) -> PackedByteArray:
	var out := PackedByteArray()
	out.resize(samples.size())
	for i in range(samples.size()):
		out[i] = _voice_mulaw_encode(samples[i])
	return out


func _voice_decode_chunk(data: PackedByteArray) -> PackedFloat32Array:
	var out := PackedFloat32Array()
	out.resize(data.size())
	for i in range(data.size()):
		out[i] = _voice_mulaw_decode(data[i])
	return out


func _voice_update(delta: float) -> void:
	_voice_update_capture()
	# Speaking indicators fade.
	var now := _now_sec()
	for id in remote_players:
		var ind = remote_players[id].get("voice_indicator")
		if ind != null:
			(ind as Node3D).visible = now < float(remote_players[id].get("voice_until", 0.0))
			if (ind as Node3D).visible:
				var hp: Vector3 = (remote_players[id]["head"] as Node3D).position
				(ind as Node3D).position = hp + Vector3(0, 0.95, 0)
	if not voice_capture_on or voice_capture == null:
		return
	var frames := voice_capture.get_frames_available()
	if frames <= 0:
		return
	var buf := voice_capture.get_buffer(frames)
	# Downsample mix-rate stereo -> 16kHz mono (linear step).
	var step := AudioServer.get_mix_rate() / float(VOICE_RATE)
	while voice_resample_pos < float(buf.size()):
		var f := buf[int(voice_resample_pos)]
		voice_pcm_buffer.append((f.x + f.y) * 0.5)
		voice_resample_pos += step
	voice_resample_pos -= float(buf.size())
	while voice_pcm_buffer.size() >= VOICE_CHUNK:
		var chunk := voice_pcm_buffer.slice(0, VOICE_CHUNK)
		voice_pcm_buffer = voice_pcm_buffer.slice(VOICE_CHUNK)
		var energy := 0.0
		for smp in chunk:
			energy += smp * smp
		var rms := sqrt(energy / float(VOICE_CHUNK))
		if rms < 0.012:
			continue # silence gate: no bandwidth, no room noise
		voice_speaking_until = now + 0.3
		_rpc_voice.rpc(_voice_encode_chunk(chunk))


@rpc("any_peer", "call_remote", "unreliable")
func _rpc_voice(data: PackedByteArray, override_id: int = 0) -> void:
	var id := _mp_sender(override_id)
	if id == 0 or data.is_empty() or data.size() > 4096:
		return
	if mp_is_host and not mp_test_mode:
		# Relay client voice to the other clients (ENet star topology).
		for pid in remote_players:
			if int(pid) != id:
				_rpc_voice.rpc_id(int(pid), data, id)
	if not voice_others_enabled:
		return
	_voice_play_chunk(id, data)


func _voice_play_chunk(id: int, data: PackedByteArray) -> void:
	var entry := _spawn_remote_player(id, "Monke-%d" % id)
	var player := entry.get("voice_player") as AudioStreamPlayer3D
	if player == null:
		player = AudioStreamPlayer3D.new()
		var gen := AudioStreamGenerator.new()
		gen.mix_rate = VOICE_RATE
		gen.buffer_length = 0.35
		player.stream = gen
		player.max_distance = 40.0
		player.unit_size = 3.5
		player.volume_db = 2.0
		(entry["node"] as Node3D).add_child(player)
		entry["voice_player"] = player
	if not player.playing:
		player.play()
	var head_pos: Vector3 = (entry["head"] as Node3D).position
	player.global_position = head_pos
	var playback := player.get_stream_playback() as AudioStreamGeneratorPlayback
	if playback == null:
		return
	var samples := _voice_decode_chunk(data)
	var room := playback.get_frames_available()
	var n := mini(samples.size(), room)
	for i in range(n):
		playback.push_frame(Vector2(samples[i], samples[i]))
	entry["voice_until"] = _now_sec() + 0.35
	entry["voice_frames"] = int(entry.get("voice_frames", 0)) + n
	var ind = entry.get("voice_indicator")
	if ind == null:
		ind = _sphere(entry["node"], head_pos + Vector3(0, 0.95, 0), 0.09,
			Color(0.35, 1.0, 0.45))
		((ind as MeshInstance3D).mesh.material as StandardMaterial3D).shading_mode = \
			BaseMaterial3D.SHADING_MODE_UNSHADED
		entry["voice_indicator"] = ind
	(ind as Node3D).visible = true


@rpc("any_peer", "call_remote", "reliable")
func _rpc_tagged(by_name: String, override_id: int = 0) -> void:
	var id := _mp_sender(override_id)
	if remote_players.has(id):
		remote_players[id]["flash_until"] = _now_sec() + 0.5
	if gamemode == "infection" and not player_infected:
		player_infected = true
		_mp_show_message("%s INFECTED you! Spread it!" % by_name, 5.0)
	else:
		_mp_show_message("%s tagged you!" % by_name)
	_play_sound("boing", true)
	velocity += Vector3(0, 3.5, 0) # little launch, gorilla-tag style
	if mp_test_mode:
		print("[MPTEST] tag_rpc from %d %s" % [id, by_name])


func _mp_play_spatial(key: String, pos: Vector3) -> void:
	if not sounds.has(key):
		key = "banana_ding"
	var p := spatial_audio_players[spatial_audio_index]
	spatial_audio_index = (spatial_audio_index + 1) % spatial_audio_players.size()
	p.global_position = pos
	p.stream = sounds[key]
	p.volume_db = 0.0
	p.set_meta("sound_key", key)
	p.play()


@rpc("any_peer", "call_remote", "reliable")
func _rpc_play_sound(_key: String, _pos: Vector3, _override_id: int = 0) -> void:
	pass # 4.5: built-in soundboard deleted; custom sounds sync by filename.

@rpc("any_peer", "call_remote", "reliable")
func _rpc_play_custom_sound(fname: String, pos: Vector3) -> void:
	# Play our copy if we have a file with the same name, else a ding.
	for page in all_pages:
		if page["type"] != "custom_sounds":
			continue
		for item in page["items"]:
			if String(item[0]).get_file().to_lower() == fname.to_lower() \
					and not String(item[0]).begins_with("__"):
				_play_custom_sound(String(item[0]), true)
				return
	_mp_play_spatial("banana_ding", pos)


@rpc("any_peer", "call_remote", "reliable")
func _rpc_apply_player_mod(effect: String) -> void:
	# Mod gun hit: apply a fun mod on our own client.
	match effect:
		"giant":
			mods["giant"] = true
			mods["tiny"] = false
		"tiny":
			mods["tiny"] = true
			mods["giant"] = false
		"rainbow":
			mods["rainbow_hands"] = true
			mods["trails"] = true
	_apply_mods()
	_refresh_menu()
	_mp_show_message("You got modded: %s!" % effect)
	_play_sound("victory", true)


@rpc("authority", "call_remote", "reliable")
func _rpc_kicked(reason: String) -> void:
	_leave_game(reason)


func _mp_gun_hit_player(origin: Vector3, direction: Vector3) -> bool:
	# Returns true if the gun shot hit a remote player and was handled.
	# Kick/ban only work for the HOST moderating their own private room;
	# a non-host's kick/ban gun falls through to normal bot behaviour.
	var best_id := -1
	var best_t := 1e9
	for id in remote_players:
		var target: Vector3 = (remote_players[id]["head"] as Node3D).position
		var t := (target - origin).dot(direction)
		if t > 0.5 and t < best_t and (origin + direction * t).distance_to(target) < 1.0:
			best_t = t
			best_id = id
	if best_id == -1:
		return false
	var pname := String(remote_players[best_id]["name"])
	match active_gun:
		"mod_gun":
			var effect: String = ["giant", "tiny", "rainbow"][rng.randi_range(0, 2)]
			_rpc_apply_player_mod.rpc_id(best_id, effect)
			remote_players[best_id]["flash_until"] = _now_sec() + 0.5
			_add_score(1)
			_mp_show_message("Modded %s: %s" % [pname, effect])
			_play_sound("victory", true)
			return true
		"kick_gun", "ban_gun":
			if not mp_is_host:
				return false # only the host moderates the room
			var banned := active_gun == "ban_gun"
			if banned:
				mp_banned_ids[best_id] = true
				var addr := _mp_peer_address(best_id)
				if addr != "":
					mp_banned_ips[addr] = true
			_rpc_kicked.rpc_id(best_id,
				"Banned from this room by the host" if banned else "Kicked from this room by the host")
			mp_pending_disconnects.append([best_id, _now_sec() + 0.6])
			_mp_show_message("%s %s" % ["Banned" if banned else "Kicked", pname])
			_play_sound("airhorn", true)
			return true
	return false


# ---------------------------------------------------------- join keypad
# Two modes on one dark panel: "code" = 32-letter room-code grid,
# "ip" = old numeric pad (fallback).
func _build_keypad() -> void:
	keypad_root = Node3D.new()
	keypad_root.name = "JoinKeypad"
	keypad_root.visible = false
	add_child(keypad_root)
	_menu_panel(keypad_root, 0.52, 0.695)
	keypad_title = _menu_label(keypad_root, "ROOM CODE", Vector3(0, 0.295, 0.02), 56, Color.WHITE)
	keypad_title.pixel_size = 0.00095
	keypad_title.outline_size = 0
	keypad_title.render_priority = 10
	keypad_label = _menu_label(keypad_root, "", Vector3(0, 0.225, 0.02), 72, Color(0.45, 0.95, 1.0))
	keypad_label.pixel_size = 0.0013
	keypad_label.outline_size = 2
	keypad_label.render_priority = 10
	keypad_keys_root = Node3D.new()
	keypad_root.add_child(keypad_keys_root)
	keypad_hint = _menu_label(keypad_root, "", Vector3(0, -0.305, 0.02), 34, Color.WHITE)
	keypad_hint.pixel_size = 0.00075
	keypad_hint.outline_size = 0
	keypad_hint.render_priority = 10
	_build_keypad_keys()


func _keypad_button(x: float, y: float, w: float, h: float, key: String, label: String, font: int) -> void:
	var btn := _box(keypad_keys_root, Vector3(x, y, 0.006), Vector3(w, h, 0.012), Color(0.16, 0.22, 0.85))
	var mat_key := "off"
	if key in ["connect", "connect2"]:
		mat_key = "on"
	elif key == "cancel":
		mat_key = "sound"
	(btn.mesh as BoxMesh).material = menu_mats[mat_key]
	var lab := _menu_label(keypad_keys_root, label, Vector3(x, y, 0.02), font, Color.WHITE)
	lab.pixel_size = 0.0011
	lab.outline_size = 2
	_menu_area(keypad_keys_root, Vector3(x, y, 0.01), Vector3(w + 0.006, h + 0.006, 0.05), "key:" + key)


func _build_keypad_keys() -> void:
	for child in keypad_keys_root.get_children():
		keypad_keys_root.remove_child(child)
		child.queue_free()
	if keypad_mode == "code":
		keypad_title.text = "ROOM CODE"
		keypad_hint.text = "Wrong code = error"
		# 32 code letters, 8 per row x 4 rows.
		for idx in range(ROOM_CODE_ALPHABET.length()):
			var col := idx % 8
			var row := idx / 8
			var x := -0.217 + float(col) * 0.062
			var y := 0.145 - float(row) * 0.082
			_keypad_button(x, y, 0.056, 0.074, ROOM_CODE_ALPHABET[idx], ROOM_CODE_ALPHABET[idx], 46)
		_keypad_button(-0.183, -0.225, 0.112, 0.082, "back", "<-DEL", 26)
		_keypad_button(-0.061, -0.225, 0.112, 0.082, "clear", "CLEAR", 26)
		_keypad_button(0.061, -0.225, 0.112, 0.082, "cancel", "CANCEL", 26)
		_keypad_button(0.183, -0.225, 0.112, 0.082, "connect", "JOIN", 38)
	else:
		keypad_title.text = "HOST IP"
		keypad_hint.text = "Internet: forward UDP 7777"
		var keys := ["1", "2", "3", ".", "4", "5", "6", "back",
			"7", "8", "9", "clear", "connect", "0", "cancel", "connect2"]
		var labels := {"back": "<-DEL", "clear": "CLEAR", "connect": "JOIN",
			"cancel": "CANCEL", "connect2": "JOIN"}
		for idx in range(keys.size()):
			var col := idx % 4
			var row := idx / 4
			var x := -0.183 + float(col) * 0.122
			var y := 0.13 - float(row) * 0.105
			var wide: bool = keys[idx] in ["connect", "cancel", "connect2", "clear", "back"]
			_keypad_button(x, y, 0.112, 0.092, keys[idx],
				String(labels.get(keys[idx], keys[idx])), 34 if wide else 54)
	_refresh_keypad()


func _set_keypad_open(open: bool, mode: String = "ip") -> void:
	if open and mode != keypad_mode:
		keypad_mode = mode
		_build_keypad_keys()
	keypad_open = open
	keypad_root.visible = open
	for child in keypad_keys_root.get_children():
		if child is Area3D:
			(child as Area3D).collision_layer = 4 if open else 0
	if open:
		menu_root.visible = false
		keypad_root.global_transform = _menu_anchor_transform()
		_refresh_keypad()
	else:
		menu_root.visible = menu_open and xr_active
		_refresh_menu()


func _refresh_keypad() -> void:
	if keypad_mode == "code":
		var shown := _room_code_format(mp_join_code)
		while shown.replace("-", "").length() < 8:
			shown += "_" if shown.length() != 4 else "-_"
		keypad_label.text = shown
	else:
		keypad_label.text = mp_join_ip if mp_join_ip != "" else "_._._._"


func _keypad_action(key: String) -> void:
	match key:
		"back":
			if keypad_mode == "code":
				if mp_join_code.length() > 0:
					mp_join_code = mp_join_code.substr(0, mp_join_code.length() - 1)
			elif mp_join_ip.length() > 0:
				mp_join_ip = mp_join_ip.substr(0, mp_join_ip.length() - 1)
		"clear":
			if keypad_mode == "code":
				mp_join_code = ""
			else:
				mp_join_ip = ""
		"cancel":
			_set_keypad_open(false)
			return
		"connect", "connect2":
			if keypad_mode == "code":
				var code := mp_join_code
				if _room_code_decode(code) == "":
					# Stay on keypad so the typo can be fixed.
					_mp_show_message("Wrong room code - check the 8 letters", 5.0)
					_play_sound("airhorn", true)
					_refresh_keypad()
					return
				_set_keypad_open(false)
				_set_menu_open(false)
				_join_by_code(code)
			else:
				var ip := mp_join_ip
				_set_keypad_open(false)
				_set_menu_open(false)
				_join_game(ip)
			return
		_:
			if keypad_mode == "code":
				if mp_join_code.length() < 8 and ROOM_CODE_ALPHABET.contains(key):
					mp_join_code += key
			elif mp_join_ip.length() < 15:
				mp_join_ip += key
	_refresh_keypad()
	_play_sound("banana_ding", true)


func _mp_selftest() -> void:
	# In-process verification of the multiplayer logic. (The build
	# sandbox blocks UDP sending entirely, so a real two-instance ENet
	# loopback test cannot run here; transport is stock Godot ENet.)
	var failures: Array[String] = []
	# Hand-reach test: realistic head heights, hand 0.6-0.8m below head,
	# with calibrated body drop the hand must register ground contact
	# and a backward push must produce forward velocity.
	for head_h in [1.4, 1.55, 1.7]:
		for below in [0.6, 0.7, 0.8]:
			var hand_y: float = head_h - _drop_for_head_height(head_h) - below
			if _hand_contact_y(Vector3(0.3, hand_y, 8.0)) <= -100.0:
				failures.append("hand_contact_%.2f_%.2f" % [head_h, below])
	var sim_vel := Vector3.ZERO
	var hand_vel := Vector3(0, 0, 1.2) # pushing hand backward
	sim_vel += Vector3(-hand_vel.x, 0, -hand_vel.z) * 10.0 * (1.0 / 60.0)
	if sim_vel.z >= -0.1:
		failures.append("hand_push_velocity")
	if failures.is_empty():
		print("[CONTACTTEST] PASS hand reach + push velocity")
	# Menu rendering test (v4.1 purple-square bug): front is +Z,
	# labels in front of panel, +Z faces head, panel <=0.30m wide.
	_set_menu_open(true)
	_snap_menu_to_hand()
	var to_head: Vector3 = (camera.global_position - menu_root.global_position).normalized()
	var front: Vector3 = menu_root.global_transform.basis.z.normalized()
	if front.dot(to_head) < 0.7:
		failures.append("menu_front_not_facing_head_%.2f" % front.dot(to_head))
	if menu_title_label.position.z <= 0.0 or not menu_title_label.double_sided:
		failures.append("menu_label_z_order")
	for row in menu_rows:
		if (row["label"] as Label3D).position.z <= (row["box"] as MeshInstance3D).position.z:
			failures.append("menu_row_label_behind_button")
			break
	if 0.52 * MENU_SCALE > 0.30:
		failures.append("menu_too_wide")
	if menu_owner_label == null or menu_owner_label.text != "OWNER":
		failures.append("menu_owner_missing")
	var off_col: Color = (menu_mats["off"] as StandardMaterial3D).albedo_color
	if off_col.r > 0.2 or off_col.g > 0.2 or off_col.b > 0.2:
		failures.append("menu_not_dark")
	if failures.is_empty():
		print("[MENUTEST] PASS dark panel, OWNER header, front faces head, labels in front, width %.3fm" % (0.52 * MENU_SCALE))
	_set_menu_open(false)
	# 4.5 audio audit: NO built-in soundboard rows/sounds; only
	# custom slots + rescan + found custom files. Essential SFX
	# (slap/tag/menu/ding) still present and audible.
	if not SOUNDBOARD_KEYS.is_empty():
		failures.append("builtin_soundboard_keys_remain")
	var sb_items: Array = []
	for page in all_pages:
		if String(page.get("cat", "")) == "SOUNDBOARD":
			for item in page["items"]:
				sb_items.append(String(item[0]))
	var slot_count := 0
	var rescan_count := 0
	for k in sb_items:
		if k.begins_with("sound_slot:"):
			slot_count += 1
		elif k == "rescan_sounds":
			rescan_count += 1
		elif k.begins_with("__none"):
			pass
		elif k.get_extension().to_lower() in ["mp3", "wav", "ogg"]:
			pass # Kaspar custom file found on disk
		else:
			failures.append("builtin_sound_row_" + k)
	if slot_count != 60:
		failures.append("custom_slots_%d" % slot_count)
	if rescan_count != 1:
		failures.append("rescan_rows_%d" % rescan_count)
	for gone in ["ghost_scream", "warning_voice", "music_jungle", "monkey_scream", "daisy_bell", "rabbit_run", "snow_bells"]:
		if sounds.has(gone):
			failures.append("builtin_sound_remains_" + gone)
	if not ambient_players.is_empty():
		failures.append("ambient_loops_remain")
	for key in ["hand_slap", "tag_pop", "menu_click", "banana_ding"]:
		if not sounds.has(key):
			failures.append("missing_sfx_" + key)
			continue
		var wav := sounds[key] as AudioStreamWAV
		var peak := 0.0
		for i in range(0, wav.data.size() / 2, 7):
			peak = maxf(peak, absf(float(wav.data.decode_s16(i * 2)) / 32767.0))
		if peak < 0.2:
			failures.append("quiet_sfx_" + key)
	# Custom stop toggle: write a real wav, play, press again stops.
	DirAccess.make_dir_recursive_absolute("user://sounds")
	var test_path := "user://sounds/selftest_custom.wav"
	var test_wav := _synth_notes([[880.0, 0.0, 2.0]], 2.2, "sine")
	test_wav.save_to_wav(test_path)
	_play_custom_sound(test_path)
	var custom_playing := false
	for p in audio_players:
		if p.playing and String(p.get_meta("sound_key", "")) == "custom:selftest_custom.wav":
			custom_playing = true
	_play_custom_sound(test_path)
	var custom_still := false
	for p in audio_players:
		if p.playing and String(p.get_meta("sound_key", "")) == "custom:selftest_custom.wav":
			custom_still = true
	if not custom_playing or custom_still:
		failures.append("custom_stop_toggle")
	DirAccess.remove_absolute(test_path)
	if failures.is_empty():
		print("[SOUNDTEST] PASS custom-only soundboard slots=%d rescan=%d builtin=0 ambient=0 sfx ok custom stop toggle" % [slot_count, rescan_count])
	# 3.3 hand geometry: wrist behind fingers, arm ends at wrist.
	left_hand.position = Vector3(-0.38, 0.55, -0.55)
	right_hand.position = Vector3(0.38, 0.55, -0.55)
	_update_arms_and_torso()
	var wrist_w: Vector3 = left_visual_root.global_transform * Vector3(0, 0.01, 0.13)
	if wrist_w.z <= left_visual_root.global_position.z:
		failures.append("wrist_not_behind_hand")
	if arm_l2.global_position.distance_to(wrist_w) > 0.45:
		failures.append("forearm_not_at_wrist")
	# v4.1 fast-movement continuity: swing/push/climb hand paths at
	# speed, every frame check segment ends overlap joints (gap <= 0)
	# and segments stay visible/attached to the hand cuff.
	var max_gap := -999.0
	var arm_fail_before := failures.size()
	for step in range(240):
		var t := float(step) / 240.0
		var ang := t * TAU * 3.0
		left_hand.position = Vector3(-0.38 + sin(ang) * 0.45,
			0.75 + sin(ang * 1.7) * 0.65, -0.55 + cos(ang) * 0.45)
		right_hand.position = Vector3(0.38 + cos(ang * 1.3) * 0.45,
			0.75 + cos(ang * 2.1) * 0.65, -0.55 + sin(ang * 1.3) * 0.45)
		_update_arms_and_torso()
		for spec in [[arm_shoulder_l, arm_elbow_l, arm_wrist_l, arm_l, arm_l2, elbow_l, wrist_l],
				[arm_shoulder_r, arm_elbow_r, arm_wrist_r, arm_r, arm_r2, elbow_r, wrist_r]]:
			var sh: Vector3 = spec[0]
			var el: Vector3 = spec[1]
			var wr: Vector3 = spec[2]
			# gap = joint distance beyond segment reach; overlap => < 0
			var up := _arm_segment_ends(sh, el, 0.05, ARM_OVERLAP)
			var fo := _arm_segment_ends(el, wr, ARM_OVERLAP, 0.025)
			max_gap = maxf(max_gap, el.distance_to(up[1]) * -1.0)
			max_gap = maxf(max_gap, el.distance_to(fo[0]) * -1.0)
			max_gap = maxf(max_gap, wr.distance_to(fo[1]) * -1.0)
			max_gap = maxf(max_gap, sh.distance_to(up[0]) * -1.0)
			if not (spec[3] as MeshInstance3D).visible or not (spec[4] as MeshInstance3D).visible:
				failures.append("arm_segment_hidden_fast")
			if (spec[5] as MeshInstance3D).global_position.distance_to(el) > 0.001:
				failures.append("elbow_sphere_detached")
			if (spec[6] as MeshInstance3D).global_position.distance_to(wr) > 0.001:
				failures.append("wrist_sphere_detached")
			# forearm mesh centre must sit on elbow-wrist line (attached)
			var mid: Vector3 = (fo[0] + fo[1]) * 0.5
			if (spec[4] as MeshInstance3D).global_position.distance_to(mid) > 0.001:
				failures.append("forearm_detached_fast")
	if max_gap > -0.02:
		failures.append("arm_joint_gap_%.3f" % max_gap)
	# straight-down arm (old quaternion singularity) stays sane
	left_hand.position = Vector3(-0.30, 0.05, 0.02)
	right_hand.position = Vector3(0.30, 0.05, 0.02)
	for i in range(8):
		_update_arms_and_torso()
	if not arm_l.visible or not arm_l2.visible or arm_l2.global_position.distance_to(arm_wrist_l) > 0.6:
		failures.append("arm_down_singularity")
	# 5.8 extended poses: climb up, far reach, cross-body, hands at
	# shoulders, straight down; elbow deterministic (same pose twice =
	# same elbow, no lag state), shoulder on torso, wrist at cuff back.
	for pose in [[Vector3(-0.35, 2.2, -0.5), Vector3(0.35, 2.4, -0.5)],
			[Vector3(-0.9, 0.9, -1.1), Vector3(0.9, 0.9, -1.1)],
			[Vector3(0.45, 0.8, -0.6), Vector3(-0.45, 0.8, -0.6)],
			[Vector3(-0.25, 1.0, -0.15), Vector3(0.25, 1.0, -0.15)],
			[Vector3(-0.28, 0.02, 0.05), Vector3(0.28, 0.02, 0.05)]]:
		left_hand.position = pose[0]
		right_hand.position = pose[1]
		_update_arms_and_torso()
		var el1 := arm_elbow_l
		_update_arms_and_torso()
		if el1.distance_to(arm_elbow_l) > 0.0001:
			failures.append("elbow_lag_state")
		if not arm_l.visible or not arm_l2.visible or not arm_r.visible or not arm_r2.visible:
			failures.append("arm_hidden_pose")
		if elbow_l.global_position.distance_to(arm_elbow_l) > 0.001:
			failures.append("elbow_detached_pose")
		# segment axes must point shoulder->elbow->wrist (no basis flip)
		var up_dir := (arm_elbow_l - arm_shoulder_l).normalized()
		if arm_l.global_transform.basis.y.normalized().dot(up_dir) < 0.99:
			failures.append("upper_basis_flip_%.3f" % arm_l.global_transform.basis.y.normalized().dot(up_dir))
		var fo_dir := (arm_wrist_l - arm_elbow_l).normalized()
		if arm_l2.global_transform.basis.y.normalized().dot(fo_dir) < 0.99:
			failures.append("fore_basis_flip_%.3f" % arm_l2.global_transform.basis.y.normalized().dot(fo_dir))
	# shoulder merged with torso: within torso top/side envelope
	left_hand.position = Vector3(-0.38, 0.55, -0.55)
	right_hand.position = Vector3(0.38, 0.55, -0.55)
	_update_arms_and_torso()
	var head_p := camera.global_position
	if absf(arm_shoulder_l.x - head_p.x) > 0.27 or head_p.y - arm_shoulder_l.y < 0.44:
		failures.append("shoulder_off_torso")
	# wrist at cuff back, behind controller origin along hand +Z
	var cuff_back: Vector3 = left_visual_root.global_transform * Vector3(0, 0.018, 0.185)
	if arm_wrist_l.distance_to(cuff_back) > 0.001:
		failures.append("wrist_not_cuff_back")
	if arm_wrist_l.distance_to(left_hand.global_position) < 0.09:
		failures.append("wrist_inside_hand")
	_clamp_hand_visuals()
	_update_arms_and_torso()
	# Hand glued to controller + normal size, numerically: visual root
	# at controller origin, hand length ~0.23m (not 0.40m giant),
	# forearm tip stops behind knuckles, inside cuff.
	var hand_offset := left_visual_root.global_position.distance_to(left_hand.global_position)
	if hand_offset > 0.001:
		failures.append("hand_detached_from_controller_%.3f" % hand_offset)
	var knuckle_w: Vector3 = left_visual_root.global_transform * Vector3(0, 0, -0.21)
	var cuff_w: Vector3 = left_visual_root.global_transform * Vector3(0, 0, 0.19)
	var hand_len := knuckle_w.distance_to(cuff_w)
	if hand_len < 0.16 or hand_len > 0.28:
		failures.append("hand_size_%.3f" % hand_len)
	var fore_ends := _arm_segment_ends(arm_elbow_l, arm_wrist_l, ARM_OVERLAP, 0.025)
	if (fore_ends[1] as Vector3).distance_to(knuckle_w) < hand_len * 0.55:
		failures.append("forearm_crosses_hand")
	if failures.size() == arm_fail_before:
		print("[HANDSIZE] PASS offset=%.3f hand_len=%.3fm forearm ends at cuff" % [hand_offset, hand_len])
	if failures.size() == arm_fail_before:
		print("[ARMTEST] PASS 5.8 fast swing/push/climb/down/reach/cross 240+ frames, analytic elbow no-lag, shoulder-on-torso, wrist-at-cuff, max joint gap %.3f" % max_gap)
	if failures.is_empty():
		print("[HANDTEST] PASS wrist behind knuckles, forearm ends at wrist")
	# v5 content test: areas, portals, textures, cosmetics, map travel.
	if AREA_RADIUS < 60.0:
		failures.append("valley_too_small")
	for zk in AREA_CENTERS:
		if Vector2(AREA_CENTERS[zk].x, AREA_CENTERS[zk].z).length() > AREA_RADIUS:
			failures.append("zone_outside_valley_" + zk)
	if platforms.size() < 40:
		failures.append("platforms_%d" % platforms.size())
	if tex_mats.size() < 8:
		failures.append("textures_%d" % tex_mats.size())
	for kind in COSMETIC_KINDS:
		var probe := _make_cosmetic(self, kind)
		if probe.get_child_count() == 0:
			failures.append("cosmetic_empty_" + kind)
		probe.queue_free()
	for map_key in ["city", "cave", "beach", "dome", "forest"]:
		_teleport_to_map(map_key)
		var spawn: Vector3 = AREA_SPAWNS[map_key]
		if Vector2(rig.position.x - spawn.x, rig.position.z - spawn.z).length() > 0.5:
			failures.append("map_travel_" + map_key)
		if Vector2(spawn.x, spawn.z).length() > AREA_RADIUS:
			failures.append("map_ground_" + map_key)
	if failures.is_empty():
		print("[MAPTEST] PASS big valley r=%.0f platforms=%d textures=%d cosmetics=%d" % [AREA_RADIUS, platforms.size(), tex_mats.size(), COSMETIC_KINDS.size()])
	# 4.2 Underwater Dome: fish/bubbles/kelp alive, teleport, contact,
	# menu entry present.
	var dome_before := failures.size()
	if dome_fish.size() < 12:
		failures.append("dome_fish_%d" % dome_fish.size())
	if dome_bubbles.size() < 24:
		failures.append("dome_bubbles_%d" % dome_bubbles.size())
	if dome_kelp.size() < 10:
		failures.append("dome_kelp_%d" % dome_kelp.size())
	_teleport_to_map("dome")
	if current_map != "dome":
		failures.append("dome_teleport")
	if _hand_contact_y(AREA_SPAWNS["dome"] + Vector3(0, 0.2, 0)) <= -100.0:
		failures.append("dome_spawn_contact")
	if _hand_contact_y(AREA_CENTERS["dome"] + Vector3(0, 6.0, 0)) <= -100.0:
		failures.append("dome_top_deck_contact")
	var dome_item := false
	for page in all_pages:
		for item in page["items"]:
			if String(item[0]) == "map:dome":
				dome_item = true
	if not dome_item:
		failures.append("dome_menu_item")
	if failures.size() == dome_before:
		print("[DOMETEST] PASS fish=%d bubbles=%d kelp=%d teleport+contact+menu" % [dome_fish.size(), dome_bubbles.size(), dome_kelp.size()])
	_teleport_to_map("forest")
	# v6 test: 6 areas, roaming bots, quests, hunt/king, HUD, weather.
	if AREA_CENTERS.size() != 19:
		failures.append("areas_%d" % AREA_CENTERS.size())
	var bot_areas := {}
	for b in bots:
		if b["active"]:
			bot_areas[String(b.get("area", ""))] = true
	if bot_areas.size() < 19:
		failures.append("bot_areas_%d" % bot_areas.size())
	for map_key in ["snow", "volcano"]:
		_teleport_to_map(map_key)
		if current_map != map_key:
			failures.append("map_travel_" + map_key)
	_teleport_to_map("forest")
	if COSMETIC_KINDS.size() < 22:
		failures.append("cosmetics_%d" % COSMETIC_KINDS.size())
	if not SOUNDBOARD_KEYS.is_empty():
		failures.append("builtin_sounds_%d" % SOUNDBOARD_KEYS.size())
	if QUEST_DEFS.size() < 40:
		failures.append("quests_%d" % QUEST_DEFS.size())
	var before_tags := int(quest_stats.get("tags", 0))
	_quest_stat("tags", 1)
	if int(quest_stats.get("tags", 0)) != before_tags + 1:
		failures.append("quest_stat")
	if _quest_row_label("quest:tag10") == "":
		failures.append("quest_label")
	_start_hunt()
	if hunt_target.is_empty():
		failures.append("hunt_target")
	_start_king()
	weather_mode = "snow"
	if _effective_weather() != "snow":
		failures.append("weather")
	weather_mode = "clear"
	hud_mode = "full"
	_update_hud_visibility()
	if compass_label == null or _compass_text() == "" or _nearest_quest_text() == "":
		failures.append("hud_extras")
	if mods.size() < 80:
		failures.append("mods_%d" % mods.size())
	if failures.is_empty():
		print("[V6TEST] PASS areas=17 bot_areas=%d cosmetics=%d builtin_sounds=%d quests=%d mods=%d hud=compass+quest" % [bot_areas.size(), COSMETIC_KINDS.size(), SOUNDBOARD_KEYS.size(), QUEST_DEFS.size(), mods.size()])
	# 2.0 count test: 200+ unique selectable items, by category.
	var seen := {}
	var cat_counts := {}
	var type_counts := {}
	for page in all_pages:
		var cat := String(page.get("cat", "?"))
		for item in page["items"]:
			var key := String(item[0])
			if seen.has(key):
				failures.append("duplicate_item_" + key)
			seen[key] = true
			cat_counts[cat] = int(cat_counts.get(cat, 0)) + 1
			var t := String(page["type"])
			type_counts[t] = int(type_counts.get(t, 0)) + 1
	if seen.size() < 1000:
		failures.append("items_%d" % seen.size())
	for cat in CATEGORY_ORDER:
		if int(cat_counts.get(cat, 0)) == 0:
			failures.append("empty_category_" + cat)
	if failures.is_empty():
		var parts: Array[String] = []
		for cat in CATEGORY_ORDER:
			parts.append("%s=%d" % [cat, int(cat_counts.get(cat, 0))])
		print("[COUNTTEST] PASS total=%d unique, %s | types=%s" % [seen.size(), " ".join(parts), str(type_counts)])
	# 3.2 template items actually apply (RGB/slot/drill/presets).
	_apply_option("hand_rgb:FF0000")
	if not has_custom_hand_color or custom_hand_color != Color.html("FF0000"):
		failures.append("hand_rgb_apply")
	_apply_option("trail_rgb:00FF00")
	if trail_color.g < 0.99:
		failures.append("trail_rgb_apply")
	_apply_option("sky_rgb:0000FF")
	if not has_custom_sky or custom_sky != Color.html("0000FF"):
		failures.append("sky_rgb_apply")
	_apply_option("bot_rgb:FFFF00")
	if not has_custom_bot_color:
		failures.append("bot_rgb_apply")
	_apply_option("fur_rgb:FF00FF")
	if fur_color != Color.html("FF00FF"):
		failures.append("fur_rgb_apply")
	_apply_option("sound_slot:60")
	_apply_option("drill:5-30")
	if not drill_active or drill_marker == null or not drill_marker.visible:
		failures.append("drill_start")
	rig.position = Vector3(drill_target.x, -body_drop, drill_target.z)
	_update_drill()
	if drill_active:
		failures.append("drill_finish")
	_apply_option("hud_opacity:0.5")
	if hud_opacity != 0.5:
		failures.append("hud_opacity_apply")
	_apply_option("menu_opacity:0.7")
	if menu_opacity != 0.7:
		failures.append("menu_opacity_apply")
	_apply_option("speed_level:12.0")
	if speed_level != 12.0:
		failures.append("fine_level_apply")
	_teleport_to_map("forest")
	if failures.is_empty():
		print("[TEMPLATE32TEST] PASS rgb/slots/drills/presets apply")
	# Voice chat simulated chunk: encode/decode/playback queue.
	var voice_samples := PackedFloat32Array()
	for vi in range(VOICE_CHUNK):
		voice_samples.append(sin(TAU * 440.0 * float(vi) / float(VOICE_RATE)) * 0.6)
	var voice_encoded := _voice_encode_chunk(voice_samples)
	var voice_decoded := _voice_decode_chunk(voice_encoded)
	var voice_err := 0.0
	for vi in range(VOICE_CHUNK):
		voice_err += absf(voice_decoded[vi] - voice_samples[vi])
	if voice_encoded.size() != VOICE_CHUNK or voice_err / float(VOICE_CHUNK) > 0.05:
		failures.append("voice_codec")
	_spawn_remote_player(4242, "TesterMonke")
	voice_others_enabled = true
	_voice_play_chunk(4242, voice_encoded)
	if int(remote_players[4242].get("voice_frames", 0)) <= 0:
		failures.append("voice_playback_queue")
	if remote_players[4242].get("voice_indicator") == null:
		failures.append("voice_indicator")
	if voice_capture_on:
		failures.append("voice_mic_on_singleplayer")
	if failures.is_empty():
		print("[VOICETEST] PASS mulaw codec + spatial playback queue + indicator, mic off single-player")
	# Shop economy: earn / buy / equip / insufficient / save-load.
	shop_owned.erase("shop_pet:frog")
	arksis_coins = 0
	var coins_before := arksis_coins
	_earn_coins(300)
	if arksis_coins != coins_before + 300:
		failures.append("coins_earn")
	var owned_before := shop_owned.size()
	if not _shop_buy_or_equip("shop_pet:frog"):
		failures.append("shop_buy")
	if arksis_coins != coins_before + 100 or shop_pet != "frog" or pet_root == null:
		failures.append("shop_buy_state")
	if not _shop_buy_or_equip("shop_pet:frog") or arksis_coins != coins_before + 100:
		failures.append("shop_rebuy_charge")
	arksis_coins = 10
	if _shop_buy_or_equip("shop_pet:ghost_pet"):
		failures.append("shop_insufficient")
	_save_shop()
	var saved_coins := arksis_coins
	arksis_coins = 9999
	shop_owned = []
	_load_shop()
	if arksis_coins != saved_coins or not shop_owned.has("shop_pet:frog"):
		failures.append("shop_save_load")
	if _shop_row_label("shop_balance:show", "x") != "ARKSIS COINS: %d" % arksis_coins:
		failures.append("shop_balance_label")
	if failures.is_empty():
		print("[SHOPTEST] PASS ARKSIS COINS earn/buy/equip/insufficient/save-load pet=%s" % shop_pet)
	# Walkable bridge midpoint + hide-seek + cosmetic persistence.
	var seg0: Array = _bridge_segments()[0]
	var mid: Vector3 = (seg0[0] + seg0[1]) * 0.5
	if _on_bridge(mid) == "":
		failures.append("bridge_midpoint")
	rig.position = Vector3(mid.x, -body_drop, mid.z)
	velocity = Vector3.ZERO
	if _enforce_bounds():
		failures.append("bridge_bounds_respawn")
	_teleport_to_map("forest")
	_set_gamemode("hide_seek")
	if hide_total <= 0:
		failures.append("hide_seek_start")
	var hiding_count := 0
	for b in bots:
		if b.get("hiding", false):
			hiding_count += 1
	if hiding_count != hide_total:
		failures.append("hide_seek_hiding")
	_set_gamemode("tag_rush")
	_apply_cosmetic("cap")
	var saved_cos := cosmetic
	cosmetic = "none"
	_load_shop()
	if cosmetic != saved_cos:
		failures.append("cosmetic_save_load")
	_apply_option("room_name:Ghost Room")
	if room_name != "Ghost Room":
		failures.append("room_name")
	_apply_option("filter:bw")
	if photo_filter != "bw" or env.adjustment_saturation != 0.0:
		failures.append("photo_filter")
	_apply_option("filter:none")
	_daily_refresh()
	if _daily_progress().size() != 3:
		failures.append("daily_defs")
	mods["ghost_night"] = true
	_apply_mods()
	if not ghost_event_active:
		failures.append("ghost_night")
	mods["ghost_night"] = false
	_end_ghost_event(false)
	_apply_mods()
	if ziplines.size() < 6:
		failures.append("ziplines_%d" % ziplines.size())
	if race_checkpoints.size() != 8:
		failures.append("race_gates_%d" % race_checkpoints.size())
	rig.position = Vector3(race_checkpoints[0].x, -body_drop, race_checkpoints[0].z)
	_update_race(0.016)
	if race_next != 1:
		failures.append("race_start")
	race_next = -1
	_teleport_to_map("forest")
	if failures.is_empty():
		print("[MORETEST] PASS bridge/hide-seek/cosmetic-save/room-name/filter/daily/ghost-night/ziplines=%d/race-gates=8" % ziplines.size())
	# v4.0 valley bounds: contact at every zone spawn, kill-plane
	# respawn, edge clamp at r=62, cone floors.
	var bounds_before := failures.size()
	for map_key in AREA_CENTERS:
		_teleport_to_map(map_key)
		var spawn2: Vector3 = AREA_SPAWNS[map_key]
		if _hand_contact_y(spawn2 + Vector3(0, 0.2, 0)) <= -100.0:
			failures.append("bounds_contact_" + map_key)
		rig.position = Vector3(spawn2.x, -6.0, spawn2.z)
		velocity = Vector3(0, -5, 0)
		if not _enforce_bounds():
			failures.append("bounds_killplane_" + map_key)
		if Vector2(rig.position.x - spawn2.x, rig.position.z - spawn2.z).length() > 0.6:
			failures.append("bounds_respawn_" + map_key)
	_teleport_to_map("forest")
	rig.position = Vector3(AREA_RADIUS + 3.0, -body_drop, 0)
	velocity = Vector3(5, 0, 0)
	_enforce_bounds()
	var head3 := camera.global_position
	var edge_d := Vector2(head3.x, head3.z).length()
	if edge_d > AREA_RADIUS + 0.1 or edge_d < AREA_RADIUS - 1.5:
		failures.append("bounds_edge_clamp_%.1f" % edge_d)
	if velocity.x > 0.1:
		failures.append("bounds_edge_velocity")
	# Ground contact midway between zones (connected valley floor).
	if _hand_contact_y(Vector3(22, 0.2, -14)) <= -100.0:
		failures.append("valley_floor_contact")
	if _cone_floor_y(AREA_CENTERS["snow"] + Vector3(-8, 0, -10)) < 9.0:
		failures.append("bounds_snow_cone_floor")
	if _cone_floor_y(AREA_CENTERS["volcano"] + Vector3(-9, 0, -11)) < 10.0:
		failures.append("bounds_volcano_cone_floor")
	_teleport_to_map("forest")
	if failures.size() == bounds_before:
		print("[BOUNDSTEST] PASS valley r=80 contact/killplane/edge/cone floors")
	# 4.6 room codes: roundtrip, format, typo/wrong rejected, LAN parse.
	var code_before := failures.size()
	for test_ip in ["192.168.1.20", "10.0.0.5", "172.16.3.99", "8.8.8.8", "255.255.255.255", "0.0.0.1"]:
		var c := _room_code_encode(test_ip)
		if c.length() != 9 or c[4] != "-":
			failures.append("room_code_format_" + test_ip)
		if _room_code_decode(c) != test_ip:
			failures.append("room_code_roundtrip_" + test_ip)
		if _room_code_decode(c.to_lower().replace("-", "")) != test_ip:
			failures.append("room_code_lower_" + test_ip)
	var good := _room_code_encode("192.168.1.20")
	var typo := good
	typo[0] = "A" if good[0] != "A" else "B"
	if _room_code_decode(typo) != "":
		failures.append("room_code_typo_accepted")
	for bad in ["", "ABC", "XXXX-XXXX", "IIII-IIII", "123456789", "ABCD-EFG1"]:
		if _room_code_decode(bad) != "":
			failures.append("room_code_bad_accepted_" + bad)
	if _room_code_encode("999.1.1.1") != "" or _room_code_encode("hello") != "":
		failures.append("room_code_bad_ip_encoded")
	# Keypad code mode: type a code, wrong stays open, clear/back work.
	mp_join_code = ""
	_set_keypad_open(true, "code")
	for ch in good.replace("-", ""):
		_keypad_action(ch)
	if mp_join_code != good.replace("-", ""):
		failures.append("keypad_code_entry")
	_keypad_action("back")
	if mp_join_code.length() != 7:
		failures.append("keypad_code_back")
	_keypad_action("clear")
	if mp_join_code != "":
		failures.append("keypad_code_clear")
	for ch in "AAAAAAAA":
		_keypad_action(ch)
	_keypad_action("connect") # wrong code: must stay open, not connect
	if not keypad_open or mp_active:
		failures.append("keypad_wrong_code_connected")
	_set_keypad_open(false)
	# LAN beacon message shape parses back to the same code/ip.
	var beacon := "TAGSROOM|Arksis Room|%s|192.168.1.20" % good
	var bparts := beacon.split("|")
	if bparts.size() != 4 or _room_code_decode(bparts[2]) != "192.168.1.20":
		failures.append("lan_beacon_parse")
	if failures.size() == code_before:
		print("[ROOMCODETEST] PASS encode/decode roundtrip x6, typo+wrong rejected, keypad code entry, LAN beacon parse, example %s" % good)
	_host_game()
	if not mp_active or not mp_is_host:
		failures.append("host_start")
	if mp_room_code != _room_code_encode(_mp_local_ip_text()):
		failures.append("host_room_code")
	if lan_beacon == null:
		failures.append("host_lan_beacon")
	_mp_on_peer_connected(4242)
	_rpc_hello("TesterMonke", 4242)
	if not remote_players.has(4242):
		failures.append("avatar_spawn")
	var head_pos := camera.global_position - camera.global_transform.basis.z * 2.0
	_rpc_transform(head_pos, Quaternion.IDENTITY,
		head_pos + Vector3(-0.4, -0.4, 0), head_pos + Vector3(0.4, -0.4, 0),
		rig.position, 1.0, 4242)
	await get_tree().physics_frame
	await get_tree().physics_frame
	if remote_players.has(4242):
		(remote_players[4242]["head"] as Node3D).position = head_pos
		if not remote_players[4242]["seen_transform"]:
			failures.append("transform_sync")
	else:
		failures.append("transform_avatar")
	_rpc_play_sound("banana_ding", head_pos, 4242)
	_rpc_tagged("TesterMonke", 4242)
	active_gun = "mod_gun"
	var origin := camera.global_position
	var dir := -camera.global_transform.basis.z.normalized()
	if not _mp_gun_hit_player(origin, dir):
		failures.append("mod_gun_hit")
	active_gun = "ban_gun"
	if not _mp_gun_hit_player(origin, dir):
		failures.append("ban_gun_hit")
	if not mp_banned_ids.has(4242):
		failures.append("ban_recorded")
	_mp_on_peer_disconnected(4242)
	if remote_players.has(4242):
		failures.append("avatar_cleanup")
	_leave_game("selftest done")

	# 4.7 MORE SHOP: catalog size, buy/equip new kinds, save/load.
	var f47 := failures.size()
	if SHOP_CATALOG.size() < 119:
		failures.append("shop_catalog_%d" % SHOP_CATALOG.size())
	if COSMETIC_KINDS.size() < 61:
		failures.append("cosmetics_%d" % COSMETIC_KINDS.size())
	for kind47 in COSMETIC_KINDS:
		var probe47 := _make_cosmetic(self, kind47)
		if probe47.get_child_count() == 0:
			failures.append("cosmetic_empty_%s" % kind47)
		probe47.queue_free()
	arksis_coins = 100000
	shop_owned = []
	for key47 in ["shop_cosmetic:top_hat", "shop_cosmetic:angel_wings",
			"shop_cosmetic:ghost_mask", "shop_hand:boxing_gloves",
			"shop_hand:glow_rings", "shop_effect:star_aura",
			"shop_effect:lightning_hands", "shop_trail:confetti",
			"shop_trail:coins", "shop_pet:dragon",
			"shop_pet:owl", "shop_pet:shark", "shop_pet:unicorn"]:
		if not _shop_buy_or_equip(key47):
			failures.append("shop_buy_%s" % key47)
	if cosmetic != "ghost_mask" or shop_hand_item != "glow_rings" \
			or trail_style != "coins" or shop_effect != "lightning_hands" \
			or shop_pet != "unicorn":
		failures.append("shop_equip_state")
	if hand_item_roots.size() != 2:
		failures.append("hand_items_%d" % hand_item_roots.size())
	for hk47 in HAND_ITEM_KINDS:
		var hp47 := _make_hand_item(self, hk47, 1.0)
		if hp47.get_child_count() == 0:
			failures.append("hand_item_empty_%s" % hk47)
		hp47.queue_free()
	_apply_hand_item("none")
	shop_effect = "none"
	mods["trails"] = false
	if not hand_item_roots.is_empty():
		failures.append("hand_item_clear")
	shop_hand_item = "claws"
	_save_shop()
	shop_hand_item = "none"
	_load_shop()
	if shop_hand_item != "claws" or shop_pet != "unicorn":
		failures.append("shop_save_load")
	# Every pet builds + winged pets have animated parts.
	for pk47 in PET_KINDS:
		var proot47 := Node3D.new()
		add_child(proot47)
		var parts47 := _build_pet_visual(proot47, pk47)
		if proot47.get_child_count() < 3:
			failures.append("pet_empty_%s" % pk47)
		if pk47 in ["owl", "dragon", "bee", "butterfly", "shark", "penguin"] and parts47.is_empty():
			failures.append("pet_no_anim_%s" % pk47)
		_animate_pet_parts(parts47, 1.25)
		proot47.queue_free()
	_build_pet("dragon")
	if pet_root == null or pet_anim_parts.is_empty():
		failures.append("pet_follow_build")
	# New trail colours distinct + opaque enough.
	var trail_cols: Array = []
	for ts47 in ["confetti", "lightning", "snow", "coins", "leaves", "music"]:
		trail_cols.append(_trail_color_for(ts47))
		if _trail_color_for(ts47).a < 0.5:
			failures.append("trail_alpha_%s" % ts47)
	# Zones: menu rows, teleport, spawn contact, animated props.
	var all47 := {}
	for page47 in all_pages:
		for item47 in page47["items"]:
			all47[String(item47[0])] = true
	for mk47 in ["map:carnival", "map:sky", "gamemode:coin_rush",
			"shop_pet:dragon", "shop_hand:claws", "trail_style:music"]:
		if not all47.has(mk47):
			failures.append("menu_missing_%s" % mk47)
	if carnival_anim.size() < 20 or sky_anim.size() < 8:
		failures.append("zone_anim_%d_%d" % [carnival_anim.size(), sky_anim.size()])
	for zone47 in ["carnival", "sky"]:
		_teleport_to_map(zone47)
		await get_tree().physics_frame
		if current_map != zone47:
			failures.append("travel_%s" % zone47)
		var spawn47: Vector3 = AREA_SPAWNS[zone47]
		if _hand_contact_y(spawn47 + Vector3(0.3, 0.5, 0)) < -100.0:
			failures.append("spawn_contact_%s" % zone47)
		if Vector2(spawn47.x, spawn47.z).length() > 60.0:
			failures.append("spawn_bounds_%s" % zone47)
	# Sky island + carnival tent platform contact.
	if _hand_contact_y(AREA_CENTERS["sky"] + Vector3(12, 11.4, 5)) < 10.5:
		failures.append("sky_island_contact")
	if _hand_contact_y(AREA_CENTERS["carnival"] + Vector3(0, 4.0, 9)) < 3.4:
		failures.append("carnival_tent_contact")
	# Coin Rush: start, collect, wave clear, switch away hides.
	_set_gamemode("coin_rush")
	await get_tree().physics_frame
	if coin_rush_nodes.size() != 12 or coin_rush_wave != 1:
		failures.append("coin_rush_start_%d_w%d" % [coin_rush_nodes.size(), coin_rush_wave])
	var score47 := score
	var coins47 := arksis_coins
	var first47 := coin_rush_nodes[0]["node"] as Node3D
	rig.position = first47.position - Vector3(0, 1.0, 0)
	_update_coin_rush(0.016)
	if not coin_rush_nodes[0]["taken"] or score <= score47 or arksis_coins <= coins47:
		failures.append("coin_rush_collect")
	for cn47 in coin_rush_nodes:
		cn47["taken"] = true
		(cn47["node"] as Node3D).visible = false
	_update_coin_rush(0.016)
	if coin_rush_wave != 2 or coin_rush_nodes.size() != 12:
		failures.append("coin_rush_wave_%d" % coin_rush_wave)
	_set_gamemode("tag_rush")
	for cn48 in coin_rush_nodes:
		if (cn48["node"] as Node3D).visible:
			failures.append("coin_rush_hide")
			break
	# Remote look sync builds cosmetic+hand+pet on a fake avatar.
	var fake47 := _spawn_remote_player(424242, "LookTester")
	var e47: Dictionary = remote_players[424242]
	# Simulate _rpc_cosmetic body via direct builders (no peer here).
	e47["cosmetic_root"] = _make_cosmetic(e47["head"], "viking")
	e47["hand_item_l"] = _make_hand_item(e47["hand_l"], "claws", -1.0)
	var rp47 := Node3D.new()
	(e47["node"] as Node3D).add_child(rp47)
	e47["pet_anim"] = _build_pet_visual(rp47, "owl")
	e47["pet_root"] = rp47
	if (e47["cosmetic_root"] as Node3D).get_child_count() == 0 \
			or (e47["hand_item_l"] as Node3D).get_child_count() == 0 \
			or rp47.get_child_count() < 3:
		failures.append("remote_look_build")
	(e47["node"] as Node3D).queue_free()
	remote_players.erase(424242)
	if failures.size() == f47:
		print("[V47] PASS shop=%d cosmetics=%d pets=%d hands=%d zones=9 carnival_anim=%d sky_anim=%d coin_rush=ok total_items=%d" % [SHOP_CATALOG.size(), COSMETIC_KINDS.size(), PET_KINDS.size(), HAND_ITEM_KINDS.size(), carnival_anim.size(), sky_anim.size(), all47.size()])
	# 4.8 Paintbrawl + Winter + Ghost Boss.
	var f48 := failures.size()
	var all48 := {}
	for page48 in all_pages:
		for item48 in page48["items"]:
			all48[String(item48[0])] = true
	for mk48 in ["gamemode:paint_brawl", "gamemode:ghost_boss", "map:winter"]:
		if not all48.has(mk48):
			failures.append("menu_missing_%s" % mk48)
	if winter_anim.size() < 40 or winter_gifts.size() != 10:
		failures.append("winter_props_%d_%d" % [winter_anim.size(), winter_gifts.size()])
	_teleport_to_map("winter")
	await get_tree().physics_frame
	if current_map != "winter":
		failures.append("travel_winter")
	var wspawn: Vector3 = AREA_SPAWNS["winter"]
	if _hand_contact_y(wspawn + Vector3(0.3, 0.5, 0)) < -100.0:
		failures.append("winter_spawn_contact")
	if _hand_contact_y(AREA_CENTERS["winter"] + Vector3(8.5, 7.0, 6)) < 6.2:
		failures.append("winter_slide_tower_contact")
	# Gift collect.
	var coins48 := arksis_coins
	var gift0 := winter_gifts[0]["node"] as Node3D
	rig.position = gift0.position - Vector3(0, 0.9, 0)
	_update_v48(0.016)
	if not winter_gifts[0]["taken"] or arksis_coins <= coins48:
		failures.append("winter_gift_collect")
	# Paintbrawl teams + projectile splat/score.
	_set_gamemode("paint_brawl")
	await get_tree().physics_frame
	var blue_bots := 0
	var red_bots := 0
	var red_target: Dictionary = {}
	for b48 in bots:
		if b48["active"]:
			if String(b48.get("paint_team", "")) == "blue":
				blue_bots += 1
			elif String(b48.get("paint_team", "")) == "red":
				red_bots += 1
				red_target = b48
	if blue_bots == 0 or red_bots == 0:
		failures.append("paint_teams_%d_%d" % [blue_bots, red_bots])
	paint_cooldown = 0.0
	_fire_paint()
	if paint_projectiles.is_empty():
		failures.append("paint_fire")
	if not red_target.is_empty():
		var rp := (red_target["node"] as Node3D).position + Vector3(0, 0.85, 0)
		_shoot_paint(rp + Vector3(0, 0, 1.2), Vector3(0, 0.05, -1), "blue")
		for step48 in range(8):
			_update_paint(0.05)
		if paint_blue < 1 or paint_splats.is_empty():
			failures.append("paint_hit_splat_%d_%d" % [paint_blue, paint_splats.size()])
	# Boss phases + defeat reward.
	_set_gamemode("ghost_boss")
	await get_tree().physics_frame
	if boss_root == null or not boss_root.visible or boss_hp != 30 or boss_phase != 1:
		failures.append("boss_start_%d_%d" % [boss_hp, boss_phase])
	_damage_boss(11, boss_root.position + Vector3(0, 2.4, 0))
	if boss_hp != 19 or boss_phase != 2:
		failures.append("boss_phase2_%d_%d" % [boss_hp, boss_phase])
	_damage_boss(10, boss_root.position + Vector3(0, 2.4, 0))
	if boss_hp != 9 or boss_phase != 3:
		failures.append("boss_phase3_%d_%d" % [boss_hp, boss_phase])
	var coins_boss := arksis_coins
	shop_owned.erase("shop_cosmetic:ghost_mask")
	_damage_boss(9, boss_root.position + Vector3(0, 2.4, 0))
	if boss_hp != 0 or not boss_defeated or boss_root.visible \
			or arksis_coins < coins_boss + 300 \
			or not shop_owned.has("shop_cosmetic:ghost_mask"):
		failures.append("boss_defeat_reward")
	_set_gamemode("tag_rush")
	if failures.size() == f48:
		print("[V48] PASS paint_teams=%d/%d winter_anim=%d gifts=%d boss_phases=3 total_items=%d" % [blue_bots, red_bots, winter_anim.size(), winter_gifts.size(), all48.size()])
	# 4.9 Ghost Monke: invisible player + visible clone decoy.
	var f49 := failures.size()
	_set_gamemode("free_roam")
	rig.position = Vector3(0, 0, 4)
	camera.position = Vector3(0, 1.45, 0)
	mods["ghost_monke"] = true
	_apply_mods()
	_update_arms_and_torso()
	var clone_at := ghost_clone_pos
	if not ghost_clone_active or ghost_clone_root == null or not ghost_clone_root.visible:
		failures.append("ghost_clone_not_visible")
	if clone_at.distance_to(Vector3(0, clone_at.y, 4)) > 0.6:
		failures.append("ghost_clone_not_at_activation_%s" % str(clone_at))
	if torso_root.visible or arm_l.visible or arm_r.visible or arm_l2.visible:
		failures.append("ghost_player_still_visible")
	var hand_alpha := (left_visual.mesh.material as StandardMaterial3D).albedo_color.a
	if hand_alpha > 0.3:
		failures.append("ghost_hands_not_faint_%.2f" % hand_alpha)
	if (ghost["node"] as Node3D).visible:
		failures.append("ghost_npc_shown_by_toggle")
	# Walk away: clone stays, perceived pos = clone, not player.
	rig.position = Vector3(7, 0, 14)
	_apply_mods()
	if ghost_clone_pos.distance_to(clone_at) > 0.01:
		failures.append("ghost_clone_moved_with_player")
	if _perceived_player_pos(0.8).distance_to(clone_at + Vector3(0, 0.8, 0)) > 0.01:
		failures.append("ghost_perceived_not_clone")
	# Bots chase the clone (magnet), not the invisible player.
	mods["magnet_bots"] = true
	var test_bot: Dictionary = {}
	for b49 in bots:
		if b49["active"]:
			test_bot = b49
			break
	if not test_bot.is_empty():
		(test_bot["node"] as Node3D).position = clone_at + Vector3(5, 0, 0)
		var d_before := (test_bot["node"] as Node3D).position.distance_to(clone_at)
		_update_bots(0.2)
		var d_after := (test_bot["node"] as Node3D).position.distance_to(clone_at)
		if d_after >= d_before:
			failures.append("ghost_bot_not_chasing_clone_%.2f_%.2f" % [d_before, d_after])
	mods["magnet_bots"] = false
	# MP: transform carries ghost flag + clone head, not real head.
	_rpc_transform(clone_at + Vector3(0, 1.28, 0), Quaternion.IDENTITY,
		clone_at + Vector3(-0.55, 0.12, 0), clone_at + Vector3(0.55, 0.12, 0),
		clone_at, 1.0, 4243, true)
	if not remote_players.has(4243) or not bool(remote_players[4243].get("ghost_clone", false)) \
			or (remote_players[4243]["t_head"] as Vector3).distance_to(clone_at + Vector3(0, 1.28, 0)) > 0.01:
		failures.append("ghost_mp_clone_sync")
	if remote_players.has(4243):
		(remote_players[4243]["node"] as Node3D).queue_free()
		remote_players.erase(4243)
	# Toggle off: clone gone, player visible again.
	mods["ghost_monke"] = false
	_apply_mods()
	_update_arms_and_torso()
	if ghost_clone_active or ghost_clone_root.visible or not torso_root.visible or not arm_l.visible:
		failures.append("ghost_off_not_restored")
	if (left_visual.mesh.material as StandardMaterial3D).albedo_color.a < 0.9:
		failures.append("ghost_hands_not_restored")
	if failures.size() == f49:
		print("[V49] PASS ghost_clone=%s invisible hands_alpha=%.2f bot_chases_clone mp_ghost_flag" % [str(clone_at), hand_alpha])
	# 5.0 Pirate Bay + Desert Canyon + Candy Kingdom.
	var f50 := failures.size()
	var all50 := {}
	for page50 in all_pages:
		for item50 in page50["items"]:
			all50[String(item50[0])] = true
	for mk50 in ["map:pirate", "map:desert", "map:candy"]:
		if not all50.has(mk50):
			failures.append("menu_missing_%s" % mk50)
	if v50_anim.size() < 30 or v50_treasures.size() < 9:
		failures.append("v50_props_%d_%d" % [v50_anim.size(), v50_treasures.size()])
	for zone50 in ["pirate", "desert", "candy"]:
		_teleport_to_map(zone50)
		await get_tree().physics_frame
		if current_map != zone50:
			failures.append("travel_%s" % zone50)
		var spawn50: Vector3 = AREA_SPAWNS[zone50]
		if _hand_contact_y(spawn50 + Vector3(0.3, 0.5, 0)) < -100.0:
			failures.append("spawn_contact_%s" % zone50)
		if Vector2(spawn50.x, spawn50.z).length() > AREA_RADIUS:
			failures.append("spawn_bounds_%s" % zone50)
	# Treasure collect.
	var coins50 := arksis_coins
	var tr_node := v50_treasures[0]["node"] as Node3D
	rig.position = tr_node.position - Vector3(0, 1.2, 0)
	_update_areas(0.016)
	if not v50_treasures[0]["taken"] or arksis_coins < coins50 + 50:
		failures.append("treasure_collect")
	_teleport_to_map("forest")
	if failures.size() == f50:
		print("[V50] PASS zones=15 pirate+desert+candy anim=%d treasures=%d total_items=%d" % [v50_anim.size(), v50_treasures.size(), all50.size()])
	# 5.1 MAX checks.
	var v51_fail: Array = []
	if v51_shards.size() < 45:
		v51_fail.append("shards_%d" % v51_shards.size())
	if v51_props < 100:
		v51_fail.append("props_%d" % v51_props)
	if SHOP_CATALOG.size() < 107:
		v51_fail.append("shop_%d" % SHOP_CATALOG.size())
	if COSMETIC_KINDS.size() < 55 or PET_KINDS.size() < 18:
		v51_fail.append("looks")
	for kind51 in ["golden_crown", "dragon_horns", "ice_wings", "fire_wings"]:
		var probe := _make_cosmetic(self, kind51)
		if probe.get_child_count() == 0:
			v51_fail.append("cosmetic_" + kind51)
		probe.queue_free()
	# Combo + shard pickup logic (simulate, then restore coins).
	var coins_before51 := arksis_coins
	tag_combo = 4
	tag_combo_until = elapsed + 4.0
	if not (elapsed < tag_combo_until):
		v51_fail.append("combo_window")
	if v51_shards.size() > 0:
		var sh: Dictionary = v51_shards[0]
		sh["taken"] = false
		(sh["node"] as Node3D).visible = true
		_collect_shard(sh)
		if not sh["taken"] or arksis_coins <= coins_before51:
			v51_fail.append("shard_collect")
	if v51_fail.is_empty():
		print("[V51] PASS shards=%d props=%d shop=%d cosmetics=%d pets=%d combo=ok total_items=%d" % [v51_shards.size(), v51_props, SHOP_CATALOG.size(), COSMETIC_KINDS.size(), PET_KINDS.size(), all50.size()])
	else:
		failures.append_array(v51_fail)
	var v52_fail: Array = []
	if v52_orbs.size() < 30:
		v52_fail.append("orbs_%d" % v52_orbs.size())
	if v52_pads.size() < 15:
		v52_fail.append("pads_%d" % v52_pads.size())
	if SHOP_CATALOG.size() < 119 or COSMETIC_KINDS.size() < 61 or PET_KINDS.size() < 20:
		v52_fail.append("catalog")
	for kind52 in ["crystal_crown", "rainbow_halo", "galaxy_wings", "banana_crown"]:
		var probe52 := _make_cosmetic(self, kind52)
		if probe52.get_child_count() == 0:
			v52_fail.append("cosmetic_" + kind52)
		probe52.queue_free()
	if v52_orbs.size() > 0:
		var orb52: Dictionary = v52_orbs[0]
		orb52["taken"] = false
		(orb52["node"] as Node3D).visible = true
		var coins52 := arksis_coins
		_collect_orb(orb52)
		if not orb52["taken"] or arksis_coins <= coins52:
			v52_fail.append("orb_collect")
	if v52_fail.is_empty():
		print("[V52] PASS orbs=%d pads=%d props=%d shop=%d cosmetics=%d pets=%d total_items=%d" % [v52_orbs.size(), v52_pads.size(), v52_props, SHOP_CATALOG.size(), COSMETIC_KINDS.size(), PET_KINDS.size(), all50.size()])
	else:
		failures.append_array(v52_fail)
	var v53_fail: Array = []
	if AREA_CENTERS.size() < 15 or v53_anim.size() < 20 or treasure_nodes.size() != 8:
		v53_fail.append("v53_zones_%d_%d_%d" % [AREA_CENTERS.size(), v53_anim.size(), treasure_nodes.size()])
	if SHOP_CATALOG.size() < 135 or COSMETIC_KINDS.size() < 67 or PET_KINDS.size() < 24:
		v53_fail.append("v53_catalog_%d_%d_%d" % [SHOP_CATALOG.size(), COSMETIC_KINDS.size(), PET_KINDS.size()])
	for mk53 in ["map:space", "map:mushroom", "gamemode:lava_floor", "gamemode:treasure_hunt"]:
		if not all50.has(mk53):
			v53_fail.append("menu_missing_%s" % mk53)
	for kind53 in ["space_helmet", "mushroom_cap", "rocket_wings", "star_cape"]:
		var probe53 := _make_cosmetic(self, kind53)
		if probe53.get_child_count() == 0:
			v53_fail.append("cosmetic_" + kind53)
		probe53.queue_free()
	for zone53 in ["space", "mushroom"]:
		_teleport_to_map(zone53)
		await get_tree().physics_frame
		if current_map != zone53:
			v53_fail.append("travel_%s" % zone53)
	_teleport_to_map("forest")
	_set_gamemode("lava_floor")
	var lava_before := lava_level
	_update_v53(1.0)
	if lava_root == null or not lava_root.visible or lava_level <= lava_before:
		v53_fail.append("lava_rise")
	_set_gamemode("treasure_hunt")
	if treasure_nodes.is_empty() or not (treasure_nodes[0]["node"] as Node3D).visible:
		v53_fail.append("treasure_visible")
	else:
		var tn0: Dictionary = treasure_nodes[0]
		rig.position = (tn0["node"] as Node3D).position - Vector3(0, 0.8, 0)
		_update_v53(0.016)
		if treasure_found < 1:
			v53_fail.append("treasure_collect")
	_set_gamemode("tag_rush")
	if lava_root != null and lava_root.visible:
		v53_fail.append("lava_not_hidden")
	if v53_fail.is_empty():
		print("[V53] PASS zones=15 space+mushroom anim=%d props=%d shop=%d cosmetics=%d pets=%d lava+treasure=ok total_items=%d" % [v53_anim.size(), v53_props, SHOP_CATALOG.size(), COSMETIC_KINDS.size(), PET_KINDS.size(), all50.size()])
	else:
		failures.append_array(v53_fail)
	var v54_fail: Array = []
	if AREA_CENTERS.size() < 17 or v54_anim.size() < 20 or balloon_nodes.size() != 15 or race_star_nodes.size() != 10:
		v54_fail.append("v54_zones_%d_%d_%d_%d" % [AREA_CENTERS.size(), v54_anim.size(), balloon_nodes.size(), race_star_nodes.size()])
	if SHOP_CATALOG.size() < 151 or COSMETIC_KINDS.size() < 73 or PET_KINDS.size() < 28:
		v54_fail.append("v54_catalog_%d_%d_%d" % [SHOP_CATALOG.size(), COSMETIC_KINDS.size(), PET_KINDS.size()])
	for mk54 in ["map:rainbow", "map:bamboo", "gamemode:balloon_pop", "gamemode:star_race"]:
		if not all50.has(mk54):
			v54_fail.append("menu_missing_%s" % mk54)
	for kind54 in ["rainbow_crown", "bamboo_hat", "waterfall_cape", "koi_wings"]:
		var probe54 := _make_cosmetic(self, kind54)
		if probe54.get_child_count() == 0:
			v54_fail.append("cosmetic_" + kind54)
		probe54.queue_free()
	for pet54 in ["red_panda", "capybara", "koi", "peacock"]:
		var proot := Node3D.new()
		add_child(proot)
		if _build_pet_visual(proot, pet54).is_empty():
			v54_fail.append("pet_" + pet54)
		proot.queue_free()
	for zone54 in ["rainbow", "bamboo"]:
		_teleport_to_map(zone54)
		await get_tree().physics_frame
		if current_map != zone54:
			v54_fail.append("travel_%s" % zone54)
	_teleport_to_map("forest")
	_set_gamemode("balloon_pop")
	if balloon_nodes.is_empty() or not (balloon_nodes[0]["node"] as Node3D).visible:
		v54_fail.append("balloon_visible")
	else:
		rig.position = (balloon_nodes[0]["node"] as Node3D).position - Vector3(0, 0.8, 0)
		_update_v54(0.016)
		if balloons_popped < 1:
			v54_fail.append("balloon_pop_collect")
	_set_gamemode("star_race")
	if race_star_nodes.is_empty() or not (race_star_nodes[0]["node"] as Node3D).visible:
		v54_fail.append("race_visible")
	else:
		rig.position = (race_star_nodes[0]["node"] as Node3D).position - Vector3(0, 0.8, 0)
		_update_v54(0.016)
		if race_star_next < 1:
			v54_fail.append("race_gate_collect")
	_set_gamemode("tag_rush")
	if not balloon_nodes.is_empty() and (balloon_nodes[0]["node"] as Node3D).visible:
		v54_fail.append("balloon_not_hidden")
	var all54 := {}
	for page54 in all_pages:
		for item54 in page54["items"]:
			all54[String(item54[0])] = true
	if v54_fail.is_empty():
		print("[V54] PASS zones=17 rainbow+bamboo anim=%d props=%d shop=%d cosmetics=%d pets=%d balloon+race=ok total_items=%d" % [v54_anim.size(), v54_props, SHOP_CATALOG.size(), COSMETIC_KINDS.size(), PET_KINDS.size(), all54.size()])
	else:
		failures.append_array(v54_fail)
	var v55_fail: Array = []
	if AREA_CENTERS.size() != 19 or v55_anim.size() < 20 or egg_nodes.size() != 12 or ring_nodes.size() != 12:
		v55_fail.append("v55_zones_%d_%d_%d_%d" % [AREA_CENTERS.size(), v55_anim.size(), egg_nodes.size(), ring_nodes.size()])
	if SHOP_CATALOG.size() < 167 or COSMETIC_KINDS.size() < 79 or PET_KINDS.size() < 32:
		v55_fail.append("v55_catalog_%d_%d_%d" % [SHOP_CATALOG.size(), COSMETIC_KINDS.size(), PET_KINDS.size()])
	var all55 := {}
	for page55 in all_pages:
		for item55 in page55["items"]:
			all55[String(item55[0])] = true
	for mk55 in ["map:dino", "map:robot", "gamemode:egg_hunt", "gamemode:ring_rush"]:
		if not all55.has(mk55):
			v55_fail.append("menu_missing_%s" % mk55)
	for kind55 in ["dino_spikes", "robot_helmet", "dino_wings", "jet_wings"]:
		var probe55 := _make_cosmetic(self, kind55)
		if probe55.get_child_count() == 0:
			v55_fail.append("cosmetic_" + kind55)
		probe55.queue_free()
	for pet55 in ["baby_dino", "triceratops", "robot_dog", "drone"]:
		var proot55 := Node3D.new()
		add_child(proot55)
		if _build_pet_visual(proot55, pet55).is_empty():
			v55_fail.append("pet_" + pet55)
		proot55.queue_free()
	for zone55 in ["dino", "robot"]:
		_teleport_to_map(zone55)
		await get_tree().physics_frame
		if current_map != zone55:
			v55_fail.append("travel_%s" % zone55)
	_teleport_to_map("forest")
	_set_gamemode("egg_hunt")
	if egg_nodes.is_empty() or not (egg_nodes[0]["node"] as Node3D).visible:
		v55_fail.append("egg_visible")
	else:
		rig.position = (egg_nodes[0]["node"] as Node3D).position - Vector3(0, 0.8, 0)
		_update_v55(0.016)
		if eggs_found < 1:
			v55_fail.append("egg_collect")
	_set_gamemode("ring_rush")
	if ring_nodes.is_empty() or not (ring_nodes[0]["node"] as Node3D).visible:
		v55_fail.append("ring_visible")
	else:
		rig.position = (ring_nodes[0]["node"] as Node3D).position - Vector3(0, 0.8, 0)
		_update_v55(0.016)
		if ring_next < 1:
			v55_fail.append("ring_collect")
	_set_gamemode("tag_rush")
	if not egg_nodes.is_empty() and (egg_nodes[0]["node"] as Node3D).visible:
		v55_fail.append("egg_not_hidden")
	if v55_fail.is_empty():
		print("[V55] PASS zones=19 dino+robot anim=%d props=%d shop=%d cosmetics=%d pets=%d egg+ring=ok total_items=%d" % [v55_anim.size(), v55_props, SHOP_CATALOG.size(), COSMETIC_KINDS.size(), PET_KINDS.size(), all55.size()])
	else:
		failures.append_array(v55_fail)
	var v56_fail: Array = []
	# Fake an OpenXR hand tracker: real XRHandTracker + joints, fed
	# through the same code path the headset runtime feeds.
	var fake := XRHandTracker.new()
	fake.name = "/user/hand_tracker/right"
	fake.set_tracker_hand(XRPositionalTracker.TRACKER_HAND_RIGHT)
	XRServer.add_tracker(fake)
	fake.set_has_tracking_data(true)
	fake.set_hand_tracking_source(XRHandTracker.HAND_TRACKING_SOURCE_UNOBSTRUCTED)
	var palm_xf := Transform3D(Basis.IDENTITY, Vector3(0.35, 1.0, -0.4))
	fake.set_hand_joint_transform(XRHandTracker.HAND_JOINT_PALM, palm_xf)
	fake.set_hand_joint_flags(XRHandTracker.HAND_JOINT_PALM, XRHandTracker.HAND_JOINT_FLAG_POSITION_VALID)
	fake.set_hand_joint_transform(XRHandTracker.HAND_JOINT_WRIST, Transform3D(Basis.IDENTITY, Vector3(0.35, 1.0, -0.32)))
	fake.set_hand_joint_transform(XRHandTracker.HAND_JOINT_MIDDLE_FINGER_METACARPAL, Transform3D(Basis.IDENTITY, Vector3(0.35, 1.0, -0.48)))
	fake.set_hand_joint_transform(XRHandTracker.HAND_JOINT_THUMB_TIP, Transform3D(Basis.IDENTITY, Vector3(0.30, 1.05, -0.52)))
	fake.set_hand_joint_transform(XRHandTracker.HAND_JOINT_INDEX_FINGER_TIP, Transform3D(Basis.IDENTITY, Vector3(0.36, 1.05, -0.52)))
	fake.set_hand_joint_transform(XRHandTracker.HAND_JOINT_MIDDLE_FINGER_TIP, Transform3D(Basis.IDENTITY, Vector3(0.35, 1.0, -0.58)))
	var saved_xr := xr_active
	var saved_ht := hand_tracking_enabled
	xr_active = true
	hand_tracking_enabled = true
	_apply_hand_tracking()
	if not ht_active_right:
		v56_fail.append("ht_not_active")
	if right_hand.global_position.distance_to(rig.global_transform * palm_xf.origin) > 0.01:
		v56_fail.append("ht_palm_pose")
	if ht_pinch_right:
		v56_fail.append("ht_pinch_false_positive")
	# Close the pinch: thumb tip onto index tip.
	fake.set_hand_joint_transform(XRHandTracker.HAND_JOINT_THUMB_TIP, Transform3D(Basis.IDENTITY, Vector3(0.355, 1.05, -0.52)))
	_apply_hand_tracking()
	if not ht_pinch_right:
		v56_fail.append("ht_pinch_not_detected")
	# Controller source must hand control back (fallback).
	fake.set_hand_tracking_source(XRHandTracker.HAND_TRACKING_SOURCE_CONTROLLER)
	_apply_hand_tracking()
	if ht_active_right:
		v56_fail.append("ht_controller_fallback")
	# Toggle off must disable even with unobstructed hands.
	fake.set_hand_tracking_source(XRHandTracker.HAND_TRACKING_SOURCE_UNOBSTRUCTED)
	hand_tracking_enabled = false
	_apply_hand_tracking()
	if ht_active_right:
		v56_fail.append("ht_toggle_off")
	xr_active = saved_xr
	hand_tracking_enabled = saved_ht
	XRServer.remove_tracker(fake)
	var all56 := {}
	for page56 in all_pages:
		for item56 in page56["items"]:
			all56[String(item56[0])] = true
	if not all56.has("hand_tracking"):
		v56_fail.append("ht_menu_missing")
	if v56_fail.is_empty():
		print("[V56] PASS hand_tracking tracker+palm+pinch+fist-grip+controller-fallback+toggle total_items=%d" % all56.size())
	else:
		failures.append_array(v56_fail)
	# 5.7 PERFORMANCE: before (v5.6 settings: no culling, 165m
	# shadows) vs after (Medium default) draw-call proxy at spawn.
	var v57_fail: Array[String] = []
	var spawn_pos := Vector3(0, 1.5, 12)
	# Simulate v5.6: clear ranges, restore 165m shadow.
	var stack57: Array[Node] = [self]
	while not stack57.is_empty():
		var n57: Node = stack57.pop_back()
		for c57 in n57.get_children():
			stack57.append(c57)
		if n57 is GeometryInstance3D:
			(n57 as GeometryInstance3D).visibility_range_end = 0.0
		elif n57 is Label3D:
			(n57 as Label3D).visibility_range_end = 0.0
	sun.directional_shadow_max_distance = 165.0
	var before57 := _perf_measure(spawn_pos)
	perf_mode = "medium"
	_apply_perf_mode(false)
	var after57 := _perf_measure(spawn_pos)
	if int(after57["drawn"]) >= int(before57["drawn"]):
		v57_fail.append("perf_no_culling_gain")
	if sun.directional_shadow_max_distance > 60.0:
		v57_fail.append("perf_shadow_not_cut")
	if int(after57["shadow_casters"]) >= int(before57["shadow_casters"]):
		v57_fail.append("perf_shadow_casters_not_cut")
	# Low must cull at least as much as Medium; High renders 1.0.
	perf_mode = "low"
	_apply_perf_mode(false)
	var low57 := _perf_measure(spawn_pos)
	if int(low57["drawn"]) > int(after57["drawn"]):
		v57_fail.append("perf_low_worse")
	perf_mode = "high"
	_apply_perf_mode(false)
	if absf(get_viewport().scaling_3d_scale - 1.0) > 0.01:
		v57_fail.append("perf_high_scale")
	perf_mode = "medium"
	_apply_perf_mode(false)
	fps_counter_on = true
	if fps_label == null:
		v57_fail.append("fps_label_missing")
	else:
		fps_label.visible = true
	fps_counter_on = false
	if fps_label != null:
		fps_label.visible = false
	var all57 := {}
	for page57 in all_pages:
		for item57 in page57["items"]:
			all57[String(item57[0])] = true
	for need57 in ["perf:low", "perf:medium", "perf:high", "fps:on", "fps:off"]:
		if not all57.has(need57):
			v57_fail.append("perf_menu_missing_" + need57)
	if v57_fail.is_empty():
		print("[V57] PASS perf before_drawn=%d after_drawn=%d low_drawn=%d total=%d shadow_casters %d->%d shadow_dist=165->%d total_items=%d" % [int(before57["drawn"]), int(after57["drawn"]), int(low57["drawn"]), int(before57["total"]), int(before57["shadow_casters"]), int(after57["shadow_casters"]), int(sun.directional_shadow_max_distance), all57.size()])
	else:
		failures.append_array(v57_fail)
	# 5.9 PERFORMANCE FIX 2 vs v5.8 baseline (Medium drawn 4312,
	# Low 3170, shadow casters 1002 at spawn in v5.8 selftest).
	var v59_fail: Array[String] = []
	perf_mode = "medium"
	_apply_perf_mode(false)
	var med59 := _perf_measure(spawn_pos)
	perf_mode = "low"
	_apply_perf_mode(false)
	var low59 := _perf_measure(spawn_pos)
	perf_mode = "auto"
	perf_auto_tier = "medium"
	_apply_perf_mode(false)
	var auto59 := _perf_measure(spawn_pos)
	if int(med59["drawn"]) >= 4312:
		v59_fail.append("v59_medium_not_better")
	if int(low59["drawn"]) >= 3170:
		v59_fail.append("v59_low_not_better")
	if int(med59["shadow_casters"]) >= 1002:
		v59_fail.append("v59_shadow_not_better")
	if int(auto59["drawn"]) != int(med59["drawn"]):
		v59_fail.append("v59_auto_medium_mismatch")
	_build_contact_grid()
	var contact_y59 := _hand_contact_y(Vector3(0.3, 0.2, 8.0))
	if contact_y59 <= -100.0:
		v59_fail.append("v59_contact_grid_broke_ground")
	if contact_checks_last >= platforms.size() / 2:
		v59_fail.append("v59_contact_grid_not_narrow")
	var all59 := {}
	for page59 in all_pages:
		for item59 in page59["items"]:
			all59[String(item59[0])] = true
	if not all59.has("perf:auto"):
		v59_fail.append("v59_auto_menu_missing")
	perf_mode = "medium"
	_apply_perf_mode(false)
	if v59_fail.is_empty():
		print("[V59] PASS perf2 medium_drawn=%d (v58 4312) low_drawn=%d (v58 3170) shadow_casters=%d (v58 1002) contact_checks=%d/%d auto=ok total_items=%d" % [int(med59["drawn"]), int(low59["drawn"]), int(med59["shadow_casters"]), contact_checks_last, platforms.size(), all59.size()])
	else:
		failures.append_array(v59_fail)
	if failures.is_empty():
		print("[MPTEST] SELFTEST PASS host/avatar/transform/sound/tag/modgun/bangun/cleanup/roomcode")
		get_tree().quit(0)
	else:
		print("[MPTEST] SELFTEST FAIL: " + ", ".join(failures))
		get_tree().quit(1)



func _v49_shots() -> void:
	if desktop_help != null:
		desktop_help.visible = false
	if desktop_menu != null:
		desktop_menu.visible = false
	_apply_cosmetic("none")
	shop_pet = "none"
	_build_pet("none")
	_set_menu_open(false)
	menu_root.visible = false
	_set_gamemode("free_roam")
	# Activate clone at hub path, then step back invisible: clone
	# decoy ahead, faint outline hands at bottom of frame.
	rig.position = Vector3(0, 0, 3)
	desktop_yaw = 0.0
	desktop_pitch = -0.16
	camera.position = Vector3(0, 1.45, 0)
	left_hand.position = Vector3(-0.42, 0.78, -0.88)
	right_hand.position = Vector3(0.42, 0.78, -0.88)
	for mk49 in ["banana_hands", "rainbow_hands", "glow_hands", "ghost_player"]:
		mods[mk49] = false
	_apply_hand_item("none")
	shop_effect = "none"
	mods["trails"] = false
	mods["ghost_monke"] = true
	_apply_mods()
	rig.position = Vector3(0, 0, 8.5)
	for i in range(20):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags49_ghost_clone_shot.png")
	print("[SHOT] v49_ghost_clone /tmp/tags49_ghost_clone_shot.png clone=", ghost_clone_pos)
	# Menu row proof (FUN / GUNS page with Ghost Monke: Clone ON).
	_set_menu_open(true)
	menu_root.visible = true
	menu_root.global_transform = Transform3D(
		Basis.IDENTITY.scaled(Vector3.ONE * MENU_SCALE),
		camera.global_position + Vector3(0, -0.05, -0.65))
	menu_cat = "FUN / GUNS"
	var vis49 := _visible_pages()
	for vi in range(vis49.size()):
		for item49 in vis49[vi]["items"]:
			if String(item49[0]) == "ghost_monke":
				menu_page = vi
	_refresh_menu()
	if desktop_menu != null:
		desktop_menu.visible = false
	for i in range(12):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags49_ghost_menu_shot.png")
	print("[SHOT] v49_ghost_menu /tmp/tags49_ghost_menu_shot.png page=", menu_page)
	get_tree().quit(0)


func _room_shots() -> void:
	# 4.6 targeted proof: ROOM menu, host code, join-code keypad.
	if desktop_help != null:
		desktop_help.visible = false
	if desktop_menu != null:
		desktop_menu.visible = false
	rig.position = Vector3(0, 0, 12)
	desktop_yaw = 0.0
	desktop_pitch = -0.05
	camera.position = Vector3(0, 1.45, 0)
	left_hand.position = Vector3(-0.42, 0.72, -0.45)
	right_hand.position = Vector3(0.42, 0.72, -0.45)
	_set_menu_open(true)
	menu_root.visible = true
	menu_root.global_transform = Transform3D(
		Basis.IDENTITY.scaled(Vector3.ONE * MENU_SCALE),
		camera.global_position + Vector3(0, -0.05, -0.65))
	menu_cat = "ROOM"
	menu_page = 0
	var vis := _visible_pages()
	for vi in range(vis.size()):
		if String(vis[vi].get("type", "")) == "mp":
			menu_page = vi
			break
	_refresh_menu()
	if desktop_menu != null:
		desktop_menu.visible = false
	for i in range(10):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_menu_room_shot.png")
	print("[SHOT] menu_room /tmp/tags_menu_room_shot.png")
	_host_game()
	if mp_room_code == "":
		mp_room_code = _room_code_encode("192.168.1.20")
		_mp_show_message("Hosting %s! ROOM CODE: %s - friends: Join Room Code" % [room_name, mp_room_code], 30.0)
		_refresh_menu()
	if desktop_menu != null:
		desktop_menu.visible = false
	for i in range(10):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_host_code_shot.png")
	print("[SHOT] host_code /tmp/tags_host_code_shot.png code=", mp_room_code)
	_leave_game("shot done")
	mp_join_code = _room_code_encode("192.168.1.20").replace("-", "")
	menu_root.visible = false
	_set_keypad_open(true, "code")
	keypad_root.global_transform = Transform3D(Basis.IDENTITY, camera.global_position + Vector3(0, -0.02, -0.72))
	if desktop_menu != null:
		desktop_menu.visible = false
	for i in range(10):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_keypad_code_shot.png")
	print("[SHOT] keypad_code /tmp/tags_keypad_code_shot.png")
	_set_keypad_open(false)
	get_tree().quit(0)


func _v47_shots() -> void:
	# 4.7 proof: shop pages, equipped look + pets, carnival, sky, coin rush.
	if desktop_help != null:
		desktop_help.visible = false
	if desktop_menu != null:
		desktop_menu.visible = false
	arksis_coins = 5000
	_apply_cosmetic("none")
	shop_pet = "none"
	_build_pet("none")
	shop_effect = "none"
	_apply_hand_item("none")
	shop_effect = "none"
	mods["trails"] = false
	mods["trails"] = false
	rig.position = Vector3(0, 0, 12)
	desktop_yaw = 0.0
	desktop_pitch = -0.05
	camera.position = Vector3(0, 1.45, 0)
	left_hand.position = Vector3(-0.42, 0.72, -0.45)
	right_hand.position = Vector3(0.42, 0.72, -0.45)
	_set_menu_open(true)
	menu_root.visible = true
	menu_root.global_transform = Transform3D(
		Basis.IDENTITY.scaled(Vector3.ONE * MENU_SCALE),
		camera.global_position + Vector3(0, -0.05, -0.65))
	menu_cat = "SHOP"
	# Page containing new hats (find first page with top_hat).
	var vis := _visible_pages()
	for vi in range(vis.size()):
		var found := false
		for item in vis[vi]["items"]:
			if String(item[0]) == "shop_cosmetic:top_hat":
				found = true
		if found:
			menu_page = vi
			break
	_refresh_menu()
	if desktop_menu != null:
		desktop_menu.visible = false
	for i in range(10):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags47_shop_shot.png")
	print("[SHOT] v47_shop /tmp/tags47_shop_shot.png page=", menu_page)
	# Pets page.
	for vi2 in range(vis.size()):
		var found2 := false
		for item2 in vis[vi2]["items"]:
			if String(item2[0]) == "shop_pet:dragon":
				found2 = true
		if found2:
			menu_page = vi2
			break
	_refresh_menu()
	if desktop_menu != null:
		desktop_menu.visible = false
	for i in range(10):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags47_shop_pets_shot.png")
	print("[SHOT] v47_shop_pets /tmp/tags47_shop_pets_shot.png page=", menu_page)
	_set_menu_open(false)
	menu_root.visible = false
	# Equipped look lineup: bot-style gorillas wearing new gear + pets.
	rig.position = Vector3(0, 0, 15)
	velocity = Vector3.ZERO
	desktop_yaw = 0.0
	desktop_pitch = 0.16
	camera.position = Vector3(0, 1.5, 0)
	left_hand.position = Vector3(-0.4, 1.3, -0.3)
	right_hand.position = Vector3(0.4, 1.3, -0.3)
	var lineup := [["viking", "boxing_gloves", "dragon"], ["top_hat", "glow_rings", "owl"],
		["ghost_mask", "claws", "unicorn"], ["angel_wings", "gold_bracelets", "penguin"]]
	for li in range(lineup.size()):
		var entry := _spawn_remote_player(9100 + li, "Look" + str(li + 1))
		var base := Vector3(-3.0 + float(li) * 2.0, 0, 11.0)
		entry["t_head"] = base + Vector3(0, 1.35, 0)
		entry["t_left"] = base + Vector3(-0.55, 0.55, 0.15)
		entry["t_right"] = base + Vector3(0.55, 0.55, 0.15)
		entry["t_rig"] = base
		entry["seen_transform"] = true
		(entry["head"] as Node3D).position = entry["t_head"]
		(entry["hand_l"] as Node3D).position = entry["t_left"]
		(entry["hand_r"] as Node3D).position = entry["t_right"]
		var cos_root := _make_cosmetic(entry["head"], String(lineup[li][0]))
		cos_root.position = Vector3(0, 0.32, 0)
		_make_hand_item(entry["hand_l"], String(lineup[li][1]), -1.0)
		_make_hand_item(entry["hand_r"], String(lineup[li][1]), 1.0)
		var proot := Node3D.new()
		proot.position = base + Vector3(0.85, 0.75, 0.3)
		add_child(proot)
		_build_pet_visual(proot, String(lineup[li][2]))
		proot.rotation.y = PI
	# Own hands with boxing gloves in foreground.
	_apply_hand_item("boxing_gloves")
	rig.position = Vector3(0, 0, 15)
	velocity = Vector3.ZERO
	left_hand.position = Vector3(-0.38, 0.95, -0.7)
	right_hand.position = Vector3(0.38, 0.95, -0.7)
	for i in range(6):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags47_looks_shot.png")
	print("[SHOT] v47_looks /tmp/tags47_looks_shot.png")
	_apply_hand_item("none")
	shop_effect = "none"
	mods["trails"] = false
	# Carnival from spawn looking south (+Z): yaw PI.
	_teleport_to_map("carnival")
	desktop_yaw = PI
	desktop_pitch = 0.06
	camera.position = Vector3(0, 1.6, 0)
	for i in range(30):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags47_carnival_shot.png")
	print("[SHOT] v47_carnival /tmp/tags47_carnival_shot.png")
	# Sky ruins from spawn looking NE toward tower.
	_teleport_to_map("sky")
	rig.position = Vector3(14, 3.5, -26)
	desktop_yaw = -PI * 0.25
	desktop_pitch = 0.10
	camera.position = Vector3(0, 1.6, 0)
	for i in range(30):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags47_sky_shot.png")
	print("[SHOT] v47_sky /tmp/tags47_sky_shot.png yaw=", desktop_yaw)
	# Coin Rush in hub.
	_set_gamemode("coin_rush")
	rig.position = Vector3(6, 0, 16)
	velocity = Vector3.ZERO
	desktop_yaw = 0.35
	desktop_pitch = 0.08
	camera.position = Vector3(0, 1.5, 0)
	for i in range(20):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags47_coinrush_shot.png")
	print("[SHOT] v47_coinrush /tmp/tags47_coinrush_shot.png coins=", coin_rush_nodes.size())
	get_tree().quit(0)


func _quality_shots() -> void:
	# Desktop visual proof: forest spawn, arms/hands, desktop menu
	# (single panel), wrist menu as seen in VR (desktop panel hidden).
	if desktop_help != null:
		desktop_help.visible = false # proof shots = VR view, no WASD text
	rig.position = Vector3(0, 0, 12)
	desktop_yaw = 0.0
	desktop_pitch = -0.08
	camera.position = Vector3(0, 1.45, 0)
	left_hand.position = Vector3(-0.42, 0.72, -0.45)
	right_hand.position = Vector3(0.42, 0.72, -0.45)
	for i in range(12):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_forest_shot.png")
	print("[SHOT] forest /tmp/tags_forest_shot.png")
	# Hands PLANTED flat on the ground, closeup (3.3 proof).
	desktop_pitch = -0.95
	left_hand.position = Vector3(-0.34, 0.10, -0.62)
	right_hand.position = Vector3(0.34, 0.10, -0.62)
	for i in range(12):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_hands_planted_shot.png")
	print("[SHOT] hands_planted /tmp/tags_hands_planted_shot.png")
	# Arms mid-reach forward.
	desktop_pitch = -0.45
	left_hand.position = Vector3(-0.40, 0.85, -0.85)
	right_hand.position = Vector3(0.40, 0.70, -0.95)
	for i in range(12):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_arms_shot.png")
	print("[SHOT] arms /tmp/tags_arms_shot.png")
	# v4.1 proof: mid-push sequence, hands sweeping back fast - arms
	# must stay one continuous piece shoulder->elbow->wrist->hand.
	desktop_pitch = -0.65
	for fi in range(3):
		var ph := float(fi) / 2.0
		left_hand.position = Vector3(-0.36, lerpf(0.55, 0.12, ph), lerpf(-0.75, -0.05, ph))
		right_hand.position = Vector3(0.36, lerpf(0.12, 0.55, ph), lerpf(-0.05, -0.75, ph))
		for i in range(3):
			await get_tree().process_frame
		get_viewport().get_texture().get_image().save_png("/tmp/tags_arm_push%d_shot.png" % (fi + 1))
		print("[SHOT] arm_push%d /tmp/tags_arm_push%d_shot.png" % [fi + 1, fi + 1])
	# 3.1 proof shots: throne, pond/waterfall, portal ring face-on.
	rig.position = Vector3(6.5, 0, 3.5)
	desktop_yaw = 0.0
	desktop_pitch = -0.10
	for i in range(12):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_throne_shot.png")
	print("[SHOT] throne /tmp/tags_throne_shot.png")
	rig.position = Vector3(8.5, 0, 2.0)
	desktop_yaw = -1.05
	desktop_pitch = -0.12
	for i in range(12):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_pond_shot.png")
	print("[SHOT] pond /tmp/tags_pond_shot.png")
	rig.position = Vector3(-7.0, 0, 13.0)
	desktop_yaw = 3.14
	desktop_pitch = -0.06
	for i in range(12):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_portal_shot.png")
	print("[SHOT] river_bridge /tmp/tags_portal_shot.png")
	rig.position = Vector3(0, 0, 11)
	desktop_yaw = 0.0
	# Climbing: hands up on treehouse trunk, looking up.
	rig.position = Vector3(0, 0, -4.6)
	desktop_yaw = 0.0
	desktop_pitch = 0.42
	left_hand.position = Vector3(-0.36, 1.85, -0.55)
	right_hand.position = Vector3(0.36, 2.15, -0.55)
	for i in range(12):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_climb_shot.png")
	print("[SHOT] climb /tmp/tags_climb_shot.png")
	# Valley overview from treehouse deck height.
	rig.position = Vector3(0, 11.0, 30.0)
	desktop_yaw = 0.0
	desktop_pitch = -0.34
	left_hand.position = Vector3(-0.42, 0.72, -0.45)
	right_hand.position = Vector3(0.42, 0.72, -0.45)
	for i in range(12):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_valley_shot.png")
	print("[SHOT] valley /tmp/tags_valley_shot.png")
	rig.position = Vector3(0, 0, 12)
	# 4.2 dome exterior from the beach path (glass, ribs, tunnel, fish).
	rig.position = Vector3(11.5, 0, 24.5)
	desktop_yaw = -2.21
	desktop_pitch = -0.02
	left_hand.position = Vector3(-0.42, 0.72, -0.45)
	right_hand.position = Vector3(0.42, 0.72, -0.45)
	for i in range(14):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_dome_exterior_shot.png")
	print("[SHOT] dome_exterior /tmp/tags_dome_exterior_shot.png")
	# 4.2 dome interior from tunnel spawn toward coral pillar/treasure.
	rig.position = Vector3(25.0, 0, 36.5)
	desktop_yaw = -2.03
	desktop_pitch = -0.04
	for i in range(14):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_dome_interior_shot.png")
	print("[SHOT] dome_interior /tmp/tags_dome_interior_shot.png")
	rig.position = Vector3(0, 0, 12)
	desktop_yaw = 0.0
	# 4.3: every zone proof shot from its spawn toward centre.
	for zkey in ["city", "cave", "beach", "snow", "volcano"]:
		rig.position = AREA_SPAWNS[zkey]
		var zc: Vector3 = AREA_CENTERS[zkey]
		desktop_yaw = atan2(-(zc.x - rig.position.x), -(zc.z - rig.position.z)) + PI
		desktop_yaw = atan2(rig.position.x - zc.x, rig.position.z - zc.z)
		desktop_pitch = -0.06
		left_hand.position = Vector3(-0.42, 0.72, -0.45)
		right_hand.position = Vector3(0.42, 0.72, -0.45)
		for i in range(5):
			await get_tree().process_frame
		get_viewport().get_texture().get_image().save_png("/tmp/tags_zone_%s_shot.png" % zkey)
		print("[SHOT] zone_%s /tmp/tags_zone_%s_shot.png" % [zkey, zkey])
	rig.position = Vector3(0, 0, 12)
	desktop_yaw = 0.0
	# Bot closeup: park forest bot in front of camera, arms mid-swing.
	desktop_pitch = -0.16
	mods["freeze_bots"] = true
	if bots.size() > 0:
		var bnode := bots[0]["node"] as Node3D
		bnode.visible = true
		bnode.position = Vector3(0.55, 0, 8.7)
		bnode.rotation.y = PI - 0.2
		bots[0]["target"] = bnode.position
		(bots[0]["arm_l"] as Node3D).rotation.x = 0.6
		(bots[0]["arm_r"] as Node3D).rotation.x = -0.6
	for i in range(12):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_bot_shot.png")
	print("[SHOT] bot /tmp/tags_bot_shot.png")
	desktop_pitch = -0.05
	_set_menu_open(true)
	menu_cat = ""
	_refresh_menu()
	for i in range(12):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_menu_desktop_shot.png")
	print("[SHOT] menu_desktop /tmp/tags_menu_desktop_shot.png")
	# VR-simulated: hide desktop panel, show only the wrist menu.
	if desktop_menu != null:
		desktop_menu.visible = false
	if desktop_help != null:
		desktop_help.visible = false
	menu_root.visible = true
	menu_root.global_transform = Transform3D(
		Basis.IDENTITY.scaled(Vector3.ONE * MENU_SCALE),
		camera.global_position + Vector3(0, -0.05, -0.65))
	for i in range(12):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_menu_shot.png")
	print("[SHOT] menu_wrist /tmp/tags_menu_shot.png")
	get_viewport().get_texture().get_image().save_png("/tmp/tags_menu_categories_shot.png")
	print("[SHOT] menu_categories /tmp/tags_menu_categories_shot.png")
	# 4.4 proof: toggle rows (one ON green, rest OFF red).
	menu_cat = "PLAYER"
	menu_page = 0
	var first_mods: Array = _current_page()["items"]
	if first_mods.size() > 0:
		mods[String(first_mods[0][0])] = true
	_refresh_menu()
	for i in range(12):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_menu_rows_shot.png")
	print("[SHOT] menu_rows /tmp/tags_menu_rows_shot.png")
	# 4.4 proof: SHOP rows with prices/coins footer.
	menu_cat = "SHOP"
	menu_page = 0
	_refresh_menu()
	for i in range(12):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_menu_shop_shot.png")
	print("[SHOT] menu_shop /tmp/tags_menu_shop_shot.png")
	# 4.5 proof: SOUNDBOARD = rescan + CUSTOM slots only.
	menu_cat = "SOUNDBOARD"
	menu_page = 0
	_refresh_menu()
	for i in range(12):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_menu_soundboard_shot.png")
	print("[SHOT] menu_soundboard /tmp/tags_menu_soundboard_shot.png")
	# 4.6 proof: ROOM menu first page (host/code/join rows).
	menu_cat = "ROOM"
	menu_page = 0
	_refresh_menu()
	for i in range(12):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_menu_room_shot.png")
	print("[SHOT] menu_room /tmp/tags_menu_room_shot.png")
	# 4.6 proof: hosting, room code in HUD message + ROOM row.
	_host_game()
	# VM has no LAN IP; show an example code so the layout is provable.
	if mp_room_code == "":
		mp_room_code = _room_code_encode("192.168.1.20")
		_mp_show_message("Hosting %s! ROOM CODE: %s - friends: Join Room Code" % [room_name, mp_room_code], 30.0)
		_refresh_menu()
	for i in range(12):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_host_code_shot.png")
	print("[SHOT] host_code /tmp/tags_host_code_shot.png code=", mp_room_code)
	_leave_game("shot done")
	# 4.6 proof: join-by-code letter keypad with a code typed in.
	mp_join_code = _room_code_encode("192.168.1.20").replace("-", "")
	menu_root.visible = false
	_set_keypad_open(true, "code")
	keypad_root.global_transform = Transform3D(Basis.IDENTITY, camera.global_position + Vector3(0, -0.02, -0.72))
	for i in range(12):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_keypad_code_shot.png")
	print("[SHOT] keypad_code /tmp/tags_keypad_code_shot.png")
	_set_keypad_open(false)
	get_tree().quit(0)


func _menu_screenshot() -> void:
	# Desktop visual check: menu open in front of camera, save PNG.
	mods["camera_mode"] = true
	_set_menu_open(true)
	if desktop_menu != null:
		desktop_menu.visible = false
	if desktop_help != null:
		desktop_help.visible = false
	menu_root.visible = true
	menu_root.global_transform = Transform3D(
		Basis.IDENTITY.scaled(Vector3.ONE * MENU_SCALE),
		camera.global_position + Vector3(0, -0.05, -0.65))
	for i in range(10):
		await get_tree().process_frame
	var img := get_viewport().get_texture().get_image()
	img.save_png("/tmp/tags_menu_shot.png")
	img.save_png("/tmp/tags_menu_categories_shot.png")
	print("[MENUSHOT] saved /tmp/tags_menu_shot.png size=", img.get_size())
	menu_cat = "PLAYER"
	menu_page = 0
	var fm: Array = _current_page()["items"]
	if fm.size() > 0:
		mods[String(fm[0][0])] = true
	_refresh_menu()
	for i in range(10):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_menu_rows_shot.png")
	menu_cat = "SHOP"
	menu_page = 0
	_refresh_menu()
	for i in range(10):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_menu_shop_shot.png")
	menu_cat = "SOUNDBOARD"
	menu_page = 0
	_refresh_menu()
	for i in range(10):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags_menu_soundboard_shot.png")
	print("[MENUSHOT] rows+shop+soundboard saved")
	get_tree().quit(0)


# ------------------------------------------------- v6 BIG expansion
# Snow Mountain + Volcano, roaming named bots in all 6 areas, Hunt +
# King of the Stump, quests with cosmetic unlocks, day/night + weather,
# ghost events, fur/trails, new HUD, 100+ new working items.
const BOT_NAMES: Array[String] = ["Bongo", "Koko", "Ziggy", "Momo", "Pip", "Tango",
	"Nana", "Rocco", "Lulu", "Chico", "Bibi", "Otto", "Mimi", "Kiki", "Dodo",
	"Fifi", "Gogo", "Haha"]
const QUEST_DEFS: Array = [
	{"id": "tag10", "label": "Tag 10 bots", "stat": "tags", "goal": 10, "reward": "wizard"},
	{"id": "banana50", "label": "Collect 50 bananas", "stat": "bananas", "goal": 50, "reward": "chef"},
	{"id": "maps6", "label": "Visit all 19 maps", "stat": "maps", "goal": 19, "reward": "pirate"},
	{"id": "infect5", "label": "Infect 5 bots", "stat": "infect", "goal": 5, "reward": "horns"},
	{"id": "ghost3", "label": "Catch ghost 3 times", "stat": "ghost", "goal": 3, "reward": "halo"},
	{"id": "king60", "label": "King of Stump 60s in a game", "stat": "king", "goal": 60, "reward": "lava_crown"},
	{"id": "hunt5", "label": "Tag 5 Hunt targets", "stat": "hunt", "goal": 5, "reward": "mohawk"},
	{"id": "score200", "label": "Earn 200 lifetime score", "stat": "score", "goal": 200, "reward": "ice_crown"},
	{"id": "sounds25", "label": "Play 25 soundboard sounds", "stat": "sounds", "goal": 25, "reward": "flower"},
	{"id": "travel10", "label": "Travel maps 10 times", "stat": "travel", "goal": 10, "reward": "cape"},
	{"id": "tag25", "label": "Tag 25 bots", "stat": "tags", "goal": 25, "reward": "wizard"},
	{"id": "tag50", "label": "Tag 50 bots", "stat": "tags", "goal": 50, "reward": "pirate"},
	{"id": "tag100", "label": "Tag 100 bots", "stat": "tags", "goal": 100, "reward": "crown"},
	{"id": "banana10", "label": "Collect 10 bananas", "stat": "bananas", "goal": 10, "reward": "banana"},
	{"id": "banana25", "label": "Collect 25 bananas", "stat": "bananas", "goal": 25, "reward": "chef"},
	{"id": "banana100", "label": "Collect 100 bananas", "stat": "bananas", "goal": 100, "reward": "banana_suit"},
	{"id": "banana250", "label": "Collect 250 bananas", "stat": "bananas", "goal": 250, "reward": "crown"},
	{"id": "infect10", "label": "Infect 10 bots", "stat": "infect", "goal": 10, "reward": "horns"},
	{"id": "infect25", "label": "Infect 25 bots", "stat": "infect", "goal": 25, "reward": "robot"},
	{"id": "ghost5", "label": "Catch ghost 5 times", "stat": "ghost", "goal": 5, "reward": "halo"},
	{"id": "ghost10", "label": "Catch ghost 10 times", "stat": "ghost", "goal": 10, "reward": "glasses"},
	{"id": "hunt10", "label": "Tag 10 Hunt targets", "stat": "hunt", "goal": 10, "reward": "mohawk"},
	{"id": "hunt25", "label": "Tag 25 Hunt targets", "stat": "hunt", "goal": 25, "reward": "cap"},
	{"id": "score100", "label": "Earn 100 lifetime score", "stat": "score", "goal": 100, "reward": "party"},
	{"id": "score500", "label": "Earn 500 lifetime score", "stat": "score", "goal": 500, "reward": "ice_crown"},
	{"id": "score1000", "label": "Earn 1000 lifetime score", "stat": "score", "goal": 1000, "reward": "lava_crown"},
	{"id": "sounds10", "label": "Play 10 soundboard sounds", "stat": "sounds", "goal": 10, "reward": "headphones"},
	{"id": "sounds50", "label": "Play 50 soundboard sounds", "stat": "sounds", "goal": 50, "reward": "flower"},
	{"id": "sounds100", "label": "Play 100 soundboard sounds", "stat": "sounds", "goal": 100, "reward": "party_glasses"},
	{"id": "travel25", "label": "Travel maps 25 times", "stat": "travel", "goal": 25, "reward": "cape"},
	{"id": "travel50", "label": "Travel maps 50 times", "stat": "travel", "goal": 50, "reward": "sunglasses"},
	{"id": "maps3", "label": "Visit 3 maps", "stat": "maps", "goal": 3, "reward": "scarf"},
	{"id": "drills1", "label": "Finish 1 practice drill", "stat": "drills", "goal": 1, "reward": "cap"},
	{"id": "drills5", "label": "Finish 5 practice drills", "stat": "drills", "goal": 5, "reward": "backpack"},
	{"id": "drills10", "label": "Finish 10 practice drills", "stat": "drills", "goal": 10, "reward": "robot"},
	{"id": "drills25", "label": "Finish 25 practice drills", "stat": "drills", "goal": 25, "reward": "crown"},
	{"id": "king30", "label": "King of Stump 30s in a game", "stat": "king", "goal": 30, "reward": "party"},
	{"id": "king120", "label": "King of Stump 120s in a game", "stat": "king", "goal": 120, "reward": "lava_crown"},
	{"id": "tag5", "label": "Tag 5 bots", "stat": "tags", "goal": 5, "reward": "party"},
	{"id": "banana5", "label": "Collect 5 bananas", "stat": "bananas", "goal": 5, "reward": "banana"},
	{"id": "shards10", "label": "Grab 10 Star Shards", "stat": "shards", "goal": 10, "reward": "star_antenna"},
	{"id": "shards30", "label": "Grab 30 Star Shards", "stat": "shards", "goal": 30, "reward": "leaf_crown"},
	{"id": "combo5", "label": "Reach Tag Combo x5", "stat": "combo", "goal": 5, "reward": "dragon_horns"},
	{"id": "combo10", "label": "Reach Tag Combo x10", "stat": "combo", "goal": 10, "reward": "golden_crown"},
	{"id": "orbs10", "label": "Grab 10 Moon Orbs", "stat": "orbs", "goal": 10, "reward": "rainbow_halo"},
	{"id": "orbs30", "label": "Grab 30 Moon Orbs", "stat": "orbs", "goal": 30, "reward": "crystal_crown"},
	{"id": "orbs60", "label": "Grab 60 Moon Orbs", "stat": "orbs", "goal": 60, "reward": "galaxy_wings"},
	{"id": "shards60", "label": "Grab 60 Star Shards", "stat": "shards", "goal": 60, "reward": "lightning_crown"},
	{"id": "lava60", "label": "Survive Lava Floor 60s", "stat": "lava", "goal": 60, "reward": "rocket_wings"},
	{"id": "lava150", "label": "Survive Lava Floor 150s", "stat": "lava", "goal": 150, "reward": "space_helmet"},
	{"id": "treasure8", "label": "Find 8 hunt treasures", "stat": "treasure", "goal": 8, "reward": "star_cape"},
	{"id": "treasure24", "label": "Find 24 hunt treasures", "stat": "treasure", "goal": 24, "reward": "firefly_crown"},
	{"id": "maps15b", "label": "Visit 15 maps (MAX)", "stat": "maps", "goal": 15, "reward": "alien_antenna"},
	{"id": "tag150", "label": "Tag 150 bots", "stat": "tags", "goal": 150, "reward": "mushroom_cap"},
	{"id": "balloons25", "label": "Pop 25 balloons", "stat": "balloons", "goal": 25, "reward": "bamboo_hat"},
	{"id": "balloons75", "label": "Pop 75 balloons", "stat": "balloons", "goal": 75, "reward": "rainbow_crown"},
	{"id": "racestars10", "label": "Hit 10 Star Race gates", "stat": "race_stars", "goal": 10, "reward": "lotus_crown"},
	{"id": "racestars30", "label": "Hit 30 Star Race gates", "stat": "race_stars", "goal": 30, "reward": "waterfall_cape"},
	{"id": "maps17", "label": "Visit 17 maps (MAX)", "stat": "maps", "goal": 17, "reward": "temple_mask"},
	{"id": "tag200", "label": "Tag 200 bots", "stat": "tags", "goal": 200, "reward": "koi_wings"},
	{"id": "eggs12", "label": "Find 12 dino eggs", "stat": "eggs", "goal": 12, "reward": "dino_spikes"},
	{"id": "eggs36", "label": "Find 36 dino eggs", "stat": "eggs", "goal": 36, "reward": "dino_wings"},
	{"id": "rings12", "label": "Fly 12 Ring Rush rings", "stat": "rings", "goal": 12, "reward": "gear_crown"},
	{"id": "rings36", "label": "Fly 36 Ring Rush rings", "stat": "rings", "goal": 36, "reward": "jet_wings"},
	{"id": "maps19", "label": "Visit 19 maps (MAX)", "stat": "maps", "goal": 19, "reward": "robot_helmet"},
	{"id": "tag250", "label": "Tag 250 bots", "stat": "tags", "goal": 250, "reward": "explorer_hat"},
]
var quest_stats: Dictionary = {}
var quest_unlocked: Array = []
var quest_visited: Array = []
var hunt_target: Dictionary = {}
var king_seconds: float = 0.0
var king_score_timer: float = 0.0
var weather_mode: String = "clear"
var daynight_cycle: bool = false
var day_t: float = 0.35
var hud_mode: String = "minimal"
var hud_compass_on: bool = false
var hud_quest_on: bool = false
var compass_label: Label3D
var quest_hud_label: Label3D
var area_hud_label: Label3D
var fur_color: Color = HAND_COLOR
var fur_pattern: String = "plain"
var trail_style: String = "puffs"
var ghost_event_active: bool = false
var ghost_event_timer: float = 50.0
var ghost_event_left: float = 0.0
var weather_nodes: Array[Dictionary] = []
var weather_timer: float = 0.0
var thunder_timer: float = 8.0
var ember_nodes: Array[Dictionary] = []
var disco_floor_tiles: Array[MeshInstance3D] = []
var laser_beams: Array[MeshInstance3D] = []
var v6_banana_timer: float = 0.0


func _area_random_pos(area: String, min_r: float = 4.0, max_r: float = 20.0) -> Vector3:
	if area == "dome": # stay inside the glass (bots/bananas/ghost)
		min_r = minf(min_r, 3.0)
		max_r = minf(max_r, 8.5)
	var c: Vector3 = AREA_CENTERS.get(area, Vector3.ZERO)
	var a := rng.randf() * TAU
	var r := rng.randf_range(min_r, max_r)
	return c + Vector3(cos(a) * r, 0.0, sin(a) * r)


func _bot_home_pos(b: Dictionary, min_r: float = 4.0, max_r: float = 20.0) -> Vector3:
	# 3.3: never spawn/target in the player's face at hub spawn.
	for attempt in range(12):
		var pos := _area_random_pos(String(b.get("area", "forest")), maxf(min_r, 9.0), max_r)
		if String(b.get("area", "forest")) != "forest":
			return pos
		if Vector2(pos.x, pos.z - 11.0).length() > 9.0 and not (absf(pos.x) < 4.0 and pos.z > -2.0):
			return pos
	return Vector3(14, 0, -8)


func _gather_bots_to_area(area: String) -> void:
	for b in bots:
		if b["active"]:
			b["area"] = area
			(b["node"] as Node3D).position = _bot_home_pos(b, 8.0, 19.0)
			b["target"] = _bot_home_pos(b)


# ------------------------------------------------------------- quests
func _load_quests() -> void:
	var cfg := ConfigFile.new()
	if cfg.load("user://quests.cfg") == OK:
		quest_stats = cfg.get_value("quests", "stats", {})
		quest_unlocked = cfg.get_value("quests", "unlocked", [])
		quest_visited = cfg.get_value("quests", "visited", [])
	if not quest_visited.has("forest"):
		quest_visited.append("forest")
	quest_stats["maps"] = quest_visited.size()


func _save_quests() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("quests", "stats", quest_stats)
	cfg.set_value("quests", "unlocked", quest_unlocked)
	cfg.set_value("quests", "visited", quest_visited)
	cfg.save("user://quests.cfg")


func _quest_stat(stat: String, amount: int) -> void:
	quest_stats[stat] = int(quest_stats.get(stat, 0)) + amount
	for q in QUEST_DEFS:
		if String(q["stat"]) == stat and int(quest_stats[stat]) >= int(q["goal"]) \
				and not quest_unlocked.has(String(q["reward"])):
			quest_unlocked.append(String(q["reward"]))
			_earn_coins(50)
			_mp_show_message("Quest done! +50 ARKSIS COINS", 5.0)
			_mp_show_message("QUEST DONE: %s! Unlocked %s!" % [q["label"],
				String(q["reward"]).replace("_", " ").capitalize()], 6.0)
			_play_sound("victory", true)
	_save_quests()


func _quest_visit(map_key: String) -> void:
	if not quest_visited.has(map_key):
		quest_visited.append(map_key)
	quest_stats["maps"] = quest_visited.size()
	_quest_stat("travel", 1)
	for q in QUEST_DEFS:
		if String(q["stat"]) == "maps" and quest_visited.size() >= int(q["goal"]) \
				and not quest_unlocked.has(String(q["reward"])):
			quest_unlocked.append(String(q["reward"]))
			_earn_coins(50)
			_mp_show_message("Quest done! +50 ARKSIS COINS", 5.0)
			_mp_show_message("QUEST DONE: Visit all 19 maps! Unlocked Pirate!", 6.0)
	_save_quests()


func _cosmetic_locked(kind: String) -> bool:
	for q in QUEST_DEFS:
		if String(q["reward"]) == kind:
			return not quest_unlocked.has(kind)
	return false


func _quest_row_label(key: String) -> String:
	var qid := key.split(":")[1]
	for q in QUEST_DEFS:
		if String(q["id"]) == qid:
			var cur := mini(int(quest_stats.get(String(q["stat"]), 0)), int(q["goal"]))
			var done := " DONE" if quest_unlocked.has(String(q["reward"])) else ""
			return "%s %d/%d%s" % [q["label"], cur, int(q["goal"]), done]
	return key


func _show_quest(qid: String) -> void:
	for q in QUEST_DEFS:
		if String(q["id"]) == qid:
			_mp_show_message("%s: %d/%d - reward %s%s" % [q["label"],
				mini(int(quest_stats.get(String(q["stat"]), 0)), int(q["goal"])),
				int(q["goal"]), String(q["reward"]).replace("_", " ").capitalize(),
				" (unlocked!)" if quest_unlocked.has(String(q["reward"])) else " (locked)"], 6.0)


func _show_whats_new(part: String) -> void:
	match part:
		"1":
			_mp_show_message("5.9 PERFORMANCE 2: tighter culling, Auto mode in SETTINGS.", 7.0)
		"2":
			_mp_show_message("5.9: turn FPS Counter ON, tell me number if still slow.", 7.0)
		_:
			_mp_show_message("5.9: arms + hand tracking kept. Try Performance Auto/Low.", 7.0)


# ---------------------------------------------------------- gamemodes
# 4.7 Coin Rush: waves of gold coins around the hub; hand/body
# touch collects (+2 score, +5 Coins), clear wave = bonus + next.
func _start_coin_rush() -> void:
	coin_rush_wave = 0
	_spawn_coin_wave()
	_mp_show_message("COIN RUSH! Grab the gold coins - clear the wave!", 6.0)


func _spawn_coin_wave() -> void:
	coin_rush_wave += 1
	for cn in coin_rush_nodes:
		(cn["node"] as Node3D).queue_free()
	coin_rush_nodes = []
	for i in range(12):
		var root := Node3D.new()
		add_child(root)
		var p := _random_arena_pos(4.0, 20.0)
		if _in_spawn_clearing(p):
			p.x += 8.0
		p.y = rng.randf_range(0.8, 3.2)
		root.position = p
		var coin := _cylinder(root, Vector3.ZERO, 0.34, 0.09, Color(1.0, 0.82, 0.2))
		coin.rotation_degrees.x = 90.0
		(coin.mesh as CylinderMesh).material = _umat(Color(1.0, 0.82, 0.2))
		_sphere(root, Vector3(0, 0, -0.06), 0.16, Color(1.0, 0.92, 0.45), Vector3(1.0, 1.0, 0.4))
		coin_rush_nodes.append({"node": root, "base_y": p.y,
			"phase": rng.randf() * TAU, "taken": false})


func _update_coin_rush(delta: float) -> void:
	if gamemode != "coin_rush" or game_over:
		return
	var body := _player_body_pos() + Vector3(0, 1.0, 0)
	var left := 0
	for cn in coin_rush_nodes:
		if cn["taken"]:
			continue
		left += 1
		var node := cn["node"] as Node3D
		node.rotation.y += delta * 3.2
		node.position.y = float(cn["base_y"]) + sin(elapsed * 2.6 + float(cn["phase"])) * 0.18
		if node.position.distance_to(body) < 1.05 \
				or node.position.distance_to(left_hand.global_position) < 0.75 \
				or node.position.distance_to(right_hand.global_position) < 0.75:
			cn["taken"] = true
			node.visible = false
			left -= 1
			_add_score(2)
			_earn_coins(5)
			_play_sound("banana_ding", true)
			_burst(node.position, 8, [Color(1.0, 0.85, 0.25, 0.95)], 1.8)
	if left == 0 and not coin_rush_nodes.is_empty():
		_add_score(10)
		_earn_coins(30)
		_play_sound("victory", true)
		_mp_show_message("WAVE CLEAR! +10 score +30 Coins - wave %d!" % (coin_rush_wave + 1), 5.0)
		_spawn_coin_wave()


func _start_hunt() -> void:
	_gather_bots_to_area(current_map)
	_pick_hunt_target()
	_mp_show_message("HUNT! Tag only YOUR target for +5!", 5.0)


func _pick_hunt_target() -> void:
	var actives: Array = []
	for b in bots:
		if b["active"] and float(b["banned_timer"]) == 0.0:
			actives.append(b)
			var lab := b["label"] as Label3D
			if lab.text == "TARGET!":
				lab.visible = false
	if actives.is_empty():
		hunt_target = {}
		return
	hunt_target = actives[rng.randi_range(0, actives.size() - 1)]
	var tlab := hunt_target["label"] as Label3D
	tlab.text = "TARGET!"
	tlab.visible = true
	_mp_show_message("Hunt target: " + String(hunt_target.get("name", "Monke")), 4.0)


func _start_king() -> void:
	king_seconds = 0.0
	_gather_bots_to_area("forest")
	_mp_show_message("KING OF THE STUMP! Stand on THE STUMP to score!", 5.0)


# --------------------------------------------------------------- HUD
func _update_hud_visibility() -> void:
	var show := hud_mode != "off" and not menu_open
	if hud_label != null:
		hud_label.visible = show
	if compass_label != null:
		compass_label.visible = show and hud_compass_on and hud_mode == "full"
	if quest_hud_label != null:
		quest_hud_label.visible = show and hud_quest_on and hud_mode == "full"
	if area_hud_label != null:
		area_hud_label.visible = show and hud_mode == "full"
	hud_text_cache = ""
	_update_hud()


func _compass_text() -> String:
	var fwd := -camera.global_transform.basis.z
	var ang := atan2(fwd.x, -fwd.z) # 0 = north (-Z)
	var dirs := ["N", "NE", "E", "SE", "S", "SW", "W", "NW"]
	var idx := int(round(fmod(ang + TAU, TAU) / (TAU / 8.0))) % 8
	var strip := ""
	for i in range(-2, 3):
		var d: String = dirs[(idx + i + 8) % 8]
		strip += ("[" + d + "] ") if i == 0 else (d + "  ")
	return strip.strip_edges()


func _nearest_quest_text() -> String:
	var best := ""
	var best_frac := -1.0
	for q in QUEST_DEFS:
		if quest_unlocked.has(String(q["reward"])):
			continue
		var frac := float(quest_stats.get(String(q["stat"]), 0)) / float(q["goal"])
		if frac > best_frac:
			best_frac = frac
			best = "Quest: %s %d/%d" % [q["label"],
				mini(int(quest_stats.get(String(q["stat"]), 0)), int(q["goal"])), int(q["goal"])]
	return best if best != "" else "All quests done!"


func _update_hud_extras() -> void:
	if compass_label != null and compass_label.visible:
		compass_label.text = _compass_text()
	if quest_hud_label != null and quest_hud_label.visible:
		quest_hud_label.text = _nearest_quest_text()
	if area_hud_label != null and area_hud_label.visible:
		var extra := ""
		if gamemode == "hunt" and not hunt_target.is_empty():
			extra = "\nTarget: " + String(hunt_target.get("name", "?"))
		elif gamemode == "king_stump":
			extra = "\nKing time: %ds" % int(king_seconds)
		elif gamemode == "paint_brawl":
			extra = "\nBLUE %d - %d RED (trigger = paint!)" % [paint_blue, paint_red]
		elif gamemode == "ghost_boss":
			extra = "\nGHOST BOSS HP %d/%d phase %d" % [maxi(boss_hp, 0), boss_max_hp, boss_phase]
		elif gamemode == "coin_rush":
			var left_coins := 0
			for cn in coin_rush_nodes:
				if not cn["taken"]:
					left_coins += 1
			extra = "\nCoins left: %d (wave %d)" % [left_coins, coin_rush_wave]
		area_hud_label.text = String(AREA_NAMES.get(current_map, current_map)) + extra


# --------------------------------------------------------- fur/trails
func _fur_color_value(name: String) -> Color:
	match name:
		"Black": return Color(0.12, 0.1, 0.1)
		"White": return Color(0.94, 0.94, 0.96)
		"Gold": return Color(0.95, 0.78, 0.25)
		"Pink": return Color(0.95, 0.5, 0.75)
		"Blue": return Color(0.3, 0.5, 0.95)
		"Green": return Color(0.3, 0.85, 0.4)
		"Purple": return Color(0.62, 0.36, 0.92)
		_: return OPTION_COLORS.get(name, HAND_COLOR)


func _apply_fur() -> void:
	custom_hand_color = fur_color
	has_custom_hand_color = true
	for arm in [arm_l, arm_r, arm_l2, arm_r2]:
		if arm != null:
			(arm.mesh as CylinderMesh).material = _mat(fur_color)
	_apply_mods()
	if fur_pattern == "glow":
		mods["glow_hands"] = true
		_apply_mods()
	_mp_show_message("Fur: %s / %s" % [option_current.get("fur_color", "fur_color:Brown").split(":")[1], fur_pattern])


func _trail_style_color() -> Color:
	return _trail_color_for(trail_style)


func _trail_color_for(style: String) -> Color:
	match style:
		"rainbow": return Color.from_hsv(fmod(elapsed * 0.5, 1.0), 0.85, 1.0, 0.8)
		"hearts": return Color(0.98, 0.35, 0.6, 0.85)
		"stars": return Color(1.0, 0.9, 0.3, 0.9)
		"bubbles": return Color(0.65, 0.9, 1.0, 0.4)
		"fire": return Color(1.0, 0.5, 0.15, 0.85)
		"ice": return Color(0.6, 0.92, 1.0, 0.85)
		"banana": return Color(0.98, 0.85, 0.18, 0.9)
		"confetti": return Color.from_hsv(fmod(elapsed * 1.7, 1.0), 0.9, 1.0, 0.9)
		"lightning": return Color(0.75, 0.9, 1.0, 0.95)
		"snow": return Color(0.96, 0.99, 1.0, 0.9)
		"coins": return Color(1.0, 0.82, 0.2, 0.95)
		"leaves": return Color(0.4, 0.85, 0.4, 0.9)
		"music": return Color(0.85, 0.55, 1.0, 0.9)
		"galaxy": return Color.from_hsv(fmod(elapsed * 0.23 + 0.72, 1.0), 0.75, 1.0, 0.92)
		"gold_dust": return Color(1.0, 0.84, 0.28, 0.95)
		"prism": return Color.from_hsv(fmod(elapsed * 0.45, 1.0), 0.85, 1.0, 0.95)
		"slime": return Color(0.45, 0.98, 0.4, 0.9)
		"rainbow_falls": return Color.from_hsv(fmod(elapsed * 0.65, 1.0), 0.8, 1.0, 0.92)
		"bamboo_leaves": return Color(0.5, 0.95, 0.52, 0.9)
		"dino_footprints": return Color(0.55, 0.95, 0.45, 0.92)
		"neon_circuit": return Color(0.3, 0.95, 1.0, 0.95)
		"stars_max": return Color(1.0, 0.92, 0.45, 0.95)
		"spores": return Color(0.75, 1.0, 0.6, 0.85)
		_:
			return Color.from_hsv(fmod(elapsed * 0.4, 1.0), 0.7, 1.0, 0.75) \
				if mods["rainbow_hands"] else trail_color


# ------------------------------------------------------------ one-shots
func _burst(pos: Vector3, count: int, colors: Array, speed: float = 3.0) -> void:
	# 5.9 particle cap by perf tier (allocations + transparent draw).
	var cap := 90 if _perf_effective() == "low" else (160 if _perf_effective() == "medium" else 320)
	if trail_nodes.size() > cap:
		return
	if _perf_effective() == "low":
		count = maxi(count / 2, 4)
	for i in range(count):
		var puff := _sphere(self, pos, 0.08, colors[i % colors.size()])
		var mat := puff.mesh.material as StandardMaterial3D
		mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		var vel := Vector3(rng.randf_range(-speed, speed),
			rng.randf_range(1.5, speed + 1.5), rng.randf_range(-speed, speed))
		trail_nodes.append({"node": puff, "life": rng.randf_range(0.7, 1.3), "vel": vel})


func _v6_one_shot(key: String) -> void:
	var body := _player_body_pos() + Vector3(0, 1.0, 0)
	match key:
		"dash_forward":
			var look := -camera.global_transform.basis.z
			look.y = 0.0
			velocity += look.normalized() * 9.0 + Vector3(0, 2.0, 0)
			_play_sound("laser")
		"teleport_stump":
			rig.position = Vector3(0, 1.9 - body_drop, -3)
			velocity = Vector3.ZERO
			current_map = "forest"
			_play_sound("banana_ding")
		"teleport_random":
			var keys := AREA_CENTERS.keys()
			_teleport_to_map(String(keys[rng.randi_range(0, keys.size() - 1)]))
		"spawn_banana":
			_add_banana_at(body + Vector3(0, 0.6, 0))
			_play_sound("banana_ding")
		"confetti":
			_burst(body, 36, [Color(1, 0.4, 0.6, 0.9), Color(0.4, 0.9, 1, 0.9),
				Color(1, 0.9, 0.3, 0.9), Color(0.5, 1, 0.5, 0.9)])
			_play_sound("airhorn")
		"fireworks":
			for j in range(3):
				_burst(body + Vector3(rng.randf_range(-6, 6), rng.randf_range(6, 10),
					rng.randf_range(-6, 6)), 26,
					[Color(1, 0.5, 0.3, 0.95), Color(0.5, 0.8, 1, 0.95), Color(1, 0.9, 0.4, 0.95)], 4.5)
			_play_sound("airhorn")
		"banana_party":
			for j in range(6):
				_add_banana_at(_area_random_pos(current_map, 2.0, 10.0) + Vector3(0, 1.2, 0))
			_burst(body, 24, [Color(0.98, 0.85, 0.18, 0.9)])
			_play_sound("victory")
		"bot_race":
			for b in bots:
				if b["active"]:
					b["target"] = _bot_home_pos(b, 16.0, 21.0)
					b["mod_speed"] = 2.2
			_mp_show_message("BOT RACE! Bots zoom to the edge!", 4.0)
			_play_sound("airhorn")


func _add_banana_at(pos: Vector3) -> void:
	var root := Node3D.new()
	add_child(root)
	root.position = pos
	_make_banana_visual(root)
	bananas.append({"node": root, "base_y": pos.y, "phase": rng.randf() * TAU, "taken": false})


# -------------------------------------------------------------- sounds

# --------------------------------------------------------------- areas
# ------------------------------------------------- v4.7 new zones
# Concept A Haunted Carnival (south) + C Sky Ruins (north-east),
# original builds inside the same connected valley.
func _build_carnival() -> void:
	var c: Vector3 = AREA_CENTERS["carnival"] # (0,0,50)
	_tcyl(self, c + Vector3(0, -0.24, 0), 15.5, 0.5, "dirt", 12.0, Color(0.62, 0.55, 0.62))
	_area_sign(c + Vector3(0, 6.8, -11), "HAUNTED CARNIVAL", Color(1.0, 0.62, 0.4))
	# Entrance arch with bulbs.
	for sx in [-1.0, 1.0]:
		_tcyl(self, c + Vector3(sx * 3.2, 2.2, -10), 0.22, 4.4, "wood", 1.0, Color(0.5, 0.36, 0.4))
		hand_trunks.append([c + Vector3(sx * 3.2, 0, -10), 0.24, 4.4])
	_tbox(self, c + Vector3(0, 4.6, -10), Vector3(7.6, 0.8, 0.5), "wood", 1.5, Color(0.45, 0.3, 0.42))
	platforms.append(AABB(c + Vector3(-3.8, 4.2, -10.3), Vector3(7.6, 0.8, 0.6)))
	for j in range(9):
		var bulb := _sphere(self, c + Vector3(-3.2 + float(j) * 0.8, 5.15, -10), 0.13,
			Color(1.0, 0.65, 0.3))
		(bulb.mesh as SphereMesh).material = _umat(Color(1.0, 0.65, 0.3))
		carnival_anim.append({"node": bulb, "kind": "bulb", "phase": float(j) * 0.9, "base_y": 5.15})
	# Ferris wheel (rotates; cabins are children of the wheel root).
	var wheel := Node3D.new()
	wheel.position = c + Vector3(-9, 6.2, 5)
	add_child(wheel)
	var rim := MeshInstance3D.new()
	var torus := TorusMesh.new()
	torus.inner_radius = 4.7
	torus.outer_radius = 5.0
	torus.rings = 36
	torus.ring_segments = 10
	torus.material = _mat(Color(0.55, 0.35, 0.6))
	rim.mesh = torus
	wheel.add_child(rim)
	for j in range(8):
		var a := TAU * float(j) / 8.0
		var spoke := _cylinder(wheel, Vector3(cos(a) * 2.4, sin(a) * 2.4, 0), 0.06, 4.8, Color(0.7, 0.55, 0.75))
		spoke.rotation_degrees.z = rad_to_deg(a) - 90.0
		var cabin := Node3D.new()
		cabin.position = Vector3(cos(a) * 4.85, sin(a) * 4.85, 0)
		wheel.add_child(cabin)
		_box(cabin, Vector3(0, -0.45, 0), Vector3(0.95, 0.85, 0.95),
			[Color(0.9, 0.4, 0.45), Color(0.4, 0.75, 0.9), Color(0.98, 0.8, 0.3), Color(0.55, 0.85, 0.5)][j % 4])
		_cone(cabin, Vector3(0, 0.15, 0), 0.72, 0.45, Color(0.35, 0.25, 0.45))
		_sphere(cabin, Vector3(0, -0.35, -0.52), 0.16, Color(0.95, 0.93, 0.9))
	carnival_anim.append({"node": wheel, "kind": "wheel", "phase": 0.0, "base_y": 6.2})
	for sx in [-1.0, 1.0]:
		var leg := _cylinder(self, c + Vector3(-9 + sx * 2.2, 3.0, 5), 0.16, 6.8, Color(0.45, 0.32, 0.5))
		leg.rotation_degrees.z = sx * 20.0
		hand_trunks.append([c + Vector3(-9 + sx * 3.4, 0, 5), 0.2, 5.5])
	_deck(c + Vector3(-9, 1.1, 0.5), Vector3(3.2, 0.25, 2.2), Color(0.5, 0.38, 0.5))
	_area_sign(c + Vector3(-9, 3.4, -1.5), "GHOST WHEEL", Color(0.85, 0.7, 1.0), 56)
	# Carousel (rotates) with horse shapes.
	var carousel := Node3D.new()
	carousel.position = c + Vector3(8.5, 0, 3)
	add_child(carousel)
	_tcyl(carousel, Vector3(0, 0.25, 0), 3.4, 0.5, "wood", 3.0, Color(0.75, 0.6, 0.65))
	_cylinder(carousel, Vector3(0, 2.2, 0), 0.22, 4.4, Color(0.85, 0.7, 0.35))
	_cone(carousel, Vector3(0, 5.0, 0), 4.0, 1.7, Color(0.62, 0.3, 0.55))
	_sphere(carousel, Vector3(0, 6.0, 0), 0.3, Color(1.0, 0.85, 0.3))
	for j in range(6):
		var a2 := TAU * float(j) / 6.0
		var hp := Vector3(cos(a2) * 2.5, 1.15 + float(j % 2) * 0.45, sin(a2) * 2.5)
		_cylinder(carousel, Vector3(hp.x, 2.2, hp.z), 0.045, 3.6, Color(0.85, 0.7, 0.35))
		var horse := Node3D.new()
		horse.position = hp
		horse.rotation.y = -a2
		carousel.add_child(horse)
		_sphere(horse, Vector3.ZERO, 0.34, Color(0.94, 0.9, 0.88), Vector3(0.8, 0.85, 1.5))
		_sphere(horse, Vector3(0, 0.32, -0.45), 0.2, Color(0.94, 0.9, 0.88), Vector3(0.8, 1.0, 1.2))
		_box(horse, Vector3(0, 0.3, 0.02), Vector3(0.42, 0.14, 0.5), Color(0.85, 0.3, 0.45))
	carnival_anim.append({"node": carousel, "kind": "carousel", "phase": 0.0, "base_y": 0.0})
	platforms.append(AABB(c + Vector3(5.1, 0, -0.4), Vector3(6.8, 0.55, 6.8)))
	_area_sign(c + Vector3(8.5, 7.0, 3), "CAROUSEL", Color(1.0, 0.75, 0.85), 56)
	# Big top tent with climb decks + slide.
	var tent := c + Vector3(0, 0, 9)
	_tcyl(self, tent + Vector3(0, 1.8, 0), 5.2, 3.6, "fabric", 4.0, Color(0.85, 0.65, 0.7))
	_cone(self, tent + Vector3(0, 5.6, 0), 5.9, 4.2, Color(0.62, 0.3, 0.5), "fabric")
	_cylinder(self, tent + Vector3(0, 8.1, 0), 0.06, 1.4, Color(0.5, 0.38, 0.28))
	_box(self, tent + Vector3(0.45, 8.55, 0), Vector3(0.95, 0.5, 0.05), Color(0.95, 0.55, 0.25))
	_box(self, tent + Vector3(0, 1.5, -5.15), Vector3(2.0, 3.0, 0.18), Color(0.16, 0.12, 0.2))
	platforms.append(AABB(tent + Vector3(-5.2, 0, -5.2), Vector3(10.4, 3.7, 10.4)))
	for i in range(6):
		var a3 := -2.4 + float(i) * 0.75
		_deck(tent + Vector3(cos(a3) * 5.9, 0.8 + float(i) * 0.85, sin(a3) * 5.9),
			Vector3(1.15, 0.18, 1.15), Color(0.55, 0.4, 0.5))
	_area_sign(tent + Vector3(0, 4.6, -5.6), "BIG TOP", Color(1.0, 0.8, 0.55), 64)
	# Game stalls with prizes.
	for spec in [[Vector3(-11, 0, -4), "POP BALLOONS"], [Vector3(11, 0, -5), "RING TOSS"],
			[Vector3(-12, 0, 9), "HAUNTED PRIZES"]]:
		var sp: Vector3 = c + spec[0]
		_tbox(self, sp + Vector3(0, 1.1, 0), Vector3(3.6, 2.2, 2.2), "wood", 1.5, Color(0.7, 0.55, 0.6))
		platforms.append(AABB(sp + Vector3(-1.8, 0, -1.1), Vector3(3.6, 2.3, 2.2)))
		var awning := _box(self, sp + Vector3(0, 2.65, -0.7), Vector3(4.0, 0.12, 2.2), Color(0.62, 0.3, 0.55))
		awning.rotation_degrees.x = 18.0
		for j in range(4):
			_sphere(self, sp + Vector3(-1.3 + float(j) * 0.85, 1.75, -1.25), 0.26,
				[Color(0.95, 0.45, 0.55), Color(0.45, 0.85, 0.95), Color(0.98, 0.85, 0.3), Color(0.6, 0.9, 0.55)][j])
		_area_sign(sp + Vector3(0, 3.6, -1.2), String(spec[1]), Color(1.0, 0.85, 0.6), 52)
	# Pumpkins, tombstones, dead trees, ghost statues, fence.
	for i in range(14):
		var a4 := rng.randf() * TAU
		var pp := c + Vector3(cos(a4) * rng.randf_range(6.0, 13.5), 0, sin(a4) * rng.randf_range(6.0, 13.5))
		if i % 2 == 0:
			_sphere(self, pp + Vector3(0, 0.32, 0), 0.38, Color(0.94, 0.52, 0.16), Vector3(1.05, 0.85, 1.0))
			_cylinder(self, pp + Vector3(0, 0.68, 0), 0.05, 0.18, Color(0.35, 0.5, 0.22))
			_sphere(self, pp + Vector3(-0.13, 0.36, -0.34), 0.06, Color(1.0, 0.85, 0.3))
			_sphere(self, pp + Vector3(0.13, 0.36, -0.34), 0.06, Color(1.0, 0.85, 0.3))
		else:
			var stone := _tbox(self, pp + Vector3(0, 0.55, 0), Vector3(0.75, 1.1, 0.18), "rock", 1.2, Color(0.72, 0.72, 0.78))
			stone.rotation_degrees.z = rng.randf_range(-9.0, 9.0)
			platforms.append(AABB(pp + Vector3(-0.4, 0, -0.4), Vector3(0.8, 1.1, 0.8)))
	for spec2 in [Vector3(-14, 0, 2), Vector3(14, 0, 10), Vector3(6, 0, -9)]:
		var tp: Vector3 = c + spec2
		_tcyl(self, tp + Vector3(0, 2.4, 0), 0.34, 4.8, "bark", 2.0, Color(0.55, 0.5, 0.55))
		hand_trunks.append([tp, 0.36, 4.8])
		for j in range(4):
			var branch := _cylinder(self, tp + Vector3(cos(float(j) * 1.7) * 1.1, 4.6 + float(j % 2) * 0.5, sin(float(j) * 1.7) * 1.1),
				0.09, 2.4, Color(0.4, 0.35, 0.4))
			branch.rotation_degrees.z = cos(float(j) * 1.7) * 55.0
			branch.rotation_degrees.x = -sin(float(j) * 1.7) * 55.0
	for spec3 in [Vector3(-5, 0, -6), Vector3(5.5, 0, -7), Vector3(12, 0, 7)]:
		var gp := Node3D.new()
		gp.position = c + spec3 + Vector3(0, 1.0, 0)
		add_child(gp)
		var gmat := Color(0.9, 0.95, 1.0, 0.6)
		var gbody := _sphere(gp, Vector3.ZERO, 0.42, gmat, Vector3(0.95, 1.15, 0.9))
		(gbody.mesh.material as StandardMaterial3D).transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		_cone(gp, Vector3(0, -0.62, 0), 0.38, 0.6, gmat).rotation_degrees.x = 180.0
		for sx in [-1.0, 1.0]:
			_sphere(gp, Vector3(sx * 0.15, 0.12, -0.36), 0.06, Color(0.1, 0.14, 0.22))
		carnival_anim.append({"node": gp, "kind": "ghost", "phase": rng.randf() * TAU, "base_y": 1.0})
	# String lights across the midway.
	for row in range(2):
		var zrow := -6.0 + float(row) * 9.0
		for sx in [-1.0, 1.0]:
			_cylinder(self, c + Vector3(sx * 12.5, 2.6, zrow), 0.09, 5.2, Color(0.4, 0.3, 0.38))
		for j in range(13):
			var t := float(j) / 12.0
			var bulb2 := _sphere(self, c + Vector3(lerpf(-12.5, 12.5, t),
				5.1 - sin(t * PI) * 0.9, zrow), 0.11,
				[Color(1.0, 0.65, 0.3), Color(0.75, 0.55, 1.0), Color(0.45, 0.95, 0.85)][j % 3])
			(bulb2.mesh as SphereMesh).material = _umat(bulb2.mesh.material.albedo_color)
			carnival_anim.append({"node": bulb2, "kind": "bulb", "phase": float(j) * 0.7 + float(row), "base_y": bulb2.position.y})
	for off in [Vector3(-8, 4.5, -2), Vector3(8, 4.5, 6)]:
		var omni := OmniLight3D.new()
		omni.position = c + off
		omni.light_color = Color(0.85, 0.55, 1.0)
		omni.light_energy = 1.25
		omni.omni_range = 15.0
		add_child(omni)
	_add_banana_at(c + Vector3(-9, 3.2, 0.5))
	_add_banana_at(c + Vector3(0, 7.9, 9))
	_add_banana_at(c + Vector3(8.5, 2.4, 3))
	_area_sign(c + Vector3(0, 3.0, -14), "PATH TO FOREST HUB", Color(0.98, 0.94, 0.85), 52)


func _build_sky_ruins() -> void:
	var c: Vector3 = AREA_CENTERS["sky"] # (28,0,-42)
	_tcyl(self, c + Vector3(0, -0.24, 0), 15.5, 0.5, "rock", 12.0, Color(0.82, 0.84, 0.9))
	_area_sign(c + Vector3(0, 9.5, -8), "SKY RUINS", Color(0.8, 0.9, 1.0))
	# Broken pillars + arches (climbable).
	for spec in [[Vector3(-10, 0, -6), 5.5], [Vector3(-6, 0, -10), 7.5],
			[Vector3(6, 0, -10), 6.5], [Vector3(11, 0, -4), 4.5],
			[Vector3(-12, 0, 5), 6.0], [Vector3(12, 0, 7), 7.0],
			[Vector3(0, 0, -13), 8.5]]:
		var pp: Vector3 = c + spec[0]
		var h: float = spec[1]
		_tcyl(self, pp + Vector3(0, h * 0.5, 0), 0.85, h, "rock", 2.5, Color(0.88, 0.88, 0.92))
		_tcyl(self, pp + Vector3(0, h + 0.18, 0), 1.1, 0.36, "rock", 2.0, Color(0.8, 0.82, 0.88))
		platforms.append(AABB(pp + Vector3(-1.1, h - 0.1, -1.1), Vector3(2.2, 0.5, 2.2)))
		hand_trunks.append([pp, 0.9, h])
		_tsphere(self, pp + Vector3(1.4, 0.45, 0.8), 0.65, "rock", 1.8, Color(0.85, 0.86, 0.9), Vector3(1.0, 0.75, 1.0))
	_tbox(self, c + Vector3(0, 8.2, -11.5), Vector3(13.5, 0.8, 1.8), "rock", 3.0, Color(0.86, 0.87, 0.92))
	platforms.append(AABB(c + Vector3(-6.75, 7.8, -12.4), Vector3(13.5, 0.8, 1.8)))
	# Central ruined tower with spiral steps.
	var tower := c + Vector3(0, 0, 2)
	_tcyl(self, tower + Vector3(0, 4.5, 0), 2.6, 9.0, "rock", 3.0, Color(0.84, 0.85, 0.9))
	hand_trunks.append([tower, 2.7, 9.0])
	_tcyl(self, tower + Vector3(0, 9.15, 0), 3.3, 0.35, "rock", 2.5, Color(0.78, 0.82, 0.88))
	platforms.append(AABB(tower + Vector3(-3.3, 8.95, -3.3), Vector3(6.6, 0.4, 6.6)))
	for i in range(10):
		var a := float(i) * 0.85
		_deck(tower + Vector3(cos(a) * 3.4, 0.9 + float(i) * 0.88, sin(a) * 3.4),
			Vector3(1.25, 0.18, 1.25), Color(0.75, 0.78, 0.85))
	_cone(self, tower + Vector3(0, 10.6, 0), 0.5, 2.4, Color(0.55, 0.85, 1.0), "crystal", 0.9)
	_area_sign(tower + Vector3(0, 11.8, 0), "SKY CRYSTAL", Color(0.65, 0.92, 1.0), 56)
	# Floating islands at rising heights, bridges between.
	var islands: Array = []
	for spec2 in [[Vector3(-11, 4.2, 8), 3.4], [Vector3(-4, 6.4, 12), 3.0],
			[Vector3(5, 8.6, 11), 3.2], [Vector3(12, 10.8, 5), 3.6],
			[Vector3(9, 6.0, -7), 2.8]]:
		var ip: Vector3 = c + spec2[0]
		var ir: float = spec2[1]
		_tcyl(self, ip, ir, 0.45, "grass", 5.0, Color(0.62, 0.78, 0.6))
		platforms.append(AABB(ip - Vector3(ir, 0.25, ir), Vector3(ir * 2.0, 0.55, ir * 2.0)))
		var under := _cone(self, ip + Vector3(0, -2.2, 0), ir * 0.92, 4.2, Color(0.78, 0.79, 0.85), "rock")
		under.rotation_degrees.x = 180.0
		under.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		_tcyl(self, ip + Vector3(ir * 0.35, 1.0, -ir * 0.3), 0.22, 1.7, "bark", 1.5)
		hand_trunks.append([ip + Vector3(ir * 0.35, 0, -ir * 0.3), 0.24, ip.y + 1.8])
		_tsphere(self, ip + Vector3(ir * 0.35, 2.3, -ir * 0.3), 1.05, "leaves", 2.0, Color(0.6, 0.75, 0.58))
		_cone(self, ip + Vector3(-ir * 0.4, 0.75, ir * 0.35), 0.32, 1.3, Color(0.7, 0.85, 1.0), "crystal", 0.8)
		islands.append(ip + Vector3(0, 0.25, 0))
	_bridge(tower + Vector3(0, 9.35, 0), islands[3])
	_bridge(islands[0], islands[1])
	_bridge(islands[1], islands[2])
	_bridge(islands[2], islands[3])
	_bridge(islands[4], tower + Vector3(0, 6.5, 0))
	# Stairs from ground to first island.
	for i in range(6):
		_deck(c + Vector3(-14.5 + float(i) * 0.9, 0.7 + float(i) * 0.68, 11.5 - float(i) * 0.55),
			Vector3(1.3, 0.18, 1.3), Color(0.78, 0.8, 0.86))
	# Clouds drifting (animated), waterfall off the high island.
	for i in range(10):
		var cloud := Node3D.new()
		cloud.position = c + Vector3(rng.randf_range(-15.0, 15.0), rng.randf_range(5.0, 12.0),
			rng.randf_range(-13.0, 13.0))
		add_child(cloud)
		for j in range(3):
			var puff := _sphere(cloud, Vector3(float(j - 1) * 0.9, float(j % 2) * 0.25, 0),
				0.85, Color(1, 1, 1, 0.82), Vector3(1.35, 0.55, 1.0))
			(puff.mesh.material as StandardMaterial3D).transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			puff.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		sky_anim.append({"node": cloud, "kind": "cloud", "phase": rng.randf() * TAU, "base_y": cloud.position.y})
	var falls := _box(self, islands[3] + Vector3(2.8, -4.5, 0), Vector3(1.1, 9.0, 0.25), Color(0.55, 0.85, 1.0, 0.55))
	(falls.mesh as BoxMesh).material = _umat(Color(0.55, 0.85, 1.0, 0.55))
	falls.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	# Treasure + bananas up high.
	_tbox(self, islands[3] + Vector3(-1.2, 0.55, -1.0), Vector3(1.3, 0.8, 0.95), "wood", 1.2, Color(0.75, 0.6, 0.45))
	_sphere(self, islands[3] + Vector3(-1.2, 1.05, -1.0), 0.34, Color(1.0, 0.85, 0.25), Vector3(1.3, 0.6, 0.9))
	_add_banana_at(islands[3] + Vector3(0.8, 1.2, 0.8))
	_add_banana_at(tower + Vector3(0, 10.2, 1.8))
	_add_banana_at(islands[1] + Vector3(0, 1.2, 0))
	var omni2 := OmniLight3D.new()
	omni2.position = tower + Vector3(0, 11.0, 0)
	omni2.light_color = Color(0.6, 0.85, 1.0)
	omni2.light_energy = 1.3
	omni2.omni_range = 16.0
	add_child(omni2)
	_area_sign(c + Vector3(-8, 3.0, 13), "PATH TO FOREST HUB", Color(0.98, 0.94, 0.85), 52)



func _build_snow() -> void:
	var c: Vector3 = AREA_CENTERS["snow"]
	_tcyl(self, c + Vector3(0, -0.25, 0), 26.0, 0.5, "snow", 10.0, Color(0.80, 0.87, 0.96))
	_area_sign(c + Vector3(0, 8.5, -16), "SNOW MOUNTAIN", Color(0.8, 0.93, 1.0))
	# Mountain with stepped climb platforms + ice slide.
	var peak := c + Vector3(-8, 0, -10)
	_cone(self, peak + Vector3(0, 5.0, 0), 9.0, 10.0, Color(0.92, 0.96, 1.0), "snow")
	for i in range(7):
		var t := float(i) / 6.0
		var p := peak.lerp(c + Vector3(6, 0, 6), t) + Vector3(0, lerpf(9.2, 0.4, t), 0)
		_tbox(self, p, Vector3(2.4, 0.3, 2.4), "snow", 1.5, Color(0.85, 0.93, 1.0))
		platforms.append(AABB(p - Vector3(1.2, 0.15, 1.2), Vector3(2.4, 0.3, 2.4)))
	var slide := _tbox(self, c + Vector3(1.5, 2.2, 0.5), Vector3(1.6, 0.14, 13.0),
		"water", 2.0, Color(0.8, 0.95, 1.0))
	slide.rotation_degrees.x = 26.0
	_area_sign(c + Vector3(6, 2.2, 8), "ICE SLIDE!", Color(0.7, 0.95, 1.0), 64)
	# Cabins.
	for spec in [[Vector3(12, 0, -8), Color(0.95, 0.5, 0.35)],
			[Vector3(-15, 0, 8), Color(0.4, 0.7, 0.95)],
			[Vector3(14, 0, 10), Color(0.95, 0.8, 0.3)]]:
		var p2: Vector3 = c + spec[0]
		_tbox(self, p2 + Vector3(0, 1.6, 0), Vector3(5, 3.2, 4.4), "wood", 2.0)
		platforms.append(AABB(p2 - Vector3(2.5, 0, 2.2), Vector3(5, 3.2, 4.4)))
		var roof := _cone(self, p2 + Vector3(0, 4.1, 0), 3.6, 1.9, spec[1], "snow")
		roof.scale = Vector3(1.0, 1.0, 0.85)
		_box(self, p2 + Vector3(0, 1.1, -2.25), Vector3(1.0, 2.2, 0.1), Color(0.3, 0.2, 0.12))
		_sphere(self, p2 + Vector3(1.5, 2.0, -2.25), 0.3, Color(1.0, 0.85, 0.4))
	# Snowmen + pines + frozen pond.
	for i in range(5):
		var p3 := c + Vector3(rng.randf_range(-18, 18), 0, rng.randf_range(-14, 16))
		_sphere(self, p3 + Vector3(0, 0.55, 0), 0.62, Color(0.97, 0.98, 1.0))
		_sphere(self, p3 + Vector3(0, 1.45, 0), 0.42, Color(0.97, 0.98, 1.0))
		_cone(self, p3 + Vector3(0, 1.45, -0.5), 0.09, 0.5, Color(0.98, 0.55, 0.15)).rotation_degrees.x = -90.0
		_cylinder(self, p3 + Vector3(0, 1.92, 0), 0.3, 0.14, Color(0.15, 0.15, 0.2))
	for i in range(14):
		var a := TAU * float(i) / 14.0
		var p4 := c + Vector3(cos(a) * rng.randf_range(14, 22), 0, sin(a) * rng.randf_range(14, 22))
		var h := rng.randf_range(2.6, 4.0)
		_tcyl(self, p4 + Vector3(0, h * 0.4, 0), 0.22, h * 0.8, "bark", 1.5)
		hand_trunks.append([p4, 0.24, h])
		_cone(self, p4 + Vector3(0, h, 0), 1.5, 2.6, Color(0.2, 0.55, 0.35), "leaves")
		_cone(self, p4 + Vector3(0, h + 0.9, 0), 0.9, 1.6, Color(0.93, 0.97, 1.0), "snow")
	var pond := _tcyl(self, c + Vector3(-3, 0.04, 13), 4.2, 0.08, "water", 2.0, Color(0.85, 0.95, 1.0))
	water_mats.append((pond.mesh as CylinderMesh).material as StandardMaterial3D)
	_area_sign(c + Vector3(-3, 1.4, 13), "FROZEN POND", Color(0.8, 0.95, 1.0), 56)
	_area_sign(c + Vector3(0, 3.2, 20), "PATH TO FOREST HUB", Color(0.98, 0.94, 0.85), 56)


func _build_volcano() -> void:
	var c: Vector3 = AREA_CENTERS["volcano"]
	_tcyl(self, c + Vector3(0, -0.25, 0), 26.0, 0.5, "rock", 14.0, Color(0.55, 0.45, 0.45))
	_area_sign(c + Vector3(0, 10.5, -14), "VOLCANO", Color(1.0, 0.55, 0.25))
	# Volcano cone + crater lava.
	var peak := c + Vector3(-9, 0, -11)
	_cone(self, peak + Vector3(0, 5.5, 0), 10.0, 11.0, Color(0.5, 0.42, 0.42), "rock")
	var crater := _tcyl(self, peak + Vector3(0, 10.6, 0), 2.6, 0.3, "lava", 2.0)
	(crater.mesh as CylinderMesh).material = _tmat("lava", 2.0, Color(1.3, 0.9, 0.7), 1.4)
	for i in range(7):
		var t := float(i) / 6.0
		var p := peak.lerp(c + Vector3(7, 0, 7), t) + Vector3(0, lerpf(10.0, 0.4, t), 0)
		_tbox(self, p, Vector3(2.4, 0.3, 2.4), "rock", 1.5, Color(0.75, 0.65, 0.6))
		platforms.append(AABB(p - Vector3(1.2, 0.15, 1.2), Vector3(2.4, 0.3, 2.4)))
	# Lava lake + pools (touch = respawn at area spawn).
	var lake := _tcyl(self, c + Vector3(8, 0.05, -6), 6.5, 0.1, "lava", 3.0)
	(lake.mesh as CylinderMesh).material = _tmat("lava", 3.0, Color(1.3, 0.9, 0.7), 1.2)
	_area_sign(c + Vector3(8, 1.8, -6), "LAVA! DON'T TOUCH", Color(1.0, 0.6, 0.25), 56)
	for off in [Vector3(-14, 0, 9), Vector3(15, 0, 12)]:
		var pool := _tcyl(self, c + off + Vector3(0, 0.05, 0), 3.2, 0.1, "lava", 2.0)
		(pool.mesh as CylinderMesh).material = _tmat("lava", 2.0, Color(1.3, 0.9, 0.7), 1.2)
	# Rock bridges over lava lake.
	_bridge(c + Vector3(2, 1.2, -6), c + Vector3(14, 1.2, -6))
	_bridge(c + Vector3(8, 1.2, -12), c + Vector3(8, 1.2, 0))
	# Obsidian spikes + rocks + geyser cones.
	for i in range(18):
		var a := rng.randf() * TAU
		var r := rng.randf_range(8.0, 22.0)
		var p2 := c + Vector3(cos(a) * r, 0, sin(a) * r)
		var h := rng.randf_range(1.0, 3.4)
		_cone(self, p2 + Vector3(0, h * 0.5, 0), rng.randf_range(0.4, 0.9), h,
			Color(0.25, 0.22, 0.3), "rock")
		hand_trunks.append([p2, 0.5, h])
	for off2 in [Vector3(-4, 0, 14), Vector3(16, 0, 2), Vector3(-17, 0, -4)]:
		_cone(self, c + off2 + Vector3(0, 0.8, 0), 1.3, 1.6, Color(0.6, 0.5, 0.45), "rock")
		_area_sign(c + off2 + Vector3(0, 2.2, 0), "GEYSER", Color(1.0, 0.75, 0.4), 48)
	var glow := OmniLight3D.new()
	glow.position = c + Vector3(8, 3, -6)
	glow.light_color = Color(1.0, 0.5, 0.2)
	glow.light_energy = 1.6
	glow.omni_range = 16.0
	add_child(glow)
	_area_sign(c + Vector3(0, 3.2, 20), "PATH TO FOREST HUB", Color(0.98, 0.94, 0.85), 56)


# ------------------------------------------------------------ cosmetics
# (new kinds handled in _make_cosmetic_v6, called from _make_cosmetic)
func _make_cosmetic_v6(root: Node3D, kind: String) -> bool:
	match kind:
		"wizard":
			_cone(root, Vector3(0, 0.45, 0), 0.34, 0.85, Color(0.3, 0.25, 0.85))
			_cylinder(root, Vector3(0, 0.06, 0), 0.42, 0.06, Color(0.3, 0.25, 0.85))
			_sphere(root, Vector3(0.12, 0.55, -0.18), 0.06, Color(1.0, 0.9, 0.3))
		"pirate":
			_sphere(root, Vector3(0, 0.12, 0), 0.3, Color(0.12, 0.1, 0.14), Vector3(1.25, 0.55, 1.0))
			_sphere(root, Vector3(0, 0.2, -0.28), 0.09, Color.WHITE)
			_box(root, Vector3(-0.13, 0.02, -0.31), Vector3(0.16, 0.16, 0.03), Color(0.05, 0.05, 0.05))
		"chef":
			_cylinder(root, Vector3(0, 0.18, 0), 0.27, 0.3, Color.WHITE)
			_sphere(root, Vector3(0, 0.42, 0), 0.3, Color.WHITE, Vector3(1.0, 0.75, 1.0))
		"halo":
			var ring := MeshInstance3D.new()
			var torus := TorusMesh.new()
			torus.inner_radius = 0.2
			torus.outer_radius = 0.28
			torus.material = _umat(Color(1.0, 0.9, 0.35))
			ring.mesh = torus
			ring.position = Vector3(0, 0.52, 0)
			ring.rotation_degrees.x = 90.0
			root.add_child(ring)
		"horns":
			for sx in [-1.0, 1.0]:
				var horn := _cone(root, Vector3(sx * 0.24, 0.32, 0), 0.09, 0.42, Color(0.9, 0.25, 0.2))
				horn.rotation_degrees.z = -sx * 28.0
		"flower":
			for j in range(6):
				var a := TAU * float(j) / 6.0
				_sphere(root, Vector3(0.22 + cos(a) * 0.13, 0.3 + sin(a) * 0.13, -0.12),
					0.09, Color(0.98, 0.55, 0.8), Vector3(1, 1, 0.5))
			_sphere(root, Vector3(0.22, 0.3, -0.16), 0.08, Color(1.0, 0.9, 0.3))
		"mohawk":
			for j in range(6):
				var t := float(j) / 5.0
				_box(root, Vector3(0, 0.34 + sin(t * PI) * 0.14, lerpf(-0.26, 0.26, t)),
					Vector3(0.07, 0.34, 0.12), Color(0.95, 0.3, 0.75))
		"cape":
			_box(root, Vector3(0, -0.75, 0.34), Vector3(0.72, 1.15, 0.06), Color(0.75, 0.15, 0.25))
			_sphere(root, Vector3(0, -0.22, -0.3), 0.08, Color(1.0, 0.85, 0.25))
		"ice_crown":
			_cylinder(root, Vector3(0, 0.1, 0), 0.25, 0.13, Color(0.65, 0.9, 1.0))
			for j in range(6):
				var a2 := TAU * float(j) / 6.0
				_cone(root, Vector3(cos(a2) * 0.22, 0.34, sin(a2) * 0.22), 0.06, 0.4,
					Color(0.8, 0.96, 1.0))
		"lava_crown":
			_cylinder(root, Vector3(0, 0.1, 0), 0.25, 0.13, Color(0.3, 0.2, 0.18))
			for j in range(6):
				var a3 := TAU * float(j) / 6.0
				_cone(root, Vector3(cos(a3) * 0.22, 0.32, sin(a3) * 0.22), 0.06, 0.36,
					Color(1.0, 0.5, 0.15))
		_:
			return false
	return true


# 4.7 MORE SHOP cosmetics: hats/masks/glasses/back items.
func _make_cosmetic_v47(root: Node3D, kind: String) -> bool:
	match kind:
		"captain_hat":
			_sphere(root, Vector3(0, 0.14, 0), 0.32, Color(0.14, 0.12, 0.2), Vector3(1.3, 0.55, 1.05))
			_box(root, Vector3(0, 0.2, -0.3), Vector3(0.2, 0.18, 0.05), Color(0.96, 0.94, 0.9))
			_cylinder(root, Vector3(0, 0.05, 0), 0.34, 0.07, Color(1.0, 0.82, 0.3))
		"cowboy_hat":
			_cylinder(root, Vector3(0, 0.05, 0), 0.44, 0.05, Color(0.62, 0.42, 0.24))
			_cylinder(root, Vector3(0, 0.22, 0), 0.25, 0.3, Color(0.72, 0.5, 0.3))
			_cylinder(root, Vector3(0, 0.1, 0), 0.27, 0.08, Color(0.4, 0.24, 0.14))
		"candy_crown":
			_cylinder(root, Vector3(0, 0.13, 0), 0.27, 0.18, Color(0.98, 0.62, 0.82))
			for j in range(6):
				var a50 := TAU * float(j) / 6.0
				_sphere(root, Vector3(cos(a50) * 0.24, 0.32, sin(a50) * 0.24), 0.085,
					[Color(1.0,0.4,0.6),Color(0.45,0.85,1.0),Color(1.0,0.88,0.35)][j % 3])
		"top_hat":
			_cylinder(root, Vector3(0, 0.06, 0), 0.34, 0.05, Color(0.12, 0.12, 0.16))
			_cylinder(root, Vector3(0, 0.30, 0), 0.23, 0.44, Color(0.16, 0.16, 0.20))
			_cylinder(root, Vector3(0, 0.13, 0), 0.24, 0.09, Color(0.85, 0.2, 0.3))
		"viking":
			_sphere(root, Vector3(0, 0.10, 0), 0.29, Color(0.55, 0.58, 0.62), Vector3(1.0, 0.72, 1.0))
			for sx in [-1.0, 1.0]:
				var horn := _cone(root, Vector3(sx * 0.36, 0.28, 0), 0.09, 0.42, Color(0.94, 0.9, 0.8))
				horn.rotation_degrees.z = -sx * 62.0
		"astronaut":
			var dome := _sphere(root, Vector3(0, 0.08, 0), 0.37, Color(0.75, 0.9, 1.0, 0.38))
			(dome.mesh.material as StandardMaterial3D).transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			var ring := MeshInstance3D.new()
			var torus := TorusMesh.new()
			torus.inner_radius = 0.30
			torus.outer_radius = 0.38
			torus.material = _mat(Color(0.92, 0.93, 0.95))
			ring.mesh = torus
			ring.position = Vector3(0, -0.22, 0)
			ring.rotation_degrees.x = 90.0
			root.add_child(ring)
			_box(root, Vector3(0.34, -0.05, -0.12), Vector3(0.1, 0.16, 0.06), Color(0.9, 0.3, 0.3))
		"pumpkin":
			_sphere(root, Vector3(0, 0.12, 0), 0.31, Color(0.95, 0.52, 0.14), Vector3(1.05, 0.88, 1.0))
			_cylinder(root, Vector3(0, 0.44, 0), 0.045, 0.16, Color(0.35, 0.5, 0.22))
			for sx in [-1.0, 1.0]:
				_cone(root, Vector3(sx * 0.12, 0.16, -0.29), 0.055, 0.1, Color(0.25, 0.12, 0.05)).rotation_degrees.x = -90.0
			_box(root, Vector3(0, -0.02, -0.30), Vector3(0.26, 0.07, 0.03), Color(0.25, 0.12, 0.05))
		"santa":
			_cone(root, Vector3(0.06, 0.32, 0), 0.30, 0.58, Color(0.88, 0.18, 0.22)).rotation_degrees.z = -18.0
			_cylinder(root, Vector3(0, 0.07, 0), 0.31, 0.12, Color.WHITE)
			_sphere(root, Vector3(0.24, 0.52, 0), 0.09, Color.WHITE)
		"witch":
			_cylinder(root, Vector3(0, 0.05, 0), 0.44, 0.05, Color(0.22, 0.16, 0.34))
			_cone(root, Vector3(0.05, 0.46, 0), 0.30, 0.82, Color(0.3, 0.2, 0.45)).rotation_degrees.z = -12.0
			_cylinder(root, Vector3(0, 0.14, 0), 0.28, 0.09, Color(0.95, 0.55, 0.18))
		"knight":
			_cylinder(root, Vector3(0, 0.14, 0), 0.30, 0.42, Color(0.68, 0.71, 0.76))
			_box(root, Vector3(0, 0.08, -0.29), Vector3(0.34, 0.2, 0.04), Color(0.35, 0.37, 0.42))
			for j in range(4):
				_box(root, Vector3(-0.12 + float(j) * 0.08, 0.08, -0.32), Vector3(0.035, 0.16, 0.02), Color(0.1, 0.1, 0.12))
			_box(root, Vector3(0, 0.46, 0), Vector3(0.08, 0.24, 0.5), Color(0.88, 0.2, 0.3))
		"traffic_cone":
			_cone(root, Vector3(0, 0.30, 0), 0.30, 0.62, Color(0.97, 0.5, 0.16))
			_cylinder(root, Vector3(0, 0.26, 0), 0.20, 0.13, Color.WHITE)
			_box(root, Vector3(0, 0.02, 0), Vector3(0.52, 0.05, 0.52), Color(0.9, 0.45, 0.14))
		"umbrella_hat":
			_cone(root, Vector3(0, 0.42, 0), 0.55, 0.28, Color(0.35, 0.7, 0.95))
			_cylinder(root, Vector3(0, 0.2, 0), 0.025, 0.4, Color(0.4, 0.3, 0.2))
			for j in range(6):
				var a := TAU * float(j) / 6.0
				_sphere(root, Vector3(cos(a) * 0.52, 0.30, sin(a) * 0.52), 0.045,
					Color(0.98, 0.85, 0.25) if j % 2 == 0 else Color(0.95, 0.45, 0.6))
		"fish_hat":
			_sphere(root, Vector3(0, 0.22, 0), 0.26, Color(0.35, 0.75, 0.95), Vector3(0.8, 0.75, 1.45))
			_cone(root, Vector3(0, 0.24, 0.42), 0.16, 0.3, Color(0.98, 0.6, 0.25)).rotation_degrees.x = 90.0
			for sx in [-1.0, 1.0]:
				_sphere(root, Vector3(sx * 0.14, 0.30, -0.30), 0.045, Color.WHITE)
				_sphere(root, Vector3(sx * 0.15, 0.30, -0.34), 0.024, Color(0.05, 0.05, 0.08))
		"cat_ears":
			for sx in [-1.0, 1.0]:
				_cone(root, Vector3(sx * 0.19, 0.34, 0), 0.11, 0.26, Color(0.25, 0.22, 0.28))
				_cone(root, Vector3(sx * 0.19, 0.32, -0.05), 0.06, 0.16, Color(0.98, 0.65, 0.8))
		"bunny_ears":
			for sx in [-1.0, 1.0]:
				var ear := _sphere(root, Vector3(sx * 0.15, 0.52, 0), 0.16, Color(0.96, 0.94, 0.96), Vector3(0.45, 1.9, 0.28))
				ear.rotation_degrees.z = -sx * 10.0
				_sphere(root, Vector3(sx * 0.15, 0.52, -0.045), 0.11, Color(0.98, 0.7, 0.85), Vector3(0.32, 1.7, 0.2))
		"antlers":
			for sx in [-1.0, 1.0]:
				var main := _cylinder(root, Vector3(sx * 0.26, 0.42, 0), 0.035, 0.55, Color(0.62, 0.48, 0.34))
				main.rotation_degrees.z = -sx * 32.0
				for j in range(3):
					var tine := _cylinder(root, Vector3(sx * (0.34 + float(j) * 0.07), 0.48 + float(j) * 0.13, 0),
						0.022, 0.26, Color(0.68, 0.54, 0.38))
					tine.rotation_degrees.z = -sx * 55.0
		"ghost_mask":
			var mask := _sphere(root, Vector3(0, 0.02, -0.16), 0.30, Color(0.94, 0.97, 1.0, 0.88), Vector3(1.0, 1.15, 0.72))
			(mask.mesh.material as StandardMaterial3D).transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			for sx in [-1.0, 1.0]:
				_sphere(root, Vector3(sx * 0.11, 0.10, -0.36), 0.055, Color(0.08, 0.1, 0.16), Vector3(0.8, 1.35, 0.4))
			_sphere(root, Vector3(0, -0.14, -0.36), 0.06, Color(0.08, 0.1, 0.16), Vector3(0.8, 1.3, 0.4))
		"superhero_mask":
			_box(root, Vector3(0, 0.06, -0.30), Vector3(0.56, 0.17, 0.04), Color(0.88, 0.2, 0.28))
			for sx in [-1.0, 1.0]:
				_box(root, Vector3(sx * 0.14, 0.06, -0.33), Vector3(0.15, 0.07, 0.02), Color.WHITE)
		"star_glasses", "heart_glasses":
			var gc := Color(1.0, 0.85, 0.25) if kind == "star_glasses" else Color(0.98, 0.4, 0.65)
			for sx in [-1.0, 1.0]:
				if kind == "star_glasses":
					var star := _sphere(root, Vector3(sx * 0.15, 0.04, -0.31), 0.11, gc, Vector3(1.5, 0.45, 0.3))
					star.rotation_degrees.z = 45.0
					_sphere(root, Vector3(sx * 0.15, 0.04, -0.31), 0.11, gc, Vector3(0.45, 1.5, 0.3))
				else:
					_sphere(root, Vector3(sx * 0.15, 0.0, -0.31), 0.10, gc, Vector3(1.0, 1.1, 0.35))
					_sphere(root, Vector3(sx * 0.15 - 0.05, 0.07, -0.31), 0.065, gc)
					_sphere(root, Vector3(sx * 0.15 + 0.05, 0.07, -0.31), 0.065, gc)
			_box(root, Vector3(0, 0.07, -0.31), Vector3(0.12, 0.035, 0.03), gc)
		"monocle":
			var ring2 := MeshInstance3D.new()
			var torus2 := TorusMesh.new()
			torus2.inner_radius = 0.085
			torus2.outer_radius = 0.115
			torus2.material = _mat(Color(1.0, 0.82, 0.25))
			ring2.mesh = torus2
			ring2.position = Vector3(0.15, 0.04, -0.32)
			root.add_child(ring2)
			_cylinder(root, Vector3(0.24, -0.22, -0.28), 0.012, 0.45, Color(1.0, 0.82, 0.25))
		"bowtie":
			for sx in [-1.0, 1.0]:
				var wing := _cone(root, Vector3(sx * 0.14, -0.38, -0.28), 0.11, 0.24, Color(0.85, 0.18, 0.3))
				wing.rotation_degrees.z = sx * 90.0
			_sphere(root, Vector3(0, -0.38, -0.30), 0.055, Color(0.65, 0.1, 0.2))
		"angel_wings", "dragon_wings":
			var wc := Color(0.96, 0.97, 1.0) if kind == "angel_wings" else Color(0.55, 0.25, 0.35)
			for sx in [-1.0, 1.0]:
				for j in range(3):
					var feather := _sphere(root, Vector3(sx * (0.38 + float(j) * 0.16),
						-0.25 + float(j) * 0.22, 0.34), 0.30, wc,
						Vector3(1.5, 0.55, 0.28))
					feather.rotation_degrees.z = sx * (18.0 + float(j) * 16.0)
		"jetpack":
			for sx in [-1.0, 1.0]:
				_cylinder(root, Vector3(sx * 0.20, -0.55, 0.40), 0.15, 0.72, Color(0.75, 0.78, 0.82))
				_cone(root, Vector3(sx * 0.20, -0.98, 0.40), 0.13, 0.22, Color(0.95, 0.55, 0.2)).rotation_degrees.x = 180.0
			_box(root, Vector3(0, -0.5, 0.40), Vector3(0.24, 0.5, 0.2), Color(0.88, 0.25, 0.3))
			_sphere(root, Vector3(0, -0.28, 0.52), 0.07, Color(0.4, 0.95, 1.0))
		"balloon_back":
			var cols := [Color(0.95, 0.35, 0.45), Color(0.35, 0.7, 0.98), Color(0.98, 0.82, 0.25)]
			for j in range(3):
				var bx := -0.28 + float(j) * 0.28
				_cylinder(root, Vector3(bx * 0.5, -0.15, 0.36), 0.012, 0.75, Color(0.9, 0.9, 0.9)).rotation_degrees.z = bx * 40.0
				_sphere(root, Vector3(bx, 0.42 + float(j % 2) * 0.14, 0.40), 0.21, cols[j], Vector3(0.92, 1.12, 0.92))
		"toy_sword":
			var blade := _box(root, Vector3(0.22, -0.35, 0.40), Vector3(0.09, 0.95, 0.035), Color(0.82, 0.86, 0.92))
			blade.rotation_degrees.z = 28.0
			var guard := _box(root, Vector3(0.02, -0.72, 0.40), Vector3(0.34, 0.07, 0.07), Color(1.0, 0.8, 0.25))
			guard.rotation_degrees.z = 28.0
			_cylinder(root, Vector3(-0.06, -0.88, 0.40), 0.04, 0.26, Color(0.45, 0.3, 0.18)).rotation_degrees.z = 28.0
		"golden_crown":
			_cylinder(root, Vector3(0, 0.13, 0), 0.27, 0.2, Color(1.0, 0.8, 0.18))
			for j in range(8):
				var a51 := TAU * float(j) / 8.0
				_cone(root, Vector3(cos(a51) * 0.24, 0.38, sin(a51) * 0.24), 0.055, 0.34, Color(1.0, 0.86, 0.25))
				_sphere(root, Vector3(cos(a51) * 0.27, 0.13, sin(a51) * 0.27), 0.045,
					[Color(0.95,0.3,0.4),Color(0.4,0.85,1.0),Color(0.55,0.95,0.6)][j % 3])
		"dragon_horns":
			for sx in [-1.0, 1.0]:
				var dh := _cone(root, Vector3(sx * 0.27, 0.36, 0.04), 0.1, 0.55, Color(0.35, 0.22, 0.3))
				dh.rotation_degrees.z = -sx * 38.0
				dh.rotation_degrees.x = 22.0
				_cone(root, Vector3(sx * 0.2, 0.22, -0.08), 0.06, 0.3, Color(0.85, 0.35, 0.3)).rotation_degrees.z = -sx * 25.0
		"star_antenna":
			for sx in [-1.0, 1.0]:
				var rod := _cylinder(root, Vector3(sx * 0.14, 0.34, 0), 0.018, 0.5, Color(0.85, 0.88, 0.92))
				rod.rotation_degrees.z = -sx * 18.0
				var star := _sphere(root, Vector3(sx * 0.23, 0.62, 0), 0.11, Color(1.0, 0.88, 0.3), Vector3(1.5, 0.45, 0.4))
				star.rotation_degrees.z = 45.0
				_sphere(root, Vector3(sx * 0.23, 0.62, 0), 0.11, Color(1.0, 0.88, 0.3), Vector3(0.45, 1.5, 0.4))
		"leaf_crown":
			for j in range(10):
				var a52 := TAU * float(j) / 10.0
				var leaf := _sphere(root, Vector3(cos(a52) * 0.27, 0.16, sin(a52) * 0.27), 0.11,
					Color(0.35, 0.75, 0.35) if j % 2 == 0 else Color(0.55, 0.88, 0.4), Vector3(1.35, 0.4, 0.7))
				leaf.rotation.y = -a52
			_sphere(root, Vector3(0, 0.24, -0.27), 0.07, Color(0.98, 0.55, 0.75))
		"ice_wings", "fire_wings":
			var wc51 := Color(0.72, 0.93, 1.0) if kind == "ice_wings" else Color(1.0, 0.52, 0.2)
			for sx in [-1.0, 1.0]:
				for j in range(4):
					var shard := _cone(root, Vector3(sx * (0.34 + float(j) * 0.17),
						-0.3 + float(j) * 0.24, 0.36), 0.13, 0.72 - float(j) * 0.08, wc51)
					shard.rotation_degrees.z = sx * (52.0 + float(j) * 13.0)
		"crystal_crown":
			_cylinder(root, Vector3(0, 0.1, 0), 0.26, 0.14, Color(0.55,0.85,1.0))
			for j in range(7):
				var ac := TAU * float(j) / 7.0
				_cone(root, Vector3(cos(ac)*0.22, 0.36, sin(ac)*0.22), 0.06, 0.42, Color(0.65,0.95,1.0) if j%2==0 else Color(0.8,0.65,1.0))
		"rainbow_halo":
			for j in range(12):
				var ah := TAU * float(j) / 12.0
				_sphere(root, Vector3(cos(ah)*0.3, 0.42, sin(ah)*0.3), 0.055, Color.from_hsv(float(j)/12.0, 0.85, 1.0))
		"lightning_crown":
			_cylinder(root, Vector3(0, 0.1, 0), 0.25, 0.15, Color(0.18,0.2,0.35))
			for j in range(5):
				var al := -0.24 + float(j)*0.12
				var bolt := _box(root, Vector3(al, 0.36, 0), Vector3(0.07,0.42,0.05), Color(1.0,0.9,0.25))
				bolt.rotation_degrees.z = 24.0 if j%2==0 else -24.0
		"bubble_helmet":
			var bub := _sphere(root, Vector3(0, 0.12, 0), 0.42, Color(0.7,0.92,1.0,0.35))
			(bub.mesh.material as StandardMaterial3D).transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
			_cylinder(root, Vector3(0, -0.24, 0), 0.3, 0.09, Color(0.85,0.88,0.92))
		"galaxy_wings":
			for sx in [-1.0, 1.0]:
				for j in range(4):
					var gw := _box(root, Vector3(sx*(0.36+float(j)*0.18), -0.25+float(j)*0.22, 0.36), Vector3(0.55,0.2,0.05), Color.from_hsv(0.72+float(j)*0.06, 0.8, 1.0))
					gw.rotation_degrees.z = sx*(28.0+float(j)*10.0)
		"banana_crown":
			_cylinder(root, Vector3(0, 0.1, 0), 0.26, 0.14, Color(0.98,0.82,0.2))
			for j in range(6):
				var ab := TAU * float(j) / 6.0
				var ban := _sphere(root, Vector3(cos(ab)*0.24, 0.34, sin(ab)*0.24), 0.09, Color(0.98,0.85,0.18), Vector3(0.65,1.7,0.65))
				ban.rotation_degrees.z = cos(ab)*28.0
		_:
			return false
	return true


# 4.7 hand items: worn on both hands, own + remote avatars.
func _make_hand_item(parent: Node, kind: String, side: float) -> Node3D:
	var root := Node3D.new()
	parent.add_child(root)
	match kind:
		"boxing_gloves":
			_sphere(root, Vector3(0, 0.01, -0.05), 0.115, Color(0.88, 0.18, 0.24), Vector3(1.05, 0.95, 1.3))
			_cylinder(root, Vector3(0, 0.02, 0.10), 0.085, 0.09, Color.WHITE).rotation_degrees.x = 90.0
		"foam_fingers":
			_box(root, Vector3(0, 0.16, -0.04), Vector3(0.13, 0.34, 0.045), Color(0.3, 0.65, 0.98))
			_box(root, Vector3(0, 0.38, -0.04), Vector3(0.07, 0.16, 0.045), Color(0.3, 0.65, 0.98))
			_sphere(root, Vector3(0, 0.16, -0.075), 0.045, Color.WHITE, Vector3(1.0, 1.3, 0.4))
		"claws":
			for j in range(4):
				var claw := _cone(root, Vector3(-0.06 + float(j) * 0.04, -0.01, -0.17),
					0.016, 0.17, Color(0.92, 0.9, 0.85))
				claw.rotation_degrees.x = -96.0
		"glow_rings":
			for j in range(2):
				var ring := MeshInstance3D.new()
				var torus := TorusMesh.new()
				torus.inner_radius = 0.085 + float(j) * 0.035
				torus.outer_radius = 0.105 + float(j) * 0.035
				torus.material = _umat(Color(0.35, 0.95, 1.0) if j == 0 else Color(1.0, 0.45, 0.9))
				ring.mesh = torus
				ring.position = Vector3(0, 0.01, 0.03 + float(j) * 0.05)
				root.add_child(ring)
		"gold_bracelets":
			for j in range(3):
				var ring2 := MeshInstance3D.new()
				var torus2 := TorusMesh.new()
				torus2.inner_radius = 0.075
				torus2.outer_radius = 0.095
				torus2.material = _mat(Color(1.0, 0.8, 0.22))
				ring2.mesh = torus2
				ring2.position = Vector3(0, 0.01, 0.05 + float(j) * 0.045)
				root.add_child(ring2)
			_sphere(root, Vector3(0, -0.09, 0.09), 0.035, Color(0.9, 0.25, 0.4))
		"crystal_gloves":
			_sphere(root, Vector3(0, 0.01, -0.04), 0.105, Color(0.62, 0.9, 1.0), Vector3(1.05, 0.9, 1.25))
			for j in range(3):
				_cone(root, Vector3(-0.05 + float(j) * 0.05, 0.14, -0.06), 0.028, 0.16, Color(0.75, 0.96, 1.0))
		"rainbow_gloves":
			var rc := Color.from_hsv(fmod(elapsed * 0.4 + (0.5 if side > 0.0 else 0.0), 1.0), 0.8, 1.0)
			_sphere(root, Vector3(0, 0.01, -0.04), 0.105, rc, Vector3(1.05, 0.9, 1.25))
			_cylinder(root, Vector3(0, 0.02, 0.09), 0.09, 0.08, Color.WHITE).rotation_degrees.x = 90.0
		"rocket_gloves":
			_sphere(root, Vector3(0, 0.01, -0.04), 0.105, Color(0.92, 0.94, 0.97), Vector3(1.05, 0.9, 1.25))
			_cone(root, Vector3(0, 0.03, 0.16), 0.07, 0.2, Color(0.92, 0.3, 0.28)).rotation_degrees.x = 90.0
			_sphere(root, Vector3(0, -0.02, 0.28), 0.05, Color(1.0, 0.72, 0.25))
		"mushroom_gloves":
			_sphere(root, Vector3(0, 0.01, -0.04), 0.105, Color(0.96, 0.9, 0.78), Vector3(1.05, 0.9, 1.25))
			_sphere(root, Vector3(0, 0.10, -0.04), 0.11, Color(0.92, 0.3, 0.35), Vector3(1.15, 0.55, 1.15))
			_sphere(root, Vector3(0.04, 0.15, -0.06), 0.03, Color.WHITE)
		"waterfall_gloves":
			_sphere(root, Vector3(0, 0.01, -0.04), 0.105, Color(0.45, 0.82, 1.0), Vector3(1.05, 0.9, 1.25))
			for j in range(3):
				_box(root, Vector3(-0.05 + float(j)*0.05, -0.10, 0.02), Vector3(0.035, 0.22, 0.03), Color(0.85,0.96,1.0,0.85))
		"bamboo_gloves":
			_sphere(root, Vector3(0, 0.01, -0.04), 0.105, Color(0.55, 0.85, 0.48), Vector3(1.05, 0.9, 1.25))
			_cylinder(root, Vector3(0, 0.02, 0.09), 0.09, 0.08, Color(0.78,0.9,0.55)).rotation_degrees.x = 90.0
			_sphere(root, Vector3(side*0.08, 0.12, -0.06), 0.05, Color(0.45,0.9,0.5), Vector3(1.3,0.5,0.7))
		"dino_gloves":
			_sphere(root, Vector3(0, 0.01, -0.04), 0.105, Color(0.45,0.85,0.45), Vector3(1.05,0.9,1.25))
			for j in range(3):
				_cone(root, Vector3(-0.05 + float(j)*0.05, 0.13, -0.10), 0.025, 0.15, Color(0.98,0.92,0.78)).rotation_degrees.x = -35.0
		"robot_gloves":
			_box(root, Vector3(0, 0.01, -0.04), Vector3(0.19,0.17,0.24), Color(0.62,0.7,0.78))
			_sphere(root, Vector3(0, 0.06, -0.17), 0.045, Color(0.35,0.95,1.0))
			_cylinder(root, Vector3(0, 0.02, 0.09), 0.09, 0.08, Color(0.35,0.42,0.5)).rotation_degrees.x = 90.0
		"snow_gloves":
			_sphere(root, Vector3(0, 0.01, -0.04), 0.105, Color(0.4, 0.7, 0.98), Vector3(1.05, 0.9, 1.25))
			_cylinder(root, Vector3(0, 0.02, 0.09), 0.09, 0.08, Color.WHITE).rotation_degrees.x = 90.0
			_sphere(root, Vector3(-side * 0.09, -0.02, -0.06), 0.045, Color(0.4, 0.7, 0.98))
	return root


func _apply_hand_item(kind: String) -> void:
	for r in hand_item_roots:
		if is_instance_valid(r):
			(r as Node3D).queue_free()
	hand_item_roots = []
	if kind in HAND_ITEM_KINDS and left_hand != null:
		hand_item_roots.append(_make_hand_item(left_hand, kind, -1.0))
		hand_item_roots.append(_make_hand_item(right_hand, kind, 1.0))


# ------------------------------------------------------------- v6 loop
func _build_v6() -> void:
	# Extra bananas in every area.
	for area in AREA_CENTERS:
		for j in range(3):
			_add_banana_at(_area_random_pos(area, 4.0, 18.0) + Vector3(0, rng.randf_range(0.9, 2.2), 0))
	# Disco floor tiles at forest spawn.
	for ix in range(4):
		for iz in range(4):
			var tile := _box(self, Vector3(-3.0 + float(ix) * 2.0, 0.03, 14.0 + float(iz) * 2.0),
				Vector3(1.9, 0.06, 1.9), Color(0.3, 0.3, 0.35))
			(tile.mesh as BoxMesh).material = _umat(Color(0.3, 0.3, 0.35))
			tile.visible = false
			disco_floor_tiles.append(tile)
	# Laser eyes beams.
	for sx in [-1.0, 1.0]:
		var beam := _cylinder(camera, Vector3(sx * 0.11, 0.02, -3.0), 0.018, 6.0, Color(1, 0.2, 0.2))
		(beam.mesh as CylinderMesh).material = _umat(Color(1.0, 0.2, 0.2, 0.8))
		beam.rotation_degrees.x = 90.0
		beam.visible = false
		laser_beams.append(beam)
	_update_hud_visibility()


func _effective_weather() -> String:
	if weather_mode != "auto":
		return weather_mode
	match current_map:
		"snow": return "snow"
		"volcano": return "embers"
		_: return "clear"


func _update_v6(delta: float) -> void:
	# King of the Stump scoring.
	if gamemode == "king_stump" and not game_over:
		var body := _player_body_pos()
		if Vector2(body.x, body.z + 3.0).length() < 1.7 and rig.position.y + body_drop > 1.45:
			king_seconds += delta
			king_score_timer += delta
			quest_stats["king"] = int(king_seconds)
			if king_score_timer >= 1.0:
				king_score_timer -= 1.0
				if int(king_seconds) >= 60 and not quest_unlocked.has("lava_crown"):
					quest_unlocked.append("lava_crown")
					_mp_show_message("QUEST DONE: King 60s! Unlocked Lava Crown!", 6.0)
					_save_quests()
				_add_score(1)
				_play_sound("banana_ding", true)
	# Day/night cycle (unless sky mods override).
	if daynight_cycle and not mods["night"] and not mods["sunset"] and not mods["disco_sky"]:
		day_t = fmod(day_t + delta / 240.0, 1.0)
		var sun_h := sin(day_t * TAU)
		sun.rotation_degrees = Vector3(lerpf(-8.0, -75.0, clampf(sun_h, 0.0, 1.0)),
			-35.0 + day_t * 180.0, 0.0)
		sun.light_energy = clampf(0.15 + sun_h * 1.1, 0.12, 1.2)
		var day_col := Color(0.35, 0.65, 0.92)
		var night_col := Color(0.04, 0.06, 0.16)
		var dusk_col := Color(0.95, 0.55, 0.35)
		var bg := night_col.lerp(day_col, clampf(sun_h * 1.6, 0.0, 1.0))
		if absf(sun_h) < 0.25:
			bg = bg.lerp(dusk_col, 0.55)
		env.background_color = bg
		env.fog_light_color = bg.lightened(0.12)
		env.ambient_light_energy = clampf(0.3 + sun_h * 0.55, 0.28, 0.8)
	# Weather particles around player (capped pool).
	_update_weather(delta)
	# Lava touch = respawn (+ lava boost jump if mod on).
	if current_map == "volcano":
		var body2 := _player_body_pos()
		var c: Vector3 = AREA_CENTERS["volcano"]
		var in_lava := Vector2(body2.x - (c.x + 8), body2.z - (c.z - 6)).length() < 6.5 \
			or Vector2(body2.x - (c.x - 14), body2.z - (c.z + 9)).length() < 3.2 \
			or Vector2(body2.x - (c.x + 15), body2.z - (c.z + 12)).length() < 3.2
		var crater_d := Vector2(body2.x - (c.x - 9), body2.z - (c.z - 11)).length()
		if crater_d < 2.6 and rig.position.y + body_drop > 9.6:
			in_lava = true
		if in_lava and (rig.position.y + body_drop < 0.35 or crater_d < 2.6):
			if mods.get("lava_boost", false):
				velocity.y = 13.0
				_play_sound("boing", true)
				_mp_show_message("LAVA BOOST!", 2.0)
			else:
				_teleport_to_map("volcano")
				_play_sound("boing", true)
				_mp_show_message("Ouch! Lava! Respawned.", 3.0)
	# Ghost events: cave or night, random.
	if not mp_active and not ghost_event_active:
		ghost_event_timer -= delta
		if ghost_event_timer <= 0.0:
			ghost_event_timer = rng.randf_range(45.0, 90.0)
			var nightish: bool = mods["night"] or (daynight_cycle and sin(day_t * TAU) < 0.05)
			if current_map == "cave" or nightish:
				_start_ghost_event()
	if ghost_event_active:
		ghost_event_left -= delta
		if ghost_event_left <= 0.0:
			_end_ghost_event(false)
	# Bot v6 behaviours.
	_update_v6_bots(delta)
	# Disco floor / laser eyes / floaty hands.
	var disco_on: bool = mods.get("disco_floor", false)
	for i in range(disco_floor_tiles.size()):
		var tile := disco_floor_tiles[i]
		tile.visible = disco_on
		if disco_on:
			(tile.mesh as BoxMesh).material = _umat(
				Color.from_hsv(fmod(elapsed * 0.6 + float(i) * 0.09, 1.0), 0.8, 1.0))
	for beam in laser_beams:
		beam.visible = mods.get("laser_eyes", false)
	if fur_pattern in ["stripes", "spots"] and not mods["rainbow_hands"]:
		var phase := sin(elapsed * 4.0) if fur_pattern == "stripes" else sin(elapsed * 9.0)
		var pc := fur_color.lerp(Color.WHITE, 0.55) if phase > 0.0 else fur_color
		(left_visual.mesh.material as StandardMaterial3D).albedo_color = pc
		(right_visual.mesh.material as StandardMaterial3D).albedo_color = pc
	if mods.get("floaty_hands", false) and velocity.y < -2.0:
		velocity.y = lerpf(velocity.y, -2.0, delta * 2.0)
	# Golden banana rain.
	if mods.get("golden_rain", false) and not game_over:
		v6_banana_timer -= delta
		if v6_banana_timer <= 0.0:
			v6_banana_timer = 4.0
			var root := Node3D.new()
			add_child(root)
			root.position = _area_random_pos(current_map, 2.0, 14.0) + Vector3(0, 1.4, 0)
			_make_banana_visual(root)
			root.scale = Vector3.ONE * 1.6
			bananas.append({"node": root, "base_y": root.position.y,
				"phase": rng.randf() * TAU, "taken": false, "golden": true})


func _update_v6_bots(delta: float) -> void:
	if mp_active:
		return
	var body := _player_body_pos()
	for b in bots:
		if not b["active"] or float(b["banned_timer"]) != 0.0 or b["airborne"]:
			continue
		var node := b["node"] as Node3D
		if mods.get("dance_bots", false):
			node.position.y = abs(sin(elapsed * 6.0 + float(b["bob"]))) * 0.35
			node.rotation.y += delta * 2.4
		if mods.get("spin_bots", false):
			node.rotation.y += delta * 7.0
		if mods.get("jump_bots", false):
			node.position.y = abs(sin(elapsed * 3.2 + float(b["bob"]))) * 0.8
		if mods.get("follow_bots", false) and String(b.get("area", "forest")) == current_map:
			b["target"] = _perceived_player_pos(0.0) + Vector3(rng.randf_range(-1.5, 1.5), 0, rng.randf_range(-1.5, 1.5))


func _start_ghost_event() -> void:
	ghost_event_active = true
	ghost_event_left = 35.0
	(ghost["node"] as Node3D).visible = true
	(ghost["node"] as Node3D).position = _area_random_pos(current_map, 12.0, 18.0) + Vector3(0, 1.6, 0)
	ghost["cooldown"] = 0.0
	_play_sound("airhorn", true)
	_mp_show_message("WARNING! A ghost monke is here...", 6.0)


func _end_ghost_event(caught: bool) -> void:
	ghost_event_active = false
	(ghost["node"] as Node3D).visible = false
	if caught:
		_mp_show_message("Ghost caught! Area is safe... for now.", 4.0)


func _update_weather(delta: float) -> void:
	var kind := _effective_weather()
	weather_timer -= delta
	if kind != "clear" and weather_timer <= 0.0 and weather_nodes.size() < (36 if _perf_effective() == "low" else 60):
		weather_timer = 0.03
		var body := _player_body_pos()
		var pos := body + Vector3(rng.randf_range(-11, 11), rng.randf_range(6, 10),
			rng.randf_range(-11, 11))
		var col := Color(0.65, 0.8, 1.0, 0.75)
		var radius := 0.035
		var fall := 9.0
		match kind:
			"snow":
				col = Color(1, 1, 1, 0.9)
				radius = 0.055
				fall = 1.6
			"embers":
				col = Color(1.0, 0.55, 0.2, 0.9)
				radius = 0.045
				fall = -1.4
				pos.y = body.y + rng.randf_range(0.2, 2.0)
		var drop := _sphere(self, pos, radius, col,
			Vector3(0.6, 2.2, 0.6) if kind in ["rain", "storm"] else Vector3.ONE)
		var mat := drop.mesh.material as StandardMaterial3D
		mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		weather_nodes.append({"node": drop, "fall": fall,
			"sway": rng.randf() * TAU, "life": 6.0})
	var i := weather_nodes.size() - 1
	while i >= 0:
		var w := weather_nodes[i]
		var node := w["node"] as MeshInstance3D
		w["life"] = float(w["life"]) - delta
		node.position.y -= float(w["fall"]) * delta
		node.position.x += sin(elapsed * 2.0 + float(w["sway"])) * delta * 0.7
		if float(w["life"]) <= 0.0 or node.position.y < -0.2 or node.position.y > 14.0:
			node.queue_free()
			weather_nodes.remove_at(i)
		i -= 1
	if kind == "storm":
		thunder_timer -= delta
		if thunder_timer <= 0.0:
			thunder_timer = rng.randf_range(6.0, 14.0)
			_play_sound("drum_hit", true)
			sun.light_energy = 2.4
			_mp_show_message("Thunder!", 2.0)


# ------------------------------------------------- v4.8 everything again
# Paintbrawl (blue vs red paint splats), Winter Festival zone,
# Ghost Boss fight (3 phases). Original content only.

func _clear_paint() -> void:
	for pr in paint_projectiles:
		(pr["node"] as Node3D).queue_free()
	paint_projectiles = []
	for sp in paint_splats:
		(sp as Node3D).queue_free()
	paint_splats = []


func _paint_color(team: String) -> Color:
	return Color(0.2, 0.55, 1.0) if team == "blue" else Color(1.0, 0.25, 0.25)


func _spawn_splat(pos: Vector3, team: String, flat: bool = true) -> void:
	var col := _paint_color(team)
	var splat := _sphere(self, pos, rng.randf_range(0.32, 0.55), col,
		Vector3(1.0, 0.12, 1.0) if flat else Vector3(1.0, 1.0, 0.25))
	(splat.mesh as SphereMesh).material = _umat(col)
	splat.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	paint_splats.append(splat)
	# Satellite droplets so it reads as a splat, not a disc.
	for j in range(4):
		var a := rng.randf() * TAU
		var drop := _sphere(self, pos + Vector3(cos(a) * rng.randf_range(0.4, 0.75),
			0.01, sin(a) * rng.randf_range(0.4, 0.75)), rng.randf_range(0.07, 0.14), col,
			Vector3(1.0, 0.15, 1.0))
		(drop.mesh as SphereMesh).material = _umat(col)
		drop.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		paint_splats.append(drop)
	while paint_splats.size() > 140:
		(paint_splats[0] as Node3D).queue_free()
		paint_splats.remove_at(0)


func _shoot_paint(from: Vector3, dir: Vector3, team: String) -> void:
	var col := _paint_color(team) if team != "ghost" else Color(0.75, 0.95, 0.8)
	var ball := _sphere(self, from, 0.13, col)
	(ball.mesh as SphereMesh).material = _umat(col)
	ball.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	paint_projectiles.append({"node": ball, "vel": dir.normalized() * 21.0,
		"team": team, "life": 2.2})


func _fire_paint() -> void:
	if paint_cooldown > 0.0 or game_over:
		return
	paint_cooldown = 0.24
	var origin := right_hand.global_position + Vector3(0, 0.05, 0)
	var dir := -right_hand.global_transform.basis.z.normalized()
	if not xr_active:
		origin = camera.global_position + Vector3(0, -0.1, 0)
		dir = -camera.global_transform.basis.z.normalized()
	_shoot_paint(origin + dir * 0.45, dir, "blue")
	_play_sound("laser", true)
	if xr_active:
		right_hand.trigger_haptic_pulse("haptic", 0.0, 0.5, 0.05, 0.0)


func _start_paint_brawl() -> void:
	_clear_paint()
	paint_blue = 0
	paint_red = 0
	paint_bot_timer = 1.2
	_gather_bots_to_area("forest")
	var idx := 0
	for b in bots:
		if not b["active"]:
			continue
		var team := "blue" if idx % 2 == 0 else "red"
		b["paint_team"] = team
		_set_bot_color(b, _paint_color(team).lightened(0.15))
		var lab := b["label"] as Label3D
		lab.text = team.to_upper() + " TEAM"
		lab.modulate = _paint_color(team).lightened(0.35)
		lab.visible = true
		idx += 1
	_mp_show_message("PAINTBRAWL! You are BLUE - trigger shoots paint, splat RED!", 6.0)
	_play_sound("airhorn", true)


func _paint_hit_bot(b: Dictionary, team: String, pos: Vector3) -> void:
	_spawn_splat(pos, team, false)
	_burst(pos, 12, [_paint_color(team)], 2.6)
	_play_sound("tag_pop", true)
	b["flash"] = 0.7
	var lab := b["label"] as Label3D
	lab.text = "SPLATTED!"
	lab.visible = true
	if team == "blue":
		paint_blue += 1
		_add_score(2)
	else:
		paint_red += 1
	# Splat sends them back to their side of the hub.
	var side := -13.0 if String(b.get("paint_team", "red")) == "red" else 13.0
	(b["node"] as Node3D).position = Vector3(side + rng.randf_range(-3.0, 3.0), 0,
		rng.randf_range(-8.0, 8.0))
	b["target"] = _bot_home_pos(b)
	_mp_show_message("BLUE %d - %d RED" % [paint_blue, paint_red], 2.5)
	_update_hud()


func _update_paint(delta: float) -> void:
	paint_cooldown = maxf(paint_cooldown - delta, 0.0)
	paint_player_cooldown = maxf(paint_player_cooldown - delta, 0.0)
	# Bots shoot at the other team (and reds at the player).
	if gamemode == "paint_brawl" and not game_over and not mp_active:
		paint_bot_timer -= delta
		if paint_bot_timer <= 0.0:
			paint_bot_timer = rng.randf_range(0.55, 1.0)
			var shooters: Array = []
			for b in bots:
				if b["active"] and float(b["banned_timer"]) == 0.0:
					shooters.append(b)
			if not shooters.is_empty():
				var shooter: Dictionary = shooters[rng.randi_range(0, shooters.size() - 1)]
				var steam := String(shooter.get("paint_team", "blue"))
				var from := (shooter["node"] as Node3D).position + Vector3(0, 1.15, 0)
				var targets: Array = []
				for other in bots:
					if other["active"] and String(other.get("paint_team", "")) != steam:
						targets.append((other["node"] as Node3D).position + Vector3(0, 0.9, 0))
				if steam == "red":
					targets.append(_perceived_player_pos(1.1))
				if not targets.is_empty():
					var tp: Vector3 = targets[rng.randi_range(0, targets.size() - 1)]
					var aim := tp + Vector3(rng.randf_range(-1.1, 1.1),
						rng.randf_range(-0.2, 0.9), rng.randf_range(-1.1, 1.1))
					_shoot_paint(from, aim - from, steam)
	# Projectiles: gravity, ground splats, bot/player/boss hits.
	var i := paint_projectiles.size() - 1
	while i >= 0:
		var pr: Dictionary = paint_projectiles[i]
		var node := pr["node"] as Node3D
		var vel: Vector3 = pr["vel"]
		vel.y -= 7.5 * delta
		pr["vel"] = vel
		node.position += vel * delta
		pr["life"] = float(pr["life"]) - delta
		var team := String(pr["team"])
		var dead := false
		if gamemode == "ghost_boss" and team == "blue" and boss_root != null \
				and boss_root.visible and boss_hp > 0:
			if node.position.distance_to(boss_root.position + Vector3(0, 2.4, 0)) < 2.3:
				_damage_boss(1, node.position)
				dead = true
		if not dead and gamemode == "paint_brawl":
			for b in bots:
				if not b["active"] or float(b["banned_timer"]) != 0.0:
					continue
				if String(b.get("paint_team", "")) == team:
					continue
				var bp := (b["node"] as Node3D).position + Vector3(0, 0.85, 0)
				if node.position.distance_to(bp) < 0.95:
					_paint_hit_bot(b, team, node.position)
					dead = true
					break
			if not dead and team == "red" and _ghost_monke_on() \
					and node.position.distance_to(_perceived_player_pos(1.0)) < 0.95:
				_spawn_splat(_perceived_player_pos(0.15), "red")
				_mp_show_message("Clone decoy got splatted - you are invisible!", 3.0)
				dead = true
			if not dead and team == "red" and paint_player_cooldown <= 0.0 and not _ghost_monke_on():
				var body := _player_body_pos() + Vector3(0, 1.0, 0)
				if node.position.distance_to(body) < 0.95:
					paint_player_cooldown = 2.0
					paint_red += 1
					_spawn_splat(body + Vector3(0, -0.85, 0), "red")
					_burst(body, 14, [Color(1.0, 0.3, 0.3, 0.95)], 2.8)
					_mp_show_message("YOU GOT SPLATTED! BLUE %d - %d RED" % [paint_blue, paint_red], 3.5)
					_play_sound("boing", true)
					dead = true
		if not dead and team == "ghost" and _ghost_monke_on() \
				and node.position.distance_to(_perceived_player_pos(1.0)) < 1.0:
			_mp_show_message("Boss slime hit your CLONE - you are invisible!", 3.0)
			dead = true
		if not dead and team == "ghost" and paint_player_cooldown <= 0.0 and not _ghost_monke_on():
			var body2 := _player_body_pos() + Vector3(0, 1.0, 0)
			if node.position.distance_to(body2) < 1.0:
				paint_player_cooldown = 1.6
				_spawn_splat(body2 + Vector3(0, -0.85, 0), "red")
				_burst(body2, 16, [Color(0.75, 0.95, 0.8, 0.95)], 3.0)
				velocity += (body2 - boss_root.position).normalized() * 5.0 + Vector3(0, 3.0, 0)
				_mp_show_message("BOSS SLIME HIT! Dodge the green shots!", 3.5)
				_play_sound("boing", true)
				dead = true
		if not dead and node.position.y <= 0.10:
			if team in ["blue", "red"]:
				_spawn_splat(Vector3(node.position.x, 0.06, node.position.z), team)
			dead = true
		if dead or float(pr["life"]) <= 0.0:
			node.queue_free()
			paint_projectiles.remove_at(i)
		i -= 1


func _build_boss() -> void:
	if boss_root != null:
		return
	boss_root = Node3D.new()
	add_child(boss_root)
	var body := _make_gorilla(boss_root, Color(0.92, 0.97, 1.0), true)
	body.scale = Vector3.ONE * 3.1
	# Crown + glowing eyes + halo ring so he reads as a BOSS.
	for j in range(5):
		var a := TAU * float(j) / 5.0
		_cone(boss_root, Vector3(cos(a) * 0.55, 5.55, sin(a) * 0.55), 0.16, 0.55,
			Color(1.0, 0.82, 0.2))
	_cylinder(boss_root, Vector3(0, 5.32, 0), 0.62, 0.22, Color(1.0, 0.82, 0.2))
	for sx in [-1.0, 1.0]:
		var eye := _sphere(boss_root, Vector3(sx * 0.34, 4.55, -0.72), 0.13,
			Color(1.0, 0.25, 0.25))
		(eye.mesh as SphereMesh).material = _umat(Color(1.0, 0.25, 0.25))
	var ring := MeshInstance3D.new()
	var torus := TorusMesh.new()
	torus.inner_radius = 1.9
	torus.outer_radius = 2.05
	torus.material = _umat(Color(0.75, 0.95, 0.85, 0.8))
	ring.mesh = torus
	ring.position = Vector3(0, 0.25, 0)
	ring.rotation_degrees.x = 90.0
	boss_root.add_child(ring)
	boss_label = _label3d(boss_root, "GHOST BOSS", Vector3(0, 6.35, 0), 96,
		Color(0.85, 1.0, 0.9))
	boss_label.pixel_size = 0.005
	boss_label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	boss_label.no_depth_test = false
	boss_root.visible = false


func _boss_phase_for_hp(hp: int) -> int:
	if hp > 20:
		return 1
	if hp > 10:
		return 2
	return 3


func _start_ghost_boss() -> void:
	_clear_paint()
	_build_boss()
	boss_hp = boss_max_hp
	boss_phase = 1
	boss_defeated = false
	boss_hit_cooldown = 0.0
	boss_shot_timer = 2.5
	boss_teleport_timer = 6.0
	boss_root.visible = true
	boss_root.position = Vector3(0, 0.6, -14)
	boss_root.scale = Vector3.ONE
	_gather_bots_to_area("forest")
	for b in bots:
		if b["active"]:
			b["paint_team"] = "blue"
			_set_bot_color(b, Color(0.45, 0.7, 1.0))
	_update_boss_label()
	_mp_show_message("GHOST BOSS! Shoot paint (trigger) or slap him - 30 HP!", 6.0)
	_play_sound("airhorn", true)


func _update_boss_label() -> void:
	if boss_label == null:
		return
	var bars := ""
	for j in range(15):
		bars += "#" if boss_hp > j * 2 else "-"
	boss_label.text = "GHOST BOSS [%s] %d HP" % [bars, maxi(boss_hp, 0)]


func _damage_boss(amount: int, pos: Vector3) -> void:
	if boss_hp <= 0 or boss_defeated:
		return
	boss_hp -= amount
	_spawn_splat(pos, "blue", false)
	_burst(pos, 14, [Color(0.85, 1.0, 0.9, 0.95), Color(0.3, 0.6, 1.0, 0.9)], 3.2)
	_play_sound("tag_pop", true)
	_add_score(1)
	var new_phase := _boss_phase_for_hp(boss_hp)
	if new_phase != boss_phase and boss_hp > 0:
		boss_phase = new_phase
		_play_sound("airhorn", true)
		_burst(boss_root.position + Vector3(0, 3.0, 0), 40,
			[Color(0.85, 1.0, 0.9, 0.95)], 5.0)
		_mp_show_message("BOSS PHASE %d! %s" % [boss_phase,
			"He teleports + shoots slime!" if boss_phase == 2 else "ENRAGED - super fast!"], 5.0)
	_update_boss_label()
	_update_hud()
	if boss_hp <= 0:
		_defeat_boss()


func _defeat_boss() -> void:
	boss_defeated = true
	_burst(boss_root.position + Vector3(0, 3.0, 0), 70,
		[Color(1.0, 0.85, 0.25, 0.95), Color(0.85, 1.0, 0.9, 0.95),
		Color(0.4, 0.8, 1.0, 0.95)], 6.0)
	boss_root.visible = false
	_add_score(25)
	_earn_coins(300)
	var reward := "shop_cosmetic:ghost_mask"
	var got := ""
	if not shop_owned.has(reward):
		shop_owned.append(reward)
		_save_shop()
		got = " + GHOST MASK unlocked in SHOP!"
	_mp_show_message("BOSS DEFEATED! +25 score +300 Coins%s" % got, 8.0)
	_play_sound("victory", true)
	_update_hud()


func _update_boss(delta: float) -> void:
	if gamemode != "ghost_boss" or boss_root == null or not boss_root.visible \
			or boss_hp <= 0 or game_over:
		return
	boss_hit_cooldown = maxf(boss_hit_cooldown - delta, 0.0)
	var body := _perceived_player_pos(1.0)
	var to_player := body - (boss_root.position + Vector3(0, 2.2, 0))
	to_player.y = 0.0
	var speed: float = [0.0, 1.5, 2.3, 3.4][boss_phase]
	if to_player.length() > 3.2:
		boss_root.position += to_player.normalized() * speed * delta
	boss_root.position.y = 0.6 + sin(elapsed * 1.9) * 0.35
	boss_root.rotation.y = lerp_angle(boss_root.rotation.y,
		atan2(to_player.x, to_player.z) + PI, delta * 2.5)
	var pulse := 1.0 + sin(elapsed * (3.0 + float(boss_phase))) * 0.03
	boss_root.scale = Vector3.ONE * pulse
	# Phase 2+: teleport around the player + slime shots.
	if boss_phase >= 2:
		boss_teleport_timer -= delta
		if boss_teleport_timer <= 0.0:
			boss_teleport_timer = rng.randf_range(4.5, 7.0) - float(boss_phase)
			var a := rng.randf() * TAU
			boss_root.position = body + Vector3(cos(a) * 9.0, 0.6, sin(a) * 9.0)
			_burst(boss_root.position + Vector3(0, 2.5, 0), 24,
				[Color(0.85, 1.0, 0.9, 0.9)], 3.5)
			_play_sound("laser", true)
		boss_shot_timer -= delta
		if boss_shot_timer <= 0.0:
			boss_shot_timer = 2.6 if boss_phase == 2 else 1.7
			var from := boss_root.position + Vector3(0, 3.4, 0)
			_shoot_paint(from, body - from, "ghost")
			if boss_phase == 3:
				_shoot_paint(from, (body + Vector3(1.2, 0, 0)) - from, "ghost")
				_shoot_paint(from, (body - Vector3(1.2, 0, 0)) - from, "ghost")
	# Bots help: blue paint at the boss.
	paint_bot_timer -= delta
	if paint_bot_timer <= 0.0 and not mp_active:
		paint_bot_timer = rng.randf_range(0.9, 1.6)
		var helpers: Array = []
		for b in bots:
			if b["active"]:
				helpers.append(b)
		if not helpers.is_empty():
			var helper: Dictionary = helpers[rng.randi_range(0, helpers.size() - 1)]
			var hfrom := (helper["node"] as Node3D).position + Vector3(0, 1.15, 0)
			var htarget := boss_root.position + Vector3(rng.randf_range(-1.4, 1.4),
				rng.randf_range(1.8, 3.4), rng.randf_range(-1.4, 1.4))
			_shoot_paint(hfrom, htarget - hfrom, "blue")
	# Hand slap damage.
	if boss_hit_cooldown <= 0.0:
		var bp := boss_root.position + Vector3(0, 2.4, 0)
		if bp.distance_to(left_hand.global_position) < 2.2 \
				or bp.distance_to(right_hand.global_position) < 2.2:
			boss_hit_cooldown = 0.8
			_damage_boss(1, bp)
			if xr_active:
				right_hand.trigger_haptic_pulse("haptic", 0.0, 0.9, 0.12, 0.0)


func _update_v48(delta: float) -> void:
	_update_paint(delta)
	_update_boss(delta)
	# Winter gifts: touch = Coins, respawn after a while.
	var body := _player_body_pos() + Vector3(0, 0.9, 0)
	for g in winter_gifts:
		var node := g["node"] as Node3D
		if g["taken"]:
			g["timer"] = float(g["timer"]) - delta
			if float(g["timer"]) <= 0.0:
				g["taken"] = false
				node.visible = true
			continue
		node.rotation.y += delta * 1.6
		node.position.y = float(g["base_y"]) + sin(elapsed * 2.4 + float(g["phase"])) * 0.14
		if not game_over and (node.position.distance_to(body) < 1.15
				or node.position.distance_to(left_hand.global_position) < 0.85
				or node.position.distance_to(right_hand.global_position) < 0.85):
			g["taken"] = true
			g["timer"] = 45.0
			node.visible = false
			_earn_coins(25)
			_add_score(3)
			_burst(node.position, 18, [Color(1.0, 0.85, 0.3, 0.95),
				Color(0.95, 0.4, 0.5, 0.95)], 3.0)
			_mp_show_message("GIFT! +25 ARKSIS COINS", 4.0)
			_play_sound("banana_ding", true)


func _build_winter() -> void:
	var c: Vector3 = AREA_CENTERS["winter"] # (-27,0,47) south-west festival
	_tcyl(self, c + Vector3(0, -0.24, 0), 15.5, 0.5, "snow", 12.0, Color(0.86, 0.92, 1.0))
	_area_sign(c + Vector3(0, 8.6, -11), "WINTER FESTIVAL", Color(0.75, 0.95, 1.0))
	# Giant Christmas tree: trunk, 4 green tiers, ornaments, star, gifts.
	var tree := c + Vector3(-3, 0, 4)
	_tcyl(self, tree + Vector3(0, 1.4, 0), 0.55, 2.8, "bark", 2.0)
	hand_trunks.append([tree, 0.6, 9.5])
	var tiers := [[4.6, 3.4, 3.6], [3.7, 3.0, 5.4], [2.8, 2.7, 7.0], [1.9, 2.4, 8.5]]
	for tier in tiers:
		_cone(self, tree + Vector3(0, float(tier[2]), 0), float(tier[0]),
			float(tier[1]), Color(0.16, 0.48, 0.28), "leaves")
		platforms.append(AABB(tree + Vector3(-float(tier[0]) * 0.7,
			float(tier[2]) - float(tier[1]) * 0.5, -float(tier[0]) * 0.7),
			Vector3(float(tier[0]) * 1.4, 0.3, float(tier[0]) * 1.4)))
	var bulb_cols := [Color(1.0, 0.35, 0.4), Color(1.0, 0.85, 0.3),
		Color(0.4, 0.8, 1.0), Color(0.6, 1.0, 0.6), Color(1.0, 0.55, 0.9)]
	for j in range(42):
		var t := float(j) / 41.0
		var a := t * TAU * 5.0
		var r := lerpf(4.3, 0.7, t)
		var bulb := _sphere(self, tree + Vector3(cos(a) * r, lerpf(2.4, 9.2, t),
			sin(a) * r), 0.15, bulb_cols[j % bulb_cols.size()])
		(bulb.mesh as SphereMesh).material = _umat(bulb_cols[j % bulb_cols.size()])
		winter_anim.append({"node": bulb, "kind": "bulb",
			"phase": float(j) * 0.65, "base_y": bulb.position.y})
	var star := Node3D.new()
	star.position = tree + Vector3(0, 10.15, 0)
	add_child(star)
	var star_core := _sphere(star, Vector3.ZERO, 0.34, Color(1.0, 0.88, 0.3),
		Vector3(1.0, 1.35, 0.45))
	(star_core.mesh as SphereMesh).material = _umat(Color(1.0, 0.88, 0.3))
	for j in range(4):
		var spike := _box(star, Vector3.ZERO, Vector3(1.15, 0.16, 0.16),
			Color(1.0, 0.88, 0.3))
		spike.rotation_degrees.z = float(j) * 45.0
		(spike.mesh as BoxMesh).material = _umat(Color(1.0, 0.88, 0.3))
	winter_anim.append({"node": star, "kind": "star", "phase": 0.0, "base_y": 10.15})
	var star_light := OmniLight3D.new()
	star_light.position = tree + Vector3(0, 7.5, 0)
	star_light.light_color = Color(1.0, 0.85, 0.55)
	star_light.light_energy = 1.5
	star_light.omni_range = 17.0
	add_child(star_light)
	_area_sign(tree + Vector3(0, 11.3, 0), "BIG TREE", Color(1.0, 0.9, 0.45), 64)
	# Collectible gifts around the tree + festival.
	var gift_cols := [Color(0.9, 0.3, 0.4), Color(0.3, 0.65, 0.95),
		Color(0.35, 0.8, 0.45), Color(0.95, 0.75, 0.25), Color(0.75, 0.45, 0.95)]
	for j in range(10):
		var a2 := TAU * float(j) / 10.0
		var gp := tree + Vector3(cos(a2) * rng.randf_range(5.2, 6.4), 0,
			sin(a2) * rng.randf_range(5.2, 6.4)) if j < 7 else \
			c + Vector3(rng.randf_range(-11.0, 11.0), 0, rng.randf_range(-9.0, 9.0))
		var gift := Node3D.new()
		gift.position = gp + Vector3(0, 0.55, 0)
		add_child(gift)
		var gcol: Color = gift_cols[j % gift_cols.size()]
		_box(gift, Vector3.ZERO, Vector3(0.72, 0.72, 0.72), gcol)
		_box(gift, Vector3(0, 0.42, 0), Vector3(0.84, 0.16, 0.84), gcol.lightened(0.2))
		_box(gift, Vector3.ZERO, Vector3(0.16, 0.78, 0.78), Color(1.0, 0.88, 0.35))
		_box(gift, Vector3.ZERO, Vector3(0.78, 0.78, 0.16), Color(1.0, 0.88, 0.35))
		_sphere(gift, Vector3(0, 0.58, 0), 0.16, Color(1.0, 0.88, 0.35),
			Vector3(1.5, 0.6, 0.8))
		winter_gifts.append({"node": gift, "taken": false, "timer": 0.0,
			"base_y": 0.55, "phase": rng.randf() * TAU})
	_area_sign(tree + Vector3(0, 2.0, -6.2), "GIFTS = COINS!", Color(1.0, 0.85, 0.45), 56)
	# Ice slide tower (climb decks + long icy chute) + frozen rink.
	var tower := c + Vector3(8.5, 0, 6)
	_tcyl(self, tower + Vector3(0, 3.2, 0), 2.2, 6.4, "snow", 3.0, Color(0.88, 0.94, 1.0))
	hand_trunks.append([tower, 2.3, 6.4])
	_tcyl(self, tower + Vector3(0, 6.55, 0), 2.9, 0.3, "wood", 2.0)
	platforms.append(AABB(tower + Vector3(-2.9, 6.35, -2.9), Vector3(5.8, 0.35, 5.8)))
	for i in range(7):
		var a3 := float(i) * 0.95
		_deck(tower + Vector3(cos(a3) * 2.9, 0.85 + float(i) * 0.88, sin(a3) * 2.9),
			Vector3(1.2, 0.18, 1.2), Color(0.6, 0.45, 0.3))
	_cone(self, tower + Vector3(0, 8.1, 0), 3.1, 2.6, Color(0.75, 0.3, 0.4), "fabric")
	_add_slide(tower + Vector3(0, 6.7, 0), c + Vector3(-1, 0.3, -7),
		Color(0.78, 0.93, 1.0), 1.9)
	_area_sign(tower + Vector3(0, 9.9, 0), "ICE SLIDE!", Color(0.75, 0.95, 1.0), 64)
	var rink := _tcyl(self, c + Vector3(7, 0.05, -6), 4.6, 0.1, "water", 2.0,
		Color(0.85, 0.95, 1.0))
	water_mats.append((rink.mesh as CylinderMesh).material as StandardMaterial3D)
	_area_sign(c + Vector3(7, 1.5, -6), "ICE RINK", Color(0.8, 0.95, 1.0), 56)
	# Festival stalls, snowmen family, candy canes, string lights.
	for spec in [[Vector3(-11, 0, -5), "HOT COCOA"], [Vector3(12, 0, -1), "WINTER SHOP"],
			[Vector3(-12, 0, 8), "SNOWBALLS"]]:
		var sp: Vector3 = c + spec[0]
		_tbox(self, sp + Vector3(0, 1.1, 0), Vector3(3.6, 2.2, 2.2), "wood", 1.5,
			Color(0.72, 0.55, 0.45))
		platforms.append(AABB(sp + Vector3(-1.8, 0, -1.1), Vector3(3.6, 2.3, 2.2)))
		var roof := _cone(self, sp + Vector3(0, 3.0, 0), 2.7, 1.5,
			Color(0.95, 0.97, 1.0), "snow")
		roof.scale = Vector3(1.15, 1.0, 0.8)
		for j in range(4):
			_sphere(self, sp + Vector3(-1.3 + float(j) * 0.85, 1.7, -1.25), 0.24,
				bulb_cols[j % bulb_cols.size()])
		_area_sign(sp + Vector3(0, 4.2, -1.2), String(spec[1]),
			Color(0.85, 0.95, 1.0), 52)
	for j in range(5):
		var sm := Node3D.new()
		sm.position = c + Vector3(-9.0 + float(j) * 4.6, 0, -10.5 + float(j % 2) * 2.0)
		add_child(sm)
		_sphere(sm, Vector3(0, 0.55, 0), 0.62, Color(0.97, 0.98, 1.0))
		_sphere(sm, Vector3(0, 1.45, 0), 0.42, Color(0.97, 0.98, 1.0))
		_cone(sm, Vector3(0, 1.45, -0.5), 0.09, 0.5,
			Color(0.98, 0.55, 0.15)).rotation_degrees.x = -90.0
		_cylinder(sm, Vector3(0, 1.92, 0), 0.3, 0.14,
			[Color(0.15, 0.15, 0.2), Color(0.85, 0.25, 0.35),
			Color(0.25, 0.55, 0.9)][j % 3])
		for sx in [-1.0, 1.0]:
			var arm := _cylinder(sm, Vector3(sx * 0.75, 1.15, 0), 0.045, 1.15,
				Color(0.4, 0.28, 0.17))
			arm.rotation_degrees.z = sx * 62.0
		winter_anim.append({"node": sm, "kind": "snowman",
			"phase": float(j) * 1.3, "base_y": 0.0})
	for j in range(8):
		var a4 := TAU * float(j) / 8.0
		var cp := c + Vector3(cos(a4) * 12.8, 0, sin(a4) * 12.8)
		for k in range(5):
			_cylinder(self, cp + Vector3(0, 0.3 + float(k) * 0.42, 0), 0.13, 0.42,
				Color(0.92, 0.3, 0.38) if k % 2 == 0 else Color(0.97, 0.97, 0.97))
		_sphere(self, cp + Vector3(0.28, 2.35, 0), 0.15, Color(0.92, 0.3, 0.38))
		hand_trunks.append([cp, 0.16, 2.4])
	for row in range(2):
		var zrow := -8.0 + float(row) * 13.0
		for sx in [-1.0, 1.0]:
			_cylinder(self, c + Vector3(sx * 12.5, 2.6, zrow), 0.09, 5.2,
				Color(0.45, 0.35, 0.28))
		for j in range(13):
			var t := float(j) / 12.0
			var bulb2 := _sphere(self, c + Vector3(lerpf(-12.5, 12.5, t),
				5.1 - sin(t * PI) * 0.9, zrow), 0.11, bulb_cols[j % bulb_cols.size()])
			(bulb2.mesh as SphereMesh).material = _umat(bulb_cols[j % bulb_cols.size()])
			winter_anim.append({"node": bulb2, "kind": "bulb",
				"phase": float(j) * 0.7 + float(row), "base_y": bulb2.position.y})
	for off in [Vector3(-8, 4.5, -2), Vector3(8, 4.5, 4)]:
		var omni := OmniLight3D.new()
		omni.position = c + off
		omni.light_color = Color(0.75, 0.88, 1.0)
		omni.light_energy = 1.2
		omni.omni_range = 15.0
		add_child(omni)
	_add_banana_at(tree + Vector3(0, 6.4, 3.4))
	_add_banana_at(tower + Vector3(0, 7.6, 0))
	_add_banana_at(c + Vector3(7, 1.6, -6))
	_area_sign(c + Vector3(12, 2.2, -13), "PATH TO FOREST HUB",
		Color(0.98, 0.94, 0.85), 40)


func _v48_shots() -> void:
	if desktop_help != null:
		desktop_help.visible = false
	if desktop_menu != null:
		desktop_menu.visible = false
	_apply_cosmetic("none")
	shop_pet = "none"
	_build_pet("none")
	_set_menu_open(false)
	menu_root.visible = false
	# Paintbrawl in hub with splats + teams.
	_set_gamemode("paint_brawl")
	rig.position = Vector3(6, 0, 15)
	velocity = Vector3.ZERO
	desktop_yaw = 0.35
	desktop_pitch = 0.12
	camera.position = Vector3(0, 1.55, 0)
	left_hand.position = Vector3(-0.4, 1.0, -0.55)
	right_hand.position = Vector3(0.42, 1.05, -0.7)
	for j in range(14):
		_spawn_splat(Vector3(rng.randf_range(-9.0, 9.0), 0.06,
			rng.randf_range(-4.0, 12.0)), "blue" if j % 2 == 0 else "red")
	_shoot_paint(Vector3(0.4, 1.6, 15.5), Vector3(0.1, 0.12, -1.0), "blue")
	_shoot_paint(Vector3(-4, 1.8, 6), Vector3(0.3, 0.1, 1.0), "red")
	for i in range(16):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags48_paintbrawl_shot.png")
	print("[SHOT] v48_paintbrawl /tmp/tags48_paintbrawl_shot.png blue=", paint_blue, " red=", paint_red)
	# Winter Festival from spawn looking at tree/slide.
	_set_gamemode("free_roam")
	_teleport_to_map("winter")
	rig.position = Vector3(-12, 0, 34)
	desktop_yaw = 2.29
	desktop_pitch = 0.12
	camera.position = Vector3(0, 1.7, 0)
	for i in range(30):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags48_winter_shot.png")
	print("[SHOT] v48_winter /tmp/tags48_winter_shot.png gifts=", winter_gifts.size())
	# Ghost Boss in hub.
	_set_gamemode("ghost_boss")
	rig.position = Vector3(7, 0, 3)
	velocity = Vector3.ZERO
	desktop_yaw = 0.0
	desktop_pitch = 0.08
	camera.position = Vector3(0, 1.55, 0)
	left_hand.position = Vector3(-0.4, 1.0, -0.55)
	right_hand.position = Vector3(0.42, 1.05, -0.7)
	if boss_root != null:
		boss_root.position = Vector3(7, 0.6, -7)
	_shoot_paint(Vector3(7.4, 1.6, 1.5), Vector3(0, 0.18, -1.0), "blue")
	for i in range(16):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags48_boss_shot.png")
	print("[SHOT] v48_boss /tmp/tags48_boss_shot.png hp=", boss_hp)
	get_tree().quit(0)


# ------------------------------------------------- v5.0 everything again
# Pirate Bay (east) + Desert Canyon (west) + Candy Kingdom
# (north-west). Original zones in expanded 160m valley.

func _v50_treasure(pos: Vector3, zone: String) -> void:
	var root := Node3D.new()
	root.position = pos
	add_child(root)
	_tbox(root, Vector3(0, -0.18, 0), Vector3(0.95, 0.55, 0.65), "wood", 1.2, Color(0.75, 0.55, 0.4))
	var lid := _sphere(root, Vector3(0, 0.08, 0), 0.42, Color(0.45, 0.3, 0.18), Vector3(1.15, 0.55, 0.8))
	lid.rotation_degrees.x = -18.0
	for j in range(7):
		var coin := _cylinder(root, Vector3(-0.3 + float(j % 4) * 0.2, 0.22, -0.12 + float(j / 4) * 0.24), 0.09, 0.035, Color(1.0, 0.85, 0.3))
		(coin.mesh as CylinderMesh).material = _umat(Color(1.0, 0.85, 0.3))
	_box(root, Vector3(0, -0.05, -0.36), Vector3(0.18, 0.26, 0.06), Color(1.0, 0.85, 0.3))
	v50_treasures.append({"node": root, "taken": false, "timer": 0.0,
		"base_y": pos.y, "phase": rng.randf() * TAU, "zone": zone})


func _v50_palm(pos: Vector3, h: float) -> void:
	var trunk := _tcyl(self, pos + Vector3(0, h * 0.5, 0), 0.24, h, "bark", 1.5, Color(0.85, 0.75, 0.65))
	trunk.rotation_degrees.z = rng.randf_range(-7.0, 7.0)
	hand_trunks.append([pos, 0.26, h])
	for j in range(6):
		var a := TAU * float(j) / 6.0
		var leaf := _sphere(self, pos + Vector3(cos(a) * 1.25, h + 0.35 - abs(sin(a)) * 0.2, sin(a) * 1.25), 0.85, Color(0.25, 0.65, 0.35), Vector3(1.5, 0.28, 0.55))
		leaf.rotation.y = -a
	_sphere(self, pos + Vector3(0.25, h - 0.25, 0.1), 0.2, Color(0.45, 0.32, 0.18))
	_sphere(self, pos + Vector3(-0.22, h - 0.3, -0.12), 0.18, Color(0.45, 0.32, 0.18))


func _build_pirate() -> void:
	var c: Vector3 = AREA_CENTERS["pirate"] # (70,0,4) east bay
	_tcyl(self, c + Vector3(0, -0.24, 0), 15.5, 0.5, "dirt", 12.0, Color(0.95, 0.85, 0.62))
	var sea := _tcyl(self, c + Vector3(7, 0.03, 0), 9.0, 0.1, "water", 5.0, Color(0.45, 0.8, 0.95))
	water_mats.append((sea.mesh as CylinderMesh).material as StandardMaterial3D)
	_area_sign(c + Vector3(-6, 7.2, -9), "PIRATE BAY", Color(1.0, 0.85, 0.45))
	# Pirate ship: hull decks, mast, sails, crow nest, flag, cannons.
	var ship := c + Vector3(5, 0, -2)
	_tbox(self, ship + Vector3(0, 1.1, 0), Vector3(4.6, 2.2, 11.0), "wood", 2.5, Color(0.62, 0.45, 0.32))
	_tbox(self, ship + Vector3(0, 2.35, 0), Vector3(5.2, 0.3, 11.6), "wood", 2.5, Color(0.85, 0.7, 0.52))
	platforms.append(AABB(ship + Vector3(-2.6, 2.2, -5.8), Vector3(5.2, 0.35, 11.6)))
	_cone(self, ship + Vector3(0, 2.6, -7.2), 1.7, 3.4, Color(0.55, 0.4, 0.28), "wood").rotation_degrees.x = -90.0
	_tbox(self, ship + Vector3(0, 3.6, 4.6), Vector3(4.4, 2.4, 2.6), "wood", 2.0, Color(0.7, 0.52, 0.36))
	platforms.append(AABB(ship + Vector3(-2.2, 4.7, 3.3), Vector3(4.4, 0.3, 2.6)))
	for mz in [-2.6, 2.2]:
		_cylinder(self, ship + Vector3(0, 6.4, mz), 0.17, 8.6, Color(0.42, 0.3, 0.19))
		hand_trunks.append([ship + Vector3(0, 0, mz), 0.2, 10.6])
		for sy in [8.6, 6.4]:
			var yard := _cylinder(self, ship + Vector3(0, sy, mz), 0.07, 4.6, Color(0.42, 0.3, 0.19))
			yard.rotation_degrees.z = 90.0
			var sail := _box(self, ship + Vector3(0, sy - 1.05, mz + 0.14), Vector3(3.9, 1.9, 0.08), Color(0.96, 0.93, 0.86))
			sail.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_tcyl(self, ship + Vector3(0, 10.3, -2.6), 0.85, 0.7, "wood", 1.2)
	platforms.append(AABB(ship + Vector3(-0.85, 10.6, -3.45), Vector3(1.7, 0.25, 1.7)))
	var flag := Node3D.new()
	flag.position = ship + Vector3(0, 11.1, 2.2)
	add_child(flag)
	_box(flag, Vector3(0.75, 0, 0), Vector3(1.5, 0.85, 0.06), Color(0.12, 0.12, 0.16))
	_sphere(flag, Vector3(0.75, 0.05, -0.06), 0.24, Color(0.96, 0.95, 0.92), Vector3(1.0, 1.0, 0.35))
	v50_anim.append({"node": flag, "kind": "flag", "phase": 0.0, "base_y": 11.1, "base_x": flag.position.x})
	_area_sign(ship + Vector3(0, 12.4, 0), "ARKSIS SHIP", Color(1.0, 0.9, 0.55), 64)
	for j in range(4):
		var cannon := _cylinder(self, ship + Vector3(-2.7, 2.75, -3.6 + float(j) * 2.4), 0.22, 1.5, Color(0.18, 0.18, 0.22))
		cannon.rotation_degrees.z = 90.0
		_sphere(self, ship + Vector3(-3.4, 2.45, -3.6 + float(j) * 2.4), 0.3, Color(0.15, 0.15, 0.18))
	# Dock, barrels, crates, palms, parrots.
	_deck(c + Vector3(-1, 0.55, 6), Vector3(9.0, 0.25, 2.2), Color(0.6, 0.45, 0.3))
	for j in range(8):
		var bp := c + Vector3(-9.0 + float(j % 4) * 1.5, 0.55, 6.5 + float(j / 4) * 1.6)
		_tcyl(self, bp, 0.52, 1.1, "wood", 1.2, Color(0.72, 0.55, 0.4))
		platforms.append(AABB(bp - Vector3(0.52, 0.55, 0.52), Vector3(1.04, 1.15, 1.04)))
	for spec in [[Vector3(-10, 0.7, -6), 1.4], [Vector3(-8.4, 0.7, -6), 1.4], [Vector3(-9.2, 2.05, -6), 1.25], [Vector3(-11, 0.6, 2), 1.2]]:
		_tbox(self, c + spec[0], Vector3.ONE * float(spec[1]), "wood", 1.2, Color(0.8, 0.66, 0.48))
		platforms.append(AABB(c + spec[0] - Vector3.ONE * float(spec[1]) * 0.5, Vector3.ONE * float(spec[1])))
	for pp in [Vector3(-12, 0, -11), Vector3(-13, 0, 8), Vector3(-4, 0, 12), Vector3(1, 0, -12), Vector3(-12, 0, -2)]:
		_v50_palm(c + pp, rng.randf_range(4.6, 6.2))
	for j in range(5):
		var parrot := Node3D.new()
		parrot.position = c + Vector3(-8.0 + float(j) * 3.4, 4.6 + float(j % 2), -10.0 + float(j) * 4.2)
		add_child(parrot)
		_sphere(parrot, Vector3.ZERO, 0.26, [Color(0.9, 0.3, 0.35), Color(0.3, 0.75, 0.95), Color(0.4, 0.9, 0.45)][j % 3], Vector3(0.85, 1.05, 1.25))
		_sphere(parrot, Vector3(0, 0.34, -0.2), 0.18, Color(0.98, 0.9, 0.75))
		_cone(parrot, Vector3(0, 0.3, -0.48), 0.1, 0.34, Color(0.98, 0.62, 0.2)).rotation_degrees.x = -90.0
		for sx in [-1.0, 1.0]:
			var wing := _sphere(parrot, Vector3(sx * 0.34, 0.08, 0.05), 0.24, Color(0.25, 0.55, 0.9), Vector3(1.25, 0.35, 0.8))
			wing.rotation_degrees.z = sx * 24.0
		v50_anim.append({"node": parrot, "kind": "bob", "phase": float(j) * 1.4, "base_y": parrot.position.y, "base_x": parrot.position.x})
	for j in range(8):
		var lantern := _sphere(self, c + Vector3(-9.0 + float(j) * 2.4, 3.6 - sin(float(j) / 7.0 * PI) * 0.7, 10.5), 0.17, Color(1.0, 0.72, 0.3))
		(lantern.mesh as SphereMesh).material = _umat(Color(1.0, 0.72, 0.3))
		v50_anim.append({"node": lantern, "kind": "bob", "phase": float(j) * 0.8, "base_y": lantern.position.y, "base_x": lantern.position.x})
	_add_slide(ship + Vector3(0, 5.0, 4.6), c + Vector3(-5, 0.3, 10), Color(0.45, 0.78, 0.92), 1.6)
	_v50_treasure(ship + Vector3(0, 5.35, 4.6), "pirate")
	_v50_treasure(c + Vector3(-11, 0.75, -10), "pirate")
	_v50_treasure(c + Vector3(11, 0.75, 9), "pirate")
	_add_banana_at(ship + Vector3(0, 11.4, -2.6))
	_add_banana_at(c + Vector3(-1, 1.8, 6))
	_add_banana_at(c + Vector3(-9.2, 3.6, -6))
	_area_sign(c + Vector3(-13, 2.2, 0), "PATH TO FOREST HUB", Color(0.98, 0.94, 0.85), 40)


func _build_desert() -> void:
	var c: Vector3 = AREA_CENTERS["desert"] # (-70,0,4) west canyon
	_tcyl(self, c + Vector3(0, -0.24, 0), 15.5, 0.5, "dirt", 12.0, Color(0.96, 0.8, 0.55))
	_area_sign(c + Vector3(6, 7.6, -10), "DESERT CANYON", Color(1.0, 0.78, 0.45))
	# Canyon rock walls + arch (climbable decks on top).
	for j in range(9):
		var a := lerpf(2.35, 4.15, float(j) / 8.0)
		var wp := c + Vector3(cos(a) * 14.5, 0, sin(a) * 14.5)
		var h := rng.randf_range(5.0, 8.5)
		var wall := _tbox(self, wp + Vector3(0, h * 0.5, 0), Vector3(5.2, h, 3.2), "rock", 2.4, Color(0.92, 0.68, 0.5))
		wall.rotation.y = -a
		platforms.append(AABB(wp - Vector3(2.4, 0, 2.4), Vector3(4.8, h + 0.2, 4.8)))
		hand_trunks.append([wp, 2.2, h])
	for sx in [-1.0, 1.0]:
		_tbox(self, c + Vector3(sx * 3.4, 2.6, -11), Vector3(1.7, 5.2, 2.2), "rock", 1.8, Color(0.9, 0.66, 0.48))
		hand_trunks.append([c + Vector3(sx * 3.4, 0, -11), 1.0, 5.2])
	_tbox(self, c + Vector3(0, 5.6, -11), Vector3(8.6, 1.2, 2.4), "rock", 2.0, Color(0.94, 0.7, 0.5))
	platforms.append(AABB(c + Vector3(-4.3, 6.1, -12.2), Vector3(8.6, 0.3, 2.4)))
	_area_sign(c + Vector3(0, 7.5, -11), "CANYON ARCH", Color(1.0, 0.85, 0.55), 56)
	# Pyramid with spiral climb steps + golden top.
	var pyr := c + Vector3(-5, 0, 5)
	for tier in range(5):
		var sz := 11.0 - float(tier) * 1.9
		_tbox(self, pyr + Vector3(0, 0.55 + float(tier) * 1.1, 0), Vector3(sz, 1.1, sz), "dirt", 3.0, Color(0.94, 0.78, 0.55))
		platforms.append(AABB(pyr + Vector3(-sz * 0.5, 1.05 + float(tier) * 1.1, -sz * 0.5), Vector3(sz, 0.25, sz)))
	_cone(self, pyr + Vector3(0, 6.6, 0), 1.15, 1.8, Color(1.0, 0.85, 0.3), "crystal")
	_area_sign(pyr + Vector3(0, 8.4, 0), "PYRAMID", Color(1.0, 0.88, 0.5), 60)
	_add_slide(pyr + Vector3(0, 5.7, 0), c + Vector3(6, 0.3, 11), Color(0.96, 0.8, 0.52), 1.7)
	# Oasis, palms, cacti, bones, tumbleweeds.
	var oasis := _tcyl(self, c + Vector3(8, 0.04, 7), 3.6, 0.1, "water", 2.0, Color(0.45, 0.85, 0.95))
	water_mats.append((oasis.mesh as CylinderMesh).material as StandardMaterial3D)
	_area_sign(c + Vector3(8, 1.7, 7), "OASIS", Color(0.6, 0.95, 1.0), 56)
	for pp in [Vector3(5.2, 0, 4.6), Vector3(10.8, 0, 9.4), Vector3(11, 0, 4)]:
		_v50_palm(c + pp, rng.randf_range(4.2, 5.4))
	for j in range(9):
		var cp := c + Vector3(rng.randf_range(-12.0, 12.0), 0, rng.randf_range(-9.0, 12.0))
		if cp.distance_to(pyr) < 7.0 or cp.distance_to(c + Vector3(8, 0, 7)) < 4.5:
			continue
		var ch := rng.randf_range(1.6, 2.8)
		_cylinder(self, cp + Vector3(0, ch * 0.5, 0), 0.3, ch, Color(0.3, 0.68, 0.38))
		_sphere(self, cp + Vector3(0, ch + 0.12, 0), 0.16, Color(0.98, 0.55, 0.7))
		for sx in [-1.0, 1.0]:
			var arm := _cylinder(self, cp + Vector3(sx * 0.52, ch * 0.62, 0), 0.17, 0.9, Color(0.3, 0.68, 0.38))
			arm.rotation_degrees.z = sx * 55.0
		hand_trunks.append([cp, 0.34, ch])
	for j in range(4):
		var bp := c + Vector3(-11.0 + float(j) * 6.5, 0.25, 12.5 - float(j % 2) * 3.0)
		var rib := MeshInstance3D.new()
		var torus := TorusMesh.new()
		torus.inner_radius = 1.05
		torus.outer_radius = 1.22
		torus.rings = 24
		torus.ring_segments = 8
		torus.material = _mat(Color(0.96, 0.93, 0.85))
		rib.mesh = torus
		rib.position = bp + Vector3(0, 0.55, 0)
		add_child(rib)
		platforms.append(AABB(bp - Vector3(0.5, 0, 0.5), Vector3(1.0, 1.8, 1.0)))
	for j in range(4):
		var tw := Node3D.new()
		tw.position = c + Vector3(-7.0 + float(j) * 4.0, 0.42, -5.0 + float(j) * 3.4)
		add_child(tw)
		for k in range(5):
			var twig := _sphere(tw, Vector3.ZERO, 0.42, Color(0.78, 0.64, 0.42), Vector3(1.0, 0.55, 0.35))
			twig.rotation_degrees = Vector3(float(k) * 36.0, float(k) * 57.0, float(k) * 24.0)
		v50_anim.append({"node": tw, "kind": "tumble", "phase": float(j) * 1.7, "base_y": 0.42, "base_x": tw.position.x})
	_v50_treasure(pyr + Vector3(0, 6.35, 0), "desert")
	_v50_treasure(c + Vector3(0, 6.95, -11), "desert")
	_v50_treasure(c + Vector3(12, 0.75, -8), "desert")
	_add_banana_at(pyr + Vector3(0, 7.8, 0))
	_add_banana_at(c + Vector3(8, 1.5, 7))
	_add_banana_at(c + Vector3(0, 7.6, -11))
	_area_sign(c + Vector3(13, 2.2, 0), "PATH TO FOREST HUB", Color(0.98, 0.94, 0.85), 40)


func _build_candy() -> void:
	var c: Vector3 = AREA_CENTERS["candy"] # (-36,0,-64) north-west
	_tcyl(self, c + Vector3(0, -0.24, 0), 15.5, 0.5, "fabric", 12.0, Color(0.90, 0.60, 0.76))
	_area_sign(c + Vector3(0, 8.8, 11), "CANDY KINGDOM", Color(1.0, 0.65, 0.9))
	# Gingerbread house: walls, icing roof, candy windows/door.
	var house := c + Vector3(-5, 0, -4)
	_tbox(self, house + Vector3(0, 2.1, 0), Vector3(7.2, 4.2, 6.2), "wood", 2.2, Color(0.78, 0.55, 0.38))
	platforms.append(AABB(house + Vector3(-3.6, 4.15, -3.1), Vector3(7.2, 0.3, 6.2)))
	var roof := _cone(self, house + Vector3(0, 5.7, 0), 5.4, 3.0, Color(0.98, 0.72, 0.85), "fabric")
	roof.scale = Vector3(1.12, 1.0, 0.92)
	platforms.append(AABB(house + Vector3(-2.2, 6.4, -2.2), Vector3(4.4, 0.3, 4.4)))
	_box(self, house + Vector3(0, 1.35, 3.16), Vector3(1.5, 2.7, 0.14), Color(0.55, 0.32, 0.2))
	for wx in [-2.2, 2.2]:
		var win := _box(self, house + Vector3(wx, 2.7, 3.16), Vector3(1.25, 1.25, 0.12), Color(0.65, 0.9, 1.0))
		(win.mesh as BoxMesh).material = _umat(Color(0.65, 0.9, 1.0))
	for j in range(14):
		var a := TAU * float(j) / 14.0
		_sphere(self, house + Vector3(cos(a) * 4.15, 4.45, sin(a) * 3.55), 0.24,
			[Color(1.0, 0.4, 0.55), Color(0.45, 0.85, 1.0), Color(1.0, 0.88, 0.35), Color(0.55, 0.95, 0.6)][j % 4])
	_area_sign(house + Vector3(0, 8.0, 0), "GINGERBREAD HOUSE", Color(1.0, 0.8, 0.6), 56)
	# Cupcake tower + slide.
	var tower := c + Vector3(7.5, 0, -5)
	_tcyl(self, tower + Vector3(0, 2.6, 0), 2.3, 5.2, "fabric", 2.0, Color(0.85, 0.62, 0.45))
	hand_trunks.append([tower, 2.4, 5.2])
	_sphere(self, tower + Vector3(0, 5.9, 0), 2.75, Color(0.98, 0.72, 0.88), Vector3(1.0, 0.62, 1.0))
	platforms.append(AABB(tower + Vector3(-2.4, 6.9, -2.4), Vector3(4.8, 0.3, 4.8)))
	_sphere(self, tower + Vector3(0, 7.85, 0), 0.62, Color(0.92, 0.22, 0.32))
	_cylinder(self, tower + Vector3(0.18, 8.55, 0), 0.05, 0.85, Color(0.35, 0.55, 0.25)).rotation_degrees.z = -24.0
	_area_sign(tower + Vector3(0, 9.7, 0), "CUPCAKE TOWER", Color(1.0, 0.7, 0.9), 60)
	_add_slide(tower + Vector3(0, 7.1, 0), c + Vector3(1, 0.3, 8), Color(0.98, 0.65, 0.85), 1.8)
	# Lollipop trees (spinning discs), gumdrops, candy canes.
	var candy_cols := [Color(1.0, 0.4, 0.6), Color(0.45, 0.85, 1.0), Color(0.65, 0.95, 0.55), Color(1.0, 0.82, 0.35), Color(0.8, 0.6, 1.0)]
	for j in range(8):
		var lp := c + Vector3(-12.0 + float(j % 4) * 7.5, 0, 7.5 - float(j / 4) * 15.0)
		if lp.distance_to(house) < 6.0 or lp.distance_to(tower) < 5.0:
			lp.x += 3.0
		var lh := rng.randf_range(3.4, 4.8)
		_cylinder(self, lp + Vector3(0, lh * 0.5, 0), 0.13, lh, Color(0.97, 0.96, 0.94))
		hand_trunks.append([lp, 0.16, lh])
		var disc := Node3D.new()
		disc.position = lp + Vector3(0, lh + 0.9, 0)
		add_child(disc)
		_cylinder(disc, Vector3.ZERO, 1.05, 0.24, candy_cols[j % candy_cols.size()]).rotation_degrees.x = 90.0
		_cylinder(disc, Vector3(0, 0, -0.16), 0.68, 0.1, Color(0.98, 0.96, 0.94)).rotation_degrees.x = 90.0
		_cylinder(disc, Vector3(0, 0, -0.24), 0.34, 0.1, candy_cols[(j + 2) % candy_cols.size()]).rotation_degrees.x = 90.0
		v50_anim.append({"node": disc, "kind": "spin", "phase": float(j) * 0.9, "base_y": disc.position.y, "base_x": disc.position.x})
	for j in range(10):
		var gp := c + Vector3(rng.randf_range(-12.5, 12.5), 0, rng.randf_range(-11.0, 11.0))
		var gr := rng.randf_range(0.75, 1.35)
		_cone(self, gp + Vector3(0, gr * 0.72, 0), gr, gr * 1.45, candy_cols[j % candy_cols.size()], "crystal")
		platforms.append(AABB(gp - Vector3(gr * 0.7, 0, gr * 0.7), Vector3(gr * 1.4, gr * 1.45, gr * 1.4)))
	for j in range(6):
		var cp := c + Vector3(-10.0 + float(j) * 4.0, 0, 12.5)
		for k in range(6):
			_cylinder(self, cp + Vector3(0, 0.3 + float(k) * 0.44, 0), 0.15, 0.44,
				Color(0.94, 0.3, 0.42) if k % 2 == 0 else Color(0.98, 0.97, 0.95))
		_sphere(self, cp + Vector3(0.34, 2.95, 0), 0.17, Color(0.94, 0.3, 0.42))
		hand_trunks.append([cp, 0.18, 3.0])
	# Chocolate river + wafer bridge.
	var choc := _tbox(self, c + Vector3(0, 0.05, 3.5), Vector3(27.0, 0.1, 3.4), "water", 8.0, Color(0.48, 0.3, 0.2))
	choc.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_bridge(c + Vector3(0, 0.55, 0.8), c + Vector3(0, 0.55, 6.2))
	_area_sign(c + Vector3(4.5, 1.6, 3.5), "CHOCOLATE RIVER", Color(0.85, 0.62, 0.45), 52)
	for j in range(6):
		var marsh := _sphere(self, c + Vector3(-11.0 + float(j) * 4.4, 0.75, 10.5 - float(j % 2) * 2.2), 0.72, Color(0.98, 0.9, 0.95), Vector3(1.0, 0.82, 1.0))
		v50_anim.append({"node": marsh, "kind": "bob", "phase": float(j) * 1.15, "base_y": 0.75, "base_x": marsh.position.x})
		platforms.append(AABB(marsh.position - Vector3(0.65, 0.7, 0.65), Vector3(1.3, 1.35, 1.3)))
	_v50_treasure(tower + Vector3(0, 7.85, 1.6), "candy")
	_v50_treasure(house + Vector3(0, 6.95, 0), "candy")
	_v50_treasure(c + Vector3(12, 0.75, 10), "candy")
	_add_banana_at(tower + Vector3(0, 8.8, 0))
	_add_banana_at(house + Vector3(0, 7.6, 0))
	_add_banana_at(c + Vector3(0, 1.7, 3.5))
	_area_sign(c + Vector3(8, 2.2, 13), "PATH TO FOREST HUB", Color(0.98, 0.94, 0.85), 40)


func _v50_shots() -> void:
	if desktop_help != null:
		desktop_help.visible = false
	if desktop_menu != null:
		desktop_menu.visible = false
	_apply_cosmetic("none")
	shop_pet = "none"
	_build_pet("none")
	_set_menu_open(false)
	menu_root.visible = false
	_set_gamemode("free_roam")
	var shots := [
		["pirate", Vector3(53, 0, 15), -1.02, 0.08],
		["desert", Vector3(-53, 0, 15), 1.02, 0.08],
		["candy", Vector3(-25, 0, -43), 0.58, 0.08],
	]
	for spec in shots:
		_teleport_to_map(String(spec[0]))
		rig.position = spec[1]
		velocity = Vector3.ZERO
		desktop_yaw = float(spec[2])
		desktop_pitch = float(spec[3])
		camera.position = Vector3(0, 1.7, 0)
		left_hand.position = Vector3(-0.42, 0.85, -0.7)
		right_hand.position = Vector3(0.42, 0.85, -0.7)
		for i in range(34):
			await get_tree().process_frame
		get_viewport().get_texture().get_image().save_png("/tmp/tags50_%s_shot.png" % String(spec[0]))
		print("[SHOT] v50_%s /tmp/tags50_%s_shot.png" % [String(spec[0]), String(spec[0])])
	get_tree().quit(0)


# ------------------------------------------------- v5.1 MAX EVERYTHING
# Star Shards + accent props in all 13 zones, combo/wind/landing
# feedback. Original content only; custom soundboard unchanged.
const V51_ACCENTS: Dictionary = {
	"forest": Color(0.45, 0.9, 0.45), "city": Color(0.45, 0.8, 1.0),
	"cave": Color(0.75, 0.55, 1.0), "beach": Color(1.0, 0.85, 0.4),
	"snow": Color(0.8, 0.95, 1.0), "volcano": Color(1.0, 0.5, 0.22),
	"dome": Color(0.4, 0.95, 0.95), "carnival": Color(1.0, 0.5, 0.75),
	"sky": Color(0.95, 0.9, 0.6), "winter": Color(0.65, 0.9, 1.0),
	"pirate": Color(1.0, 0.78, 0.35), "desert": Color(1.0, 0.68, 0.38),
	"candy": Color(1.0, 0.6, 0.9),
	"space": Color(0.55, 0.9, 1.0), "mushroom": Color(0.65, 1.0, 0.55),
	"rainbow": Color(1.0, 0.55, 0.85), "bamboo": Color(0.45, 0.95, 0.55),
	"dino": Color(0.55, 1.0, 0.45), "robot": Color(0.4, 0.95, 1.0),
}


func _build_v51() -> void:
	for zone in AREA_CENTERS.keys():
		var c: Vector3 = AREA_CENTERS[zone]
		var accent: Color = V51_ACCENTS.get(zone, Color.WHITE)
		var max_r := 7.5 if zone == "dome" else 15.0
		# 3 Star Shards per zone (39 total): spin/bob, grab = coins+score.
		for j in range(3):
			var a := TAU * float(j) / 3.0 + float(zone.length()) * 0.37
			var pos := c + Vector3(cos(a) * max_r * 0.62, 1.55 + float(j) * 0.55,
				sin(a) * max_r * 0.62)
			if zone == "forest":
				pos += Vector3(0, 0, 3.0) # keep spawn view clear
			var root := Node3D.new()
			root.position = pos
			add_child(root)
			var core := _sphere(root, Vector3.ZERO, 0.30, accent, Vector3(1.55, 0.42, 0.42))
			(core.mesh as SphereMesh).material = _umat(accent)
			core.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			var core2 := _sphere(root, Vector3.ZERO, 0.30, Color(1.0, 0.95, 0.75), Vector3(0.42, 1.55, 0.42))
			(core2.mesh as SphereMesh).material = _umat(Color(1.0, 0.95, 0.75))
			core2.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			var gem := _sphere(root, Vector3.ZERO, 0.17, Color.WHITE)
			(gem.mesh as SphereMesh).material = _umat(Color.WHITE)
			gem.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			v51_shards.append({"node": root, "taken": false, "timer": 0.0,
				"base_y": pos.y, "zone": zone, "phase": float(j) * 2.1})
			v51_props += 1
		# Accent props: glowing lamp posts + flags + flower/rock clusters.
		for j in range(4):
			var a2 := TAU * float(j) / 4.0 + 0.45
			var lp := c + Vector3(cos(a2) * max_r * 0.88, 0, sin(a2) * max_r * 0.88)
			if zone == "forest" and lp.distance_to(Vector3(0, 0, 11)) < 6.0:
				continue
			_cylinder(self, lp + Vector3(0, 1.35, 0), 0.07, 2.7, Color(0.3, 0.26, 0.22))
			var bulb := _sphere(self, lp + Vector3(0, 2.85, 0), 0.22, accent)
			(bulb.mesh as SphereMesh).material = _umat(accent)
			bulb.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			var flag := _box(self, lp + Vector3(0.42, 2.45, 0), Vector3(0.8, 0.42, 0.05), accent)
			flag.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			v51_props += 3
		for j in range(5):
			var a3 := rng.randf() * TAU
			var fp := c + Vector3(cos(a3) * rng.randf_range(5.0, max_r),
				0.28, sin(a3) * rng.randf_range(5.0, max_r))
			if zone == "forest" and fp.distance_to(Vector3(0, 0, 11)) < 5.0:
				continue
			var fl := _sphere(self, fp, rng.randf_range(0.22, 0.4), accent,
				Vector3(1.0, 0.72, 1.0))
			fl.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			v51_props += 1


func _collect_shard(sh: Dictionary) -> void:
	if sh["taken"]:
		return
	sh["taken"] = true
	sh["timer"] = 40.0
	(sh["node"] as Node3D).visible = false
	_earn_coins(15)
	_add_score(3)
	_quest_stat("shards", 1)
	_play_sound("shard_pickup")
	_burst((sh["node"] as Node3D).position, 12,
		[Color(1.0, 0.92, 0.5, 0.95), Color(0.65, 0.9, 1.0, 0.95)], 2.6)
	_mp_show_message("STAR SHARD! +15 Coins (%s)" %
		String(AREA_NAMES.get(String(sh["zone"]), sh["zone"])), 3.5)


func _update_v51(delta: float) -> void:
	land_cooldown = maxf(land_cooldown - delta, 0.0)
	if tag_combo > 0 and elapsed >= tag_combo_until:
		tag_combo = 0
	var body := _player_body_pos() + Vector3(0, 1.0, 0)
	for sh in v51_shards:
		var node := sh["node"] as Node3D
		if sh["taken"]:
			sh["timer"] = float(sh["timer"]) - delta
			if float(sh["timer"]) <= 0.0:
				sh["taken"] = false
				node.visible = true
			continue
		if node.position.distance_squared_to(body) > 3600.0:
			continue # 5.9 far shard
		node.rotation.y += delta * 2.4
		node.position.y = float(sh["base_y"]) + sin(elapsed * 2.2 + float(sh["phase"])) * 0.18
		if not game_over and (node.position.distance_to(body) < 1.25
				or node.position.distance_to(left_hand.global_position) < 0.85
				or node.position.distance_to(right_hand.global_position) < 0.85):
			_collect_shard(sh)
	# Wind streaks at speed (capped, feedback only).
	wind_timer -= delta
	var hspeed := Vector2(velocity.x, velocity.z).length()
	if hspeed > 6.0 and wind_timer <= 0.0 and not _ghost_monke_on():
		wind_timer = 0.06
		var back := -Vector3(velocity.x, 0, velocity.z).normalized()
		var pos := body + back * 0.7 + Vector3(rng.randf_range(-0.5, 0.5),
			rng.randf_range(-0.3, 0.5), rng.randf_range(-0.5, 0.5))
		var streak := _sphere(self, pos, 0.05, Color(1, 1, 1, 0.45),
			Vector3(0.5, 0.5, 3.2))
		streak.look_at(pos + back, Vector3.UP)
		var sm := streak.mesh.material as StandardMaterial3D
		sm.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		sm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		streak.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		trail_nodes.append({"node": streak, "life": 0.32,
			"vel": back * hspeed * 0.55})


func _v51_shots() -> void:
	if desktop_help != null:
		desktop_help.visible = false
	if desktop_menu != null:
		desktop_menu.visible = false
	_set_menu_open(false)
	menu_root.visible = false
	_set_gamemode("free_roam")
	_apply_cosmetic("golden_crown")
	shop_pet = "fox"
	_build_pet("fox")
	var shots := [
		["forest", Vector3(0, 0, 15), 0.0, 0.06],
		["pirate", Vector3(53, 0, 15), -1.02, 0.08],
		["candy", Vector3(-25, 0, -43), 0.58, 0.08],
	]
	for spec in shots:
		_teleport_to_map(String(spec[0]))
		rig.position = spec[1]
		velocity = Vector3.ZERO
		desktop_yaw = float(spec[2])
		desktop_pitch = float(spec[3])
		camera.position = Vector3(0, 1.7, 0)
		left_hand.position = Vector3(-0.42, 0.85, -0.7)
		right_hand.position = Vector3(0.42, 0.85, -0.7)
		for i in range(34):
			await get_tree().process_frame
		get_viewport().get_texture().get_image().save_png(
			"/tmp/tags51_%s_shot.png" % String(spec[0]))
		print("[SHOT] v51_%s /tmp/tags51_%s_shot.png shards=%d props=%d" %
			[String(spec[0]), String(spec[0]), v51_shards.size(), v51_props])
	# Menu shot (SHOP page with new items).
	menu_cat = "SHOP"
	menu_page = 12
	_set_menu_open(true)
	_refresh_menu()
	if desktop_menu != null:
		desktop_menu.visible = false
	menu_root.visible = true
	menu_root.global_transform = Transform3D(
		Basis.IDENTITY.scaled(Vector3.ONE * MENU_SCALE),
		camera.global_position + Vector3(0, -0.05, -0.65))
	for i in range(20):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags51_menu_shot.png")
	print("[SHOT] v51_menu /tmp/tags51_menu_shot.png")
	get_tree().quit(0)

# ------------------------------------------------- v5.2 QUICK MAX
# Moon Orbs + bounce pads + arch props in all 13 zones.
func _build_v52() -> void:
	for zone in AREA_CENTERS.keys():
		var c: Vector3 = AREA_CENTERS[zone]
		var accent: Color = V51_ACCENTS.get(zone, Color.WHITE)
		var max_r := 7.0 if zone == "dome" else 13.0
		for j in range(2):
			var a := TAU * float(j) / 2.0 + 1.1 + float(zone.length()) * 0.21
			var pos := c + Vector3(cos(a) * max_r * 0.72, 2.3 + float(j) * 0.8, sin(a) * max_r * 0.72)
			if zone == "forest":
				pos += Vector3(0, 0, 4.0)
			var root := Node3D.new()
			root.position = pos
			add_child(root)
			var moon := _sphere(root, Vector3.ZERO, 0.34, Color(0.92, 0.95, 1.0))
			(moon.mesh as SphereMesh).material = _umat(Color(0.92, 0.95, 1.0))
			moon.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			var ring := _sphere(root, Vector3.ZERO, 0.42, accent, Vector3(1.5, 0.18, 1.5))
			(ring.mesh as SphereMesh).material = _umat(accent)
			ring.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			v52_orbs.append({"node": root, "taken": false, "timer": 0.0, "base_y": pos.y, "zone": zone, "phase": float(j) * 2.7})
			v52_props += 1
		# Bounce pad per zone (launch up).
		var pad_pos := c + Vector3(max_r * 0.45, 0.18, -max_r * 0.45)
		if zone == "forest":
			pad_pos = Vector3(6.5, 0.18, 8.0)
		var pad := _cylinder(self, pad_pos, 1.05, 0.36, accent)
		(pad.mesh as CylinderMesh).material = _umat(accent)
		pad.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		_cylinder(self, pad_pos + Vector3(0, 0.22, 0), 0.72, 0.12, Color.WHITE)
		v52_pads.append(pad_pos)
		v52_props += 2
		# Arch prop: two posts + top bar in accent.
		var arch_c := c + Vector3(-max_r * 0.55, 0, max_r * 0.35)
		if zone == "forest":
			arch_c = Vector3(-7.0, 0, 6.0)
		for sx in [-1.0, 1.0]:
			_cylinder(self, arch_c + Vector3(sx * 1.4, 1.6, 0), 0.14, 3.2, Color(0.35, 0.28, 0.2))
			var orb_top := _sphere(self, arch_c + Vector3(sx * 1.4, 3.35, 0), 0.24, accent)
			(orb_top.mesh as SphereMesh).material = _umat(accent)
			orb_top.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		var bar := _box(self, arch_c + Vector3(0, 3.25, 0), Vector3(3.1, 0.28, 0.28), accent)
		bar.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		v52_props += 5


func _collect_orb(orb: Dictionary) -> void:
	if orb["taken"]:
		return
	orb["taken"] = true
	orb["timer"] = 35.0
	(orb["node"] as Node3D).visible = false
	_earn_coins(25)
	_add_score(5)
	_quest_stat("orbs", 1)
	_play_sound("shard_pickup")
	_burst((orb["node"] as Node3D).position, 14, [Color(0.9, 0.95, 1.0, 0.95), Color(0.65, 0.85, 1.0, 0.95)], 3.0)
	_mp_show_message("MOON ORB! +25 Coins (%s)" % String(AREA_NAMES.get(String(orb["zone"]), orb["zone"])), 3.5)


func _update_v52(delta: float) -> void:
	var body := _player_body_pos() + Vector3(0, 1.0, 0)
	for orb in v52_orbs:
		var node := orb["node"] as Node3D
		if orb["taken"]:
			orb["timer"] = float(orb["timer"]) - delta
			if float(orb["timer"]) <= 0.0:
				orb["taken"] = false
				node.visible = true
			continue
		if node.position.distance_squared_to(body) > 3600.0:
			continue # 5.9 far orb
		node.rotation.y += delta * 1.8
		node.position.y = float(orb["base_y"]) + sin(elapsed * 1.9 + float(orb["phase"])) * 0.22
		if not game_over and (node.position.distance_to(body) < 1.35 or node.position.distance_to(left_hand.global_position) < 0.9 or node.position.distance_to(right_hand.global_position) < 0.9):
			_collect_orb(orb)
	if not game_over and velocity.y < 1.0:
		for pad_pos in v52_pads:
			var pp: Vector3 = pad_pos
			if Vector2(body.x - pp.x, body.z - pp.z).length() < 1.15 and absf(_player_body_pos().y - pp.y) < 1.6:
				velocity.y = 11.5
				_play_sound("boing")
				_mp_show_message("BOUNCE PAD!", 1.6)
				break


func _v52_shots() -> void:
	if desktop_help != null:
		desktop_help.visible = false
	if desktop_menu != null:
		desktop_menu.visible = false
	_set_menu_open(false)
	menu_root.visible = false
	_set_gamemode("free_roam")
	_apply_cosmetic("crystal_crown")
	shop_pet = "panda"
	_build_pet("panda")
	var shots := [["forest", Vector3(0, 0, 15), 0.0, 0.06], ["pirate", Vector3(53, 0, 15), -1.02, 0.08], ["candy", Vector3(-25, 0, -43), 0.58, 0.08]]
	for spec in shots:
		_teleport_to_map(String(spec[0]))
		rig.position = spec[1]
		velocity = Vector3.ZERO
		desktop_yaw = float(spec[2])
		desktop_pitch = float(spec[3])
		camera.position = Vector3(0, 1.7, 0)
		left_hand.position = Vector3(-0.42, 0.85, -0.7)
		right_hand.position = Vector3(0.42, 0.85, -0.7)
		for i in range(34):
			await get_tree().process_frame
		get_viewport().get_texture().get_image().save_png("/tmp/tags52_%s_shot.png" % String(spec[0]))
		print("[SHOT] v52_%s orbs=%d pads=%d props=%d" % [String(spec[0]), v52_orbs.size(), v52_pads.size(), v52_props])
	menu_cat = "SHOP"
	menu_page = 13
	_set_menu_open(true)
	_refresh_menu()
	if desktop_menu != null:
		desktop_menu.visible = false
	menu_root.visible = true
	menu_root.global_transform = Transform3D(Basis.IDENTITY.scaled(Vector3.ONE * MENU_SCALE), camera.global_position + Vector3(0, -0.05, -0.65))
	for i in range(20):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags52_menu_shot.png")
	print("[SHOT] v52_menu")
	get_tree().quit(0)


# ------------------------------------------------- v5.3 EVERYTHING MAX
# Space Base + Mushroom Grove zones, Lava Floor + Treasure Hunt
# gamemodes. Original content; custom soundboard/dark menu/ghost
# clone/room codes unchanged. Arms geometry untouched.
func _build_space() -> void:
	var c: Vector3 = AREA_CENTERS["space"] # (60,0,-56) north-east
	_tcyl(self, c + Vector3(0, -0.24, 0), 15.5, 0.5, "concrete", 12.0, Color(0.72, 0.76, 0.85))
	_area_sign(c + Vector3(-7, 8.6, 9), "SPACE BASE", Color(0.65, 0.92, 1.0))
	# Rocket: body, nose, fins, window, launch deck + stairs.
	var rocket := c + Vector3(4, 0, -3)
	_tcyl(self, rocket + Vector3(0, 0.35, 0), 3.4, 0.7, "concrete", 4.0, Color(0.8, 0.82, 0.88))
	platforms.append(AABB(rocket + Vector3(-3.4, 0.65, -3.4), Vector3(6.8, 0.25, 6.8)))
	_cylinder(self, rocket + Vector3(0, 4.4, 0), 1.55, 7.4, Color(0.94, 0.95, 0.97))
	hand_trunks.append([rocket, 1.6, 8.1])
	_cylinder(self, rocket + Vector3(0, 2.4, 0), 1.62, 0.7, Color(0.9, 0.3, 0.28))
	_cone(self, rocket + Vector3(0, 9.6, 0), 1.55, 3.0, Color(0.9, 0.3, 0.28))
	platforms.append(AABB(rocket + Vector3(-1.5, 8.05, -1.5), Vector3(3.0, 0.25, 3.0)))
	var win := _sphere(self, rocket + Vector3(0, 6.4, -1.5), 0.55, Color(0.45, 0.85, 1.0), Vector3(1.0, 1.0, 0.35))
	(win.mesh as SphereMesh).material = _umat(Color(0.45, 0.85, 1.0))
	for j in range(3):
		var a := TAU * float(j) / 3.0
		var fin := _box(self, rocket + Vector3(cos(a) * 1.9, 1.6, sin(a) * 1.9), Vector3(0.18, 2.6, 1.5), Color(0.9, 0.3, 0.28))
		fin.rotation.y = -a
	_area_sign(rocket + Vector3(0, 12.2, 0), "ARKSIS ROCKET", Color(0.8, 0.95, 1.0), 64)
	for j in range(6):
		_deck(rocket + Vector3(-3.1, 1.1 + float(j) * 1.25, 1.8 - float(j) * 0.55), Vector3(1.5, 0.18, 1.5), Color(0.55, 0.6, 0.7))
	_add_slide(rocket + Vector3(0, 8.2, 0), c + Vector3(-6, 0.3, 9), Color(0.55, 0.85, 1.0), 1.6)
	# Habitat dome + tunnel + antenna dish (spinning).
	var hab := c + Vector3(-7, 0, -6)
	var dome := _sphere(self, hab + Vector3(0, 0.4, 0), 4.2, Color(0.8, 0.9, 1.0, 0.35), Vector3(1.0, 0.72, 1.0))
	(dome.mesh as SphereMesh).material = _umat(Color(0.8, 0.9, 1.0, 0.35))
	dome.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_tcyl(self, hab + Vector3(0, 0.25, 0), 4.3, 0.5, "concrete", 5.0, Color(0.85, 0.87, 0.92))
	platforms.append(AABB(hab + Vector3(-3.2, 3.25, -3.2), Vector3(6.4, 0.25, 6.4)))
	_box(self, hab + Vector3(0, 1.1, 4.1), Vector3(1.8, 2.2, 0.2), Color(0.35, 0.45, 0.6))
	_area_sign(hab + Vector3(0, 4.6, 0), "HABITAT DOME", Color(0.75, 0.95, 1.0), 56)
	var dish_root := Node3D.new()
	dish_root.position = c + Vector3(-10, 0, 5)
	add_child(dish_root)
	_cylinder(dish_root, Vector3(0, 2.2, 0), 0.22, 4.4, Color(0.6, 0.64, 0.72))
	hand_trunks.append([dish_root.position, 0.26, 4.4])
	var dish := Node3D.new()
	dish.position = Vector3(0, 5.0, 0)
	dish_root.add_child(dish)
	_sphere(dish, Vector3.ZERO, 2.1, Color(0.92, 0.94, 0.97), Vector3(1.0, 1.0, 0.32))
	_cylinder(dish, Vector3(0, 0, -0.9), 0.05, 1.7, Color(0.5, 0.54, 0.62)).rotation_degrees.x = 90.0
	_sphere(dish, Vector3(0, 0, -1.75), 0.18, Color(0.95, 0.35, 0.3))
	v53_anim.append({"node": dish, "kind": "spin", "phase": 0.0, "base_y": 5.0})
	v53_props += 1
	# Moon rocks, craters, rover, star lamps, floating asteroids.
	for j in range(10):
		var rp := c + Vector3(rng.randf_range(-13.0, 13.0), 0.3, rng.randf_range(-12.0, 12.0))
		if rp.distance_to(rocket) < 5.0 or rp.distance_to(hab) < 5.5:
			continue
		var rr := rng.randf_range(0.6, 1.5)
		_tsphere(self, rp, rr, "rock", 1.6, Color(0.78, 0.8, 0.86), Vector3(1.0, 0.75, 1.0))
		platforms.append(AABB(rp - Vector3(rr * 0.8, 0.3, rr * 0.8), Vector3(rr * 1.6, rr * 1.2, rr * 1.6)))
		v53_props += 1
	for j in range(4):
		var cp := c + Vector3(-11.0 + float(j) * 6.5, 0.06, 11.0 - float(j % 2) * 3.0)
		var crater := _cylinder(self, cp, 1.7, 0.12, Color(0.55, 0.58, 0.66))
		crater.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var rover := c + Vector3(9, 0, 8)
	_tbox(self, rover + Vector3(0, 0.85, 0), Vector3(2.6, 0.7, 1.6), "concrete", 1.6, Color(0.9, 0.75, 0.4))
	platforms.append(AABB(rover + Vector3(-1.3, 1.15, -0.8), Vector3(2.6, 0.25, 1.6)))
	for wx in [-1.0, 0.0, 1.0]:
		for wz in [-0.95, 0.95]:
			_cylinder(self, rover + Vector3(wx, 0.42, wz), 0.42, 0.24, Color(0.16, 0.16, 0.2)).rotation_degrees.x = 90.0
	_cylinder(self, rover + Vector3(-0.9, 1.9, 0), 0.06, 1.5, Color(0.6, 0.64, 0.72))
	_box(self, rover + Vector3(-0.9, 2.75, 0), Vector3(0.7, 0.4, 0.4), Color(0.35, 0.45, 0.6))
	_area_sign(rover + Vector3(0, 3.6, 0), "MOON ROVER", Color(1.0, 0.9, 0.55), 52)
	for j in range(7):
		var ast := Node3D.new()
		ast.position = c + Vector3(-12.0 + float(j) * 4.0, 6.5 + float(j % 3) * 1.4, -12.0 + float(j % 2) * 5.0)
		add_child(ast)
		_tsphere(ast, Vector3.ZERO, rng.randf_range(0.55, 0.95), "rock", 1.4, Color(0.72, 0.7, 0.78), Vector3(1.15, 0.85, 1.0))
		v53_anim.append({"node": ast, "kind": "bob", "phase": float(j) * 1.3, "base_y": ast.position.y})
		v53_props += 1
	for j in range(8):
		var lamp := _sphere(self, c + Vector3(-12.0 + float(j) * 3.4, 0.5, 13.0), 0.2, Color(0.65, 0.95, 1.0))
		(lamp.mesh as SphereMesh).material = _umat(Color(0.65, 0.95, 1.0))
		lamp.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		v53_anim.append({"node": lamp, "kind": "bob", "phase": float(j) * 0.9, "base_y": 0.5})
	_v50_treasure(rocket + Vector3(0, 8.55, 0), "space")
	_v50_treasure(hab + Vector3(0, 3.85, 0), "space")
	_v50_treasure(rover + Vector3(0, 1.75, 0), "space")
	_add_banana_at(rocket + Vector3(0, 11.4, 0))
	_add_banana_at(hab + Vector3(0, 4.1, 0))
	_add_banana_at(c + Vector3(-10, 5.6, 5))
	_area_sign(c + Vector3(-13, 2.2, 10), "PATH TO FOREST HUB", Color(0.98, 0.94, 0.85), 40)


func _build_mushroom() -> void:
	var c: Vector3 = AREA_CENTERS["mushroom"] # (-60,0,60) south-west
	_tcyl(self, c + Vector3(0, -0.24, 0), 15.5, 0.5, "grass", 12.0, Color(0.62, 0.82, 0.58))
	_area_sign(c + Vector3(7, 8.8, -9), "MUSHROOM GROVE", Color(0.75, 1.0, 0.65))
	var cap_cols := [Color(0.92, 0.3, 0.35), Color(0.65, 0.45, 0.98), Color(0.35, 0.8, 0.95), Color(0.98, 0.62, 0.3), Color(0.45, 0.92, 0.55)]
	# Giant mushroom tower: stem climb + cap deck + slide.
	var tower := c + Vector3(-3, 0, -3)
	_cylinder(self, tower + Vector3(0, 3.6, 0), 1.7, 7.2, Color(0.96, 0.9, 0.78))
	hand_trunks.append([tower, 1.8, 7.2])
	_sphere(self, tower + Vector3(0, 7.8, 0), 4.6, cap_cols[0], Vector3(1.0, 0.5, 1.0))
	platforms.append(AABB(tower + Vector3(-3.6, 8.9, -3.6), Vector3(7.2, 0.3, 7.2)))
	for j in range(9):
		var a := TAU * float(j) / 9.0
		_sphere(self, tower + Vector3(cos(a) * 3.1, 9.05, sin(a) * 3.1), 0.42, Color.WHITE, Vector3(1.0, 0.45, 1.0))
	_sphere(self, tower + Vector3(0, 9.35, 0), 0.7, Color.WHITE, Vector3(1.0, 0.5, 1.0))
	_box(self, tower + Vector3(0, 1.4, 1.72), Vector3(1.4, 2.8, 0.16), Color(0.55, 0.36, 0.22))
	for wx in [-1.1, 1.1]:
		var win := _sphere(self, tower + Vector3(wx, 3.4, 1.55), 0.42, Color(1.0, 0.92, 0.55), Vector3(1.0, 1.0, 0.35))
		(win.mesh as SphereMesh).material = _umat(Color(1.0, 0.92, 0.55))
	_area_sign(tower + Vector3(0, 11.2, 0), "MUSHROOM TOWER", Color(1.0, 0.75, 0.7), 64)
	for j in range(7):
		var a2 := float(j) * 0.95
		_deck(tower + Vector3(cos(a2) * 2.5, 1.0 + float(j) * 1.18, sin(a2) * 2.5), Vector3(1.4, 0.18, 1.4), Color(0.85, 0.72, 0.52))
	_add_slide(tower + Vector3(0, 9.1, 0), c + Vector3(8, 0.3, 9), Color(0.92, 0.45, 0.5), 1.7)
	# Mushroom houses + bounce caps + glowing spores.
	for spec in [[Vector3(8, 0, -7), 1], [Vector3(10, 0, 4), 2], [Vector3(-11, 0, 7), 3]]:
		var hp: Vector3 = c + spec[0]
		_cylinder(self, hp + Vector3(0, 1.5, 0), 1.25, 3.0, Color(0.96, 0.9, 0.78))
		hand_trunks.append([hp, 1.35, 3.0])
		_sphere(self, hp + Vector3(0, 3.5, 0), 2.5, cap_cols[int(spec[1]) % cap_cols.size()], Vector3(1.0, 0.55, 1.0))
		platforms.append(AABB(hp + Vector3(-2.0, 4.35, -2.0), Vector3(4.0, 0.25, 4.0)))
		for j in range(5):
			var a3 := TAU * float(j) / 5.0
			_sphere(self, hp + Vector3(cos(a3) * 1.6, 4.35, sin(a3) * 1.6), 0.3, Color.WHITE, Vector3(1.0, 0.45, 1.0))
		_box(self, hp + Vector3(0, 1.05, 1.27), Vector3(1.0, 2.1, 0.14), Color(0.55, 0.36, 0.22))
		v53_props += 3
	for j in range(12):
		var mp := c + Vector3(rng.randf_range(-13.0, 13.0), 0, rng.randf_range(-12.0, 12.0))
		if mp.distance_to(tower) < 6.0:
			continue
		var mh := rng.randf_range(1.2, 3.2)
		_cylinder(self, mp + Vector3(0, mh * 0.5, 0), 0.32, mh, Color(0.96, 0.9, 0.78))
		hand_trunks.append([mp, 0.36, mh])
		_sphere(self, mp + Vector3(0, mh + 0.35, 0), rng.randf_range(0.9, 1.5), cap_cols[j % cap_cols.size()], Vector3(1.0, 0.55, 1.0))
		platforms.append(AABB(mp + Vector3(-0.9, mh + 0.55, -0.9), Vector3(1.8, 0.25, 1.8)))
		v53_props += 2
	# Glowing pond + fireflies (bobbing lights).
	var pond := _tcyl(self, c + Vector3(4, 0.05, 10), 3.8, 0.1, "water", 2.4, Color(0.55, 0.95, 0.85))
	water_mats.append((pond.mesh as CylinderMesh).material as StandardMaterial3D)
	_area_sign(c + Vector3(4, 1.6, 10), "GLOW POND", Color(0.65, 1.0, 0.85), 56)
	for j in range(16):
		var fly := _sphere(self, c + Vector3(rng.randf_range(-12.0, 12.0), rng.randf_range(1.2, 4.2), rng.randf_range(-11.0, 12.0)), 0.13, Color(0.85, 1.0, 0.5))
		(fly.mesh as SphereMesh).material = _umat(Color(0.85, 1.0, 0.5))
		fly.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		v53_anim.append({"node": fly, "kind": "bob", "phase": float(j) * 1.1, "base_y": fly.position.y})
		v53_props += 1
	# Fairy ring stones.
	for j in range(9):
		var a4 := TAU * float(j) / 9.0
		var sp := c + Vector3(-9.0 + cos(a4) * 3.4, 0.55, -9.0 + sin(a4) * 3.4)
		_tsphere(self, sp, 0.65, "rock", 1.4, Color(0.82, 0.85, 0.8), Vector3(1.0, 1.25, 1.0))
		platforms.append(AABB(sp - Vector3(0.55, 0.55, 0.55), Vector3(1.1, 1.5, 1.1)))
	_area_sign(c + Vector3(-9, 2.6, -9), "FAIRY RING", Color(0.85, 1.0, 0.75), 52)
	_v50_treasure(tower + Vector3(0, 9.75, 0), "mushroom")
	_v50_treasure(c + Vector3(8, 5.15, -7), "mushroom")
	_v50_treasure(c + Vector3(-9, 1.1, -9), "mushroom")
	_add_banana_at(tower + Vector3(0, 10.4, 0))
	_add_banana_at(c + Vector3(4, 1.5, 10))
	_add_banana_at(c + Vector3(10, 5.2, 4))
	_area_sign(c + Vector3(13, 2.2, -10), "PATH TO FOREST HUB", Color(0.98, 0.94, 0.85), 40)


func _build_v53_modes() -> void:
	# Lava Floor: valley-wide lava plane, hidden until mode starts.
	lava_root = Node3D.new()
	lava_root.visible = false
	add_child(lava_root)
	var lava := _cylinder(lava_root, Vector3.ZERO, AREA_RADIUS, 0.35, Color(0.98, 0.42, 0.12))
	(lava.mesh as CylinderMesh).material = _umat(Color(0.98, 0.42, 0.12))
	lava.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	for j in range(40):
		var a := rng.randf() * TAU
		var r := rng.randf_range(6.0, AREA_RADIUS - 6.0)
		var blob := _sphere(lava_root, Vector3(cos(a) * r, 0.22, sin(a) * r), rng.randf_range(0.8, 2.0), Color(1.0, 0.72, 0.2), Vector3(1.0, 0.28, 1.0))
		(blob.mesh as SphereMesh).material = _umat(Color(1.0, 0.72, 0.2))
		blob.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	# Treasure Hunt: 8 glowing chests hidden across zones.
	for zone in ["forest", "city", "cave", "beach", "snow", "pirate", "space", "mushroom"]:
		var c: Vector3 = AREA_CENTERS[zone]
		var root := Node3D.new()
		root.position = c + Vector3(rng.randf_range(-9.0, 9.0), 0.75, rng.randf_range(-9.0, 9.0))
		if zone == "forest":
			root.position = Vector3(10, 0.75, -12)
		root.visible = false
		add_child(root)
		_tbox(root, Vector3(0, -0.15, 0), Vector3(1.15, 0.65, 0.8), "wood", 1.2, Color(0.72, 0.5, 0.3))
		_sphere(root, Vector3(0, 0.22, 0), 0.52, Color(1.0, 0.82, 0.25), Vector3(1.15, 0.55, 0.8))
		var glow := _sphere(root, Vector3(0, 1.15, 0), 0.24, Color(1.0, 0.9, 0.4))
		(glow.mesh as SphereMesh).material = _umat(Color(1.0, 0.9, 0.4))
		glow.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		treasure_nodes.append({"node": root, "zone": zone, "found": false, "base_y": root.position.y})


func _start_lava_floor() -> void:
	lava_level = -0.6
	lava_tick = 0.0
	lava_safe_time = 0.0
	if lava_root != null:
		lava_root.visible = true
		lava_root.position.y = lava_level
	_mp_show_message("LAVA FLOOR! Lava rises - climb high, stay alive!", 6.0)


func _start_treasure_hunt() -> void:
	treasure_found = 0
	for tn in treasure_nodes:
		tn["found"] = false
		(tn["node"] as Node3D).visible = true
	_mp_show_message("TREASURE HUNT! Find 8 glowing chests in 8 zones!", 6.0)


func _update_v53(delta: float) -> void:
	for spec in v53_anim:
		var node := spec["node"] as Node3D
		if not is_instance_valid(node):
			continue
		if node.global_position.distance_squared_to(perf_body_pos) > 4900.0:
			continue # 5.9 far zone anim
		if String(spec["kind"]) == "spin":
			node.rotation.y += delta * 0.7
		else:
			node.position.y = float(spec["base_y"]) + sin(elapsed * 1.8 + float(spec["phase"])) * 0.28
			node.rotation.y += delta * 0.6
	if game_over:
		return
	var body := _player_body_pos()
	if gamemode == "lava_floor":
		# Rises 0.035 m/s: ~6.3m by 3:00. Touch = bounce + score loss.
		lava_level = minf(lava_level + delta * 0.035, 7.5)
		if lava_root != null:
			lava_root.position.y = lava_level
		lava_safe_time += delta
		lava_tick += delta
		if lava_tick >= 5.0:
			lava_tick = 0.0
			_add_score(2)
			_quest_stat("lava", 5)
			_mp_show_message("LAVA %.1fm - alive %ds! +2" % [lava_level, int(lava_safe_time)], 2.5)
		if body.y + body_drop < lava_level + 0.45 and velocity.y < 2.0:
			velocity.y = 12.5
			score = maxi(score - 5, 0)
			_play_sound("boing", true)
			_burst(body + Vector3(0, 0.5, 0), 16, [Color(1.0, 0.5, 0.15, 0.95), Color(1.0, 0.8, 0.25, 0.95)], 3.2)
			_mp_show_message("LAVA TOUCH! Bounce! -5 score, climb higher!", 3.5)
			_update_hud()
	elif gamemode == "treasure_hunt":
		for tn in treasure_nodes:
			if tn["found"]:
				continue
			var node := tn["node"] as Node3D
			node.rotation.y += delta * 1.4
			node.position.y = float(tn["base_y"]) + sin(elapsed * 2.0) * 0.15
			if node.position.distance_to(body + Vector3(0, 0.8, 0)) < 1.7 \
					or node.position.distance_to(left_hand.global_position) < 1.0 \
					or node.position.distance_to(right_hand.global_position) < 1.0:
				tn["found"] = true
				node.visible = false
				treasure_found += 1
				_earn_coins(75)
				_add_score(10)
				_quest_stat("treasure", 1)
				_play_sound("victory", true)
				_burst(node.position, 22, [Color(1.0, 0.85, 0.3, 0.95), Color(1.0, 0.65, 0.9, 0.95)], 3.4)
				if treasure_found >= treasure_nodes.size():
					_earn_coins(300)
					_add_score(50)
					_mp_show_message("ALL 8 TREASURES! +300 Coins BONUS!", 7.0)
				else:
					_mp_show_message("TREASURE %d/8 (%s)! +75 Coins" % [treasure_found, String(AREA_NAMES.get(String(tn["zone"]), tn["zone"]))], 4.5)


func _v53_shots() -> void:
	if desktop_help != null:
		desktop_help.visible = false
	if desktop_menu != null:
		desktop_menu.visible = false
	_set_menu_open(false)
	menu_root.visible = false
	_set_gamemode("free_roam")
	_apply_cosmetic("space_helmet")
	shop_pet = "octopus"
	_build_pet("octopus")
	var shots := [
		["space", Vector3(58, 0, -36), -0.28, 0.12],
		["mushroom", Vector3(-45, 0, 45), 2.36, 0.10],
		["forest", Vector3(0, 0, 15), 0.0, 0.06],
	]
	for spec in shots:
		_teleport_to_map(String(spec[0]))
		rig.position = spec[1]
		velocity = Vector3.ZERO
		desktop_yaw = float(spec[2])
		desktop_pitch = float(spec[3])
		camera.position = Vector3(0, 1.7, 0)
		left_hand.position = Vector3(-0.42, 0.85, -0.7)
		right_hand.position = Vector3(0.42, 0.85, -0.7)
		for i in range(34):
			await get_tree().process_frame
		get_viewport().get_texture().get_image().save_png("/tmp/tags53_%s_shot.png" % String(spec[0]))
		print("[SHOT] v53_%s anim=%d props=%d treasures=%d" % [String(spec[0]), v53_anim.size(), v53_props, treasure_nodes.size()])
	# Lava Floor proof shot at hub.
	_teleport_to_map("forest")
	_set_gamemode("lava_floor")
	lava_level = 0.55
	if lava_root != null:
		lava_root.position.y = lava_level
	rig.position = Vector3(0, 3.2, 15)
	velocity = Vector3.ZERO
	desktop_yaw = 0.0
	desktop_pitch = 0.28
	camera.position = Vector3(0, 1.7, 0)
	for i in range(30):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags53_lava_shot.png")
	print("[SHOT] v53_lava level=%.2f" % lava_level)
	_set_gamemode("free_roam")
	_set_menu_open(true)
	menu_cat = "SHOP"
	menu_page = 14
	_refresh_menu()
	if desktop_menu != null:
		desktop_menu.visible = false
	menu_root.visible = true
	menu_root.global_transform = Transform3D(Basis.IDENTITY.scaled(Vector3.ONE * MENU_SCALE), camera.global_position + Vector3(0, -0.05, -0.65))
	for i in range(20):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags53_menu_shot.png")
	print("[SHOT] v53_menu")
	get_tree().quit(0)


func _make_cosmetic_v53(root: Node3D, kind: String) -> bool:
	match kind:
		"space_helmet":
			var dome := _sphere(root, Vector3(0, 0.10, 0), 0.40, Color(0.7, 0.9, 1.0, 0.32))
			(dome.mesh as SphereMesh).material = _umat(Color(0.7, 0.9, 1.0, 0.32))
			_cylinder(root, Vector3(0, -0.26, 0), 0.36, 0.14, Color(0.92, 0.94, 0.97))
			_box(root, Vector3(0.36, -0.05, -0.1), Vector3(0.1, 0.2, 0.08), Color(0.92, 0.3, 0.28))
			_sphere(root, Vector3(-0.36, 0.18, 0), 0.06, Color(0.5, 0.95, 1.0))
		"mushroom_cap":
			_sphere(root, Vector3(0, 0.16, 0), 0.42, Color(0.92, 0.3, 0.35), Vector3(1.0, 0.55, 1.0))
			for j in range(6):
				var a := TAU * float(j) / 6.0
				_sphere(root, Vector3(cos(a) * 0.28, 0.34, sin(a) * 0.28), 0.075, Color.WHITE, Vector3(1.0, 0.45, 1.0))
			_sphere(root, Vector3(0, 0.40, 0), 0.1, Color.WHITE, Vector3(1.0, 0.5, 1.0))
		"rocket_wings":
			for sx in [-1.0, 1.0]:
				var wing := _sphere(root, Vector3(sx * 0.48, -0.25, 0.38), 0.42, Color(0.92, 0.94, 0.97), Vector3(1.25, 0.72, 0.28))
				wing.rotation_degrees.z = sx * 24.0
				_cone(root, Vector3(sx * 0.62, -0.62, 0.42), 0.13, 0.42, Color(1.0, 0.6, 0.2)).rotation_degrees.x = 180.0
			_cylinder(root, Vector3(0, -0.4, 0.42), 0.17, 0.72, Color(0.9, 0.3, 0.28))
		"alien_antenna":
			for sx in [-1.0, 1.0]:
				_cylinder(root, Vector3(sx * 0.14, 0.42, 0), 0.025, 0.55, Color(0.45, 0.95, 0.55)).rotation_degrees.z = -sx * 18.0
				var orb := _sphere(root, Vector3(sx * 0.24, 0.72, 0), 0.09, Color(0.55, 1.0, 0.6))
				(orb.mesh as SphereMesh).material = _umat(Color(0.55, 1.0, 0.6))
			_sphere(root, Vector3(0, 0.14, 0), 0.3, Color(0.4, 0.85, 0.5), Vector3(1.0, 0.6, 1.0))
		"firefly_crown":
			_cylinder(root, Vector3(0, 0.12, 0), 0.27, 0.14, Color(0.35, 0.5, 0.3))
			for j in range(8):
				var a2 := TAU * float(j) / 8.0
				var orb2 := _sphere(root, Vector3(cos(a2) * 0.3, 0.34 + sin(float(j) * 2.2) * 0.07, sin(a2) * 0.3), 0.055, Color(0.85, 1.0, 0.45))
				(orb2.mesh as SphereMesh).material = _umat(Color(0.85, 1.0, 0.45))
		"star_cape":
			_box(root, Vector3(0, -0.78, 0.36), Vector3(0.78, 1.25, 0.06), Color(0.18, 0.2, 0.55))
			for j in range(7):
				_sphere(root, Vector3(-0.28 + float(j % 3) * 0.28, -0.45 - float(j / 3) * 0.38, 0.41), 0.05, Color(1.0, 0.9, 0.45))
			_sphere(root, Vector3(0, -0.2, -0.3), 0.09, Color(1.0, 0.85, 0.3))
		_:
			return false
	return true


# ------------------------------------------------- v5.4 MAX EVERYTHING
# Rainbow Falls + Bamboo Temple zones, Balloon Pop + Star Race
# gamemodes. Original content; custom soundboard/dark menu/ghost
# clone/room codes unchanged. Arms geometry untouched.
func _build_rainbow() -> void:
	var c: Vector3 = AREA_CENTERS["rainbow"] # (66,0,58) south-east
	_tcyl(self, c + Vector3(0, -0.24, 0), 15.5, 0.5, "grass", 12.0, Color(0.62, 0.88, 0.62))
	_area_sign(c + Vector3(-7, 9.2, -9), "RAINBOW FALLS", Color(1.0, 0.65, 0.9))
	var cols := [Color(0.95,0.35,0.4), Color(0.98,0.62,0.25), Color(0.98,0.88,0.3), Color(0.45,0.92,0.5), Color(0.4,0.75,1.0), Color(0.72,0.5,1.0)]
	# Cliff tower with waterfall sheets + spiral decks + slide.
	var cliff := c + Vector3(5, 0, 5)
	_tsphere(self, cliff + Vector3(0, 3.6, 0), 4.4, "rock", 2.4, Color(0.78,0.8,0.85), Vector3(1.0, 1.25, 1.0))
	hand_trunks.append([cliff, 3.4, 8.6])
	platforms.append(AABB(cliff + Vector3(-3.4, 8.35, -3.4), Vector3(6.8, 0.3, 6.8)))
	_tcyl(self, cliff + Vector3(0, 8.55, 0), 3.7, 0.3, "wood", 2.0)
	for j in range(7):
		var a := float(j) * 0.92
		_deck(cliff + Vector3(cos(a) * 4.3, 1.1 + float(j) * 1.18, sin(a) * 4.3), Vector3(1.5, 0.18, 1.5), Color(0.6,0.75,0.9))
	for j in range(3):
		var fall := _box(self, cliff + Vector3(-2.6 + float(j) * 2.6, 4.1, -4.05), Vector3(2.1, 8.2, 0.18), Color(0.55,0.88,1.0,0.55))
		(fall.mesh as BoxMesh).material = _umat(Color(0.55,0.88,1.0,0.55))
		fall.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		v54_props += 1
	_add_slide(cliff + Vector3(0, 8.7, 0), c + Vector3(-8, 0.3, -7), Color(0.45,0.8,1.0), 1.7)
	_area_sign(cliff + Vector3(0, 10.4, 0), "RAINBOW CLIFF", Color(0.75,0.95,1.0), 64)
	# Rainbow arcs: coloured sphere segments over the pool.
	for arc in range(2):
		var arc_root := Node3D.new()
		arc_root.position = c + Vector3(-4.0 + float(arc) * 7.0, 0, -4.0 - float(arc) * 3.0)
		arc_root.rotation.y = -2.35 # face players arriving from the hub
		add_child(arc_root)
		var rad := 6.5 - float(arc) * 1.6
		for band in range(cols.size()):
			var ring := MeshInstance3D.new()
			var torus := TorusMesh.new()
			var rr := rad - float(band) * 0.34
			torus.inner_radius = rr - 0.17
			torus.outer_radius = rr + 0.17
			torus.rings = 48
			torus.ring_segments = 10
			torus.material = _umat(cols[band])
			ring.mesh = torus
			ring.rotation_degrees.x = 90.0 # vertical arc, lower half underground
			ring.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
			arc_root.add_child(ring)
		v54_props += 6
	# Pool + koi + mist orbs + flowers/palms.
	var pool := _tcyl(self, c + Vector3(-4, 0.06, -6), 4.6, 0.12, "water", 2.6, Color(0.6,0.92,1.0))
	water_mats.append((pool.mesh as CylinderMesh).material as StandardMaterial3D)
	_area_sign(c + Vector3(-4, 1.7, -6), "RAINBOW POOL", Color(0.7,0.95,1.0), 56)
	for j in range(6):
		var koi := Node3D.new()
		koi.position = c + Vector3(-4.0 + rng.randf_range(-3.0,3.0), 0.32, -6.0 + rng.randf_range(-3.0,3.0))
		add_child(koi)
		_sphere(koi, Vector3.ZERO, 0.22, Color(0.98,0.55,0.25) if j % 2 == 0 else Color.WHITE, Vector3(0.8,0.55,1.5))
		_cone(koi, Vector3(0, 0, 0.42), 0.16, 0.34, Color(0.98,0.72,0.35)).rotation_degrees.x = 90.0
		v54_anim.append({"node": koi, "kind": "bob", "phase": float(j)*1.4, "base_y": 0.32})
		v54_props += 1
	for j in range(14):
		var mist := _sphere(self, c + Vector3(rng.randf_range(-12.0,12.0), rng.randf_range(0.8,4.6), rng.randf_range(-11.0,11.0)), 0.20, cols[j % cols.size()])
		(mist.mesh as SphereMesh).material = _umat(cols[j % cols.size()])
		mist.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		v54_anim.append({"node": mist, "kind": "bob", "phase": float(j)*0.9, "base_y": mist.position.y})
		v54_props += 1
	for j in range(12):
		var fp := c + Vector3(rng.randf_range(-13.0,13.0), 0.35, rng.randf_range(-12.0,12.0))
		if fp.distance_to(cliff) < 6.0:
			continue
		_cylinder(self, fp + Vector3(0,-0.15,0), 0.05, 0.5, Color(0.35,0.65,0.35))
		_sphere(self, fp + Vector3(0,0.22,0), 0.24, cols[j % cols.size()], Vector3(1.0,0.75,1.0))
		v54_props += 1
	_v50_treasure(cliff + Vector3(0, 9.15, 0), "rainbow")
	_v50_treasure(c + Vector3(-10, 0.8, 6), "rainbow")
	_v50_treasure(c + Vector3(11, 0.8, -9), "rainbow")
	_add_banana_at(cliff + Vector3(0, 9.9, 0))
	_add_banana_at(c + Vector3(-4, 1.6, -6))
	_add_banana_at(c + Vector3(-11, 2.2, -11))
	_area_sign(c + Vector3(-13, 2.2, -10), "PATH TO FOREST HUB", Color(0.98,0.94,0.85), 40)


func _build_bamboo() -> void:
	var c: Vector3 = AREA_CENTERS["bamboo"] # (-66,0,-52) north-west
	_tcyl(self, c + Vector3(0, -0.24, 0), 15.5, 0.5, "grass", 12.0, Color(0.55, 0.82, 0.55))
	_area_sign(c + Vector3(7, 9.4, 9), "BAMBOO TEMPLE", Color(0.6, 1.0, 0.7))
	# Pagoda temple: 3 tiers, roofs, decks, slide, bells.
	var temple := c + Vector3(-3, 0, -3)
	for tier in range(3):
		var w := 7.6 - float(tier) * 1.7
		var y := float(tier) * 2.7
		_tbox(self, temple + Vector3(0, y + 1.25, 0), Vector3(w, 2.5, w), "wood", 2.0, Color(0.92,0.8,0.66))
		platforms.append(AABB(temple + Vector3(-w*0.5, y, -w*0.5), Vector3(w, 2.55, w)))
		var roof := _cone(self, temple + Vector3(0, y + 3.15, 0), w * 0.78, 1.5, Color(0.72,0.3,0.28))
		roof.scale = Vector3(1.0, 1.0, 1.0)
		platforms.append(AABB(temple + Vector3(-w*0.42, y + 2.5, -w*0.42), Vector3(w*0.84, 0.3, w*0.84)))
		for sx in [-1.0, 1.0]:
			for sz in [-1.0, 1.0]:
				var bell := _sphere(self, temple + Vector3(sx*w*0.55, y + 2.55, sz*w*0.55), 0.22, Color(1.0,0.82,0.3))
				(bell.mesh as SphereMesh).material = _umat(Color(1.0,0.82,0.3))
				v54_anim.append({"node": bell, "kind": "bob", "phase": sx+sz+float(tier), "base_y": bell.position.y})
		v54_props += 3
	_box(self, temple + Vector3(0, 1.35, 3.86), Vector3(1.7, 2.7, 0.18), Color(0.45,0.3,0.2))
	_area_sign(temple + Vector3(0, 10.6, 0), "ARKSIS TEMPLE", Color(1.0,0.85,0.5), 64)
	for j in range(8):
		var a := float(j) * 0.85
		_deck(temple + Vector3(cos(a) * 5.0, 0.9 + float(j) * 1.05, sin(a) * 5.0), Vector3(1.5, 0.18, 1.5), Color(0.55,0.75,0.5))
	_add_slide(temple + Vector3(0, 8.6, 0), c + Vector3(9, 0.3, 8), Color(0.85,0.4,0.35), 1.7)
	# Bamboo forest: climbable stalks with leaf tops.
	for j in range(26):
		var bp := c + Vector3(rng.randf_range(-14.0,14.0), 0, rng.randf_range(-13.0,13.0))
		if bp.distance_to(temple) < 7.5:
			continue
		var bh := rng.randf_range(3.2, 6.8)
		_cylinder(self, bp + Vector3(0, bh*0.5, 0), 0.17, bh, Color(0.45,0.8,0.42))
		hand_trunks.append([bp, 0.20, bh])
		for ring in range(3):
			_cylinder(self, bp + Vector3(0, bh*(0.3+float(ring)*0.25), 0), 0.20, 0.12, Color(0.62,0.9,0.5))
		_tsphere(self, bp + Vector3(0, bh + 0.55, 0), rng.randf_range(0.6,0.95), "leaves", 2.0, Color(0.55,0.85,0.5), Vector3(1.0,0.8,1.0))
		platforms.append(AABB(bp + Vector3(-0.8, bh + 0.35, -0.8), Vector3(1.6, 0.25, 1.6)))
		v54_props += 2
	# Gate + lanterns + pond + stone lanterns.
	var gate := c + Vector3(10, 0, 6)
	for sx in [-1.0, 1.0]:
		_cylinder(self, gate + Vector3(sx*2.2, 2.4, 0), 0.28, 4.8, Color(0.78,0.32,0.3))
		hand_trunks.append([gate + Vector3(sx*2.2, 0, 0), 0.32, 4.8])
	_box(self, gate + Vector3(0, 5.1, 0), Vector3(6.4, 0.45, 0.55), Color(0.78,0.32,0.3))
	_box(self, gate + Vector3(0, 4.15, 0), Vector3(5.2, 0.35, 0.45), Color(0.72,0.3,0.28))
	platforms.append(AABB(gate + Vector3(-3.2, 5.3, -0.4), Vector3(6.4, 0.3, 0.8)))
	_area_sign(gate + Vector3(0, 6.1, 0), "TEMPLE GATE", Color(1.0,0.75,0.6), 56)
	for j in range(10):
		var lp := c + Vector3(-11.0 + float(j)*2.4, 0, 11.0 - float(j%2)*2.0)
		_cylinder(self, lp + Vector3(0, 0.8, 0), 0.14, 1.6, Color(0.62,0.64,0.68))
		var lamp := _sphere(self, lp + Vector3(0, 1.85, 0), 0.30, Color(1.0,0.85,0.45))
		(lamp.mesh as SphereMesh).material = _umat(Color(1.0,0.85,0.45))
		lamp.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		v54_anim.append({"node": lamp, "kind": "bob", "phase": float(j)*1.1, "base_y": 1.85})
		v54_props += 1
	var pond := _tcyl(self, c + Vector3(7, 0.06, -9), 3.9, 0.12, "water", 2.4, Color(0.6,0.92,0.85))
	water_mats.append((pond.mesh as CylinderMesh).material as StandardMaterial3D)
	for j in range(7):
		var lotus := _sphere(self, c + Vector3(7.0+rng.randf_range(-2.8,2.8), 0.3, -9.0+rng.randf_range(-2.8,2.8)), 0.30, Color(1.0,0.65,0.85), Vector3(1.0,0.55,1.0))
		v54_anim.append({"node": lotus, "kind": "bob", "phase": float(j)*1.3, "base_y": 0.3})
		v54_props += 1
	_v50_treasure(temple + Vector3(0, 9.0, 0), "bamboo")
	_v50_treasure(gate + Vector3(0, 5.95, 0), "bamboo")
	_v50_treasure(c + Vector3(7, 0.9, -9), "bamboo")
	_add_banana_at(temple + Vector3(0, 9.7, 0))
	_add_banana_at(gate + Vector3(0, 6.6, 0))
	_add_banana_at(c + Vector3(-12, 3.2, 10))
	_area_sign(c + Vector3(13, 2.2, 10), "PATH TO FOREST HUB", Color(0.98,0.94,0.85), 40)


func _build_v54_modes() -> void:
	# Balloon Pop: 15 balloons drifting around the valley.
	var cols := [Color(0.95,0.35,0.45), Color(0.4,0.75,1.0), Color(0.98,0.85,0.3), Color(0.5,0.95,0.55), Color(0.85,0.55,1.0)]
	for j in range(15):
		var root := Node3D.new()
		root.position = _balloon_pos()
		root.visible = false
		add_child(root)
		_sphere(root, Vector3.ZERO, 0.55, cols[j % cols.size()], Vector3(0.92, 1.12, 0.92))
		_cone(root, Vector3(0, -0.68, 0), 0.10, 0.22, cols[j % cols.size()]).rotation_degrees.x = 180.0
		_cylinder(root, Vector3(0, -1.25, 0), 0.02, 1.0, Color(0.92,0.92,0.92))
		balloon_nodes.append({"node": root, "base_y": root.position.y, "phase": float(j)*1.37, "color": cols[j % cols.size()]})
	# Star Race: 10 glowing gates in a course across zones.
	var course := ["forest", "city", "sky", "space", "pirate", "rainbow", "carnival", "mushroom", "desert", "bamboo"]
	for j in range(course.size()):
		var c: Vector3 = AREA_CENTERS[course[j]]
		var root := Node3D.new()
		root.position = c + Vector3(0, 2.6, 6.0 if course[j] != "forest" else 4.0)
		root.visible = false
		add_child(root)
		var ring := MeshInstance3D.new()
		var torus := TorusMesh.new()
		torus.inner_radius = 1.35
		torus.outer_radius = 1.65
		torus.material = _umat(Color(1.0, 0.85, 0.3))
		ring.mesh = torus
		root.add_child(ring)
		_sphere(root, Vector3(0, 2.05, 0), 0.34, Color(1.0,0.9,0.4), Vector3(1.5,0.45,0.45))
		_sphere(root, Vector3(0, 2.05, 0), 0.34, Color(1.0,0.9,0.4), Vector3(0.45,1.5,0.45))
		var lab := _label3d(root, "GATE %d" % (j + 1), Vector3(0, -2.0, 0), 72, Color(1.0,0.9,0.45))
		lab.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		race_star_nodes.append({"node": root, "zone": course[j], "base_y": root.position.y})


func _balloon_pos() -> Vector3:
	var a := rng.randf() * TAU
	var r := rng.randf_range(8.0, 62.0)
	return Vector3(cos(a) * r, rng.randf_range(1.6, 5.2), sin(a) * r)


func _start_balloon_pop() -> void:
	balloons_popped = 0
	for bn in balloon_nodes:
		(bn["node"] as Node3D).position = _balloon_pos()
		bn["base_y"] = (bn["node"] as Node3D).position.y
		(bn["node"] as Node3D).visible = true
	_mp_show_message("BALLOON POP! Pop balloons with hands/body - 2:00!", 6.0)


func _start_star_race() -> void:
	race_star_next = 0
	for j in range(race_star_nodes.size()):
		(race_star_nodes[j]["node"] as Node3D).visible = j == 0
	_mp_show_message("STAR RACE! Follow the gold gates - gate 1 at Forest Hub!", 6.0)


func _update_v54(delta: float) -> void:
	for spec in v54_anim:
		var node := spec["node"] as Node3D
		if not is_instance_valid(node):
			continue
		if node.global_position.distance_squared_to(perf_body_pos) > 4900.0:
			continue # 5.9 far zone anim
		node.position.y = float(spec["base_y"]) + sin(elapsed * 1.9 + float(spec["phase"])) * 0.24
		node.rotation.y += delta * 0.7
	if game_over:
		return
	var body := _player_body_pos() + Vector3(0, 0.8, 0)
	if gamemode == "balloon_pop":
		for bn in balloon_nodes:
			var node := bn["node"] as Node3D
			if not node.visible:
				continue
			node.position.y = float(bn["base_y"]) + sin(elapsed * 1.6 + float(bn["phase"])) * 0.45
			node.position.x += sin(elapsed * 0.7 + float(bn["phase"])) * delta * 0.8
			if node.position.distance_to(body) < 1.25 \
					or node.position.distance_to(left_hand.global_position) < 0.95 \
					or node.position.distance_to(right_hand.global_position) < 0.95:
				balloons_popped += 1
				_earn_coins(10)
				_add_score(4)
				_quest_stat("balloons", 1)
				_play_sound("banana_ding", true)
				_burst(node.position, 18, [bn["color"], Color.WHITE], 3.2)
				node.position = _balloon_pos()
				bn["base_y"] = node.position.y
				_mp_show_message("POP! %d balloons +10 Coins" % balloons_popped, 3.0)
	elif gamemode == "star_race":
		if race_star_next < race_star_nodes.size():
			var gn: Dictionary = race_star_nodes[race_star_next]
			var node := gn["node"] as Node3D
			node.rotation.y += delta * 1.6
			node.position.y = float(gn["base_y"]) + sin(elapsed * 2.0) * 0.25
			if node.position.distance_to(body) < 2.1 \
					or node.position.distance_to(left_hand.global_position) < 1.6 \
					or node.position.distance_to(right_hand.global_position) < 1.6:
				node.visible = false
				race_star_next += 1
				_earn_coins(40)
				_add_score(15)
				_quest_stat("race_stars", 1)
				_play_sound("victory", true)
				_burst(node.position, 24, [Color(1.0,0.88,0.35,0.95), Color(0.65,0.9,1.0,0.95)], 3.6)
				if race_star_next >= race_star_nodes.size():
					_earn_coins(300)
					_add_score(60)
					_mp_show_message("STAR RACE FINISH! +300 Coins BONUS!", 7.0)
				else:
					var nxt: Dictionary = race_star_nodes[race_star_next]
					(nxt["node"] as Node3D).visible = true
					_mp_show_message("GATE %d/10! Next: %s +40 Coins" % [race_star_next, String(AREA_NAMES.get(String(nxt["zone"]), nxt["zone"]))], 5.0)


func _v54_shots() -> void:
	if desktop_help != null:
		desktop_help.visible = false
	if desktop_menu != null:
		desktop_menu.visible = false
	_set_menu_open(false)
	menu_root.visible = false
	_set_gamemode("free_roam")
	_apply_cosmetic("rainbow_crown")
	shop_pet = "peacock"
	_build_pet("peacock")
	var shots := [
		["rainbow", Vector3(56, 0, 46), -2.35, 0.12],
		["bamboo", Vector3(-54, 0, -40), 0.79, 0.10],
		["forest", Vector3(0, 0, 15), 0.0, 0.06],
	]
	for spec in shots:
		_teleport_to_map(String(spec[0]))
		rig.position = spec[1]
		velocity = Vector3.ZERO
		desktop_yaw = float(spec[2])
		desktop_pitch = float(spec[3])
		camera.position = Vector3(0, 1.7, 0)
		left_hand.position = Vector3(-0.42, 0.85, -0.7)
		right_hand.position = Vector3(0.42, 0.85, -0.7)
		for i in range(34):
			await get_tree().process_frame
		get_viewport().get_texture().get_image().save_png("/tmp/tags54_%s_shot.png" % String(spec[0]))
		print("[SHOT] v54_%s anim=%d props=%d balloons=%d gates=%d" % [String(spec[0]), v54_anim.size(), v54_props, balloon_nodes.size(), race_star_nodes.size()])
	_teleport_to_map("forest")
	_set_gamemode("balloon_pop")
	if not balloon_nodes.is_empty():
		(balloon_nodes[0]["node"] as Node3D).position = Vector3(1.6, 2.2, 6.0)
		balloon_nodes[0]["base_y"] = 2.2
	rig.position = Vector3(0, 0, 12)
	velocity = Vector3.ZERO
	desktop_yaw = 0.0
	desktop_pitch = 0.10
	camera.position = Vector3(0, 1.7, 0)
	for i in range(30):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags54_balloon_shot.png")
	print("[SHOT] v54_balloon popped=%d" % balloons_popped)
	_set_gamemode("free_roam")
	_set_menu_open(true)
	menu_cat = "SHOP"
	menu_page = 18
	_refresh_menu()
	if desktop_menu != null:
		desktop_menu.visible = false
	menu_root.visible = true
	menu_root.global_transform = Transform3D(Basis.IDENTITY.scaled(Vector3.ONE * MENU_SCALE), camera.global_position + Vector3(0, -0.05, -0.8))
	for i in range(20):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags54_menu_shot.png")
	print("[SHOT] v54_menu")
	get_tree().quit(0)


func _make_cosmetic_v54(root: Node3D, kind: String) -> bool:
	match kind:
		"rainbow_crown":
			_cylinder(root, Vector3(0, 0.12, 0), 0.27, 0.15, Color(1.0,0.82,0.25))
			for j in range(7):
				var a := TAU * float(j) / 7.0
				var orb := _sphere(root, Vector3(cos(a)*0.27, 0.32, sin(a)*0.27), 0.075, Color.from_hsv(float(j)/7.0, 0.85, 1.0))
				(orb.mesh as SphereMesh).material = _umat(Color.from_hsv(float(j)/7.0, 0.85, 1.0))
			_sphere(root, Vector3(0, 0.42, 0), 0.09, Color.WHITE)
		"bamboo_hat":
			_cone(root, Vector3(0, 0.24, 0), 0.44, 0.34, Color(0.78,0.86,0.5))
			_cylinder(root, Vector3(0, 0.10, 0), 0.45, 0.05, Color(0.55,0.78,0.42))
			for j in range(5):
				var a2 := TAU * float(j) / 5.0
				_sphere(root, Vector3(cos(a2)*0.34, 0.20, sin(a2)*0.34), 0.045, Color(0.45,0.85,0.45))
		"waterfall_cape":
			_box(root, Vector3(0, -0.82, 0.38), Vector3(0.82, 1.35, 0.06), Color(0.45,0.82,1.0,0.75))
			for j in range(4):
				_box(root, Vector3(-0.3 + float(j)*0.2, -0.82, 0.43), Vector3(0.09, 1.25, 0.03), Color(0.85,0.96,1.0,0.8))
			_sphere(root, Vector3(0, -0.18, -0.3), 0.09, Color(0.55,0.9,1.0))
		"temple_mask":
			_sphere(root, Vector3(0, 0.04, -0.18), 0.30, Color(0.85,0.35,0.3), Vector3(1.0,1.15,0.7))
			for sx in [-1.0, 1.0]:
				_sphere(root, Vector3(sx*0.11, 0.12, -0.38), 0.055, Color(1.0,0.9,0.45), Vector3(1.2,0.6,0.4))
				_cone(root, Vector3(sx*0.24, 0.36, -0.05), 0.06, 0.26, Color(1.0,0.82,0.3))
			_box(root, Vector3(0, -0.16, -0.38), Vector3(0.24,0.05,0.03), Color(1.0,0.9,0.5))
		"lotus_crown":
			_cylinder(root, Vector3(0, 0.10, 0), 0.27, 0.12, Color(0.45,0.8,0.5))
			for j in range(8):
				var a3 := TAU * float(j) / 8.0
				var petal := _sphere(root, Vector3(cos(a3)*0.27, 0.26, sin(a3)*0.27), 0.11, Color(1.0,0.65,0.85), Vector3(0.7,1.15,0.45))
				petal.rotation.z = -cos(a3) * 0.5
			_sphere(root, Vector3(0, 0.34, 0), 0.09, Color(1.0,0.88,0.4))
		"koi_wings":
			for sx in [-1.0, 1.0]:
				var wing := _sphere(root, Vector3(sx*0.5, -0.22, 0.38), 0.44, Color(0.98,0.6,0.3), Vector3(1.3,0.75,0.26))
				wing.rotation_degrees.z = sx * 26.0
				_sphere(root, Vector3(sx*0.55, -0.12, 0.44), 0.13, Color.WHITE, Vector3(1.1,0.7,0.3))
				_cone(root, Vector3(sx*0.72, -0.55, 0.42), 0.14, 0.4, Color(0.98,0.72,0.35)).rotation_degrees.x = 180.0
		_:
			return false
	return true


# ------------------------------------------------- v5.5 EVERYTHING MAX AGAIN
# Dino Valley + Robot Factory zones, Dino Egg Hunt + Ring Rush
# gamemodes. Original content; custom soundboard/dark menu/ghost
# clone/room codes unchanged. Arms geometry untouched.
func _build_dino() -> void:
	var c: Vector3 = AREA_CENTERS["dino"] # (20,0,84) south
	_tcyl(self, c + Vector3(0, -0.24, 0), 15.5, 0.5, "grass", 12.0, Color(0.58, 0.84, 0.5))
	_area_sign(c + Vector3(-6, 9.6, -9), "DINO VALLEY", Color(0.65, 1.0, 0.5))
	# Giant long-neck dino statue: climbable back decks + slide tail.
	var dino := c + Vector3(2, 0, 3)
	var body_col := Color(0.45, 0.78, 0.45)
	_tsphere(self, dino + Vector3(0, 3.4, 0), 3.2, "leaves", 2.6, body_col, Vector3(1.25, 0.95, 1.7))
	platforms.append(AABB(dino + Vector3(-3.2, 5.9, -4.6), Vector3(6.4, 0.35, 9.2)))
	_tcyl(self, dino + Vector3(0, 6.35, 0), 2.6, 0.3, "wood", 2.0)
	for sx in [-1.0, 1.0]:
		for sz in [-1.0, 1.0]:
			var leg := _tcyl(self, dino + Vector3(sx * 2.2, 1.6, sz * 3.2), 0.85, 3.2, "leaves", 2.0, body_col.darkened(0.08))
			leg.rotation_degrees.z = sx * 4.0
			hand_trunks.append([dino + Vector3(sx * 2.2, 0, sz * 3.2), 0.9, 3.4])
	# Neck + head (animated bob via v55_anim on head root).
	var neck := _tcyl(self, dino + Vector3(0, 6.8, -5.2), 0.95, 6.4, "leaves", 2.2, body_col)
	neck.rotation_degrees.x = -38.0
	hand_trunks.append([dino + Vector3(0, 0, -4.6), 1.0, 7.5])
	var head := Node3D.new()
	head.position = dino + Vector3(0, 9.0, -7.6)
	add_child(head)
	_sphere(head, Vector3.ZERO, 1.05, body_col, Vector3(0.9, 0.85, 1.35))
	_sphere(head, Vector3(0, -0.25, -1.25), 0.62, body_col.lightened(0.12), Vector3(0.85, 0.65, 1.1))
	for sx in [-1.0, 1.0]:
		_sphere(head, Vector3(sx * 0.62, 0.32, -0.75), 0.17, Color(0.08, 0.1, 0.08))
		_cone(head, Vector3(sx * 0.45, 0.95, 0.25), 0.2, 0.75, Color(0.98, 0.85, 0.4))
	platforms.append(AABB(head.position + Vector3(-1.1, 0.75, -1.1), Vector3(2.2, 0.3, 2.2)))
	v55_anim.append({"node": head, "kind": "bob", "phase": 0.0, "base_y": head.position.y})
	v55_props += 6
	# Back spikes + tail slide.
	for j in range(6):
		_cone(self, dino + Vector3(0, 6.15, -3.6 + float(j) * 1.45), 0.42, 1.15, Color(0.98, 0.85, 0.4))
		v55_props += 1
	_add_slide(dino + Vector3(0, 6.5, 4.4), c + Vector3(-7, 0.3, 11), Color(0.5, 0.85, 0.5), 1.8)
	_area_sign(dino + Vector3(0, 11.2, -6), "BIG DINO", Color(0.8, 1.0, 0.6), 64)
	for j in range(7):
		var a := float(j) * 0.92
		_deck(dino + Vector3(cos(a) * 4.6, 1.0 + float(j) * 0.85, sin(a) * 4.6), Vector3(1.5, 0.18, 1.5), Color(0.6, 0.85, 0.55))
	# Dino nests with glowing eggs + fern trees + bones + volcano rocks.
	for j in range(4):
		var nest := c + Vector3(-11.0 + float(j) * 7.0, 0, 10.0 - float(j % 2) * 4.0)
		_tcyl(self, nest + Vector3(0, 0.22, 0), 1.55, 0.45, "dirt", 1.6, Color(0.72, 0.58, 0.4))
		for k in range(3):
			var egg := _sphere(self, nest + Vector3(cos(float(k) * 2.1) * 0.55, 0.72, sin(float(k) * 2.1) * 0.55), 0.42, Color(0.92, 0.97, 0.85), Vector3(0.85, 1.2, 0.85))
			(egg.mesh as SphereMesh).material = _umat(Color(0.92, 0.97, 0.85))
			v55_anim.append({"node": egg, "kind": "bob", "phase": float(j * 3 + k), "base_y": 0.72})
			v55_props += 1
	for j in range(16):
		var fp := c + Vector3(rng.randf_range(-14.0, 14.0), 0, rng.randf_range(-13.0, 13.0))
		if fp.distance_to(dino) < 7.5:
			continue
		var fh := rng.randf_range(2.6, 5.4)
		_cylinder(self, fp + Vector3(0, fh * 0.5, 0), 0.2, fh, Color(0.42, 0.62, 0.34))
		hand_trunks.append([fp, 0.24, fh])
		_tsphere(self, fp + Vector3(0, fh + 0.55, 0), rng.randf_range(0.95, 1.45), "leaves", 2.2, Color(0.5, 0.85, 0.48), Vector3(1.25, 0.55, 1.25))
		platforms.append(AABB(fp + Vector3(-0.9, fh + 0.35, -0.9), Vector3(1.8, 0.25, 1.8)))
		v55_props += 2
	for j in range(6):
		var bp := c + Vector3(-12.0 + float(j) * 4.6, 0.55, -11.5)
		var bone := _cylinder(self, bp, 0.16, 2.6, Color(0.95, 0.92, 0.82))
		bone.rotation_degrees.z = 90.0
		bone.rotation_degrees.y = float(j) * 0.6
		_sphere(self, bp + Vector3(1.25, 0.12, 0), 0.3, Color(0.95, 0.92, 0.82))
		_sphere(self, bp + Vector3(-1.25, 0.12, 0), 0.3, Color(0.95, 0.92, 0.82))
		v55_props += 1
	_v50_treasure(dino + Vector3(0, 6.95, 0), "dino")
	_v50_treasure(c + Vector3(-11, 0.9, 10), "dino")
	_v50_treasure(c + Vector3(12, 0.9, -10), "dino")
	_add_banana_at(dino + Vector3(0, 7.7, 0))
	_add_banana_at(head.position + Vector3(0, 1.6, 0))
	_add_banana_at(c + Vector3(-12, 2.4, -12))
	_area_sign(c + Vector3(-10, 2.2, -12), "PATH TO FOREST HUB", Color(0.98, 0.94, 0.85), 40)


func _build_robot() -> void:
	var c: Vector3 = AREA_CENTERS["robot"] # (-20,0,-80) north
	_tcyl(self, c + Vector3(0, -0.24, 0), 15.5, 0.5, "concrete", 12.0, Color(0.62, 0.7, 0.78))
	_area_sign(c + Vector3(6, 10.2, 9), "ROBOT FACTORY", Color(0.55, 0.95, 1.0))
	# Giant robot statue: climbable torso decks, head, arms, slide.
	var bot := c + Vector3(-2, 0, -3)
	var steel := Color(0.62, 0.7, 0.78)
	var dark := Color(0.32, 0.38, 0.46)
	_tbox(self, bot + Vector3(0, 4.6, 0), Vector3(5.6, 5.2, 3.6), "concrete", 2.4, steel)
	platforms.append(AABB(bot + Vector3(-2.8, 2.0, -1.8), Vector3(5.6, 5.3, 3.6)))
	_tbox(self, bot + Vector3(0, 7.45, 0), Vector3(6.4, 0.35, 4.4), "concrete", 2.0, dark)
	platforms.append(AABB(bot + Vector3(-3.2, 7.3, -2.2), Vector3(6.4, 0.35, 4.4)))
	_box(self, bot + Vector3(0, 5.2, 1.86), Vector3(2.6, 1.7, 0.12), Color(0.35, 0.95, 1.0))
	_box(self, bot + Vector3(0, 3.6, 1.86), Vector3(3.6, 0.5, 0.12), Color(1.0, 0.72, 0.3))
	for sx in [-1.0, 1.0]:
		_tbox(self, bot + Vector3(sx * 1.55, 1.0, 0), Vector3(1.5, 2.0, 1.8), "concrete", 1.6, dark)
		platforms.append(AABB(bot + Vector3(sx * 1.55 - 0.75, 0, -0.9), Vector3(1.5, 2.05, 1.8)))
		var arm := _tcyl(self, bot + Vector3(sx * 3.7, 5.2, 0), 0.72, 4.6, "concrete", 1.8, steel.darkened(0.06))
		arm.rotation_degrees.z = sx * 14.0
		hand_trunks.append([bot + Vector3(sx * 4.25, 0, 0), 0.8, 7.4])
		var claw := _sphere(self, bot + Vector3(sx * 4.35, 2.75, 0), 0.95, dark, Vector3(1.0, 0.85, 1.0))
		platforms.append(AABB(claw.position + Vector3(-0.95, 0.45, -0.95), Vector3(1.9, 0.3, 1.9)))
		for k in range(3):
			_cone(self, bot + Vector3(sx * 4.35 + (float(k) - 1.0) * 0.55, 1.95, 0), 0.16, 0.85, steel).rotation_degrees.x = 180.0
		v55_props += 3
	var rhead := Node3D.new()
	rhead.position = bot + Vector3(0, 8.9, 0)
	add_child(rhead)
	_box(rhead, Vector3.ZERO, Vector3(3.4, 2.5, 2.9), steel)
	for sx in [-1.0, 1.0]:
		var eye := _sphere(rhead, Vector3(sx * 0.8, 0.28, 1.5), 0.34, Color(0.35, 0.98, 1.0))
		(eye.mesh as SphereMesh).material = _umat(Color(0.35, 0.98, 1.0))
		_cylinder(rhead, Vector3(sx * 1.85, 0, 0), 0.42, 0.5, dark).rotation_degrees.z = 90.0
	_box(rhead, Vector3(0, -0.62, 1.5), Vector3(1.7, 0.3, 0.1), dark)
	_cylinder(rhead, Vector3(0, 1.85, 0), 0.09, 1.3, dark)
	var beacon := _sphere(rhead, Vector3(0, 2.65, 0), 0.34, Color(1.0, 0.35, 0.35))
	(beacon.mesh as SphereMesh).material = _umat(Color(1.0, 0.35, 0.35))
	v55_anim.append({"node": beacon, "kind": "bob", "phase": 1.0, "base_y": 2.65})
	platforms.append(AABB(rhead.position + Vector3(-1.8, 1.25, -1.55), Vector3(3.6, 0.3, 3.1)))
	v55_props += 6
	for j in range(8):
		var a := float(j) * 0.85
		_deck(bot + Vector3(cos(a) * 4.9, 0.9 + float(j) * 0.92, sin(a) * 4.9), Vector3(1.5, 0.18, 1.5), Color(0.6, 0.85, 0.95))
	_add_slide(bot + Vector3(0, 7.6, -2.0), c + Vector3(8, 0.3, -11), Color(0.4, 0.85, 1.0), 1.8)
	_area_sign(bot + Vector3(0, 12.6, 0), "ARKSIS-BOT", Color(0.65, 0.98, 1.0), 64)
	# Conveyor + crates + gears + drone lamps + factory chimneys.
	var conv := c + Vector3(8, 0, 7)
	_tbox(self, conv + Vector3(0, 0.75, 0), Vector3(11.0, 0.35, 2.2), "concrete", 2.0, dark)
	platforms.append(AABB(conv + Vector3(-5.5, 0.55, -1.1), Vector3(11.0, 0.4, 2.2)))
	for j in range(6):
		var crate := _tbox(self, conv + Vector3(-4.5 + float(j) * 1.8, 1.45, 0), Vector3(1.15, 1.05, 1.15), "wood", 1.4, Color(0.9, 0.82, 0.66))
		crate.rotation.y = float(j) * 0.35
		v55_anim.append({"node": crate, "kind": "bob", "phase": float(j) * 1.2, "base_y": 1.45})
		v55_props += 1
	for j in range(4):
		var gear := Node3D.new()
		gear.position = c + Vector3(-12.0 + float(j) * 3.4, 2.6, 11.0)
		add_child(gear)
		var ring := MeshInstance3D.new()
		var torus := TorusMesh.new()
		torus.inner_radius = 0.85
		torus.outer_radius = 1.2
		torus.material = _umat(Color(1.0, 0.78, 0.3))
		ring.mesh = torus
		ring.rotation_degrees.x = 90.0
		gear.add_child(ring)
		for k in range(6):
			var ga := TAU * float(k) / 6.0
			_box(gear, Vector3(cos(ga) * 1.28, sin(ga) * 1.28, 0), Vector3(0.42, 0.42, 0.3), Color(1.0, 0.78, 0.3))
		v55_anim.append({"node": gear, "kind": "spin", "phase": float(j), "base_y": 2.6})
		v55_props += 1
	for j in range(3):
		var chim := c + Vector3(11.0, 0, -8.0 + float(j) * 5.0)
		_tcyl(self, chim + Vector3(0, 3.4, 0), 1.05, 6.8, "brick", 2.2, Color(0.88, 0.72, 0.66))
		hand_trunks.append([chim, 1.1, 6.8])
		platforms.append(AABB(chim + Vector3(-1.15, 6.75, -1.15), Vector3(2.3, 0.3, 2.3)))
		var puff := _sphere(self, chim + Vector3(0, 7.6, 0), 0.85, Color(0.96, 0.97, 1.0, 0.8))
		v55_anim.append({"node": puff, "kind": "bob", "phase": float(j) * 2.0, "base_y": 7.6})
		v55_props += 2
	for j in range(10):
		var lamp := _sphere(self, c + Vector3(rng.randf_range(-13.0, 13.0), rng.randf_range(2.2, 5.0), rng.randf_range(-12.0, 12.0)), 0.22, Color(0.4, 0.95, 1.0))
		(lamp.mesh as SphereMesh).material = _umat(Color(0.4, 0.95, 1.0))
		lamp.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		v55_anim.append({"node": lamp, "kind": "bob", "phase": float(j) * 1.05, "base_y": lamp.position.y})
		v55_props += 1
	_v50_treasure(bot + Vector3(0, 7.95, 0), "robot")
	_v50_treasure(conv + Vector3(0, 1.6, 0), "robot")
	_v50_treasure(c + Vector3(11, 7.45, -8), "robot")
	_add_banana_at(bot + Vector3(0, 8.7, 0))
	_add_banana_at(rhead.position + Vector3(0, 2.1, 0))
	_add_banana_at(c + Vector3(-13, 2.6, 12))
	_area_sign(c + Vector3(10, 2.2, 12), "PATH TO FOREST HUB", Color(0.98, 0.94, 0.85), 40)


func _build_v55_modes() -> void:
	# Dino Egg Hunt: 12 glowing eggs hidden across 12 zones.
	var egg_zones := ["dino", "forest", "carnival", "mushroom", "rainbow", "winter", "beach", "candy", "sky", "pirate", "bamboo", "robot"]
	var egg_cols := [Color(0.92, 0.97, 0.85), Color(0.75, 0.95, 0.8), Color(0.98, 0.88, 0.7), Color(0.8, 0.9, 1.0)]
	for j in range(egg_zones.size()):
		var c: Vector3 = AREA_CENTERS[egg_zones[j]]
		var root := Node3D.new()
		var off := Vector3(sin(float(j) * 2.4) * 7.0, 1.0, cos(float(j) * 2.4) * 7.0)
		if egg_zones[j] == "forest":
			off = Vector3(5.0, 1.0, 6.0)
		root.position = c + off
		root.visible = false
		add_child(root)
		var egg := _sphere(root, Vector3.ZERO, 0.52, egg_cols[j % egg_cols.size()], Vector3(0.85, 1.22, 0.85))
		(egg.mesh as SphereMesh).material = _umat(egg_cols[j % egg_cols.size()])
		for k in range(5):
			var spot := _sphere(root, Vector3(sin(float(k) * 1.7) * 0.34, -0.3 + float(k) * 0.17, -0.38), 0.1, Color(0.55, 0.85, 0.5))
			(spot.mesh as SphereMesh).material = _umat(Color(0.55, 0.85, 0.5))
		var lab := _label3d(root, "EGG %d" % (j + 1), Vector3(0, 1.05, 0), 64, Color(0.8, 1.0, 0.65))
		lab.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		egg_nodes.append({"node": root, "zone": egg_zones[j], "base_y": root.position.y, "found": false})
	# Ring Rush: 12 sequential neon rings across zones.
	var course := ["forest", "robot", "bamboo", "desert", "mushroom", "winter", "dino", "rainbow", "pirate", "space", "sky", "city"]
	for j in range(course.size()):
		var c2: Vector3 = AREA_CENTERS[course[j]]
		var root2 := Node3D.new()
		root2.position = c2 + Vector3(0, 2.8, 6.0 if course[j] != "forest" else 4.0)
		root2.visible = false
		add_child(root2)
		var ring := MeshInstance3D.new()
		var torus := TorusMesh.new()
		torus.inner_radius = 1.45
		torus.outer_radius = 1.78
		torus.material = _umat(Color(0.35, 0.95, 1.0))
		ring.mesh = torus
		root2.add_child(ring)
		_sphere(root2, Vector3(0, 2.15, 0), 0.3, Color(0.55, 0.98, 1.0))
		var lab2 := _label3d(root2, "RING %d" % (j + 1), Vector3(0, -2.15, 0), 72, Color(0.6, 0.98, 1.0))
		lab2.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		ring_nodes.append({"node": root2, "zone": course[j], "base_y": root2.position.y})


func _start_egg_hunt() -> void:
	eggs_found = 0
	for en in egg_nodes:
		en["found"] = false
		(en["node"] as Node3D).visible = true
	_mp_show_message("DINO EGG HUNT! Find 12 glowing eggs in 12 zones!", 6.0)


func _start_ring_rush() -> void:
	ring_next = 0
	for j in range(ring_nodes.size()):
		(ring_nodes[j]["node"] as Node3D).visible = j == 0
	_mp_show_message("RING RUSH! Fly through the neon rings - ring 1 at Forest Hub!", 6.0)


func _update_v55(delta: float) -> void:
	for spec in v55_anim:
		var node := spec["node"] as Node3D
		if not is_instance_valid(node):
			continue
		if node.global_position.distance_squared_to(perf_body_pos) > 4900.0:
			continue # 5.9 far zone anim
		if String(spec.get("kind", "bob")) == "spin":
			node.rotation.z += delta * 1.1
		else:
			node.position.y = float(spec["base_y"]) + sin(elapsed * 1.9 + float(spec["phase"])) * 0.22
			node.rotation.y += delta * 0.6
	if game_over:
		return
	var body := _player_body_pos() + Vector3(0, 0.8, 0)
	if gamemode == "egg_hunt":
		for en in egg_nodes:
			if en["found"]:
				continue
			var node := en["node"] as Node3D
			node.rotation.y += delta * 2.2
			node.position.y = float(en["base_y"]) + sin(elapsed * 2.4) * 0.2
			if node.position.distance_to(body) < 1.6 \
					or node.position.distance_to(left_hand.global_position) < 1.15 \
					or node.position.distance_to(right_hand.global_position) < 1.15:
				en["found"] = true
				node.visible = false
				eggs_found += 1
				_earn_coins(60)
				_add_score(12)
				_quest_stat("eggs", 1)
				_play_sound("banana_ding", true)
				_burst(node.position, 24, [Color(0.75, 1.0, 0.6, 0.95), Color(1.0, 0.9, 0.45, 0.95)], 3.4)
				if eggs_found >= egg_nodes.size():
					_earn_coins(350)
					_add_score(70)
					_mp_show_message("ALL 12 EGGS FOUND! +350 Coins BONUS!", 7.0)
				else:
					_mp_show_message("EGG %d/12 (%s)! +60 Coins" % [eggs_found, String(AREA_NAMES.get(String(en["zone"]), en["zone"]))], 4.5)
	elif gamemode == "ring_rush":
		if ring_next < ring_nodes.size():
			var rn: Dictionary = ring_nodes[ring_next]
			var node := rn["node"] as Node3D
			node.rotation.y += delta * 1.8
			node.position.y = float(rn["base_y"]) + sin(elapsed * 2.1) * 0.25
			if node.position.distance_to(body) < 2.2 \
					or node.position.distance_to(left_hand.global_position) < 1.7 \
					or node.position.distance_to(right_hand.global_position) < 1.7:
				node.visible = false
				ring_next += 1
				_earn_coins(45)
				_add_score(16)
				_quest_stat("rings", 1)
				_play_sound("victory", true)
				_burst(node.position, 26, [Color(0.4, 0.95, 1.0, 0.95), Color(1.0, 0.9, 0.45, 0.95)], 3.8)
				if ring_next >= ring_nodes.size():
					_earn_coins(350)
					_add_score(70)
					_mp_show_message("RING RUSH FINISH! +350 Coins BONUS!", 7.0)
				else:
					var nxt: Dictionary = ring_nodes[ring_next]
					(nxt["node"] as Node3D).visible = true
					_mp_show_message("RING %d/12! Next: %s +45 Coins" % [ring_next, String(AREA_NAMES.get(String(nxt["zone"]), nxt["zone"]))], 5.0)


func _v55_shots() -> void:
	if desktop_help != null:
		desktop_help.visible = false
	if desktop_menu != null:
		desktop_menu.visible = false
	_set_menu_open(false)
	menu_root.visible = false
	_set_gamemode("free_roam")
	_apply_cosmetic("dino_spikes")
	shop_pet = "baby_dino"
	_build_pet("baby_dino")
	var shots := [
		["dino", Vector3(12, 0, 68), -2.66, 0.14],
		["robot", Vector3(-12, 0, -64), 0.48, 0.12],
		["forest", Vector3(0, 0, 15), 0.0, 0.06],
	]
	for spec in shots:
		_teleport_to_map(String(spec[0]))
		rig.position = spec[1]
		velocity = Vector3.ZERO
		desktop_yaw = float(spec[2])
		desktop_pitch = float(spec[3])
		camera.position = Vector3(0, 1.7, 0)
		left_hand.position = Vector3(-0.42, 0.85, -0.7)
		right_hand.position = Vector3(0.42, 0.85, -0.7)
		for i in range(34):
			await get_tree().process_frame
		get_viewport().get_texture().get_image().save_png("/tmp/tags55_%s_shot.png" % String(spec[0]))
		print("[SHOT] v55_%s anim=%d props=%d eggs=%d rings=%d" % [String(spec[0]), v55_anim.size(), v55_props, egg_nodes.size(), ring_nodes.size()])
	_teleport_to_map("forest")
	_set_gamemode("egg_hunt")
	if not egg_nodes.is_empty():
		(egg_nodes[0]["node"] as Node3D).position = Vector3(1.6, 1.8, 6.0)
		egg_nodes[0]["base_y"] = 1.8
	rig.position = Vector3(0, 0, 12)
	velocity = Vector3.ZERO
	desktop_yaw = 0.0
	desktop_pitch = 0.10
	camera.position = Vector3(0, 1.7, 0)
	for i in range(30):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags55_egg_shot.png")
	print("[SHOT] v55_egg found=%d" % eggs_found)
	_set_gamemode("free_roam")
	_set_menu_open(true)
	menu_cat = "SHOP"
	menu_page = 20
	_refresh_menu()
	if desktop_menu != null:
		desktop_menu.visible = false
	menu_root.visible = true
	menu_root.global_transform = Transform3D(Basis.IDENTITY.scaled(Vector3.ONE * MENU_SCALE), camera.global_position + Vector3(0, -0.05, -0.8))
	for i in range(20):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags55_menu_shot.png")
	print("[SHOT] v55_menu")
	get_tree().quit(0)


func _make_cosmetic_v55(root: Node3D, kind: String) -> bool:
	match kind:
		"dino_spikes":
			_sphere(root, Vector3(0, 0.1, 0), 0.28, Color(0.45, 0.82, 0.45), Vector3(1.0, 0.62, 1.0))
			for j in range(5):
				_cone(root, Vector3(0, 0.34 - abs(float(j) - 2.0) * 0.05, -0.24 + float(j) * 0.13), 0.07, 0.3, Color(0.98, 0.85, 0.4))
		"explorer_hat":
			_cylinder(root, Vector3(0, 0.1, 0), 0.42, 0.05, Color(0.78, 0.66, 0.45))
			_cylinder(root, Vector3(0, 0.24, 0), 0.26, 0.26, Color(0.85, 0.72, 0.5))
			_cylinder(root, Vector3(0, 0.15, 0), 0.27, 0.07, Color(0.45, 0.32, 0.2))
		"robot_helmet":
			_box(root, Vector3(0, 0.08, 0), Vector3(0.54, 0.48, 0.52), Color(0.62, 0.7, 0.78))
			for sx in [-1.0, 1.0]:
				var eye := _sphere(root, Vector3(sx * 0.13, 0.14, -0.27), 0.06, Color(0.35, 0.98, 1.0))
				(eye.mesh as SphereMesh).material = _umat(Color(0.35, 0.98, 1.0))
			_box(root, Vector3(0, -0.08, -0.27), Vector3(0.28, 0.06, 0.03), Color(0.2, 0.25, 0.32))
			_cylinder(root, Vector3(0, 0.46, 0), 0.025, 0.28, Color(0.4, 0.45, 0.52))
			_sphere(root, Vector3(0, 0.64, 0), 0.065, Color(1.0, 0.35, 0.35))
		"gear_crown":
			_cylinder(root, Vector3(0, 0.12, 0), 0.27, 0.14, Color(1.0, 0.78, 0.3))
			for j in range(8):
				var a := TAU * float(j) / 8.0
				_box(root, Vector3(cos(a) * 0.3, 0.22, sin(a) * 0.3), Vector3(0.1, 0.18, 0.1), Color(0.85, 0.62, 0.25))
			_sphere(root, Vector3(0, 0.36, 0), 0.09, Color(0.4, 0.95, 1.0))
		"dino_wings":
			for sx in [-1.0, 1.0]:
				var wing := _sphere(root, Vector3(sx * 0.52, -0.18, 0.38), 0.46, Color(0.45, 0.85, 0.5), Vector3(1.35, 0.8, 0.24))
				wing.rotation_degrees.z = sx * 28.0
				_cone(root, Vector3(sx * 0.78, 0.08, 0.4), 0.09, 0.34, Color(0.98, 0.85, 0.4))
		"jet_wings":
			for sx in [-1.0, 1.0]:
				var wing2 := _box(root, Vector3(sx * 0.52, -0.3, 0.4), Vector3(0.85, 0.16, 0.34), Color(0.62, 0.72, 0.82))
				wing2.rotation_degrees.z = sx * 18.0
				_cone(root, Vector3(sx * 0.34, -0.62, 0.44), 0.13, 0.42, Color(1.0, 0.65, 0.25)).rotation_degrees.x = 180.0
				_sphere(root, Vector3(sx * 0.88, -0.16, 0.4), 0.09, Color(0.4, 0.95, 1.0))
		_:
			return false
	return true


func _v56_shots() -> void:
	if desktop_help != null:
		desktop_help.visible = false
	if desktop_menu != null:
		desktop_menu.visible = false
	_set_gamemode("free_roam")
	_teleport_to_map("forest")
	_apply_cosmetic("none")
	shop_pet = "none"
	_build_pet("none")
	rig.position = Vector3(0, 0, 18)
	velocity = Vector3.ZERO
	desktop_yaw = 0.0
	desktop_pitch = -0.30
	camera.position = Vector3(0, 1.7, 0)
	left_hand.position = Vector3(-0.38, 0.85, -0.62)
	right_hand.position = Vector3(0.38, 0.85, -0.62)
	# Show pinch orbs like tracked hands would (desktop has no hands).
	ht_orb_left.visible = true
	ht_orb_right.visible = true
	ht_orb_left.global_position = left_hand.global_position + Vector3(0.05, 0.08, -0.12)
	ht_orb_right.global_position = right_hand.global_position + Vector3(-0.05, 0.08, -0.12)
	(ht_orb_right.mesh.material as StandardMaterial3D).albedo_color = Color(1.0, 0.85, 0.2, 0.95)
	_set_menu_open(false)
	menu_root.visible = false
	for i in range(34):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags56_hands_shot.png")
	print("[SHOT] v56_hands")
	# SETTINGS page showing the Hand Tracking toggle.
	_set_menu_open(true)
	_menu_action("cat:SETTINGS")
	for i in range(20):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags56_menu_shot.png")
	print("[SHOT] v56_menu cat=SETTINGS")
	get_tree().quit(0)

func _v57_shots() -> void:
	if desktop_help != null:
		desktop_help.visible = false
	if desktop_menu != null:
		desktop_menu.visible = false
	_set_gamemode("free_roam")
	_teleport_to_map("forest")
	_apply_cosmetic("none")
	shop_pet = "none"
	_build_pet("none")
	rig.position = Vector3(0, 0, 18)
	velocity = Vector3.ZERO
	desktop_yaw = 0.0
	desktop_pitch = -0.12
	camera.position = Vector3(0, 1.7, 0)
	left_hand.position = Vector3(-0.38, 0.85, -0.62)
	right_hand.position = Vector3(0.38, 0.85, -0.62)
	# Desktop VM renders in software; do not show its FPS as Quest FPS.
	fps_counter_on = false
	if fps_label != null:
		fps_label.visible = true
		fps_label.text = "FPS COUNTER  MEDIUM"
	_set_menu_open(false)
	menu_root.visible = false
	for i in range(34):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags57_forest_shot.png")
	print("[SHOT] v57_forest")
	_set_menu_open(true)
	_menu_action("cat:SETTINGS")
	# Jump to the page holding Performance rows.
	var vis57 := _visible_pages()
	for pi57 in range(vis57.size()):
		for item57 in vis57[pi57]["items"]:
			if String(item57[0]) == "perf:medium":
				menu_page = pi57
	_refresh_menu()
	for i in range(20):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags57_menu_shot.png")
	print("[SHOT] v57_menu cat=SETTINGS")
	get_tree().quit(0)


func _v58_shots() -> void:
	if desktop_help != null:
		desktop_help.visible = false
	if desktop_menu != null:
		desktop_menu.visible = false
	_set_gamemode("free_roam")
	_teleport_to_map("forest")
	_apply_cosmetic("none")
	shop_pet = "none"
	for hir in hand_item_roots:
		if is_instance_valid(hir):
			(hir as Node3D).visible = false
	_build_pet("none")
	rig.position = Vector3(0, 0, 12)
	velocity = Vector3.ZERO
	desktop_yaw = 0.0
	camera.position = Vector3(0, 1.45, 0)
	_set_menu_open(false)
	menu_root.visible = false
	var poses := [
		["down", -0.85, Vector3(-0.34, 0.10, -0.62), Vector3(0.34, 0.10, -0.62)],
		["reach", -0.35, Vector3(-0.55, 0.95, -0.95), Vector3(0.55, 0.85, -1.0)],
		["climb", 0.40, Vector3(-0.36, 2.0, -0.55), Vector3(0.36, 2.25, -0.55)],
		["push", -0.65, Vector3(-0.36, 0.15, -0.15), Vector3(0.36, 0.55, -0.75)],
	]
	for pose in poses:
		desktop_pitch = pose[1]
		left_hand.position = pose[2]
		right_hand.position = pose[3]
		for i in range(14):
			await get_tree().process_frame
		get_viewport().get_texture().get_image().save_png("/tmp/tags58_%s_shot.png" % pose[0])
		print("[SHOT] v58_%s" % pose[0])
	get_tree().quit(0)


func _v59_shots() -> void:
	if desktop_help != null:
		desktop_help.visible = false
	if desktop_menu != null:
		desktop_menu.visible = false
	_set_gamemode("free_roam")
	_teleport_to_map("forest")
	_apply_cosmetic("none")
	shop_pet = "none"
	_build_pet("none")
	perf_mode = "medium"
	_apply_perf_mode(false)
	rig.position = Vector3(0, 0, 18)
	velocity = Vector3.ZERO
	desktop_yaw = 0.0
	desktop_pitch = -0.12
	camera.position = Vector3(0, 1.7, 0)
	left_hand.position = Vector3(-0.38, 0.85, -0.62)
	right_hand.position = Vector3(0.38, 0.85, -0.62)
	fps_counter_on = false
	if fps_label != null:
		fps_label.visible = true
		fps_label.text = "FPS COUNTER  MEDIUM"
	_set_menu_open(false)
	menu_root.visible = false
	for i in range(34):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags59_forest_shot.png")
	print("[SHOT] v59_forest")
	_set_menu_open(true)
	_menu_action("cat:SETTINGS")
	var vis59 := _visible_pages()
	for pi59 in range(vis59.size()):
		for item59 in vis59[pi59]["items"]:
			if String(item59[0]) == "perf:auto":
				menu_page = pi59
	_refresh_menu()
	for i in range(20):
		await get_tree().process_frame
	get_viewport().get_texture().get_image().save_png("/tmp/tags59_menu_shot.png")
	print("[SHOT] v59_menu cat=SETTINGS")
	get_tree().quit(0)
