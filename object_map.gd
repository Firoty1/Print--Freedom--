extends GridMap

var Chairs

func _ready(): 
	Chairs = get_used_cells_by_item(0)

func _physics_process(delta):
	if Input.is_action_just_pressed("up"):
		MoveCell(Chairs[0], "Up")
	elif Input.is_action_just_pressed("down"):
		MoveCell(Chairs[0], "Down")
	elif  Input.is_action_just_pressed("left"):
		MoveCell(Chairs[0], "Left")
	elif Input.is_action_just_pressed("right"):
		MoveCell(Chairs[0], "Right")

func MoveLeft(Cell):
	var NewCell = Cell + Vector3i(1, 0, 0)
	set_cell_item(NewCell,get_cell_item(Cell),get_cell_item_orientation(Cell))
	set_cell_item(Cell, -1)

func MoveRight(Cell):
	var NewCell = Cell + Vector3i(-1, 0, 0)
	set_cell_item(NewCell,get_cell_item(Cell),get_cell_item_orientation(Cell))
	set_cell_item(Cell, -1)


func MoveUp(Cell):
	var NewCell = Cell + Vector3i(0, 0, 1)
	set_cell_item(NewCell,get_cell_item(Cell),get_cell_item_orientation(Cell))
	set_cell_item(Cell, -1)


func MoveDown(Cell):
	var NewCell = Cell + Vector3i(0, 0, -1)
	set_cell_item(NewCell,get_cell_item(Cell),get_cell_item_orientation(Cell))
	set_cell_item(Cell, -1)

func MoveCell(Cell,Direction):
	if Direction == "Left":
		MoveLeft(Cell)
	elif Direction == "Right":
		MoveRight(Cell)
	elif Direction == "Up":
		MoveUp(Cell)
	else:
		MoveDown(Cell)
	Chairs = get_used_cells_by_item(0)
