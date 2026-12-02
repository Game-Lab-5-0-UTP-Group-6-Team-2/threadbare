# Hace que los guardias de Estación Echo 9 "volteen": de frente al bajar, de espalda al subir
# y de lado (mirando a la derecha; el juego lo voltea solo a la izquierda) al ir de un lado a otro.
extends Node

var _guard: Guard
var _front: SpriteFrames
var _side: SpriteFrames
var _back: SpriteFrames
var _current: SpriteFrames


func setup(guard: Guard, front: SpriteFrames, side: SpriteFrames, back: SpriteFrames) -> void:
	_guard = guard
	_front = front
	_side = side if side != null else front
	_back = back if back != null else front
	_current = front


func _physics_process(_delta: float) -> void:
	if _guard == null:
		return
	var motion: Vector2 = _guard.velocity
	if motion.length() < 8.0:
		return  # quieto: se queda mirando hacia donde estaba
	var wanted: SpriteFrames = _side
	if absf(motion.y) > absf(motion.x) * 1.1:
		wanted = _back if motion.y < 0.0 else _front
	if wanted == _current:
		return
	_current = wanted
	var sprite: AnimatedSprite2D = _guard.animated_sprite_2d
	var animation_name: StringName = sprite.animation
	var frame: int = sprite.frame
	sprite.sprite_frames = wanted
	if wanted.has_animation(animation_name):
		sprite.animation = animation_name
		sprite.frame = frame
