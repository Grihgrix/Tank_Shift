extends Control

@onready var difficulty_selected:String
@onready var end_game_message_label = $End_Game_Message_Label
@onready var mode_selected_label = $VBoxContainer/Mode_selected_Label
@onready var easy_button = $VBoxContainer/Difficulty_Container/Easy_Button
@onready var medium_button = $VBoxContainer/Difficulty_Container/Medium_Button
@onready var hard_button = $VBoxContainer/Difficulty_Container/Hard_Button
@onready var title_rich_text_label = $Title_RichTextLabel




# Called when the node enters the scene tree for the first time.
func _ready():
	# Show the mouse (hidden during game)
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

	# Displays the end game message if populated
	end_game_message_label.text = Global.End_Game_Message

	# Aggro focus on button
	medium_button.grab_focus()
	_on_medium_button_pressed()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	mode_selected_label.text = "[font_size=25]Current difficulty selected: [b][color=green]" + difficulty_selected


func _on_launch_button_pressed():
	get_tree().change_scene_to_file("res://Game scenes/Main_game_scene.tscn")


func _on_easy_button_pressed():
	easy_button.self_modulate = Color.WHITE
	medium_button.self_modulate = Color(1, 1, 1, 0.5)
	hard_button.self_modulate = Color(1, 1, 1, 0.5)
	difficulty_selected = "Easy"
	Global.npc_starting_hp = 1
	Global.player_starting_hp = 3
	Global.terrain_dim_additionned = 40
	var map_shape_factor = randi_range(2,5)
	_set_terrain_dimensions(map_shape_factor)


func _on_medium_button_pressed():
	medium_button.self_modulate = Color.WHITE
	easy_button.self_modulate = Color(1, 1, 1, 0.5)
	hard_button.self_modulate = Color(1, 1, 1, 0.5)
	difficulty_selected = "Medium"
	Global.npc_starting_hp = 3
	Global.player_starting_hp = 3
	Global.terrain_dim_additionned = 30
	var map_shape_factor = randi_range(2,4)
	_set_terrain_dimensions(map_shape_factor)



func _on_hard_button_pressed():
	hard_button.self_modulate = Color.WHITE
	medium_button.self_modulate = Color(1, 1, 1, 0.5)
	easy_button.self_modulate = Color(1, 1, 1,	 0.5)
	difficulty_selected = "Hard"
	Global.npc_starting_hp = 3
	Global.player_starting_hp = 1
	Global.terrain_dim_additionned = 20
	var map_shape_factor = randi_range(2,3)
	_set_terrain_dimensions(map_shape_factor)


func _set_terrain_dimensions(map_shape_factor:int):
	# Update terrain dimensions
	var map_x = round(Global.terrain_dim_additionned / map_shape_factor)
	var map_y = Global.terrain_dim_additionned - map_x
	print(str(map_shape_factor) + " - X = " + str(map_x) + " - Y = " + str(map_y))
	Global.terrain_dimension = Vector2i(map_x, map_y)

	# Terrain limits resize :
	Global.board_total_length = Vector2(
		Global.terrain_dimension.x * (Global.terrain_tile_size + Global.space_between_tiles)
		, Global.terrain_dimension.y * (Global.terrain_tile_size + Global.space_between_tiles)
		)


	# Update character spawn locations :
	Global.characters_spawn_locations[2]["x"] = (Global.terrain_dimension.x - 1) * (Global.terrain_tile_size + Global.space_between_tiles)
	Global.characters_spawn_locations[3]["x"] = (Global.terrain_dimension.x - 1) * (Global.terrain_tile_size + Global.space_between_tiles)
	Global.characters_spawn_locations[3]["z"] = - (Global.terrain_dimension.y - 1) * (Global.terrain_tile_size + Global.space_between_tiles)
	Global.characters_spawn_locations[4]["z"] = - (Global.terrain_dimension.y - 1) * (Global.terrain_tile_size + Global.space_between_tiles)
	Global.characters_spawn_locations[6]["x"] = (Global.terrain_dimension.x - 1) * (Global.terrain_tile_size + Global.space_between_tiles)
	Global.characters_spawn_locations[7]["x"] = (Global.terrain_dimension.x - 1) * (Global.terrain_tile_size + Global.space_between_tiles)
	Global.characters_spawn_locations[7]["z"] = - (Global.terrain_dimension.y - 1) * (Global.terrain_tile_size + Global.space_between_tiles)
	Global.characters_spawn_locations[8]["z"] = - (Global.terrain_dimension.y - 1) * (Global.terrain_tile_size + Global.space_between_tiles)

	# Update corner tiles ID
	Global.corner_tile_id_1 = (0 * 10000) + 0
	Global.corner_tile_id_2 = (0 * 10000) + Global.terrain_dimension.y - 1
	Global.corner_tile_id_3 = ((Global.terrain_dimension.x - 1) * 10000) + 0
	Global.corner_tile_id_4 = ((Global.terrain_dimension.x - 1) * 10000) + Global.terrain_dimension.y - 1


func _on_fullscreen_button_pressed() -> void:
	var current_mode := DisplayServer.window_get_mode()
	if current_mode == DisplayServer.WINDOW_MODE_FULLSCREEN or current_mode == DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
