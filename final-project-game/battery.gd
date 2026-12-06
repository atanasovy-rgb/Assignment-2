extends Area2D

func _on_area_entered(area):
	var player = area.get_parent()
	if player and player.name == "Player":
		player.change_time(5)
		queue_free()
