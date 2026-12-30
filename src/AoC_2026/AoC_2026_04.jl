module AoC_2026_04
    using AdventOfCode
    const AoC = AdventOfCode

    const ANY = codeunits("?")[1] # `?` = 0x3f

    function stripends(str::String, pat::UInt8 = ANY)
        letters = codeunits(str)
        firstidx = findfirst(!=(pat), letters)
        isnothing(firstidx) && return empty(letters)

        lastidx = findlast(!=(pat), letters)
        return @view letters[firstidx:lastidx]
    end

    function shortest_barcode(pattern::String)::Int64
        letters = stripends(pattern, ANY)
        isempty(letters) && return 1 # Line has only `?`, any same letter barcode is valid

        d = zeros(UInt8, length(letters))

        # Loop through various lengths of patterns
        for n in 1 : length(letters)-1
            fill!(d, ANY)
            clashes = false

            for idx in eachindex(letters)
                # Skip `?`
                @inbounds current = letters[idx]
                letters[idx] == ANY && continue

                # Index of each letters mod N must be unique for that letter
                k = mod(idx, n) + 1
                @inbounds existing = d[k]
                if existing == ANY
                    @inbounds d[k] = current
                elseif existing != current
                    clashes = true
                    break;
                end
            end

            clashes && continue
            return n
        end

        return length(letters)
    end

    function solve_part_1(inputs)
        total = 0
        for line in inputs
            total += shortest_barcode(line)
        end
        return total
    end

    solve_part_2(inputs) = shortest_barcode(join(inputs))

    function solve(btest::Bool = false; use_input_cache::Bool = false)::Tuple{Any, Any}
        lines  = @getinputs(btest, "", use_input_cache)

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
