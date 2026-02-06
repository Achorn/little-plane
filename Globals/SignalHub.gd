extends Node

signal on_create_bullet(pos:Vector2, dir: Vector2)
signal on_player_left_arena(player: CharacterBody2D)

func emit_on_create_bullet(pos: Vector2, dir: Vector2) -> void:
	on_create_bullet.emit(pos,dir)

func emit_on_player_left_arena(player: Player)-> void:
	on_player_left_arena.emit(player)
