extends Node2D

const LEVEL_SIZE: Vector2 = Vector2(1673,324)


func _unhandled_input(event):
	if Input.is_action_just_pressed("esc"):
		GameManager.load_main()

# Called when the node enters the scene tree for the first time.
func _ready():
	SignalHub.on_player_left_arena.connect(handle_player_left_arena)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func handle_player_left_arena(player: Player) -> void:
	await get_tree().create_timer(0.8).timeout 
	if player.global_position.x < 0:
		player.rotation_degrees = 0
		player.global_position.y = clamp(player.global_position.y,10,LEVEL_SIZE.y-10)
	if player.global_position.x > LEVEL_SIZE.x:
		player.rotation_degrees = -180
		player.global_position.y = clamp(player.global_position.y,10,LEVEL_SIZE.y-10)
	if player.global_position.y < 0:
		player.rotation_degrees = 90
