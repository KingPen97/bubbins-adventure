extends Node2D

@onready var audio = $AudioStreamPlayer2D

func _enter_tree() -> void:
	request_ready()
	
func _ready() -> void:
	audio.play()
