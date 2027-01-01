module AoC_2026_03
    using AdventOfCode
    const AoC = AdventOfCode
    const LINE_TYPE = ByteLine # String or ByteLine

    function parse_inputs(lines::Vector{LINE_TYPE})
        rows = length(lines)
        cols = length(first(lines))
        btree = fill(false, rows, cols)
        @inbounds for ii in eachindex(lines)
            line = lines[ii]
            for jj in eachindex(line)
                @inbounds btree[ii, jj] = line[jj] == 0x23 # '#'
            end
        end
        return btree
    end

    @inline function is_square(btrees::Matrix{Bool}, row::Int64, col::Int64, dx::Int64, rot::Int64):Bool
        @inbounds btrees[row+rot, col+dx] || return false
        @inbounds btrees[row+dx, col-rot] || return false
        @inbounds return btrees[row+dx+rot, col+dx-rot]
    end

    function solve_part_1(btrees::Matrix{Bool})
        (rows, cols) = size(btrees)
        square_squares = 0

        for row in 1:rows-1, col in 1:cols-1
            btrees[row, col] || continue
            max_side = min(cols-col, rows-row)
            for dx in 1 : max_side
                is_square(btrees, row, col, dx, 0) || continue
                square_squares += 1
            end
        end

        return square_squares
    end

    function solve_part_2(btrees::Matrix{Bool})
        (rows, cols) = size(btrees)
        squares = 0

        @inbounds for row in 1:rows-1, col in 1:cols-1
            btrees[row, col] || continue
            max_dy = min(cols-col-1, row-1)
            for dy in 1 : max_dy
                max_dx = min(rows-row, cols-col-dy)

                for dx in 1 : max_dx
                    btrees[row+dx, col+dy] || continue
                    btrees[row+dx-dy, col+dy+dx] || continue
                    btrees[row-dy, col+dx] || continue
                    squares += 1

                    # println("Square: [$row, $col] -> [$(row+dx), $(col+dy)] -> [$(row+dx-dy), $(col+dy+dx)] -> [$(row-dy), $(col+dx)]")
                end
            end
        end

        return squares
    end

    function solve(btest::Bool = false; use_input_cache::Bool = false)::Tuple{Any, Any}
        lines  = @getinputs(btest, "", use_input_cache, LINE_TYPE)
        # lines  = @getinputs(btest, "_2", use_input_cache, LINE_TYPE) # Use if 2nd problem test case inputs are different
        btrees = parse_inputs(lines)

        part1       = solve_part_1(btrees)
        part2       = part1 + solve_part_2(btrees)

        return (part1, part2);
    end

    # @time (part1, part2) = solve(true) # Test
    @time (part1, part2) = solve()
    println("\nPart 1 answer: $(part1)")
    println("\nPart 2 answer: $(part2)\n")
end

# 364
# 1594