using Test

#--- Puzzle Input
test_input  = read("input/day4_test.txt", String)
test_input2 = read("input/day4_test2.txt", String)
input       = read("input/day4.txt",      String)

#--- Puzzle Solutions
function barcodeprint(instruction, len)
	d, r = divrem(len, length(instruction))
	return repeat(instruction, d) * instruction[1:r]
end

function barcodematch(damagedbarcode, barcode)
	!(match(Regex(replace(damagedbarcode, "?" => ".")), barcode) === nothing)
end

function findinstructions(damagedbarcode)
	u = String.(unique(split(damagedbarcode, "")))
	deleteat!(u, findall(==("?"), u))
	uc = length(u)
	if uc <= 1
		return 1
	else
		while last(damagedbarcode) == '?'
			damagedbarcode = chop(damagedbarcode)
		end

		for i in uc:(length(damagedbarcode) - 1)
			println("i=$i")
			x = map(t -> join(t), vec(collect(Iterators.product(fill(u, i)...))))

			for y in x
				if barcodematch(damagedbarcode, barcodeprint(y, length(damagedbarcode)))
					println(y)
					return i
				end
			end
		end
		return length(damagedbarcode) 
	end
end

"Day 4 Part 1"
function part1(input::String)
	barcodes = split(input)
	instructions = 0
	for b in barcodes
		instructions += findinstructions(b)
	end
	return instructions
end

"Day 4 Part 2"
function part2(input::String)
	barcode = replace(input, "\n" => "")
	findinstructions(barcode)
end


#--- Tests
@testset begin
	@test barcodeprint("vyr", 7) == "vyrvyrv"
	@test barcodematch("?y???rv", "vyrvyrv")
	@test findinstructions("?y???rv") == 3
	@test part1(test_input) == 16 
end

#--- Results
part1(input)#, part2(input)
