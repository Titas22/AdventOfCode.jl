module AdventOfCode
    using Revise
    using Profile
    using BenchmarkTools
    using InlineExports
    using JET
    import Dates

    const TIMEZONE_OFFSET       = Dates.Hour(5); # Advent of Code problem is available @ midnight EST (UTC-5)
    const DEFAULT_YEAR          = Dates.year(Dates.today()) - (Dates.value(Dates.Month(Dates.today())) > 10 ? 0 : 1);
    const DEFAULT_SOLVED_DAYS   = 1:25;

    const USE_INPUTS_CACHE      = false;

    include("Inputs.jl")
    
    include("Benchmarks.jl")

    
    
    @export lines2charmat(a::Vector{<:AbstractString}) = [a[i][j] for i=1:length(a), j=1:length(first(a))]

    @export function lines2bytemat(lines::Vector{<:AbstractString})
        rows = length(lines)
        cols = maximum(sizeof, lines)
        @assert cols == minimum(sizeof, lines) "This function is meant for square inputs (num_rows == num_cols)"

        mat = fill(UInt8(' '), (rows, cols))
        for ii = eachindex(lines)
            line = codeunits(lines[ii])
            for jj in eachindex(line)
                mat[ii, jj] = line[jj]
            end
        end

        return mat
    end

    @export function split_at_empty_lines(lines::Vector{String})::Vector{Vector{String}}
        inputs          = Vector{Vector{String}}()
        current_block    = String[]
        for line in lines
            if isempty(line)
                push!(inputs, current_block)
                current_block = String[]
            else
                push!(current_block, line)
            end
        end
        push!(inputs, current_block)
        return inputs
    end

    @export function number_of_digits(b::Int)::Int
        b < 10 && return 1;
        b < 100 && return 2;
        b < 1000 && return 3;
        b < 10000 && return 4;
        b < 100000 && return 5;
        b < 1000000 && return 6;
        b < 10000000 && return 7;
        b < 100000000 && return 8;
        b < 1000000000 && return 9;
        b < 10000000000 && return 10;
        b < 100000000000 && return 11;
        b < 1000000000000 && return 12;
        return floor(Int, log10(b)) + 1; # Backup
    end

    @export function parse_uint_unsafe(line::AbstractVector{UInt8})::Int64
        value = Int64(0)

        for byte in line
            value = 10 * value + Int64(byte - 0x30)
        end
        return value
    end

    @export @inline function parse_int_ascii(s::AbstractString)::Int
        cu = codeunits(s)  # UInt8 view, avoids Unicode indexing
        num_chars = length(cu)
        num_chars == 0 && error("empty string in parse_int_ascii")

        is_negative = false
        idx = 1

        # optional sign
        b = cu[idx]
        if b == UInt8('+') # '+' = 0x2b
            idx += 1
        elseif b == UInt8('-') # '-' = 0x2d
            is_negative = true
            idx += 1
        end

        val::Int = 0
        @inbounds @simd for jdx in idx:num_chars
            d = cu[jdx] - UInt8('0')  # '0' = 0x30
            d > 9 && error("non-digit in parse_int_ascii: $(Char(cu[jdx]))")
            val = val * 10 + d
        end

        return is_negative ? -val : val
    end

end # module AdventOfCode
