package main

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"

Entry :: struct {
	key:   int,
	value: int,
}

main :: proc() {
	data, ok := os.read_entire_file("inputs/day1/real.txt", context.allocator)
	if ok != nil {
		fmt.eprintln("Could not read file")
		return
	}
	defer delete(data)

	text := string(data)
	result_map := make(map[int]int)

	for line in strings.split_lines(text, context.allocator) {
		number, ok := strconv.parse_int(line)
		if !ok {
			continue
		} else {
			if number in result_map {
				result_map[number] += 1
			} else {
				result_map[number] = 1
			}
		}
	}

	entries := make([dynamic]Entry, 0, len(result_map))
	defer delete(entries)

	for key, value in result_map {
		append(&entries, Entry{key, value})
	}

	slice.sort_by(entries[:], proc(a, b: Entry) -> bool {
		return a.value > b.value
	})

	count := min(3, len(entries))
	sum := 1
	for e in entries[:count] {
		sum *= e.key
	}

	slice.reverse(entries[:])
	sum2 := 1
	for e in entries[:count] {
		sum2 *= e.key
	}

	fmt.printfln("Result part 1: %d", sum)
	fmt.printfln("Result part 2: %d", sum2)
}
