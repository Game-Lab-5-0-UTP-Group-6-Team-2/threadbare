# Hace que el guardia "voltee": de frente al bajar, de espalda al subir y de lado al ir a los costados.
# Es un nodo hijo del guardia: lo ves en el árbol de la escena y cambias los cuadros en el Inspector.
extends Node

## Cuadros cuando el guardia camina hacia ABAJO (de frente). Si se deja vacío usa los del propio guardia.
@export var front_frames: SpriteFrames
## Cuadros cuando camina hacia los LADOS (el juego los voltea solo a la izquierda).
@export var side_frames: SpriteFrames
## Cuadros cuando camina hacia ARRIBA (de espalda).
@export var back_frames: SpriteFrames

var _guard: Guard
var _current: SpriteFrames


func _ready() -> void:
	if Engine.is_editor_hint():
		return
	if _guard == null:
		_guard = get_parent() as Guard
	if _guard == null:
		set_physics_process(false)
		return
	if front_frames == null:
		front_frames = _guard.animated_sprite_2d.sprite_frames
	if side_frames == null:
		side_frames = front_frames
	if back_frames == null:
		back_frames = front_frames
	_current = front_frames


## La usa el script de apariencia cuando crea este nodo por código.
func setup(guard: Guard, front: SpriteFrames, side: SpriteFrames, back: SpriteFrames) -> void:
	_guard = guard
	front_frames = front
	side_frames = side
	back_frames = back


func _physics_process(_delta: float) -> void:
	if _guard == null or _current == null:
		return
	var motion: Vector2 = _guard.velocity
	if motion.length() < 8.0:
		return  # quieto: se queda mirando hacia donde estaba
	var wanted: SpriteFrames = side_frames
	if absf(motion.y) > absf(motion.x) * 1.1:
		wanted = back_frames if motion.y < 0.0 else front_frames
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
