package utils

import "core:fmt"
import "core:os"

extract_input :: proc(day: string, use_test: bool) -> (data: string, error: os.Error) {
	input_path := input_path(day, use_test)
	bytes, ok := os.read_entire_file(input_path, context.allocator)
	if error != nil {
		fmt.eprintln("Could not read file")
		return
	}

	data = string(bytes)
	return
}

input_path :: proc(day: string, use_test: bool) -> string {
	return fmt.tprintf("inputs/%s/%s.txt", day, use_test ? "test" : "real")
}
