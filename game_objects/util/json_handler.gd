class_name JsonHandler

static func write(data: Dictionary, file_path: String) -> void:
	var file = FileAccess.open(file_path, FileAccess.WRITE)
	if file == null:
		print("Failed to open file for writing: ", FileAccess.get_open_error())
		return
		
	var json_string = JSON.stringify(data, "\t")
	
	file.store_string(json_string)
	file.close()
	
	
static func open(file_path: String):
	if not FileAccess.file_exists(file_path):
		print("File does not exist: ", file_path)
		return null
		
	var json_as_text = FileAccess.get_file_as_string(file_path)
	var data = JSON.parse_string(json_as_text)
	
	if data == null:
		print("Failed to parse JSON.")
		return null
		
	return data

	
