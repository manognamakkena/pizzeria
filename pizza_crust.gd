extends ColorRect

var show_pepperoni = false
	
func _draw():
	if show_pepperoni:
		var center = size/2.0
		draw_circle(center, 24.0, Color.CRIMSON)	
