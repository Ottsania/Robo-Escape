extends Node

var energy: int = 3
var movement: int = 0
var health: int = 3

var active_card: String

var decision_making: bool = false
var discarding: int = 0
var moving: bool = false
var player_turn: bool = true

var level: int = 1
#var boss_1: bool = false
var conveyor: bool = false
#var recently_burned: bool = false

@warning_ignore("unused_signal")
signal victim_start_turn

@warning_ignore("unused_signal")
signal victim_end_turn

@warning_ignore("unused_signal")
signal victim_move(destination)

@warning_ignore("unused_signal")
signal victim_end_move

@warning_ignore("unused_signal")
signal exit_reached

@warning_ignore("unused_signal")
signal crusher_attack

@warning_ignore("unused_signal")
signal player_crushed

@warning_ignore("unused_signal")
signal move

@warning_ignore("unused_signal")
signal cycle

@warning_ignore("unused_signal")
signal refresh

@warning_ignore("unused_signal")
signal fetch

@warning_ignore("unused_signal")
signal copy

@warning_ignore("unused_signal")
signal download

@warning_ignore("unused_signal")
signal debug

@warning_ignore("unused_signal")
signal update

@warning_ignore("unused_signal")
signal zoom

@warning_ignore("unused_signal")
signal prepare


@warning_ignore("unused_signal")
signal left_choice

@warning_ignore("unused_signal")
signal right_choice

#@warning_ignore("unused_signal")
#signal special_move(condition)

@warning_ignore("unused_signal")
signal boss_1_reached

@warning_ignore("unused_signal")
signal conveyor_move

@warning_ignore("unused_signal")
signal conveyor_move_finished

@warning_ignore("unused_signal")
signal victim_push

@warning_ignore("unused_signal")
signal scrap_crushed

@warning_ignore("unused_signal")
signal boss_1_hurt

@warning_ignore("unused_signal")
signal one

@warning_ignore("unused_signal")
signal two

@warning_ignore("unused_signal")
signal three

@warning_ignore("unused_signal")
signal four

@warning_ignore("unused_signal")
signal crate_consumed
