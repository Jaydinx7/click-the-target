extends Control

var score: int = 0

func _on_target_button_pressed() -> void:
	increase_score()
	move_target()
	update_ui()
	
	
func increase_score() -> void:
	score += 1
	if score == 1:
		print("Target Clicked %d time!" % score)
	else:
		print("Target Clicked %d times!" % score)
	if score >= 10:
		$TargetButton.text = "Keep Going!"
		
func move_target() -> void:
	var screensize = get_viewport_rect().size
	var buttonsize = $TargetButton.size
	var button_pos_x = randi_range(3,screensize.x-buttonsize.x)
	var button_pos_y = randi_range(123,screensize.y-buttonsize.y)
	$TargetButton.position = Vector2(button_pos_x, button_pos_y)
	
func update_ui() -> void:
	$ScoreLabel.text = "Score: %d" %score
