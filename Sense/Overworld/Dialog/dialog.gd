extends Control

@export var typer : TyperWriter

var started : bool = false

func _ready() -> void:
	hide()

func _on_typer_writer_typing_end() -> void:
	hide()
	started = false

func start_dialog(text : String) -> void:
	if !started:
		show()
		started = true
		typer.start_typing(text)
