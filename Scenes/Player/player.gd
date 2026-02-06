extends CharacterBody2D

class_name Player

@onready var shoot_timer = $ShootTimer
@onready var shoot_marker = $ShootMarker
@onready var smoke_marker = $SmokeMarker
@onready var animated_sprite_2d = $AnimatedSprite2D

const SPEED: float = 130
const ROT_SPEED: float = 2.5
var _dead: bool = false
var _paused: bool = true

	
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.



func shoot()-> void:
	if shoot_timer.time_left > 0: return 
	SignalHub.emit_on_create_bullet(shoot_marker.global_position, transform.x)
	shoot_timer.start()
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	if _dead: return
	get_input()
	velocity = transform.x * SPEED
	move_and_slide()

	
	

func get_input() -> void:
	if _paused: return
	if Input.is_action_pressed('up') or Input.is_action_pressed('left'):
		if animated_sprite_2d.animation != 'left': animated_sprite_2d.play("left")
		rotate(deg_to_rad(ROT_SPEED* -1))
	elif Input.is_action_pressed('down') or Input.is_action_pressed('right'):
		if animated_sprite_2d.animation != 'right': animated_sprite_2d.play("right")
		rotate(deg_to_rad(ROT_SPEED))
	else:
		if animated_sprite_2d.animation != 'default': animated_sprite_2d.play("default")
	if Input.is_action_pressed("action"):
		shoot()

func _on_shoot_timer_timeout():
	if(Input.is_action_pressed("action")):
		shoot()


func die() -> void:
	_dead = true
	hide()
#
#func _on_area_2d_area_entered(area):
	#_paused = false


func _on_visible_on_screen_notifier_2d_screen_exited():
	_paused = true
	SignalHub.on_player_left_arena.emit(self)


func _on_visible_on_screen_notifier_2d_screen_entered():
	_paused = false
