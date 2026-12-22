extends Node

enum gameState{
	playing,
	notPlaying,
	paused
}

var state: gameState = gameState.notPlaying

var pillars := []

var score = 0
