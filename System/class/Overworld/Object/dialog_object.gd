class_name ObjectDialogue extends OverworldObject

@export var dialog : Control

@export_multiline var text : String

func _on_player_action():
	if dialog and dialog.has_method("start_dialog") and Input.is_action_just_pressed("enter"):
		dialog.call("start_dialog",text)
