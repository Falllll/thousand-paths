class_name CharacterData
extends Resource


@export var display_name: String = ""
@export var class_title: String = ""
@export var tier: int = 1
@export var is_legend: bool = false

@export_group("Resource")
@export var max_hp: int = 100
@export var max_mp: int = 50
@export var max_sta: int = 50

@export_group("Stats")
@export var strength: int = 10
@export var intelligence: int = 10
@export var defense: int = 10
@export var resistance: int = 10
@export var speed: int = 10
