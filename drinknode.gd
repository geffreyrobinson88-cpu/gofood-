extends Node

@onready var harga_label: Label = $"ColorRect/VBoxContainer/VBoxContainer/Harga Label"
@onready var drinknode: Control = $"."
@onready var foodnode: Control = $"../Foodnode"
@onready var control: Control = $"../Control"

var total : int
var harga_minum = {
	"esteh" : 5000,
	"milo" :  8000,
	"longblack" : 12000,
	"mineralwater" : 3000
}
func _process(delta: float) -> void:
	if total == 0 :
		harga_label.text = "Harga Total"
func _on_back_button_pressed() -> void:
	total = 0
	foodnode.total = 0
	harga_label.text = "Harga Total"
	drinknode.hide()
	pass # Replace with function body.


func _on_drinks_1_pressed() -> void:
	total += harga_minum["esteh"]
	harga_label.text = "Rp" + str(total)
	pass # Replace with function body.


func _on_drinks_2_pressed() -> void:
	total += harga_minum["milo"]
	harga_label.text = "Rp" + str(total)
	pass # Replace with function body.


func _on_drinks_3_pressed() -> void:
	total += harga_minum["longblack"]
	harga_label.text = "Rp" + str(total)
	pass # Replace with function body.


func _on_drinks_4_pressed() -> void:
	total += harga_minum["mineralwater"]
	harga_label.text = "Rp" + str(total)
	pass # Replace with function body.


func _on_reset_pressed() -> void:
	total = 0
	harga_label.text = "Rp" + str(total)
	pass # Replace with function body.


func _on_button_pressed() -> void:
	#get_tree().change_scene_to_file("res://foodnode.tscn")
	drinknode.hide()
	foodnode.show()
	pass # Replace with function body.


func _on_checkout_pressed() -> void:
	control.show()
	pass # Replace with function body.
