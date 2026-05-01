extends Node

var _PATH_:String = "user://gameData.data"
var data:Dictionary = {
	
}
var temp:Dictionary = {
	
}


func _ready() -> void:
	_load()


func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		_save(true)
	
	if what == NOTIFICATION_WM_GO_BACK_REQUEST:
		_save(false)


func _save(quit:bool) -> void:
	var file:FileAccess = FileAccess.open(_PATH_, FileAccess.WRITE)
	
	file.store_string(JSON.stringify(data))
	file.close()
	
	if quit:
		get_tree().quit() 


func _load() -> void:
	if not FileAccess.file_exists(_PATH_):
		var file:FileAccess = FileAccess.open(_PATH_, FileAccess.READ)
		
		data = JSON.parse_string(file.get_as_text())
		file.close()
