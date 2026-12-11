extends Control

@onready var topping_visuals: Dictionary = {
	"sauce" : %SauceVisual,
	"cheese" : %CheeseVisual,
	"pepperoni" : %PepperoniVisual,
	"mushrooms" : %MushroomsVisual,
	"peppers" : %PeppersVisual,
	"olives" : %OlivesVisual
}

func _ready() -> void:
	var completed_pizza = PizzaState.last_pizza
	update_pizza_visuals(completed_pizza)

func update_pizza_visuals(toppings) -> void:
	for topping in topping_visuals:
		var node: CanvasItem = topping_visuals[topping]
		if node!=null:
			node.visible = false
	for topping in toppings:
		if topping_visuals.has(topping):
			var node: CanvasItem = topping_visuals[topping]
			if node!= null:
				node.visible = true
