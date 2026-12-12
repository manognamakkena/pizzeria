extends Control

@onready var completed_pizza: TextureRect = %CompletedPizza

func _ready() -> void:
	if PizzaState.last_pizza_texture != null:
		completed_pizza.texture = PizzaState.last_pizza_texture

func _on_restart_button_pressed() -> void:
	get_tree().change_scene_to_file("res://GameScreen.tscn")

func _on_quit_button_pressed() -> void:
	get_tree().quit()
