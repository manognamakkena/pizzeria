extends TextureRect

enum ToolMode{SAUCE, TOPPING}

@export var current_tool: ToolMode=ToolMode.SAUCE

#sauce texture
@export var sauce_color: Color = Color(0.588, 0.079, 0.026, 1.0)
@export var sauce_width: float = 30
@export var stroke_distance: float = 6.0

#topping
@export var topping_texture: Texture2D
var current_topping_name: String = ""
@export var topping_drag_spacing: float = 80.0
@export var random_rotation: bool = true

@onready var sauce_layer: Node2D=$SauceLayer
@onready var toppings_layer: Node2D=$ToppingsLayer

var active_stroke: Line2D = null
var last_topping_pos: Vector2 = Vector2.ZERO

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			_start_action(get_local_mouse_position())
		else:
			active_stroke=null
	elif event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		_continue_action(get_local_mouse_position())
		
func _start_action(local_pos: Vector2) -> void:
	if current_tool==ToolMode.SAUCE:
		active_stroke = Line2D.new()
		active_stroke.default_color = sauce_color
		active_stroke.set_meta("topping_name", "sauce")
		active_stroke.width = sauce_width
		active_stroke.begin_cap_mode = Line2D.LINE_CAP_ROUND
		active_stroke.end_cap_mode = Line2D.LINE_CAP_ROUND
		active_stroke.joint_mode = Line2D.LINE_JOINT_ROUND
		active_stroke.antialiased = true
		sauce_layer.add_child(active_stroke)
		active_stroke.add_point(local_pos)
	
	elif  current_tool==ToolMode.TOPPING:
		_spawn_topping(local_pos)
		last_topping_pos = local_pos

func _continue_action(local_pos: Vector2) -> void:
	if current_tool == ToolMode.SAUCE and active_stroke!=null:
		var last_point:= active_stroke.get_point_position(active_stroke.get_point_count()-1)
		if last_point.distance_to(local_pos) >= stroke_distance:
			active_stroke.add_point(local_pos)
	elif current_tool==ToolMode.TOPPING:
		if last_topping_pos.distance_to(local_pos) >= topping_drag_spacing:
			_spawn_topping(local_pos)
			last_topping_pos = local_pos
			
func _spawn_topping(local_pos: Vector2) -> void:
	if topping_texture == null:
		return
	
	var topping: =Sprite2D.new()
	topping.texture = topping_texture
	topping.position = local_pos
	topping.set_meta("topping_name", current_topping_name)
	if random_rotation:
		topping.rotation = randf() * TAU
	toppings_layer.add_child(topping)
	
func select_sauce(new_color: Color=sauce_color) -> bool:
	current_tool = ToolMode.SAUCE
	sauce_color = new_color
	return true

func select_topping(new_texture: Texture2D, topping_name: String = "") -> bool:
	if new_texture == null:
		return false
	current_tool = ToolMode.TOPPING
	topping_texture = new_texture
	current_topping_name = topping_name
	return true

func get_placed_toppings() -> Array:
	var placed: Array = []

	for stroke in sauce_layer.get_children():
		if stroke is Line2D and stroke.get_point_count() > 0:
			if "sauce" not in placed:
				placed.append("sauce")

	for topping in toppings_layer.get_children():
		if topping is Sprite2D and topping.has_meta("topping_name"):
			var topping_name: String = topping.get_meta("topping_name")
			if not topping_name.is_empty() and topping_name not in placed:
				placed.append(topping_name)

	return placed

func reset_pizza() -> void:
	active_stroke = null
	last_topping_pos = Vector2.ZERO
	current_topping_name = ""
	topping_texture = null
	current_tool = ToolMode.SAUCE
	for child in sauce_layer.get_children():
		child.queue_free()
	for child in toppings_layer.get_children():
		child.queue_free()
	
var show_sauce = false
var show_cheese = false
var show_pepperoni = false
var show_mushroom = false

	
func _draw():
	if show_pepperoni:
		var center = size/2.0
		draw_circle(center, 24.0, Color.CRIMSON)	
