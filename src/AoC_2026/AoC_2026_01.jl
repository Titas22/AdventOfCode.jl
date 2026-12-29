module AoC_2026_01
    using AdventOfCode
    using StatsBase
    const AoC = AdventOfCode

    function parse_inputs(lines::Vector{String})::Vector{Int64}
        inputs  = Int[];
        sizehint!(inputs, length(lines));
        for line in lines

            push!(inputs, parse(Int64, line));
        end

        return inputs;
    end

    function solve_common(inputs)::Vector{Pair{Int64, Int64}}
        counts = countmap(inputs)
        counts_sorted = collect(counts)
        sort!(counts_sorted, by = x -> x[2], rev = true)
        return counts_sorted
    end

    solve_part_1(counts_sorted::Vector{Pair{Int64, Int64}}) = prod((x->x[1]).(counts_sorted[1:3]))
    solve_part_2(counts_sorted::Vector{Pair{Int64, Int64}}) = prod((x->x[1]).(counts_sorted[end-2:end]))

    function solve(btest::Bool = false; use_input_cache::Bool = false)::Tuple{Any, Any}
        lines  = @getinputs(btest, "", use_input_cache)
        # lines2      = @getinputs(btest, "_2") # Use if 2nd problem test case inputs are different
        inputs      = parse_inputs(lines)
        counts_sorted    = solve_common(inputs)
        
        part1       = solve_part_1(counts_sorted)
        part2       = solve_part_2(counts_sorted)

        return (part1, part2);
    end

    # @time (part1, part2) = solve(true) # Test
    @time (part1, part2) = solve()
    println("\nPart 1 answer: $(part1)")
    println("\nPart 2 answer: $(part2)\n")
end

# 183804900
# 205555632
