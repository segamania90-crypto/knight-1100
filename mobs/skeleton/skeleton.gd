extends CharacterBody2D
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var chase = false
var speed = 100
@onready var anim = $AnimatedSprite2D
var alive = true
var hit_by_sword = false  # НОВОЕ: флаг для отслеживания удара мечом

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta
	
	var player = get_tree().get_first_node_in_group("player")
	if not player:
		return
	
	var direction = (player.position - self.position).normalized()
	
	if alive == true:
		if chase == true:
			velocity.x = direction.x * speed 
			anim.play("run")
		else:
			velocity.x = 0
			anim.play("idle")
		
		if direction.x < 0:
			$AnimatedSprite2D.flip_h = true
		else:
			$AnimatedSprite2D.flip_h = false
	
	move_and_slide()

# Detector - только для преследования
func _on_detector_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		chase = true

func _on_detector_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		chase = false

# Death (голова) - прыжок на голову БЕЗ урона игроку
func _on_death_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		if body.velocity.y > 0:  # игрок падает сверху
			hit_by_sword = true  # блокируем урон от Death2
			death()  # скелет умирает БЕЗ урона игроку
			body.velocity.y = -300  # отскок вверх
			print("🦶 Прыжок на голову!")

# Death2 (тело) - касание С уроном игроку
func _on_death_2_body_entered(body: Node2D) -> void:
	print("💥 Death2 коснулся: ", body.name)
	if body.name == "Player":
		# Проверяем: НЕ прыжок на голову И НЕ удар мечом
		if body.velocity.y <= 0 and not hit_by_sword:
			body.take_damage(25)
			death()  # скелет умирает
			print("⚔️ Игрок получил 25 урона!")
		elif hit_by_sword:
			print("🛡️ Урон заблокирован (прыжок/меч)")

func death():
	alive = false
	$DeathSound.play()
	anim.play("death")
	await get_tree().create_timer(0.5).timeout 
	queue_free()

func take_damage(amount: int = 100):
	print("💀 Скелет получил урон от меча: ", amount)
	hit_by_sword = true  # блокируем урон от Death2
	death()
