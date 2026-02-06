extends Node2D

class_name Bullet

@export var damage: int = 1

const SPEED: float = 400
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	global_position += transform.x * SPEED * delta
	pass


func die()-> void:
	queue_free()
	#//create explosion
