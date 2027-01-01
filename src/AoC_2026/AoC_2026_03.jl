module AoC_2026_03
    using AdventOfCode
    const AoC = AdventOfCode
    const LINE_TYPE = ByteLine # String or ByteLine

    function parse_inputs(lines::Vector{LINE_TYPE})
        rows = length(lines)
        cols = length(first(lines))

        btree = fill(false, rows, cols)
        tree_rows = [Int[] for _ in 1:cols]
        tree_counts = zeros(UInt8, rows, cols)

        @inbounds for jj in 1:cols
            rows = tree_rows[jj]
            nTrees = UInt8(0)

            for ii in eachindex(lines)
                if lines[ii][jj] == 0x23 # '#'
                    btree[ii, jj] = true
                    nTrees += 1
                    push!(rows, ii)
                end
                tree_counts[ii, jj] = nTrees
            end
        end

        return btree, tree_rows, tree_counts
    end

    function solve_common(btrees::Matrix{Bool}, tree_rows::Vector{Vector{Int}}, tree_counts::Matrix{UInt8})::Tuple{Int, Int}
        (rows, cols) = size(btrees)
        part1, part2 = 0, 0

        # Iterate through existing trees
        @inbounds for col in 1:cols-1
            for row in tree_rows[col]
                row == rows && break

                max_dy = min(cols-col-1, row-1)

                for dy in 0 : max_dy
                    new_col = col + dy
                    possible_rows = tree_rows[new_col]

                    # Find the valid candidate range
                    maxrow = min(rows, row+cols-new_col)
                    firstidx = Int(tree_counts[row, new_col]) + 1
                    lastidx = Int(tree_counts[maxrow, new_col])

                    for idx in firstidx : lastidx
                        dx = possible_rows[idx] - row

                        btrees[row+dx-dy, col+dy+dx] || continue
                        btrees[row-dy, col+dx] || continue
                        part2 += 1

                        dy == 0 || continue
                        part1 += 1
                    end

                end
            end
        end

        return part1, part2
    end

    function solve(btest::Bool = false; use_input_cache::Bool = false)::Tuple{Any, Any}
        lines  = @getinputs(btest, "", use_input_cache, LINE_TYPE)
        # lines  = @getinputs(btest, "_2", use_input_cache, LINE_TYPE) # Use if 2nd problem test case inputs are different
        btrees, tree_rows, tree_counts = parse_inputs(lines)

        (part1, part2) = solve_common(btrees, tree_rows, tree_counts)

        return (part1, part2);
    end

    # @time (part1, part2) = solve(true) # Test
    @time (part1, part2) = solve()
    println("\nPart 1 answer: $(part1)")
    println("\nPart 2 answer: $(part2)\n")
end

# 364
# 1594
