extends Sprite2D

@onready var tilemap= $"../TileMapLayer"
@onready var coins_label = $"../HUD/TopBar/HBoxCont/CoinsLabel"
@onready var time_label = $"../HUD/TopBar/HBoxCont/TimeLabel"
@onready var timer = $LevelTimer
@onready var max_timer =  timer.wait_time;
@onready var spikes_layer = $"../SpikesLayer"

@export var coin_penalty: float= 0.5; #Penalty per coin picked up
@export var coins_needed = 3; #Coins Required to open up the exit

var coins = 0;

func _process(_delta):
	var coins_left = max(0, coins_needed-coins);
	time_label.text = "Time: " + str(int(ceil(timer.time_left)))
	coins_label.text = "Coins: " + str(coins) + "(" + str(coins_left) + " more coins to open exit) " + " Cost: -" + str(coins*coin_penalty);

	var old_position = position;

	# Movement
	if Input.is_action_just_pressed("ui_up"):
		position.y -= 16;
	if Input.is_action_just_pressed("ui_down"):
		position.y += 16;
	if Input.is_action_just_pressed("ui_left"):
		position.x -= 16;
	if Input.is_action_just_pressed("ui_right"):
		position.x += 16;
	
	if is_wall():
		position = old_position;
	
	if is_trap():
		get_tree().reload_current_scene();
		
	if position != old_position:
		change_time(-coins * coin_penalty);
		
	check_exit();
	
	if timer.is_stopped():
		get_tree().reload_current_scene();

func is_wall():
	var cell = tilemap.local_to_map(position);
	var tile = tilemap.get_cell_tile_data(cell);
	return tile.get_custom_data("is_wall");

func is_exit():
	var cell = tilemap.local_to_map(position);
	var tile = tilemap.get_cell_tile_data(cell);
	if tile:
		return tile.get_custom_data("is_exit");
	return false;

func is_trap():
	if !spikes_layer.visible:
		return false;
	var cell = spikes_layer.local_to_map(position);
	var tile = spikes_layer.get_cell_tile_data(cell);
	if tile:
		return tile.get_custom_data("is_trap");
	return false;

func change_time(seconds):
	if seconds == 0:
		return;
	var new_time = timer.time_left + seconds;
	if new_time <= 0:
		get_tree().reload_current_scene();
	else:
		timer.start(min(new_time, max_timer));

func check_exit():
	if is_exit() and coins >= coins_needed:
		get_tree().change_scene_to_file("res://level_2.tscn");

func _on_restart_button_pressed():
	get_tree().reload_current_scene()

func _on_spike_timer_timeout():
	spikes_layer.visible = !spikes_layer.visible
