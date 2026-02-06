extends Node2D

const CAM_SPEED: float = 50.0

@onready var camera_2d = $Camera2D



func _unhandled_input(event):
	if Input.is_action_just_pressed("action"):
		GameManager.load_level()

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	camera_2d.position.x += CAM_SPEED * delta


func _on_play_button_pressed():
	GameManager.load_level()


func _on_exit_button_pressed():
	get_tree().quit()
