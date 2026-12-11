extends Control

@onready var completed_pizza: TextureRect = %CompletedPizza

func _ready() -> void:
	if PizzaState.last_pizza_texture != null:
		completed_pizza.texture = PizzaState.last_pizza_texture
