extends Node2D

@export var is_target: bool = false

@onready var picture: Sprite2D = $Picture
@onready var audio_player: AudioStreamPlayer = $AudioPlayer

var playing: bool = false

func _config_sound() -> void:
	if is_target:
		audio_player.stream = preload("res://applause.mp3")
	else:
		audio_player.stream = preload("res://error.mp3")

func _play_sound() -> void:
	if playing:
		return
	_config_sound()
	audio_player.volume_db = 0.0
	audio_player.play()
	playing = true
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(audio_player, "volume_db", -40.0, 4.0)
	await tween.finished
	audio_player.stop()
	playing = false

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if picture.get_rect().has_point(picture.get_local_mouse_position()):
			_play_sound()
