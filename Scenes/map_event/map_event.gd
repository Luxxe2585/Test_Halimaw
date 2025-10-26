class_name MapEvent
extends Control

@export var char_stats: CharacterStats
@export var relics: RelicHandler
@export var event: GameEvent
@export var run_stats: RunStats

@onready var eventpic: TextureRect = %EventPicture
@onready var title: Label = %EventTitle
@onready var description: Label = %EventText
@onready var button1: Button = %Button1
@onready var button2: Button = %Button2
@onready var button3: Button = %Button3

signal event_completed

var is_quiz_event: bool = false
var current_event: GameEvent


func _ready() -> void:
	print("DBG: MapEvent ready at", self.get_path())
	set_process_input(true)


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		print("DBG: MapEvent received a mouse click at:", event.position)


func setup_from_resource(event: GameEvent) -> void:
	current_event = event
	print("DBG: MapEvent.setup_from_resource for event:", event.event_title if event else "null")

	if event and event.event_picture:
		eventpic.texture = event.event_picture
	else:
		eventpic.texture = null
	
	title.text = event.event_title if event else "No Event"
	description.text = event.event_text if event else ""

	if event and event.has_method("setup_buttons"):
		event.setup_buttons(self)

	update_buttons(
		event.button1_text if event else "", 
		event.button1_enabled if event else false,
		event.button2_text if event else "", 
		event.button2_enabled if event else false,
		event.button3_text if event else "", 
		event.button3_enabled if event else false
	)
	connect_buttons()


func update_buttons(btn1_text: String, btn1_enabled: bool, 
				   btn2_text: String, btn2_enabled: bool, 
				   btn3_text: String, btn3_enabled: bool) -> void:
	print("DBG: MapEvent.update_buttons called with:", btn1_text, btn1_enabled, btn2_text, btn2_enabled, btn3_text, btn3_enabled)

	button1.text = btn1_text
	button1.visible = btn1_text != ""
	button1.disabled = not btn1_enabled
	
	button2.text = btn2_text
	button2.visible = btn2_text != ""
	button2.disabled = not btn2_enabled
	
	button3.text = btn3_text
	button3.visible = btn3_text != ""
	button3.disabled = not btn3_enabled


func connect_buttons() -> void:
	print("DBG: connect_buttons called on:", self.get_path())

	for button in [button1, button2, button3]:
		for connection in button.pressed.get_connections():
			var method_name: String = connection.callable.get_method()
			if method_name.begins_with("_on_button"):
				print("DBG: disconnecting old", method_name, "from", button.name)
				button.pressed.disconnect(connection.callable)

	if not button1.pressed.is_connected(_on_button1_pressed):
		button1.pressed.connect(_on_button1_pressed)
		print("DBG: connected button1 -> _on_button1_pressed")

	if not button2.pressed.is_connected(_on_button2_pressed):
		button2.pressed.connect(_on_button2_pressed)
		print("DBG: connected button2 -> _on_button2_pressed")

	if not button3.pressed.is_connected(_on_button3_pressed):
		button3.pressed.connect(_on_button3_pressed)
		print("DBG: connected button3 -> _on_button3_pressed")


func _on_button1_pressed() -> void:
	print("DBG: BUTTON1 pressed — node path:", self.get_path())
	if current_event:
		print("DBG: MapEvent calling handle_button_click(0) on:", current_event)
		current_event.handle_button_click(0, self)
	else:
		print("DBG: No current_event found in MapEvent")


func _on_button2_pressed() -> void:
	print("DBG: BUTTON2 pressed — node path:", self.get_path())
	if current_event:
		current_event.handle_button_click(1, self)

func _on_button3_pressed() -> void:
	print("DBG: BUTTON3 pressed — node path:", self.get_path())
	if current_event:
		current_event.handle_button_click(2, self)

func _finish_event() -> void:
	print("DBG: MapEvent._finish_event() called — emitting event_completed signal and queue_free() if not quiz event")
	event_completed.emit()
	print("DBG: MapEvent.event_completed emitted")
	if not is_quiz_event:
		print("DBG: MapEvent queue_free() called")
		queue_free()
	else:
		print("DBG: MapEvent is_quiz_event true — not freeing node")
