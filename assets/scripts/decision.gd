extends Control


func _on_decision_1_pressed() -> void:
	get_tree().change_scene_to_file("res://assets/scenes/areas/area_2.tscn")


func _on_decision_2_pressed() -> void:
	get_tree().change_scene_to_file("res://assets/scenes/areas/decision_1.tscn")
