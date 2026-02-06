extends Area2D

var health: int = 10


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _on_area_entered(area):
	if area is Bullet: 
		area.die()
		health -= area.damage
		if health <= 0:
			queue_free()
