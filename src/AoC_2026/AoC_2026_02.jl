module AoC_2026_02
    using AdventOfCode
    using StatsBase
    const AoC = AdventOfCode

    @inline charidx(c::Char) = Int(c) - Int('a') + 1

    const WAYPOINTS = collect("roygbv")
    const NUM_WAYPOINTS = length(WAYPOINTS)

    function map_distances()::Matrix{Int64}
        distances = zeros(Int64, 26, 26)

        for ii in eachindex(WAYPOINTS), jj in eachindex(WAYPOINTS)
            from = WAYPOINTS[ii]
            to = WAYPOINTS[jj]

            dist = mod(jj - ii-1, NUM_WAYPOINTS)+1
            setdist!(distances, from, to, dist)
        end

        return distances
    end

    @inline function setdist!(distances::Matrix{Int64}, from::Char, to::Char, d::Int64)
        @inbounds distances[charidx(from), charidx(to)] = d
    end

    @inline function getdist(distances::Matrix{Int64}, from::Char, to::Char)
        @inbounds return distances[charidx(from), charidx(to)]
    end

    parse_inputs(lines::Vector{String})::Vector{Char} = collect(lines[1])

    function solve_part_1(program::Vector{Char}, distances::Matrix{Int64})
        total_dist = 0
        from = 'r'
        for to in program
            dist = getdist(distances, from, to)
            total_dist += dist
            from = to
        end
        return total_dist
    end

    function solve_part_2(program::Vector{Char}, distances::Matrix{Int64})

        return nothing
    end

    function solve(btest::Bool = false; use_input_cache::Bool = false)::Tuple{Any, Any}
        lines  = @getinputs(btest, "", use_input_cache)
        # lines2      = @getinputs(btest, "_2") # Use if 2nd problem test case inputs are different
        program      = parse_inputs(lines)
        distances   = map_distances()

        part1       = solve_part_1(program, distances)
        part2       = solve_part_2(program, distances)

        return (part1, part2);
    end

    @time (part1, part2) = solve(true) # Test
    # @time (part1, part2) = solve()
    println("\nPart 1 answer: $(part1)")
    println("\nPart 2 answer: $(part2)\n")
end
lines = @getinputs(false)

# 3492

inputs = AoC_2026_02.parse_inputs(lines)

counts = countmap(inputs)