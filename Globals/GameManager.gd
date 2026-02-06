extends Node

const MAIN = preload("uid://2uffxlfhfb6e")
const LEVEL = preload("uid://byymj48nychqc")



func load_main() -> void:
	get_tree().change_scene_to_packed(MAIN)



func load_level() -> void:
	get_tree().change_scene_to_packed(LEVEL)
