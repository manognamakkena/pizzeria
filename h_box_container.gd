extends HBoxContainer

@export var pizza: TextureRect
@export var cheese_tex: Texture2D
@export var pepperoni_tex: Texture2D
@export var mushroom_tex: Texture2D
@export var olive_tex: Texture2D
@export var pepper_tex: Texture2D

func _ready() -> void:
	$SauceButton.pressed.connect(func(): pizza.select_sauce(Color(0.588, 0.079, 0.026, 1.0)))
	$CheeseButton.pressed.connect(func(): pizza.select_topping(cheese_tex, "cheese"))
	$PepperoniButton.pressed.connect(func(): pizza.select_topping(pepperoni_tex, "pepperoni"))
	$MushroomButton.pressed.connect(func(): pizza.select_topping(mushroom_tex, "mushrooms"))
	$OliveButton.pressed.connect(func(): pizza.select_topping(olive_tex, "olives"))
	$PepperButton.pressed.connect(func(): pizza.select_topping(pepper_tex, "peppers"))
