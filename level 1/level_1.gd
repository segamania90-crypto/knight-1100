extends Node2D

@export var heart_scene: PackedScene

static var speed = 0

var skeleton_scene = preload("res://mobs/skeleton/skeleton.tscn")
@export var coin_scene: PackedScene  # Перетащите сцену монеты сюда

var skeleton_spawn_timer = 0.0
var coin_spawn_timer = 0.0
var heart_spawn_timer = 0.0

func _physics_process(delta: float) -> void:
	position.x -= speed * delta

func _process(delta):
	var player = get_tree().get_first_node_in_group("player")
	
	if not player:
		return
	
	# Спавн скелетов
	skeleton_spawn_timer += delta
	if skeleton_spawn_timer >= 3.0:
		skeleton_spawn_timer = 0.0
		spawn_skeleton(player)
	
	# Спавн монет
	coin_spawn_timer += delta
	if coin_spawn_timer >= 2.0:  
		coin_spawn_timer = 0.0
		spawn_coin(player)
		
	heart_spawn_timer += delta
	print("Таймер сердца: ", heart_spawn_timer)
	if heart_spawn_timer >= 30.0:
		print("Таймер сердца сработал!")
		heart_spawn_timer = 0.0
		spawn_heart(player)

func spawn_skeleton(player):
	var skeleton = skeleton_scene.instantiate()
	
	var spawn_x = player.position.x + randf_range(500, 800)
	var spawn_y = player.position.y
	
	skeleton.position = Vector2(spawn_x, spawn_y)
	add_child(skeleton)
	
	print("💀 Скелет появился!")

func spawn_coin(player):
	if not coin_scene:
		return
	
	var coin = coin_scene.instantiate()
	
	# Монета появляется впереди игрока на случайной высоте
	var spawn_x = player.position.x + randf_range(400, 700)
	var spawn_y = player.position.y + 70
	
	coin.position = Vector2(spawn_x, spawn_y)
	add_child(coin)
	
	print("💰 Монета появилась!")

func spawn_heart(player):
	if not heart_scene:
		return
	
	var heart = heart_scene.instantiate()
	
	# Сердце появляется впереди игрока
	var spawn_x = player.position.x + randf_range(400, 700)
	var spawn_y = player.position.y - 45 + randf_range(-5, 5) 
	
	heart.position = Vector2(spawn_x, spawn_y)
	add_child(heart)
	
	print("❤️ Сердце появилось!")
