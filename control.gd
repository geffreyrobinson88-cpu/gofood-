extends Control
@onready var totalmoney: Label = $ColorRect/VBoxContainer/totalmoney
@onready var foodnode: Control = $"../Foodnode"
@onready var drinknode: Control = $"../drinknode"
@onready var control: Control = $"."

func _process(delta) -> void:
	var price1 = foodnode.total
	var price2 = drinknode.total
	var total = price1 + price2
	totalmoney.text = "Rp " + str(total)
func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")
	pass # Replace with function body.

func _on_backbutton_pressed() -> void:
	control.hide()
	pass # Replace with function body.
