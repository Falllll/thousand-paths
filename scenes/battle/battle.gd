extends Node3D


const MEMBER_PANEL_SCENE: PackedScene = preload("res://scenes/battle/member_panel.tscn")
const UNIT_SCENE: PackedScene = preload("res://scenes/battle/unit_placeholder.tscn")

@export var party: Array[CharacterData] = []

@onready var _party_row: HBoxContainer = %PartyRow
@onready var _party_slots: Node3D = %PartySlots


func _ready() -> void:
	for member: CharacterData in party:
		var panel := MEMBER_PANEL_SCENE.instantiate() as MemberPanel
		_party_row.add_child(panel)
		panel.setup(member)
	_spawn_party_units()


func _spawn_party_units() -> void:
	for i: int in mini(party.size(), _party_slots.get_child_count()):
		var slot := _party_slots.get_child(i) as Marker3D
		var unit := UNIT_SCENE.instantiate() as Node3D
		slot.add_child(unit) 
