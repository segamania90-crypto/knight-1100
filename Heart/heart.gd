extends Area2D

@export var heal_amount: float = 100.0
@export var fade_duration: float = 0.5
@onready var heart_sound = $"Heart Sound"


var is_collected: bool = false

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if is_collected:
		return
		
	if body.has_method("heal"):
		is_collected = true
		body.heal(heal_amount)
		heart_sound.play()
		print("Сердце собрано!")  # Для проверки
		
		fade_out()

func fade_out():
	# Находим CollisionShape2D автоматически
	var collision = get_node_or_null("CollisionShape2D")
	if collision:
		collision.set_deferred("disabled", true)
	

	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, fade_duration)
	await tween.finished
	if heart_sound.playing:
		await heart_sound.finished
		queue_free()
