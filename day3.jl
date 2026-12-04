using Test
using LinearAlgebra

#--- Puzzle Input
test_input = read("input/day3_test.txt", String)
input      = read("input/day3.txt",      String)


#--- Puzzle Solutions
"Day 3 Part 1"
function part1(input::String)
	forestmap = String.(stack(map(r -> split(r, ""), split(input))))
	squares = 0
	for (x, y) in Tuple.(findall(==("#"), forestmap))
		m1, m2 = size(forestmap)
		for side_length in 1:min(m1 - x, m2 - y)
			c2 = forestmap[x, y + side_length]
			c3 = forestmap[x + side_length, y]
			c4 = forestmap[x + side_length, y + side_length]
			if all(==("#"), [c2, c3, c4])
				squares += 1
			end
		end
	end
    squares
end

"Day 3 Part 2"
function part2(input::String)
	forestmap = String.(stack(map(r -> split(r, ""), split(input))))
	corners = collect(Tuple.(findall(==("#"), forestmap)))
	squares = []

	for c1 in corners
		for c2 in corners
			for c3 in corners
				if length(unique([c1, c2, c3])) == 3
					if dot(c2 .- c1, c3 .- c1) == 0
						if norm(c2 .- c1) == norm(c3 .- c1)
							c4 = c3 .+ (c2 .- c1)
							if get(forestmap, c4, ".") == "#"
								push!(squares, sort!([c1, c2, c3, c4]))
							end
						end
					end
				end
			end
		end
	end
	Set(squares) |> length
end


#--- Tests
@test part1(test_input) == 1
@test part2(test_input) == 5


#--- Results
part1(input), part2(input)
