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
    function solve_common(inputs)

        return inputs
    end

    function solve_part_1(inputs)

        return nothing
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
lines = @getinputs(false)
inputs = AoC_2026_01.parse_inputs(lines)
counts = countmap(inputs)
top_3 = [k for (k, v) in sort(collect(counts), by = x -> x[2], rev = true)[1:min(3, end)]]
bottom_3 = [k for (k, v) in sort(collect(counts), by = x -> x[2], rev = false)[1:min(3, end)]]

println(prod(top_3))
println(prod(bottom_3))


183804900
205555632