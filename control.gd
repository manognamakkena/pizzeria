extends Control

var all_toppings = ["sauce", "cheese", "pepperoni", "mushrooms", "olives", "peppers"]
var has_pepperoni = false
var has_sauce = false
var has_cheese = false
var has_mushrooms = false
var has_olives = false
var has_peppers = false

@onready var pizza_crust: TextureRect = %PizzaCrust
var target_order = []
var current_pizza = []

func _ready():
	pick_new_order()

func pick_new_order():
	current_pizza.clear()
	target_order.clear()
	reset()
	pizza_crust.reset_pizza()
	%Feedback.text = ""
	
	var dupe = all_toppings.duplicate()
	dupe.shuffle()
	var amount = randi_range(1, 3)
	for item in dupe.slice(0, amount):
		target_order.append(item)
	
	%OrderLabel.text = "Order: \n" + ",\n".join(target_order)
	 
func add_topping(topping: String) -> void:
	if update_visual(topping):
		if topping not in current_pizza:
			current_pizza.append(topping)
	else:
		%Feedback.text = "Could not place " + topping

func place_toppings() -> Array:
	return pizza_crust.get_placed_toppings()

func _on_sauce_button_pressed() -> void:
	add_topping("sauce")

func _on_cheese_button_pressed() -> void:
	add_topping("cheese")

func _on_pepperoni_button_pressed() -> void:
	add_topping("pepperoni")

func _on_mushroom_button_pressed() -> void:
	add_topping("mushrooms")

func _on_olive_button_pressed() -> void:
	add_topping("olives")

func _on_pepper_button_pressed() -> void:
	add_topping("peppers")

func _on_serve_button_pressed() -> void:
	current_pizza = place_toppings()
	var is_complete = check_order(target_order, current_pizza)
	end_screen(is_complete)

func update_visual(topping: String) -> bool:
	match topping:
		"sauce": has_sauce = true
		"cheese": has_cheese = true
		"pepperoni": has_pepperoni = true
		"mushrooms": has_mushrooms = true
		"olives": has_olives = true
		"peppers": has_peppers = true
	return true

func reset() -> void:
	has_sauce = false
	has_cheese = false
	has_pepperoni = false
	has_mushrooms = false
	has_olives = false
	has_peppers = false
	current_pizza.clear()

func check_order(target: Array, current: Array) -> bool:
	var missing = []
	for item in target:
		if item not in current:
			missing.append(item)

	%Feedback.text = ""
	if missing.is_empty():
		return true

	var messages = []
	if not missing.is_empty():
		messages.append("\nMissing: " + ", \n".join(missing))

	
	%Feedback.text += "\n".join(messages)
	return false

func end_screen(order_complete):
	if order_complete:
		await capture_pizza_area()
		get_tree().change_scene_to_file("res://EndScreen.tscn")

func capture_pizza_area():
	await RenderingServer.frame_post_draw
	var full_img: Image = get_viewport().get_texture().get_image()
	var rect: Rect2i = Rect2i(pizza_crust.get_global_rect())
	var img_rect = Rect2i(Vector2i.ZERO, full_img.get_size())
	rect = rect.intersection(img_rect)
	if rect.size.x <= 0 or rect.size.y <= 0:
		PizzaState.last_pizza_texture = null
		return
	var cropped: Image = full_img.get_region(rect)
	PizzaState.last_pizza_texture = ImageTexture.create_from_image(cropped)
