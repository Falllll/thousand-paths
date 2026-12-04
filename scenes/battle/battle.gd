extends Node2D


@export var party: Array[CharacterData] = []

func _ready() -> void:
	for member in party:
		print(member.display_name, " | ", member.class_title, " | HP ", member.max_hp)
