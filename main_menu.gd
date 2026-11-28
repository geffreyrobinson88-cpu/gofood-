extends Node
@onready var foodnode: Control = $Foodnode
@onready var drinknode: Control = $drinknode
@onready var control: Control = $Control

func _ready() -> void:
	foodnode.hide()
	drinknode.hide()
	control.hide()

func _on_food_pressed() -> void:
	#get_tree().change_scene_to_file("res://foodnode.tscn")
	foodnode.show()
	drinknode.hide()
	pass # Replace with function body.


func _on_drinks_pressed() -> void:
	#get_tree().change_scene_to_file("res://drinknode.tscn")
	drinknode.show()
	pass # Replace with function body.
