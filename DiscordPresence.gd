extends Node

const APP_ID: int = 1580163404008787970
const LARGE_IMAGE_KEY: String = "my"
const LARGE_IMAGE_TEXT: String = "Thousand Paths"


func _ready() -> void:
	DiscordRPC.app_id = APP_ID
	DiscordRPC.large_image = LARGE_IMAGE_KEY
	DiscordRPC.large_image_text = LARGE_IMAGE_TEXT
	DiscordRPC.start_timestamp = int(Time.get_unix_time_from_system())
	set_activity("🛠 Developing Thousand Paths", "Building Battle Prototype")
	print("Discord working: ", DiscordRPC.get_is_discord_working())


## Updates the two text rows shown on Discord. Call it from any scene.
func set_activity(details: String, state: String) -> void:
	DiscordRPC.details = details
	DiscordRPC.state = state
	DiscordRPC.refresh()
