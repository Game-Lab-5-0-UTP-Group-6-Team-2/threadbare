# Copia los sprites originales a la carpeta de Estación Echo 9 y hace que el juego use esas copias.
# No modifica ningún archivo fuera de la carpeta de tu juego (solo LEE los originales compartidos).
# Las rutas están escritas completas a propósito: así la herramienta de reorganizar las actualiza sola.
extends RefCounted

const THEME_PATH := "res://scenes/quests/story_quests/estation _echo_9/player_components/ui/estation _echo_9_theme.tres"
const SKIN_SCENE_PATH := "res://scenes/quests/story_quests/estation _echo_9/player_components/skin/echo9_skin.tscn"
const LOCAL_UI_DIR := "res://scenes/quests/story_quests/estation _echo_9/player_components/ui/originales/tiny-swords/UI/"
const LOCAL_FONTS_DIR := "res://scenes/quests/story_quests/estation _echo_9/player_components/ui/originales/fonts/"

## [origen compartido, destino dentro de tu carpeta]. El juego USA estas copias.
const COPIES: Array = [
	["res://assets/third_party/tiny-swords/UI/Banners/Banner_Vertical.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/ui/originales/tiny-swords/UI/Banners/Banner_Vertical.png"],
	["res://assets/third_party/tiny-swords/UI/Banners/Carved_3Slides.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/ui/originales/tiny-swords/UI/Banners/Carved_3Slides.png"],
	["res://assets/third_party/tiny-swords/UI/Buttons/Button_Blue_3Slides.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/ui/originales/tiny-swords/UI/Buttons/Button_Blue_3Slides.png"],
	["res://assets/third_party/tiny-swords/UI/Buttons/Button_Blue_3Slides_Pressed.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/ui/originales/tiny-swords/UI/Buttons/Button_Blue_3Slides_Pressed.png"],
	["res://assets/third_party/tiny-swords/UI/Buttons/Button_Disable_3Slides.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/ui/originales/tiny-swords/UI/Buttons/Button_Disable_3Slides.png"],
	["res://assets/third_party/tiny-swords/UI/Buttons/Button_Hover_3Slides.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/ui/originales/tiny-swords/UI/Buttons/Button_Hover_3Slides.png"],
	["res://assets/third_party/tiny-swords/UI/Ribbons/Ribbon_BlueLight_3Slides.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/ui/originales/tiny-swords/UI/Ribbons/Ribbon_BlueLight_3Slides.png"],
	["res://assets/third_party/tiny-swords/UI/Ribbons/Ribbon_Yellow_3Slides.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/ui/originales/tiny-swords/UI/Ribbons/Ribbon_Yellow_3Slides.png"],
	["res://assets/third_party/fonts/jersey/Jersey15-Regular.ttf", "res://scenes/quests/story_quests/estation _echo_9/player_components/ui/originales/fonts/Jersey15-Regular.ttf"],
	["res://assets/third_party/fonts/jersey/Jersey25-Regular.ttf", "res://scenes/quests/story_quests/estation _echo_9/player_components/ui/originales/fonts/Jersey25-Regular.ttf"],
	["res://assets/first_party/collectibles/world_memory.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/collectibles/world_memory.png"],
	["res://assets/first_party/collectibles/world_imagination.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/collectibles/world_imagination.png"],
	["res://assets/first_party/collectibles/world_spirit.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/collectibles/world_spirit.png"],
	["res://assets/first_party/collectibles/memory.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/collectibles/memory.png"],
	["res://assets/first_party/collectibles/imagination.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/collectibles/imagination.png"],
	["res://assets/first_party/collectibles/spirit.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/collectibles/spirit.png"],
]

## Solo de referencia (para dárselos a Gemini). El juego NO los usa.
const REFERENCES: Array = [
	["res://scenes/game_elements/props/checkpoint/components/Blue/Knitwitch_Idle.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/reference/originales/tejedora/Blue_Knitwitch_Idle.png"],
	["res://scenes/game_elements/props/checkpoint/components/Blue/Knitwitch_Appear.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/reference/originales/tejedora/Blue_Knitwitch_Appear.png"],
	["res://scenes/game_elements/props/checkpoint/components/Brown/Knitwitch_Idle.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/reference/originales/tejedora/Brown_Knitwitch_Idle.png"],
	["res://scenes/game_elements/props/checkpoint/components/Brown/Knitwitch_Appear.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/reference/originales/tejedora/Brown_Knitwitch_Appear.png"],
	["res://scenes/game_elements/props/checkpoint/components/Green/Knitwitch_Idle.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/reference/originales/tejedora/Green_Knitwitch_Idle.png"],
	["res://scenes/game_elements/props/checkpoint/components/Green/Knitwitch_Appear.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/reference/originales/tejedora/Green_Knitwitch_Appear.png"],
	["res://scenes/game_elements/props/checkpoint/components/Pink/Knitwitch_Idle.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/reference/originales/tejedora/Pink_Knitwitch_Idle.png"],
	["res://scenes/game_elements/props/checkpoint/components/Pink/Knitwitch_Appear.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/reference/originales/tejedora/Pink_Knitwitch_Appear.png"],
	["res://scenes/quests/story_quests/estation _echo_9/player_components/sin_usar/1_stealth/stealth_components/estation _echo_9_guard_enemy_idle.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/reference/originales/enemigos/guardia_sigilo_idle.png"],
	["res://scenes/quests/story_quests/estation _echo_9/3_containment_passages/containment_passages_components/estation _echo_9_guard_enemy_idle.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/reference/originales/enemigos/guardia_laberinto_idle.png"],
	["res://scenes/quests/story_quests/estation _echo_9/player_components/sin_usar/1_stealth/stealth_components/estation _echo_9_guard_enemy_walk.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/reference/originales/enemigos/guardia_sigilo_walk.png"],
	["res://scenes/quests/story_quests/estation _echo_9/3_containment_passages/containment_passages_components/estation _echo_9_guard_enemy_walk.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/reference/originales/enemigos/guardia_laberinto_walk.png"],
	["res://scenes/quests/story_quests/estation _echo_9/player_components/sin_usar/1_stealth/stealth_components/estation _echo_9_guard_enemy_alerted.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/reference/originales/enemigos/guardia_sigilo_alerted.png"],
	["res://scenes/quests/story_quests/estation _echo_9/3_containment_passages/containment_passages_components/estation _echo_9_guard_enemy_alerted.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/reference/originales/enemigos/guardia_laberinto_alerted.png"],
	["res://scenes/quests/story_quests/estation _echo_9/4_combat/estation _echo_9_combat_components/estation _echo_9_combat_throwing_enemy_idle.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/reference/originales/enemigos/lanzador_idle.png"],
	["res://scenes/quests/story_quests/estation _echo_9/4_combat/estation _echo_9_combat_components/estation _echo_9_combat_throwing_enemy_walk.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/reference/originales/enemigos/lanzador_walk.png"],
	["res://scenes/quests/story_quests/estation _echo_9/4_combat/estation _echo_9_combat_components/estation _echo_9_combat_throwing_enemy_attack.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/reference/originales/enemigos/lanzador_attack.png"],
	["res://scenes/quests/story_quests/estation _echo_9/4_combat/estation _echo_9_combat_components/estation _echo_9_combat_throwing_enemy_defeated.png", "res://scenes/quests/story_quests/estation _echo_9/player_components/reference/originales/enemigos/lanzador_defeated.png"],
]

## [propiedad del skin, imagen copiada, id]
const COLLECTIBLE_PROPERTIES: Array = [
	["collectible_memory_texture", "res://scenes/quests/story_quests/estation _echo_9/player_components/collectibles/world_memory.png", "wmem"],
	["collectible_imagination_texture", "res://scenes/quests/story_quests/estation _echo_9/player_components/collectibles/world_imagination.png", "wimg"],
	["collectible_spirit_texture", "res://scenes/quests/story_quests/estation _echo_9/player_components/collectibles/world_spirit.png", "wspi"],
]


## Ejecuta todo y devuelve un resumen con claves: copied, existing, missing, pointers, theme_lines, skin_ready.
static func run() -> Dictionary:
	var report := {"copied": [], "existing": [], "missing": [], "pointers": [], "theme_lines": 0, "skin_ready": false}
	for pair: Array in COPIES + REFERENCES:
		_copy_one(pair[0], pair[1], report)
	# Solo se conecta el juego a las copias si TODAS las que necesita quedaron bien.
	var needed_ok: bool = true
	for pair: Array in COPIES:
		if not FileAccess.file_exists(pair[1]) or is_lfs_pointer(pair[1]):
			needed_ok = false
	if needed_ok:
		report["theme_lines"] = rewire_theme()
		report["skin_ready"] = rewire_skin()
	return report


static func _copy_one(source: String, destination: String, report: Dictionary) -> void:
	if not FileAccess.file_exists(source):
		report["missing"].append(source)
		return
	if is_lfs_pointer(source):
		report["pointers"].append(source)
		return
	if FileAccess.file_exists(destination):
		if is_lfs_pointer(destination):
			DirAccess.remove_absolute(ProjectSettings.globalize_path(destination))
		else:
			report["existing"].append(destination)
			return
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(destination.get_base_dir()))
	var err := DirAccess.copy_absolute(ProjectSettings.globalize_path(source), ProjectSettings.globalize_path(destination))
	if err == OK:
		report["copied"].append(destination)
	else:
		report["missing"].append(source + " (error " + str(err) + ")")


## Un archivo de Git LFS que no se descargó es un texto corto que empieza así.
static func is_lfs_pointer(path: String) -> bool:
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return false
	# Se comparan bytes (no texto), porque un PNG real empieza con bytes que no son UTF-8.
	var prefix := "version https://git-lfs".to_ascii_buffer()
	if file.get_length() < prefix.size():
		return false
	return file.get_buffer(prefix.size()) == prefix


## Hace que el tema del cuadro de diálogo (tu copia) use las imágenes copiadas en tu carpeta.
static func rewire_theme() -> int:
	var text := FileAccess.get_file_as_string(THEME_PATH)
	if text.is_empty():
		return 0
	var line_rx := RegEx.create_from_string('^\\[ext_resource .*path="res://(assets/third_party/(?:tiny-swords/UI/[^"]+|fonts/jersey/[^"]+))".*$')
	var uid_rx := RegEx.create_from_string(' uid="[^"]*"')
	var changed := 0
	var lines := text.split("\n")
	for i in lines.size():
		var found := line_rx.search(lines[i])
		if found == null:
			continue
		var original: String = found.get_string(1)
		var local: String
		if original.begins_with("assets/third_party/tiny-swords/UI/"):
			local = LOCAL_UI_DIR + original.trim_prefix("assets/third_party/tiny-swords/UI/")
		else:
			local = LOCAL_FONTS_DIR + original.get_file()
		var line: String = lines[i].replace("res://" + original, local)
		line = uid_rx.sub(line, "", true)
		lines[i] = line
		changed += 1
	if changed > 0:
		var out := FileAccess.open(THEME_PATH, FileAccess.WRITE)
		out.store_string("\n".join(lines))
		out.close()
	return changed


## Conecta los coleccionables de tu juego a las imágenes copiadas (por tipo).
static func rewire_skin() -> bool:
	var text := FileAccess.get_file_as_string(SKIN_SCENE_PATH)
	if text.is_empty():
		return false
	if text.contains("collectible_memory_texture"):
		return true
	var steps_rx := RegEx.create_from_string("load_steps=(\\d+)")
	var steps := steps_rx.search(text)
	if steps != null:
		text = text.replace(steps.get_string(), "load_steps=" + str(int(steps.get_string(1)) + COLLECTIBLE_PROPERTIES.size()))
	var insert_at: int = text.rfind("[ext_resource")
	insert_at = text.find("\n", insert_at) + 1
	var ext_lines := ""
	var property_lines := ""
	for entry: Array in COLLECTIBLE_PROPERTIES:
		ext_lines += '[ext_resource type="Texture2D" path="%s" id="9_%s"]\n' % [entry[1], entry[2]]
		property_lines += '%s = ExtResource("9_%s")\n' % [entry[0], entry[2]]
	text = text.substr(0, insert_at) + ext_lines + text.substr(insert_at)
	text = text.rstrip("\n") + "\n" + property_lines
	var out := FileAccess.open(SKIN_SCENE_PATH, FileAccess.WRITE)
	out.store_string(text)
	out.close()
	return true
