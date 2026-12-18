# Hace que el enemigo lanzador (mil caras) mire hacia donde está el jugador:
# de frente si el jugador está abajo, de espalda si está arriba y de lado si está a un costado.
# Además mueve el punto de donde sale el proyectil, para que la baba salga por el lado que mira.
# Es un nodo hijo del lanzador: lo ves en el árbol de la escena y ajustas todo en el Inspector.
extends Node

## Cuadros cuando el jugador está ABAJO (el enemigo se ve de frente).
@export var front_frames: SpriteFrames
## Cuadros cuando el jugador está a un LADO (el arte mira a la izquierda; el juego lo voltea solo).
@export var side_frames: SpriteFrames
## Cuadros cuando el jugador está ARRIBA (el enemigo se ve de espalda).
@export var back_frames: SpriteFrames
## Dónde nace el proyectil según hacia dónde mira (posición local dentro del enemigo).
@export var front_marker: Vector2 = Vector2(0, -14)
@export var back_marker: Vector2 = Vector2(0, -56)
@export var side_marker: Vector2 = Vector2(-35, -31)
## Cuánto más vertical que horizontal debe estar el jugador para que el enemigo se ponga de frente o de espalda.
@export var vertical_bias: float = 1.2

var _enemy: ThrowingEnemy
var _current: SpriteFrames


func _ready() -> void:
	if Engine.is_editor_hint():
		return
	_enemy = get_parent() as ThrowingEnemy
	if _enemy == null:
		set_physics_process(false)
		return
	if front_frames == null:
		front_frames = _enemy.animated_sprite_2d.sprite_frames
	if side_frames == null:
		side_frames = front_frames
	if back_frames == null:
		back_frames = front_frames
	_current = front_frames


func _physics_process(_delta: float) -> void:
	if _enemy == null or _current == null:
		return
	var player := get_tree().get_first_node_in_group("player") as Node2D
	if player == null:
		return
	var to_player: Vector2 = player.global_position - _enemy.global_position
	var wanted: SpriteFrames = side_frames
	var marker: Vector2 = side_marker
	if absf(to_player.y) > absf(to_player.x) * vertical_bias:
		if to_player.y < 0.0:
			wanted = back_frames
			marker = back_marker
		else:
			wanted = front_frames
			marker = front_marker
	_enemy.projectile_marker.position = marker
	if wanted == _current:
		return
	_current = wanted
	var sprite: AnimatedSprite2D = _enemy.animated_sprite_2d
	var animation_name: StringName = sprite.animation
	var frame: int = sprite.frame
	sprite.sprite_frames = wanted
	if wanted.has_animation(animation_name):
		sprite.animation = animation_name
		sprite.frame = frame
