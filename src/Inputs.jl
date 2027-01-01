@export const ByteLine = typeof(view(UInt8[], 1:0))

@export macro getinputs(btest::Union{Symbol, Expr, Bool} = false, extra::AbstractString = "",
        use_cache::Union{Symbol, Expr, Bool}=USE_INPUTS_CACHE,
        output_type::Union{Symbol, Expr} = :String
    )
    calling_file = String(__source__.file);
    @assert(!startswith(calling_file, "REPL"), "Cannot use @getinputs macro from REPL. Use getinputs(day, year, btest; use_cache).")
    ex = quote
        getinputs($(calling_file), $(esc(btest)), $(esc(extra)); use_cache=$(esc(use_cache)), output_type = $(esc(output_type)))
    end
    # @show ex
end

_time_to_puzzle_unlock(day::Integer, year::Integer=DEFAULT_YEAR)::Dates.Millisecond = (Dates.DateTime(year, 12, day) - (Dates.now(Dates.UTC) - TIMEZONE_OFFSET));
_is_puzzle_unlocked(day::Integer, year::Integer=DEFAULT_YEAR)::Bool = _time_to_puzzle_unlock(day, year) <= Dates.Millisecond(0);

_year_day_inputs_file(day::Integer, year::Integer, btest::Bool, extra::AbstractString = "")    = "in_$(year)--$(lpad(day,2,"0"))$(btest ? "_test" : "")$(extra).txt";
_year_day_inputs_path(day::Integer, year::Integer, btest::Bool, extra::AbstractString = "")        = joinpath(".", "inputs", string(year), _year_day_inputs_file(day, year, btest, extra));

@export create_empty_input_file(day::Integer, year::Integer = DEFAULT_YEAR, btest::Bool = false) = touch(_year_day_inputs_path(day, year, btest));

@export function get_day_year(filename::String)::Tuple{Int, Int}
    yydd = match(r"AoC_(\d\d\d\d)_(\d\d)", splitext(basename(filename))[1]);
    @assert(!=(yydd, nothing), "Wrong script file name format. Expected to be 'AoC_YY_DD.jl'")

    return (parse(Int, yydd[2]), parse(Int, yydd[1])); # (day, year)
end

@export function getinputs(solution_file::String, btest::Bool = false, extra::AbstractString = "";
        use_cache::Bool = USE_INPUTS_CACHE, output_type::Type{T} = String
    )::Vector{T} where {T <: Union{String, ByteLine}}

    getinputs(get_day_year(solution_file)..., btest, extra; use_cache = use_cache, output_type = output_type);

end

@export function getinputs(day::Integer, year::Integer = DEFAULT_YEAR, btest::Bool = false, extra::AbstractString = "";
        use_cache::Bool = USE_INPUTS_CACHE, output_type::Type{T} = String
    )::Vector{T} where {T <: Union{String, ByteLine}}

    filepath = _year_day_inputs_path(day, year, btest, extra);

    if use_cache
        cache = T === String ? _input_cache_string : _input_cache_bytes
        if haskey(cache, filepath)
            return copy(cache[filepath])
        end
    end

    # isfile(filepath) || _download_inputs(day, year, btest);

    lines = faster_readlines(filepath, output_type)
    if use_cache
        cache[filepath] = copy(lines)
    end

    return lines
end

@export function fast_readlines(filepath::String)::Vector{String}
    io = open(filepath, "r")
    lines = String[]  # Preallocate storage for lines
    while !eof(io)
        push!(lines, readline(io))  # Read lines directly
    end
    close(io)
    return lines
end

@export function faster_readlines(filepath::String, ::Type{T} = String)::Vector{T} where {T <: Union{String, ByteLine}}
    bytes = read(filepath)
    nBytes = length(bytes)

    # Count lines and account for a missing final newline
    nLines = count(==(0x0a), bytes)
    nLines += nBytes > 0 && bytes[end] != 0x0a

    LineType = T === String ? String : ByteLine
    lines = Vector{LineType}(undef, nLines)

    # Construct a line according to the requested output type
    make_line(firstidx, lastidx) = if T === String
        unsafe_string(pointer(bytes, firstidx), lastidx-firstidx+1)
    else
        view(bytes, firstidx:lastidx)
    end

    firstidx = 1
    lineidx = 1

    GC.@preserve bytes begin
        @inbounds for idx in eachindex(bytes)
            bytes[idx] != 0x0a && continue # Skip until `\n`

            lastidx = idx - 1

            # Handle Windows CRLF line endings
            if lastidx >= firstidx && bytes[lastidx] == 0x0d
                lastidx -= 1
            end

            lines[lineidx] = make_line(firstidx, lastidx)
            lineidx += 1
            firstidx = idx + 1
        end

        # Handle the final line without a newline
        if firstidx <= nBytes
            @inbounds lines[lineidx] = make_line(firstidx, nBytes)
        end
    end

    return lines
end

const _input_cache_string = Dict{String,Vector{String}}()
const _input_cache_bytes = Dict{String,Vector{ByteLine}}()

function _clear_input_cache()
    empty!(_input_cache_string)
    empty!(_input_cache_bytes)
end

function _download_inputs(day::Integer, year::Integer, btest::Bool)
    _is_puzzle_unlocked(day, year) || Base.error("$(year) day $(day) has not been released yet - $(_time_to_puzzle_unlock(day, year)) left...")
    
    filepath = _year_day_inputs_path(day, year, btest);
    if btest
        create_empty_input_file(day, year, btest);
        Base.error("Cannot automatically download test inputs, paste manually to $(filepath)")
    end
    
    @warn(filepath)
    create_empty_input_file(day, year, btest);
    Base.error("Downloading inputs is not implemented yet.")
end
