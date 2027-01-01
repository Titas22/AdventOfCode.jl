module AoC_2026_04
    using AdventOfCode
    const AoC = AdventOfCode
    const LINE_TYPE = ByteLine # String or ByteLine

    const ANY = codeunits("?")[1] # `?` = 0x3f

    function shortest_barcode(letters::AbstractVector{UInt8})::Int64
        nLetters = length(letters)
        nLetters == 0 && return 1 # Line has only `?`, any same letter barcode is valid

        # Loop through various lengths of patterns
        @inbounds for n in 1 : nLetters-1
            clashes = false

            # Letters sharing the same index mod N must not clash
            for startidx in 1 : min(n, nLetters-n)
                letter = letters[startidx]

                for idx in startidx+n : n : nLetters
                    current = letters[idx]

                    # Skip `?`
                    current == ANY && continue

                    if letter == ANY
                        letter = current
                    elseif letter != current
                        clashes = true
                        break;
                    end
                end

                clashes && break
            end

            clashes && continue
            return n
        end

        return nLetters
    end

    function solve_part_1(inputs::Vector{<:AbstractVector{UInt8}})
        total = 0
        for line in inputs
            total += shortest_barcode(line)
        end
        return total
    end

    function solve_part_2(inputs::Vector{<:AbstractVector{UInt8}})
        merged_input = reduce(vcat, inputs)
        return shortest_barcode(merged_input)
    end

    function solve(btest::Bool = false; use_input_cache::Bool = false)::Tuple{Any, Any}
        lines  = @getinputs(btest, "", use_input_cache, LINE_TYPE)

        part1       = solve_part_1(lines)
        part2       = solve_part_2(lines)

        return (part1, part2);
    end

    # @time (part1, part2) = solve(true) # Test
    @time (part1, part2) = solve()
    println("\nPart 1 answer: $(part1)")
    println("\nPart 2 answer: $(part2)\n")
end

# 8078
# 1857
