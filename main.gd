extends Control

var score: int = 0
func _on_target_button_pressed() -> void:
	score += 1
	if score == 1:
		print("Target Clicked %d time!" % score)
	else:
		print("Target Clicked %d times!" % score)
	if score >= 10:
		$TargetButton.text = "Keep Going!"
	$ScoreLabel.text = "Score: %d" %score
