extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)

func _process(delta):
	var player = get_tree().get_first_node_in_group("player")
	if player:
		position.x = player.position.x

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		print("💀 Игрок упал в бездну!")
		if body.has_node("DeathSound"):
			var sound = body.get_node("DeathSound").stream
			GlobalAudio.play_death_sound(sound)
			await get_tree().create_timer(0.35).timeout
		get_tree().change_scene_to_file("res://menu/menu.tscn")
		
