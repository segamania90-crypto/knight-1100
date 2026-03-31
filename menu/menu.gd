extends Node2D

# Ссылки на кнопки
@onready var play_button = $Buttons/VBoxContainer/PLAY
@onready var exit_button = $Buttons/VBoxContainer/EXIT

var buttons = []
var current_button_index = 0

func _ready() -> void:
	
	
	buttons = [play_button, exit_button]
	
	# Устанавливаем фокус на первую кнопку
	if buttons.size() > 0:
		buttons[current_button_index].grab_focus()

func _input(event):
	# Проверяем что массив кнопок не пустой
	if buttons.size() == 0:
		return
	
	# Навигация стрелкой ВНИЗ
	if event.is_action_pressed("ui_down"):
		current_button_index = (current_button_index + 1) % buttons.size()
		buttons[current_button_index].grab_focus()
	
	# Навигация стрелкой ВВЕРХ
	elif event.is_action_pressed("ui_up"):
		current_button_index = (current_button_index - 1)
		if current_button_index < 0:
			current_button_index = buttons.size() - 1
		buttons[current_button_index].grab_focus()
	
	# ENTER для активации кнопки
	elif event.is_action_pressed("ui_accept"):
		buttons[current_button_index].emit_signal("pressed")

func _on_play_pressed():
	
	print("PLAY WORKS! Loading level...")
	get_tree().change_scene_to_file("res://level 1/level_1.tscn")
	print("Level would load here!")

func _on_exit_pressed():
	# Проверяем платформу
	if OS.has_feature("web"):
		# Для веб-версии - перезагружаем страницу
		JavaScriptBridge.eval("location.reload();")
	else:
		# Для десктопной версии - выход из игры
		get_tree().quit() 
