module AoC_2026_03
    using AdventOfCode
    const AoC = AdventOfCode

    function parse_inputs(lines::Vector{String})
        rows = length(lines)
        cols = length(first(lines))
        btree = fill(false, rows, cols)
        @inbounds for ii in eachindex(lines)
            line = codeunits(lines[ii])
            for jj in eachindex(line)
                @inbounds btree[ii, jj] = line[jj] == 0x23 # '#'
            end
        end
        return btree
    end

    function solve_common(inputs)

        return inputs
    end

    function solve_part_1(inputs)
        (rows, cols) = size(btrees)
        squares = 0
        for row in 1:rows-1, col in 1:cols-1
            btrees[row, col] || continue
            max_side = min(cols-col, rows-row)
            for dx in 1 : max_side
                btrees[row, col+dx] || continue
                btrees[row+dx, col] || continue
                btrees[row+dx, col+dx] || continue
                squares += 1
            end
        end

        return squares
    end

    function solve_part_2(inputs)

        return nothing
    end

    function solve(btest::Bool = false; use_input_cache::Bool = false)::Tuple{Any, Any}
        lines  = @getinputs(btest, "", use_input_cache)
        # lines2      = @getinputs(btest, "_2") # Use if 2nd problem test case inputs are different
        inputs      = parse_inputs(lines)

        solution    = solve_common(inputs)
        part1       = solve_part_1(solution)
        part2       = solve_part_2(solution)

        return (part1, part2);
    end

    @time (part1, part2) = solve(true) # Test
    # @time (part1, part2) = solve()
    println("\nPart 1 answer: $(part1)")
    println("\nPart 2 answer: $(part2)\n")
end

# 364
