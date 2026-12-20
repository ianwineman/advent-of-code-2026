using Chain

#--- Puzzle Input
input = read("input/day6.txt", String)


#--- Puzzle Solutions
"Day 6 Part 1"
function part1(input::String)
	ids = @chain input begin
		split
		map(s -> split(s, r"[-,]"), _)
		Iterators.flatten
		map(s -> parse(Int, s), _)
		unique
	end

	edges = Dict(id => [] for id in ids)

	for line in split(input)
		pre, post = String.(split(line, "-"))
		pre = parse(Int, pre)
		posts = String.(split(post, ","))
		for p in posts
			p = parse(Int, p)
			push!(edges[pre], p)
			push!(edges[p], pre)
		end
	end

	while true
		edge_ids = [k for k in keys(edges) if length(edges[k]) <= 3]

		for ei in edge_ids
			delete!(edges, ei)

			for k in keys(edges)
				deleteat!(edges[k], findall(==(ei), edges[k]))
			end
		end

		if length(edges) == 1
			return first(keys(edges))
		end
	end
end

"Day 6 Part 2"
function part2(input)
	ids = @chain input begin
		split
		map(s -> split(s, r"[-,]"), _)
		Iterators.flatten
		map(s -> parse(Int, s), _)
		unique
	end

	edges = Dict(id => [] for id in ids)

	for line in split(input)
		pre, post = String.(split(line, "-"))
		pre = parse(Int, pre)
		posts = String.(split(post, ","))
		for p in posts
			p = parse(Int, p)
			push!(edges[pre], p)
			push!(edges[p], pre)
		end
	end

	e2 = deepcopy(edges)

	while true
		edge_ids = [k for k in keys(edges) if length(edges[k]) <= 3]

		for ei in edge_ids
			delete!(edges, ei)

			for k in keys(edges)
				deleteat!(edges[k], findall(==(ei), edges[k]))
			end
		end

		if length(edges) == 1
			break
		end
	end

	center = first(keys(edges))
	edges = e2
	side_length = Int(sqrt(length(edges)))
	grid = zeros(Int, side_length, side_length)

	i = Int(((side_length - 1) / 2) + 1)
	grid[i, i] = center

	n1 = first(edges[center])
	grid[i - 1, i] = first(edges[center])
	n2, n3 = [id for id in edges[center] if length(edges[n1] ∩ edges[id]) == 2]
	grid[i, i - 1] = n2
	grid[i, i + 1] = n3
	n4 = first(setdiff(edges[center], [n1, n2, n3]))
	grid[i + 1, i] = n4


	while any(==(0), grid)
		#println(count(==(0), grid))
		for (i, j) in Tuple.(CartesianIndices(grid))
			#    ##
			#    #.
			# (i, j) == .
			if get(grid, (i    , j    ), -1) == 0 &&
			   get(grid, (i    , j - 1), -1)  > 0 &&
			   get(grid, (i - 1, j    ), -1)  > 0 &&
			   get(grid, (i - 1, j - 1), -1)  > 0

			    sd = setdiff(edges[grid[i, j - 1]] ∩ edges[grid[i - 1, j]], [grid[i - 1, j - 1]])
				if length(sd) == 1
					grid[i, j] = first(sd)
				end
			end

			#    ##
			#    .#
			# (i, j) == .
			if get(grid, (i    , j    ), -1) == 0 &&
			   get(grid, (i    , j + 1), -1)  > 0 &&
			   get(grid, (i - 1, j    ), -1)  > 0 &&
			   get(grid, (i - 1, j + 1), -1)  > 0

			    sd = setdiff(edges[grid[i, j + 1]] ∩ edges[grid[i - 1, j]], [grid[i - 1, j + 1]])
				if length(sd) == 1
					grid[i, j] = first(sd)
				end
			end

			#    .#
			#    ##
			# (i, j) == .
			if get(grid, (i    , j    ), -1) == 0 &&
			   get(grid, (i    , j + 1), -1)  > 0 &&
			   get(grid, (i + 1, j    ), -1)  > 0 &&
			   get(grid, (i + 1, j + 1), -1)  > 0

			    sd = setdiff(edges[grid[i, j + 1]] ∩ edges[grid[i + 1, j]], [grid[i + 1, j + 1]])
			    if length(sd) == 1
					grid[i, j] = first(sd)
				end
			end

			#    #.
			#    ##
			# (i, j) == .
			if get(grid, (i    , j    ), -1) == 0 &&
			   get(grid, (i    , j - 1), -1)  > 0 &&
			   get(grid, (i + 1, j    ), -1)  > 0 &&
			   get(grid, (i + 1, j - 1), -1)  > 0

			    sd = setdiff(edges[grid[i, j - 1]] ∩ edges[grid[i + 1, j]], [grid[i + 1, j - 1]])
			    if length(sd) == 1
					grid[i, j] = first(sd)
				end
			end

			#     #
			#    ###
			#     .
			# (i, j) == .
			if get(grid, (i    , j    ), -1) == 0 &&
			   get(grid, (i - 1, j    ), -1)  > 0 &&
			   get(grid, (i - 1, j - 1), -1)  > 0 &&
			   get(grid, (i - 1, j + 1), -1)  > 0 &&
			   get(grid, (i - 2, j    ), -1)  > 0

			    sd = setdiff(edges[grid[i - 1, j]], [grid[i - 1, j - 1], grid[i - 1, j + 1], grid[i - 2, j]])
			    if length(sd) == 1
					grid[i, j] = first(sd)
				end
			end

			#     .
			#    ###
			#     #
			# (i, j) == .
			if get(grid, (i    , j    ), -1) == 0 &&
			   get(grid, (i + 1, j    ), -1)  > 0 &&
			   get(grid, (i + 1, j - 1), -1)  > 0 &&
			   get(grid, (i + 1, j + 1), -1)  > 0 &&
			   get(grid, (i + 2, j    ), -1)  > 0

			    sd = setdiff(edges[grid[i + 1, j]], [grid[i + 1, j - 1], grid[i + 1, j + 1], grid[i + 2, j]])
			    if length(sd) == 1
					grid[i, j] = first(sd)
				end
			end

			#     #
			#    ##.
			#     #
			# (i, j) == .
			if get(grid, (i    , j    ), -1) == 0 &&
			   get(grid, (i - 1, j - 1), -1)  > 0 &&
			   get(grid, (i + 1, j - 1), -1)  > 0 &&
			   get(grid, (i    , j - 1), -1)  > 0 &&
			   get(grid, (i    , j - 2), -1)  > 0

			    sd = setdiff(edges[grid[i, j - 1]], [grid[i - 1, j - 1], grid[i + 1, j - 1], grid[i, j - 2]])
			    if length(sd) == 1
					grid[i, j] = first(sd)
				end
			end

			#     #
			#    .##
			#     #
			# (i, j) == .
			if get(grid, (i    , j    ), -1) == 0 &&
			   get(grid, (i - 1, j + 1), -1)  > 0 &&
			   get(grid, (i + 1, j + 1), -1)  > 0 &&
			   get(grid, (i    , j + 1), -1)  > 0 &&
			   get(grid, (i    , j + 2), -1)  > 0

			    sd = setdiff(edges[grid[i, j + 1]], [grid[i - 1, j + 1], grid[i + 1, j + 1], grid[i, j + 2]])
			    if length(sd) == 1
					grid[i, j] = first(sd)
				end
			end
       end
	end

	A1 = grid
	A2 = rotr90(grid)
	A3 = rotr90(rotr90(grid))
	A4 = rotr90(rotr90(rotr90(grid)))
	A5 = transpose(grid)
	A6 = transpose(rotr90(grid))
	A7 = transpose(rotr90(rotr90(grid)))
	A8 = transpose(rotr90(rotr90(rotr90(grid))))

	for A in [A1, A2, A3, A4, A5, A6, A7, A8]
		d = findfirst(==(2), A) - findfirst(==(1), A)
		if CartesianIndex(29, 59) - CartesianIndex(47, 30) == d
			translation = CartesianIndex(47, 30) - findfirst(==(1), A)
			x, y = Tuple(findfirst(==(2026), A) + translation)
			return "$x,$y"
		end
	end
end

#--- Results
part1(input), part2(input)
