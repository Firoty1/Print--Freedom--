extends Node

var Scenes = { "Elevator": "res://elevator.tscn", "1": "res://level_template.tscn", "2": "res://level_template.tscn"}

func ChangeScene(Scene):
	get_tree().change_scene_to_file(Scenes[Scene])
