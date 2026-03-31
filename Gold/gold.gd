extends Area2D

@onready var coin_sound = $AudioStreamPlayer2D

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		coin_sound.reparent(get_tree().current_scene)
		coin_sound.pitch_scale = 0.8
		coin_sound.play()
		
		var tween = get_tree().create_tween()
		var tween1 = get_tree().create_tween()
		
		tween.tween_property(self, "position", position, 0.3)
		tween1.tween_property(self, "modulate", Color(1, 1, 1, 0), 0.3)
		tween.tween_callback(queue_free)
		
		body.gold += 1
		
		await coin_sound.finished
		coin_sound.queue_free()
