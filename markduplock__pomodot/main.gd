extends Control

func _ready() -> void:
	$VBoxContainer/Label.text = "25:00"
	


func _on_button_pressed() -> void:
	$VBoxContainer/Label.text = "Timer started"
