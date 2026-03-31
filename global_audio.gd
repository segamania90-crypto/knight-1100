extends Node

var death_sound: AudioStreamPlayer

func _ready():
	death_sound = AudioStreamPlayer.new()
	add_child(death_sound)

func play_death_sound(sound_stream):
	death_sound.stream = sound_stream
	death_sound.play()
