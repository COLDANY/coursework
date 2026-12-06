class_name Tower
extends Node2D

const SPRITE_SIZE := 56.0
const FLASH_SIZE := 30.0
const FLASH_TIME := 0.08
const MUZZLE_DISTANCE := 34.0

var attack_range: float = 180.0
var damage: int = 1
var fire_rate: float = 2.0
var slow_factor: float = 1.0
var slow_time: float = 0.0
var color: Color = Color.ROYAL_BLUE
var texture: Texture2D
var flash_texture: Texture2D

var cooldown: float = 0.0
var current_target: Enemy = null
var aim_angle: float = 0.0
var flash_left: float = 0.0

func setup(data: Dictionary) -> void:
	attack_range = data.attack_range
	damage = data.damage
	fire_rate = data.rate
	slow_factor = data.slow
	slow_time = data.slow_time
	color = data.color
	texture = load(data.sprite) as Texture2D
	flash_texture = load(GameData.FLASH_SPRITE) as Texture2D

func _process(delta: float) -> void:
	cooldown -= delta
	if flash_left > 0.0:
		flash_left -= delta
		queue_redraw()
	if not _is_valid_target(current_target):
		current_target = _find_target()
	if _is_valid_target(current_target):
		aim_angle = (current_target.global_position - global_position).angle() + PI / 2.0
		queue_redraw()
		if cooldown <= 0.0:
			_shoot(current_target)
			cooldown = 1.0 / fire_rate

func _is_valid_target(e) -> bool:
	return is_instance_valid(e) and global_position.distance_to(e.global_position) <= attack_range

func _find_target() -> Enemy:
	var best: Enemy = null
	for node in get_tree().get_nodes_in_group("enemies"):
		var e := node as Enemy
		if _is_valid_target(e) and (best == null or e.progress > best.progress):
			best = e
	return best

func _shoot(target: Enemy) -> void:
	var b := Bullet.new()
	b.target = target
	b.damage = damage
	b.slow_factor = slow_factor
	b.slow_time = slow_time
	b.color = color
	get_tree().current_scene.add_child(b)
	b.global_position = global_position + Vector2.UP.rotated(aim_angle) * MUZZLE_DISTANCE
	flash_left = FLASH_TIME

func _draw() -> void:
	draw_arc(Vector2.ZERO, attack_range, 0, TAU, 64, Color(1, 1, 1, 0.25), 2.0)
	draw_set_transform(Vector2.ZERO, aim_angle, Vector2.ONE)
	if texture:
		var h := SPRITE_SIZE / 2.0
		draw_texture_rect(texture, Rect2(-h, -h, SPRITE_SIZE, SPRITE_SIZE), false)
	else:
		draw_rect(Rect2(-18, -18, 36, 36), color)
	if flash_left > 0.0 and flash_texture:
		var f := FLASH_SIZE / 2.0
		draw_texture_rect(flash_texture, Rect2(-f, -MUZZLE_DISTANCE - f, FLASH_SIZE, FLASH_SIZE), false)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
