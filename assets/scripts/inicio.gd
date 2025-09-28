extends Control


func _on_start_pressed() -> void:
	print("Start Pressed")
	get_tree().change_scene_to_file("res://assets/scenes/areas/area_1.tscn")
