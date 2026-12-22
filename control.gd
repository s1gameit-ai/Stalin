extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _patygno() -> void:
	$Panel2.visible = false # Replace with function body.
	if $Panel2/LineEdit.text == pipi.questions2[pipi.current]["correct"]:
		pipi.score += pipi.questions2[pipi.current]["score"]
	else:
		pipi.score -= pipi.questions2[pipi.current]["score"]
	$Panel/Label.text = "пот. дарунки" +str(pipi.score)


func _vopros(node) -> void:
	$Panel2.visible = true # Replace with function body.
	pipi.current = node.get_meta("number")
	$Panel2/Label.text = pipi.questions2[pipi.current]["question"]
