extends Node2D

const BULLET = preload("uid://cov5ue37k4mdw")

# Called when the node enters the scene tree for the first time.
func _ready():
	SignalHub.on_create_bullet.connect(handle_on_create_bullet)

func handle_on_create_bullet(pos, dir)-> void:
	var newBullet: Node2D = BULLET.instantiate()
	newBullet.global_position = pos
	newBullet.rotate(dir.angle())
	add_child(newBullet)
