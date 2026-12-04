package day2

import "core:fmt"
import "core:strings"

Station :: enum {
	RED, // 0
	ORANGE, // 1
	YELLOW, // 2
	GREEN, // 3
	BLUE, // 4
	VIOLET, // 5 — cycle order, so int(Station) is the colour index
}

STATION_COUNT :: 6

distance :: proc(from, to: Station) -> int {
	d := (int(to) - int(from) + STATION_COUNT) % STATION_COUNT
	if d == 0 {
		d = STATION_COUNT
	}
	return d
}

is_ignorable :: proc(c: rune) -> bool {
	switch c {
	case '\n', '\r', ' ', '\t':
		return true
	}
	return false
}

map_char_to_station :: proc(c: rune) -> (station: Station, ok: bool) {
	switch c {
	case 'r':
		return .RED, true
	case 'o':
		return .ORANGE, true
	case 'y':
		return .YELLOW, true
	case 'g':
		return .GREEN, true
	case 'b':
		return .BLUE, true
	case 'v':
		return .VIOLET, true
	}
	return .RED, false
}

calculate_steps :: proc(program: []Station) -> int {
	current := Station.RED
	steps := 0
	for next in program {
		steps += distance(current, next)
		current = next
	}
	return steps
}

parse_program :: proc(input: string) -> (program: [dynamic]Station, ok: bool) {
	for c in input {
		if is_ignorable(c) {
			continue
		}
		station, valid := map_char_to_station(c)
		if !valid {
			delete(program)
			return nil, false
		}
		append(&program, station)
	}
	return program, true
}

part_1 :: proc(input: string) -> (steps: int, ok: bool) {
	program, valid := parse_program(input)
	if !valid {
		return 0, false
	}
	defer delete(program)

	steps = calculate_steps(program[:])

	assert(steps >= len(program) && steps <= STATION_COUNT * len(program))
	if len(program) > 0 {
		last := program[len(program) - 1]
		assert(steps % STATION_COUNT == int(last))
	}
	return steps, true
}

part_2 :: proc(input: string) -> (total: u64, ok: bool) {
	counts: [STATION_COUNT]int
	n := 0
	for c in input {
		if is_ignorable(c) {
			continue
		}
		station, valid := map_char_to_station(c)
		if !valid {
			return 0, false
		}
		counts[int(station)] += 1
		n += 1
	}

	order := [STATION_COUNT]Station{.RED, .VIOLET, .BLUE, .GREEN, .YELLOW, .ORANGE}

	prev := Station.RED
	for station in order {
		for _ in 0 ..< counts[int(station)] {
			total += u64(distance(prev, station))
			prev = station
		}
	}

	assert(total % STATION_COUNT == u64(int(prev)))
	assert(u64(n) <= total && total <= u64(STATION_COUNT * n))
	return total, true
}

run_part_1 :: proc(input: string) {
	if steps, ok := part_1(input); ok {
		fmt.println("Result part 1:", steps)
	} else {
		fmt.eprintln("Part 1: program contains an unknown character")
	}
}

run_part_2 :: proc(input: string) {
	if total, ok := part_2(input); ok {
		fmt.println("Result part 2:", total)
	} else {
		fmt.eprintln("Part 2: program contains an unknown character")
	}
}
