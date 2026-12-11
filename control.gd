extends Control

var all_toppings = ["pepperoni","mushrooms","olives","peppers"]
var has_pepperoni = false
var has_sauce = false
var has_cheese = false
var has_mushrooms = false
var has_olives = false
var has_peppers = false

var target_order=[]
var current_pizza=[]

func _ready():
	pick_new_order()

func pick_new_order():
	current_pizza.clear()
	target_order.clear()
	reset()
	
	var dupe = all_toppings.duplicate()
	dupe.shuffle()
	var amount = randi_range(1,3)
	for item in dupe.slice(0,amount):
		target_order.append(item)
	
	%OrderLabel.text = "Order: " + ",".join(target_order)
	 
func add_topping(topping: String) -> void:
	current_pizza.append(topping)
	update_visual(topping)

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
	print(check_order(target_order, current_pizza))

func update_visual(topping: String)-> void:
	match topping:
		"sauce" : has_sauce = true
		"cheese" : has_cheese = true
		"pepperoni" : has_pepperoni = true
		"mushrooms" : has_mushrooms = true
		"olives" : has_olives = true
		"peppers" : has_peppers = true

func reset() -> void:
	has_sauce = false
	has_cheese = false
	has_pepperoni = false
	has_mushrooms = false
	has_olives = false
	has_peppers = false

func check_order(target: Array, current:Array) -> bool:
	var sorted_target:= target.duplicate()
	var sorted_current:= current.duplicate()
	sorted_target.sort()
	sorted_current.sort()
	
	var missing = []
	for item in target:
		if item not in current:
			missing.append(item)
	
	var extra = []
	for item in current:
		if item not in target:
			extra.append(item)
	
	var _feedback = ""
	if not missing.is_empty():
		%OrderLabel.text += "Missing: "+ ", ".join(missing)
	else:
		return false
	
	%OrderLabel.text = _feedback
	return true
	
