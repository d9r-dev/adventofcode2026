package day1

import "core:fmt"
import "core:slice"
import "core:strconv"
import "core:strings"


Entry :: struct {
	key:   int,
	value: int,
}


run_part_1 :: proc(input: string) {

	entries := build_slices(input)
	defer delete(entries)

	slice.sort_by(entries[:], proc(a, b: Entry) -> bool {
		return a.value > b.value
	})

	count := min(3, len(entries))
	sum := 1
	for e in entries[:count] {
		sum *= e.key
	}


	fmt.printfln("Result part 1: %d", sum)
}

run_part_2 :: proc(input: string) {
	entries := build_slices(input)
	defer delete(entries)

	slice.sort_by(entries[:], proc(a, b: Entry) -> bool {
		return a.value > b.value
	})

	slice.reverse(entries[:])

	count := min(3, len(entries))
	sum2 := 1
	for e in entries[:count] {
		sum2 *= e.key
	}

	fmt.printfln("Result part 2: %d", sum2)
}

build_slices :: proc(input: string) -> [dynamic]Entry {
	result_map := make(map[int]int)

	for line in strings.split_lines(input, context.allocator) {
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

	for key, value in result_map {
		append(&entries, Entry{key, value})
	}

	return entries
}
