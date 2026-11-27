extends Control

var score: int = 0


func _on_target_button_pressed() -> void:
	increase_score()
	update_ui()
	move_target()
	
func increase_score() -> void:
	score += 1
	if score == 1:
		print("Target Clicked %d time!" % score)
	else:
		print("Target Clicked %d times!" % score)
		
func move_target() -> void:
	var screen_size = get_viewport_rect().size
	var button_size = $TargetButton.size
	var button_pos_x = randf_range(3, screen_size.x - button_size.x)
	var button_pos_y = randf_range(123, screen_size.y - button_size.y)
	$TargetButton.position = Vector2(button_pos_x, button_pos_y)
	
func update_ui() -> void:
	$ScoreLabel.text = "Score: %d" % score
	if score >= 10:
		$TargetButton.text = "Keep Going!"	
	
func _process(_delta: float) -> void:
	var time_left: float = $GameTimer.time_left 
	$TimeLabel.text = "Time: %d" % ceil(time_left)
	
func _on_game_timer_timeout() -> void:
	$TargetButton.text = "GAME OVER!"
	$TargetButton.disabled = true
	print("Final Score: %d" % score)
