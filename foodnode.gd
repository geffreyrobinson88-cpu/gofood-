extends Control

@onready var harga_label: Label = $"ColorRect/VBoxContainer/VBoxContainer/Harga Label"
@onready var foodnode: Control = $"."
@onready var drinknode: Control = $"../drinknode"
@onready var control: Control = $"../Control"

var total : int
var harga_makanan = {
	"Nasi Goreng": 15000,
	"Mie Goreng" : 12000,
	"Pecel Lele" : 10000,
	"Nasi Padang" : 20000,
	"Soto" : 14000,
	"Gadogado" : 7000
}
func _process(delta: float) -> void:
	if total == 0 :
		harga_label.text = "Harga Total"

func _on_food_1_pressed() -> void:
	total += harga_makanan["Nasi Goreng"]
	harga_label.text = "Rp" + str(total)
	pass # Replace with function body.


func _on_food_2_pressed() -> void:
	total += harga_makanan["Mie Goreng"]
	harga_label.text = "Rp" + str(total)
	pass # Replace with function body.


func _on_food_3_pressed() -> void:
	total += harga_makanan["Pecel Lele"]
	harga_label.text = "Rp" + str(total)
	pass # Replace with function body.


func _on_food_4_pressed() -> void:
	total += harga_makanan["Nasi Padang"]
	harga_label.text = "Rp" + str(total)
	pass # Replace with function body.


func _on_food_5_pressed() -> void:
	total += harga_makanan["Soto"]
	harga_label.text = "Rp" + str(total)
	pass # Replace with function body.


func _on_food_6_pressed() -> void:
	total += harga_makanan["Gadogado"]
	harga_label.text = "Rp" + str(total)
	pass # Replace with function body.


func _on_reset_pressed() -> void:
	total = 0
	harga_label.text = "Rp" + str(total)
	pass # Replace with function body.

func _on_back_pressed() -> void:
	total = 0
	harga_label.text = "Harga Total"
	drinknode.total = 0
	foodnode.hide()
	pass # Replace with function body.


func _on_button_pressed() -> void:
	#get_tree().change_scene_to_file("res://drinknode.tscn")
	foodnode.hide()
	drinknode.show()
	pass # Replace with function body.


func _on_checkout_pressed() -> void:
	control.show()
	pass # Replace with function body.
