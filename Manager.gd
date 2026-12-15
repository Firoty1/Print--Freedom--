extends Node

var Scenes = {"MainMenu":"res://Levels/level_template.tscn", "Elevator": "res://elevator.tscn", "1": "res://Levels/Level1.tscn", "2": "res://Levels/Level2.tscn","3":"res://Levels/Level3.tscn",
"4":"res://Levels/Level4.tscn","5":"res://Levels/Level5.tscn","6":"res://Levels/Level6.tscn","7":"res://Levels/Level7.tscn","8":"res://Levels/Level8.tscn","9":"res://Levels/Level9.tscn",
 "10": "res://Levels/Level10.tscn","11":"res://Levels/Level11.tscn","12":"res://Levels/Level12.tscn","13":"res://Levels/Level13(CEOffice).tscn", "End":"res://tempend.tscn"}

func ChangeScene(Scene):
	get_tree().change_scene_to_file(Scenes[Scene])
