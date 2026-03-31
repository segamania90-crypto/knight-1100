extends TileMap



func _on_visible_on_screen_enabler_2d_screen_entered() -> void:
	var newTile = self.duplicate()
	newTile.position.x = position.x + 4630
	get_parent().add_child(newTile)


func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()
