extends Control

@export var typer : TyperWriter
var started : bool = false

func _ready() -> void:
	hide()
	#start_dialog("* 你好\n  啊啊啊啊啊啊啊啊\n  啊啊啊啊啊啊啊啊啊")

func _on_typer_writer_typing_end() -> void:
	hide()
	get_tree().create_timer(0.0025, false)
	started = false

func start_dialog(text : String) -> void:
	if !started:
		show()
		started = true
		typer.start_typing(text)
		

func _get_started() -> bool:
	return started
