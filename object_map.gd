extends GridMap

var Chairs
var Printer
var Directions = {"Left": Vector3i(1,0,0),"Right": Vector3i(-1,0,0),"Up": Vector3i(0,0,1),"Down": Vector3i(0,0,-1)}
var Tiles
func _ready(): 
	Tiles = get_parent().get_child(0)
	Printer = get_used_cells_by_item(0)

func _process(_delta):
	if Input.is_action_just_pressed("up"):
		MovePrinter(Printer[0], "Up")
	elif Input.is_action_just_pressed("down"):
		MovePrinter(Printer[0], "Down")
	elif  Input.is_action_just_pressed("left"):
		MovePrinter(Printer[0], "Left")
	elif Input.is_action_just_pressed("right"):
		MovePrinter(Printer[0], "Right")


func MovePrinter(Cell,Direction):
	var MoveTo = Cell + Directions[Direction]
	if get_cell_item(MoveTo) == -1:
		set_cell_item(MoveTo,get_cell_item(Cell),get_cell_item_orientation(Cell))
		set_cell_item(Cell, -1)
	elif  get_cell_item(MoveTo) == 1:
		MoveChair(MoveTo,Direction)
	Printer = get_used_cells_by_item(0)
	if Printer == Tiles.get_used_cells_by_item(1):
		get_parent().FinishPuzzle()

func MoveChair(Cell,Direction):
	var MoveTo = Cell + Directions[Direction]
	if get_cell_item(MoveTo) == -1:
		set_cell_item(MoveTo,get_cell_item(Cell),get_cell_item_orientation(Cell))
		set_cell_item(Cell, -1)
	Chairs = get_used_cells_by_item(0)
