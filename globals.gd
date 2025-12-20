extends Node

signal player_died
signal score_changed

var points: int = 0

func add_points(amount: int = 1) -> void:
	points += amount
	score_changed.emit()

func reset_point() -> void:
	points = 0
	score_changed.emit()
