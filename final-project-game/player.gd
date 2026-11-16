extends Sprite2D

@onready var tilemap = $"../TileMapLayer"

func _process(_delta):
	var old_position = position;
	if Input.is_action_just_pressed("ui_up"):
		position.y -= 32;
	if Input.is_action_just_pressed("ui_down"):
		position.y += 32;
	if Input.is_action_just_pressed("ui_left"):
		position.x -= 32;
	if Input.is_action_just_pressed("ui_right"):
		position.x += 32;
	if is_wall():
		position = old_position;

func is_wall():
	var cell = tilemap.local_to_map(position);
	var tile = tilemap.get_cell_tile_data(cell);
	return tile.get_custom_data("is_wall");
