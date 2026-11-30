# Apariencia e idioma propios de Estación Echo 9.
#
# Cada escena de este juego lleva un nodo Echo9Skin (echo9_skin.tscn). Solo mientras estás en
# Estación Echo 9 cambia: la tejedora, los guardias, los coleccionables, el cuadro de diálogo y el idioma.
# No modifica ningún archivo compartido ni las mecánicas: lo que no configures se queda igual.
extends Node

const BALLOON_SETTING := "dialogue_manager/runtime/balloon_path"
const SKIN_GROUP := &"echo9_skin"
const I18N := preload("res://scenes/quests/story_quests/estation _echo_9/player_components/i18n/echo9_i18n.gd")

static var _original_balloon_path: String = ""
static var _original_saved: bool = false
static var _language: String = ""
static var _original_locale: String = ""
static var _locale_saved: bool = false
static var _translations: Array[Translation] = []

## Cuadros de la tejedora. Debe tener las animaciones "idle" y "appear" (esta última sin loop).
## Si se deja vacío, se queda la tejedora original.
@export var checkpoint_frames: SpriteFrames

## Cuadros de los monstruos que patrullan dando vueltas (rutas "RunningInCircles").
## Necesita las animaciones "idle", "walk" y "alerted". Vacío = se queda el guardia original.
@export var guard_circle_frames: SpriteFrames

## Cuadros de los guardias de tramos largos (rutas "GoingBackAndForth" y "PatrolPath").
## Necesita las animaciones "idle", "walk" y "alerted". Vacío = se queda el guardia original.
@export var guard_long_frames: SpriteFrames

## Cuadros de los enemigos que lanzan proyectiles (los de las mil caras en el combate).
## Necesita las animaciones "idle", "walk", "attack", "attack anticipation" y "defeated".
## Vacío = se queda el enemigo original.
@export var thrower_frames: SpriteFrames

## Imagen de cada tipo de coleccionable en el mapa. Vacío = se queda la original.
@export var collectible_memory_texture: Texture2D
@export var collectible_imagination_texture: Texture2D
@export var collectible_spirit_texture: Texture2D

## Imagen para cualquier tipo de coleccionable que no tenga una propia arriba.
@export var collectible_texture: Texture2D

## Escala extra para la imagen del coleccionable (1 = sin cambio).
@export var collectible_scale: float = 1.0

## Cuadro de diálogo propio. Déjalo vacío para usar el cuadro original.
@export_file("*.tscn") var balloon_scene: String = "res://scenes/quests/story_quests/estation _echo_9/player_components/ui/estation _echo_9_balloon.tscn"


## Elige el idioma de todo el juego: "es" (español) o "en" (inglés).
static func set_language(code: String) -> void:
	_language = code
	_apply_language()


static func get_language() -> String:
	return _language


static func _apply_language() -> void:
	_remove_translations()
	if _language.is_empty():
		return
	if not _locale_saved:
		_original_locale = TranslationServer.get_locale()
		_locale_saved = true
	for translation in I18N.build_translations():
		TranslationServer.add_translation(translation)
		_translations.append(translation)
	TranslationServer.set_locale(_language)


static func _remove_translations() -> void:
	for translation in _translations:
		TranslationServer.remove_translation(translation)
	_translations.clear()


static func _restore_language() -> void:
	_remove_translations()
	if _locale_saved:
		TranslationServer.set_locale(_original_locale)
		_locale_saved = false


func _enter_tree() -> void:
	add_to_group(SKIN_GROUP)
	if not _language.is_empty() and _translations.is_empty():
		_apply_language()
	if balloon_scene.is_empty() or not ResourceLoader.exists(balloon_scene):
		return
	if not _original_saved:
		_original_balloon_path = str(ProjectSettings.get_setting(BALLOON_SETTING, ""))
		_original_saved = true
	ProjectSettings.set_setting(BALLOON_SETTING, balloon_scene)


func _exit_tree() -> void:
	# Si otra escena de Echo 9 ya está activa, todo se queda como está.
	var tree := get_tree()
	if tree != null:
		for other in tree.get_nodes_in_group(SKIN_GROUP):
			if other != self and other.is_inside_tree():
				return
	if _original_saved:
		ProjectSettings.set_setting(BALLOON_SETTING, _original_balloon_path)
		_original_saved = false
	_restore_language()


func _ready() -> void:
	if Engine.is_editor_hint():
		return
	# Esperamos un frame para que el resto de la escena ya esté lista.
	await get_tree().process_frame
	var scene_root: Node = owner if owner != null else get_parent()
	if scene_root != null:
		_apply(scene_root)


func _apply(node: Node) -> void:
	if node is Checkpoint and checkpoint_frames != null:
		if checkpoint_frames.has_animation(&"idle") and checkpoint_frames.has_animation(&"appear"):
			node.sprite_frames = checkpoint_frames
		else:
			push_warning("Echo9Skin: checkpoint_frames necesita las animaciones 'idle' y 'appear'.")
	elif node is Guard:
		var frames: SpriteFrames = _frames_for_guard(node)
		if frames != null:
			node.sprite_frames = frames
	elif node is ThrowingEnemy and thrower_frames != null:
		if _has_animations(thrower_frames, [&"idle", &"walk", &"attack", &"attack anticipation", &"defeated"]):
			node.sprite_frames = thrower_frames
		else:
			push_warning("Echo9Skin: thrower_frames necesita idle, walk, attack, attack anticipation y defeated.")
	elif node is CollectibleItem:
		var texture: Texture2D = _texture_for_collectible(node)
		var sprite: Sprite2D = node.get_node_or_null("Sprite2D")
		if texture != null and sprite != null:
			sprite.texture = texture
			if collectible_scale != 1.0:
				sprite.scale = sprite.scale * collectible_scale
	for child in node.get_children():
		_apply(child)


## Decide qué monstruo corresponde según el nombre del guardia o de su ruta de patrulla.
func _frames_for_guard(guard: Guard) -> SpriteFrames:
	var key: String = String(guard.name)
	if guard.patrol_path != null:
		key += " " + String(guard.patrol_path.name)
	var wanted: SpriteFrames = guard_long_frames
	if key.contains("Circles") or key.contains("Running"):
		wanted = guard_circle_frames
	if wanted == null:
		return null
	for animation_name in [&"idle", &"walk", &"alerted"]:
		if not wanted.has_animation(animation_name):
			push_warning("Echo9Skin: a los cuadros del guardia les falta la animación '%s'." % animation_name)
			return null
	return wanted


## Elige la imagen del coleccionable según su tipo (memoria, imaginación o espíritu).
func _texture_for_collectible(collectible: CollectibleItem) -> Texture2D:
	if collectible.item != null:
		var specific: Texture2D = null
		match collectible.item.type:
			InventoryItem.ItemType.MEMORY:
				specific = collectible_memory_texture
			InventoryItem.ItemType.IMAGINATION:
				specific = collectible_imagination_texture
			InventoryItem.ItemType.SPIRIT:
				specific = collectible_spirit_texture
		if specific != null:
			return specific
	return collectible_texture


func _has_animations(frames: SpriteFrames, names: Array) -> bool:
	for animation_name in names:
		if not frames.has_animation(animation_name):
			return false
	return true
