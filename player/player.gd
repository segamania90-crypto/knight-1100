extends CharacterBody2D
@onready var death_sound = $DeathSound
@onready var attack_area: Area2D = $AttackArea
@onready var attack_collision: CollisionShape2D = $AttackArea/CollisionShape2D 
@onready var jump_sound = $Jump

var health: float = 100.0
var max_health: float = 100.0
var gold: int = 0

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
@onready var anim = $AnimatedSprite2D


@export var invincible_time: float = 0.3
var _is_invincible: bool = false

@onready var steps_sound = $Steps
var step_timer = 0.4
var step_interval = 0.4

var alive: bool = true
var is_attacking = false

func _ready():

	if attack_area:
		attack_area.body_entered.connect(_on_attack_hit)
	
	# Изначально выключаем зону атаки
	if attack_collision:
		attack_collision.disabled = true
	if attack_area:
		attack_area.monitoring = false

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity * delta
	

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_sound.play()
		if not is_attacking:
			anim.play("jump")

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		
		if is_on_floor() and not is_attacking:
			anim.play("run")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
		if is_on_floor() and not is_attacking:
			anim.play("idle")

	# Разворот спрайта в зависимости от направления
	if direction < 0:
		$AnimatedSprite2D.flip_h = true
	elif direction > 0:
		$AnimatedSprite2D.flip_h = false
	
	
	if velocity.y > 0 and not is_attacking:
		anim.play("fall")
		
	if health <= 0 and alive:
		print("Player dying in _physics_process! health=", health)
		alive = false
		_on_player_death()
		return



	if is_on_floor() and abs(velocity.x) > 50:
		step_timer += delta
		if step_timer >= step_interval:
			steps_sound.stop()
			steps_sound.play()
			step_timer = 0.0
	else:
		step_timer = step_interval
	
	move_and_slide()

func _input(event):
	if event.is_action_pressed("attack"):
		print("Кнопка нажата!")
		execute_attack()

func execute_attack():
	if is_attacking or not alive:
		return
	
	is_attacking = true
	print("=== НАЧАЛО АТАКИ ===")
	
	# Включаем зону атаки
	if attack_area:
		attack_area.monitoring = true
	if attack_collision:
		attack_collision.disabled = false
		print("CollisionShape включен")
	
	# Запускаем анимацию
	if anim:
		anim.play("attack")
		$AttackSound.play()
	
	await anim.animation_finished
	
	# Выключаем зону атаки
	if attack_area:
		attack_area.monitoring = false
	if attack_collision:
		attack_collision.disabled = true
	
	is_attacking = false
	print("=== КОНЕЦ АТАКИ ===")

	

func _on_player_death() -> void:
		
		$DeathSound.play()
		set_physics_process(false)
		if anim:
			anim.play("death")
			await anim.animation_finished # Ждем конца анимации
			
			
			
			get_tree().change_scene_to_file("res://menu/menu.tscn")
	
# --- функции получения урона / неуязвимости ---
func take_damage(dmg: int, knockback: Vector2 = Vector2.ZERO) -> void:
	if not alive or _is_invincible:
		return
	
	health -= dmg
	print("Player hit! dmg=", dmg, " health=", health)
	
	if knockback != Vector2.ZERO:
		velocity = knockback
	
	_is_invincible = true
	_reset_invincibility()
	
	# === ОТЛАДКА ===
	print("anim = ", anim)
	print("anim is null? ", anim == null)
	
	
	if anim:
		print("Creating tween for damage effect")
		print("Current self_modulate BEFORE: ", anim.self_modulate)
		
		# Создаём твин
		var tween = create_tween()
		
		# Сохраняем оригинальный цвет
		var original_color = anim.self_modulate
		
		# Мигаем красным 2 раза
		tween.tween_property(anim, "self_modulate", Color(10, 0, 0), 0.05)
		tween.tween_property(anim, "self_modulate", original_color, 0.1)
		tween.tween_property(anim, "self_modulate", Color(10, 0, 0), 0.05)
		tween.tween_property(anim, "self_modulate", original_color, 0.1)
		
		# Проверяем, завершился ли твин
		tween.finished.connect(func(): print("Tween finished!"))
	else:
		print("ERROR: anim is null!")
	# =====================================
	
	if health <= 0 and alive:
		alive = false
		_on_player_death()

func _reset_invincibility() -> void:
	await get_tree().create_timer(invincible_time).timeout
	_is_invincible = false

func _on_attack_hit(body):
	print("🎯 ПОПАДАНИЕ! body.name =", body.name, " | type =", body.get_class())
	print("   has_method('take_damage') =", body.has_method("take_damage"))
	
	if body.has_method("take_damage"):
		print("   ✅ Вызываем take_damage()")
		body.take_damage(100)
	else:
			print("   ❌ Метод take_damage НЕ найден!")
func _on_attack_area_area_entered(area):
	print("🗡️ Меч коснулся: ", area.name)
	print("Родитель: ", area.get_parent().name)
	
	if area.name == "Detector" or area.name == "Death" or area.name == "Death2":
		var enemy = area.get_parent()
		if enemy.has_method("take_damage"):
			enemy.take_damage(100)
			print("💀 Скелет получил урон от меча!")
			
func heal(amount: float):
	health = min(health + amount, max_health)
	print("Здоровье восстановлено: ", health)
	
	
func die():            
	print("💀 Игрок умер!")
	get_tree().change_scene_to_file("res://menu/menu.tscn")
