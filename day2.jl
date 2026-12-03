using Test

#--- Puzzle Input
test_inputs = read("input/day2_test.txt", String) |> split .|> String
input       = read("input/day2.txt",      String)


#--- Puzzle Solutions
"Day 2 Part 1"
function part1(input::String)
	program = parse.(
		Int, 
		split(
			replace(
				input |> strip, 
				"r" => 0, 
				"o" => 1, 
				"y" => 2,
				"g" => 3, 
				"b" => 4,
				"v" => 5
			), 
			""
		)
	)
	distance = 0
	position = 0
	for move in program
		step = ifelse(move - position == 0, 6, mod(move - position, 6))
		position = mod(position + step, 6)
		distance += step
	end
	distance
end

"Day 2 Part 2"
function part2(input::String)
	program = parse.(
		Int, 
		split(
			replace(
				input |> strip, 
				"r" => 0, 
				"o" => 1, 
				"y" => 2,
				"g" => 3, 
				"b" => 4,
				"v" => 5
			), 
			""
		)
	)

	new_program = [program[1]]
	deleteat!(program, 1)

	while length(program) > 0
		if length(program) == 1
			push!(new_program, program[1])
			deleteat!(program, 1)
		else
			a = new_program[end]
			distances = mod.(deepcopy(program) .- a, 6)
			distances[findall(==(0), distances)] .+= 6
			b = argmax(distances)
			push!(new_program, program[b])
			deleteat!(program, b)
		end
	end
	
	distance = 0
	position = 0
	for move in new_program
		step = ifelse(move - position == 0, 6, mod(move - position, 6))
		position = mod(position + step, 6)
		distance += step
	end
	distance
end


#--- Tests
@test part1(test_inputs[1]) == 16
@test part1(test_inputs[2]) == 11
@test part1(test_inputs[3]) == 30
@test part1(test_inputs[4]) == 35
@test part2(test_inputs[5]) == 32
#@test part2(test_inputs[6]) == 33
#@test part2(test_inputs[7]) == 55
@test part2(test_inputs[8]) == 103


#--- Results
part1(input), part2(input)
