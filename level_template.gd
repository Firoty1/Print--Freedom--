extends Node3D


@export var Level: String
var FilePath = "res://Hints.json"
var Hints

func _ready():
	Hints = getHints(FilePath)

func _process(_delta):
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene()

func FinishPuzzle():
		$CanvasLayer/Panel/Label.text = "Level " + Level + " completed!"
		$CanvasLayer/Panel.visible = true

func _on_hint_button_pressed():
	$CanvasLayer/HintText.text = Hints[Level]

func getHints(path):
	if not FileAccess.file_exists(path):
		print("Error: Dialogue file not found at " + path)
		return null
	
	var file = FileAccess.open(path, FileAccess.READ)
	if not file:
		print("Error: Could not open file.")
		return null
		
	var json_string = file.get_as_text()
	file.close() # Always close the file handle
	
	var data = JSON.parse_string(json_string)
	
	if data == null:
		print("Error: Failed to parse JSON. Check for formatting errors.")
		return null
		
	return data


func _on_elevator_pressed():
	Manager.ChangeScene("Elevator")


func _on_next_level_pressed():
	if Level == "CEOffice":
		Manager.ChangeScene("End")
	else:
		Manager.ChangeScene(str(int(Level) + 1))


func _on_main_menu_pressed():
	pass # Replace with function body.
