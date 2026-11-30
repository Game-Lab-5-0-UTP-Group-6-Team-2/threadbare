# Pantalla de idioma y créditos de Estación Echo 9. Se muestra antes de la introducción.
extends Control

const SKIN := preload("res://scenes/quests/story_quests/estation _echo_9/player_components/skin/echo9_skin.gd")
const I18N := preload("res://scenes/quests/story_quests/estation _echo_9/player_components/i18n/echo9_i18n.gd")
const GAME_THEME := preload("res://scenes/quests/story_quests/estation _echo_9/player_components/ui/estation _echo_9_theme.tres")
const NEXT_SCENE := "res://scenes/quests/story_quests/estation _echo_9/1_intro/estation _echo_9_intro.tscn"

var _content: VBoxContainer
var _leaving: bool = false


func _ready() -> void:
	theme = GAME_THEME
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	var background := ColorRect.new()
	background.color = Color(0.03, 0.06, 0.10)
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(center)

	_content = VBoxContainer.new()
	_content.custom_minimum_size = Vector2(760, 0)
	_content.add_theme_constant_override("separation", 16)
	center.add_child(_content)

	_show_language_page()


func _clear() -> void:
	for child in _content.get_children():
		_content.remove_child(child)
		child.queue_free()


func _make_label(text: String, size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.add_theme_font_size_override("font_size", size)
	label.add_theme_color_override("font_color", color)
	return label


func _make_button(text: String, callback: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(320, 64)
	button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	button.pressed.connect(callback)
	return button


func _show_language_page() -> void:
	_clear()
	_content.add_child(_make_label("ESTACIÓN ECHO 9  /  ECHO 9 STATION", 52, Color(0.93, 0.90, 0.78)))
	_content.add_child(_make_label("Elige tu idioma  /  Choose your language", 30, Color(0.75, 0.85, 0.95)))
	var spacer := Control.new()
	spacer.custom_minimum_size = Vector2(0, 20)
	_content.add_child(spacer)
	var spanish := _make_button("Español", _choose_language.bind("es"))
	var english := _make_button("English", _choose_language.bind("en"))
	_content.add_child(spanish)
	_content.add_child(english)
	spanish.grab_focus()


func _choose_language(code: String) -> void:
	SKIN.set_language(code)
	_show_credits_page(code)


func _show_credits_page(code: String) -> void:
	_clear()
	var texts: Dictionary = I18N.MENU[code]
	_content.add_child(_make_label(texts["title"], 52, Color(0.93, 0.90, 0.78)))
	_content.add_child(_make_label(texts["credits_title"], 32, Color(0.75, 0.85, 0.95)))
	for line: String in texts["credits"]:
		if line.is_empty():
			var gap := Control.new()
			gap.custom_minimum_size = Vector2(0, 10)
			_content.add_child(gap)
		else:
			_content.add_child(_make_label(line, 24, Color(0.90, 0.90, 0.92)))
	var gap_before_button := Control.new()
	gap_before_button.custom_minimum_size = Vector2(0, 16)
	_content.add_child(gap_before_button)
	var next := _make_button(texts["continue"], _go_to_intro)
	_content.add_child(next)
	next.grab_focus()


func _go_to_intro() -> void:
	if _leaving:
		return
	_leaving = true
	SceneSwitcher.change_to_file_with_transition(
		NEXT_SCENE, ^"", Transition.Effect.FADE, Transition.Effect.FADE
	)
