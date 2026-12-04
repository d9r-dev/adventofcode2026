package main

import "core:flags"
import "core:fmt"
import "core:os"
import "day1"
import "day2"
import "utils"

Options :: struct {
	day: string `args:"pos=0,required" usage:"the day to run"`,
	t:   bool `usage:"Use test file"`,
}

main :: proc() {
	opts: Options
	flags.parse_or_exit(&opts, os.args)

	data, error := utils.extract_input(opts.day, opts.t)
	if error != nil {
		fmt.eprintln("Could not read input")
		return
	}
	defer delete(data)

	switch opts.day {
	case "day1":
		{
			day1.run_part_1(data)
			day1.run_part_2(data)
		}

	case "day2":
		{
			day2.run_part_1(data)
			day2.run_part_2(data)
		}
	}

}
