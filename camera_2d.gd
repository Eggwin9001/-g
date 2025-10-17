extends Camera2D

func f():
	$Camera2D.zoom.x += 6.0
	$Camera2D.zoom.y += 10.0
func _physics_process(delta):
	f()
