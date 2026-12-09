extends Node2D


const MEMBER_PANEL_SCENE: PackedScene = preload("res://scenes/battle/member_panel.tscn")

@export var party: Array[CharacterData] = []

@onready var _party_row: HBoxContainer = %PartyRow

func _ready() -> void:
	for member: CharacterData in party:
		var panel := MEMBER_PANEL_SCENE.instantiate() as MemberPanel
		_party_row.add_child(panel)
		panel.setup(member)
