module AoC_2025_09
    using AdventOfCode
    using PolygonOps
    using StaticArrays
    const AoC = AdventOfCode

    const Point = SVector{2, Int64}

    function parse_inputs(lines::Vector{String})

        corners = Point[]
        sizehint!(corners, lastindex(lines) + 1)
        for line in lines
            idx = findfirst(x->x==',', line)

            x = parse_int_ascii(line[1 : idx-1])
            y = parse_int_ascii(line[idx+1 : end])

            push!(corners, SVector(x, y))
        end
        push!(corners, corners[1])

        return corners
    end

    function get_range(from::Int64, to::Int64)
        if from > to
            range = (to + 1) : (from-1)
        else
            range = (from + 1) : (to-1)
        end
        return range
    end

    function is_edge_colored(from::Point, to::Point, polygon::Vector{Point})::Bool
        if from[1] == to[1]
            x = from[1]
            for y in get_range(from[2], to[2])
                p = Point(x, y)
                is_in_polygon(p, polygon) || return false
                # println("Y - Point $(p) in polygon")
            end
        else #if from[2] == to[2]
            y = from[2]
            for x in get_range(from[1], to[1])
                p = Point(x, y)
                is_in_polygon(p, polygon) || return false
                # println("X - Point $(p) in polygon")
            end
        end

        return true
    end

    is_in_polygon(p::Point, polygon::Vector{Point})::Bool = inpolygon(p, polygon; in=true, on=true, out=false)

    function all_tiles_colored(a::Point, c::Point, polygon)
        b = SVector(a[1], c[2])
        d = SVector(c[1], a[2])
        is_in_polygon(b, polygon) || return false
        is_in_polygon(d, polygon) || return false

        # println("Checking corners: $(a) -> $(b) -> $(c) -> $(d) -> $(a)")
        is_edge_colored(a, b, polygon) || return false
        is_edge_colored(b, c, polygon) || return false
        is_edge_colored(c, d, polygon) || return false
        is_edge_colored(d, a, polygon) || return false

        return true
    end

    function solve_common(polygon)
        max_area_1 = max_area_2 = 0
        n = lastindex(polygon)
        for ii in eachindex(polygon)
            a = polygon[ii]
            for jj in (ii + 1) : n
                c = polygon[jj]
                # println("\nTrying corners: $(a) - $(c)")
                ddiag = a - c
                area = abs((ddiag[1]+1) * (ddiag[2]+1))

                area > max_area_2 || continue
                # println("Checking for part 2")

                if all_tiles_colored(a, c, polygon)
                    # println("New max area: $(area)")
                    max_area_2 = area
                end

                area > max_area_1 || continue
                max_area_1 = area
            end
        end
        return (max_area_1, max_area_2)
    end

    function solve(btest::Bool = false; use_input_cache::Bool = false)::Tuple{Any, Any}
        lines   = @getinputs(btest, "", use_input_cache)
        corners = parse_inputs(lines)

        (part1, part2) = solve_common(corners)

        return (part1, part2);
    end

    @time (part1, part2) = solve(true) # Test
    # @time (part1, part2) = solve()
    println("\nPart 1 answer: $(part1)")
    println("\nPart 2 answer: $(part2)\n")
end

# 4744899849
# 1540157850 too low
# 4599552090 too high

using GLMakie
using StaticArrays
Makie.inline!(false)
lines = @getinputs(false)
polygon = AoC_2025_09.parse_inputs(lines)

f = Figure()
ax = Axis(f[1, 1])
lines!(ax, (x->x[1]).(polygon), (x->x[2]).(polygon), color = :black)
f

function solve_common2(polygon, ax, f)
    max_area_1 = max_area_2 = 0
    n = lastindex(polygon)
    p = lines!(ax, (x->x[1]).(polygon), (x->x[2]).(polygon), color = :tomato, linestyle = :dash)
    for ii in eachindex(polygon)
        a = polygon[ii]
        for jj in (ii + 1) : n
            c = polygon[jj]
            # println("\nTrying corners: $(a) - $(c)")
            ddiag = a - c
            area = abs((ddiag[1]+1) * (ddiag[2]+1))

            area > max_area_2 || continue
            # println("Checking for part 2")

            if AoC_2025_09.all_tiles_colored(a, c, polygon)
                # println("New max area: $(area)")
                max_area_2 = area
                b = SVector(a[1], c[2])
                d = SVector(c[1], a[2])
                delete!(ax, p)
                p = poly!(ax, [a, b, c, d, a])
                println("Sleeping...")
                sleep(1)
                f

            end

            area > max_area_1 || continue
            max_area_1 = area
        end
    end
    return (max_area_1, max_area_2)
end

solve_common2(polygon, ax, f)
# corners = AoC_2025_09.parse_inputs(lines)

# inside = [inpolygon(p, polygon; in=true, on=false, out=false) for p in points]

# a = corners[1]
# c = corners[2]
# ddiag = a - c

# rectangle = AoC_2025_09.generate_rectangle_points(a, c, ddiag)

# AoC_2025_09.all_tiles_colored(rectangle[1], corners)