extends Node2D

@onready var picture: Sprite2D = $Picture
@onready var applause: AudioStreamPlayer = $Applause

func _play_applause():
	applause.play()
	applause.volume_db = 0.0
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(applause, "volume_db", -40.0, 4.0)
	await tween.finished
	applause.stop()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if picture.get_rect().has_point(picture.get_local_mouse_position()):
			_play_applause()
