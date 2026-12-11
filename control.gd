extends Control

var all_toppings = ["pepperoni","mushrooms","olives","peppers"]
var has_pepperoni = false

var target_order=[]
var current_pizza=[]

func _ready():
	pick_new_order()

func pick_new_order():
	current_pizza.clear()
	target_order.clear()
	
	var dupe = all_toppings.duplicate()
	dupe.shuffle()
	var amount = randi_range(1,3)
	target_order = dupe.slice(0,amount)
	
	$OrderLabel.text = "Default: Sauce and Cheese" + "Order: " + ".join(target_order)" 
func _on_pepperoni_button_pressed() -> void:
	has_pepperoni=true
	$PizzaCrust.show_pepperoni=true
	$PizzaCrust.queue_redraw()
	$OrderLabel.text = "Added Pepperoni. Now Serve!"

func _on_serve_button_pressed() -> void:
	if has_pepperoni==true:
		$OrderLabel.text="10/10 yummmm"
	else:
		$OrderLabel.text="where is my pepperoni"
