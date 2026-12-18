# Efecto de noche con oscurecimiento progresivo (versión editable del canvas_modulate.gd del puzzle).
# Empieza con el tono de noche y, con el tiempo, se va oscureciendo hasta el color final.
extends CanvasModulate

## Tiempo total (segundos) de la transición. Es la misma propiedad del script anterior.
@export var tiempo_total: float = 120.0
## Color con el que empieza (la noche). Pon blanco para volver a empezar de día.
@export var night_start_color: Color = Color(0.4818, 0.4818, 0.4818, 1)
## Color con el que termina.
@export var color_final: Color = Color("242424")

var tiempo_transcurrido: float = 0.0


func _ready() -> void:
	color = night_start_color


func _process(delta: float) -> void:
	if Engine.is_editor_hint():
		return
	tiempo_transcurrido += delta
	var progreso: float = clampf(tiempo_transcurrido / maxf(tiempo_total, 0.001), 0.0, 1.0)
	color = night_start_color.lerp(color_final, progreso)
	if progreso >= 1.0:
		set_process(false)
