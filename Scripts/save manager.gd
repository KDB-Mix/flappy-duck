extends Node

const defaultData = {
	"SCORE": 0,
	"SKIN": 0,
	"SHADERS": true
}

var data = {}

const filePath = "user://save.dat"

func _ready() -> void:
	if !FileAccess.file_exists(filePath):
		_initialize_defaults()
		return
	var file = FileAccess.open(filePath, FileAccess.READ)
	if !file:
		_initialize_defaults()
		return
	var file_data = JSON.parse_string(file.get_as_text())
	if !file_data:
		_initialize_defaults()
		file.close()
		return
	data = file_data
	_initialize_defaults()
	file.close()

func _initialize_defaults():
	for key in defaultData:
		if !data.has(key):
			data[key] = defaultData[key]
	saveData()

func saveData():
	var file = FileAccess.open(filePath, FileAccess.WRITE)
	if !file:
		print(FileAccess.get_open_error())
		return
	file.store_string(JSON.stringify(data))
	file.close()
	
func saveScore(newScore: int) -> bool:
	if data.get("SCORE", 0) < newScore:
		data["SCORE"] = newScore
		saveData()
		return true
	else: return false
	
func getScore():
	return data.get("SCORE", 0)
