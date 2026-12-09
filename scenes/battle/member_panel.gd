class_name MemberPanel
extends PanelContainer


@onready var _name_label: Label = %NameLabel
@onready var _class_label: Label = %ClassLabel
@onready var _hp_label: Label = %HpLabel
@onready var _hp_bar: ProgressBar = %HpBar
@onready var _mp_label: Label = %MpLabel
@onready var _mp_bar: ProgressBar = %MpBar
@onready var _sta_label: Label = %StaLabel
@onready var _sta_bar: ProgressBar = %StaBar

func setup(data: CharacterData) -> void:
	_name_label.text = data.display_name
	_class_label.text = data.class_title
	
	_hp_bar.max_value = data.max_hp
	_hp_bar.value = data.max_hp
	_hp_label.text = "HP %d/%d" % [data.max_hp, data.max_hp]
	
	_mp_bar.max_value = data.max_mp
	_mp_bar.value = data.max_mp
	_mp_label.text = "MP %d/%d" % [data.max_mp, data.max_mp]
	
	_sta_bar.max_value = data.max_sta
	_sta_bar.value = data.max_sta
	_sta_label.text = "STA %d/%d" % [data.max_sta, data.max_sta]
