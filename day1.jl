using Test

#--- Puzzle Input
test_input  = read("input/day1_test.txt", String)
input       = read("input/day1.txt",      String)


#--- Puzzle Solutions
"Day 1 Part 1"
function part1(input::String)
	ids = parse.(Int, split(input))
	id_counts = map(unique(ids)) do id
		(id, count(==(id), ids))
	end
	sort!(id_counts; by=last, rev=true)
	reduce(*, first.(id_counts[1:3]))
end

"Day 1 Part 2"
function part2(input::String)
	ids = parse.(Int, split(input))
	id_counts = map(unique(ids)) do id
		(id, count(==(id), ids))
	end
	sort!(id_counts; by=last)
	reduce(*, first.(id_counts[1:3]))
end


#--- Tests
@test part1(test_input) == 186276
@test part2(test_input) == 193050


#--- Results
part1(input), part2(input)

