module AoC_2026_05
    using AdventOfCode
    const AoC = AdventOfCode
    const LINE_TYPE = String # String or ByteLine

    abstract type AbstractButton end

    struct Multiply <: AbstractButton
        by::Int64
    end
    struct Divide <: AbstractButton
        by::Int64
    end
    struct Append <: AbstractButton
        with::Int64
    end
    struct Replace <: AbstractButton
        from::Int64
        to::Int64
    end
    struct Backspace <: AbstractButton end
    struct Octal <: AbstractButton end

    const Button = Union{Multiply, Divide, Append, Replace, Backspace, Octal}

    press(btn::Multiply, input::Int64)::Int64 = input * btn.by
    press(btn::Divide, input::Int64)::Int64 = input ÷ btn.by
    press(btn::Append, input::Int64)::Int64 = input * 10 + btn.with
    press(::Backspace, input::Int64)::Int64 = input ÷ 10

    function press(btn::Replace, input::Int64)::Int64
        input == 0 && return btn.from == 0 ? btn.to : input

        newValue = 0
        ndig = 1
        while input > 0
            input, digit = divrem(input, 10)
            newValue += (digit == btn.from ? btn.to : digit) * ndig
            ndig *= 10
        end
        return newValue
    end

    function press(::Octal, input::Int64)::Int64
        octal = 0
        ndig = 1
        while input > 0
            octal += (input & 7) * ndig
            input >>= 3
            ndig *= 10
        end
        return octal
    end

    function press_guarded(btn::Button, input::Int64)::Int64
        value = press(btn, input)
        return value < 10000 ? value : input
    end

    function create_button(strButton::AbstractString)::Button
        if strButton[2] == '*' # multiply
            value = parse(Int64, strButton[3:end-1])
            return Multiply(value)
        elseif strButton[2] == '/' # divide
            value = parse(Int64, strButton[3:end-1])
            return Divide(value)
        elseif strButton[2] == 'o' # octal
            return Octal()
        elseif strButton[2] == 'b' # backspace
            return Backspace()
        elseif contains(strButton, "->")
            values = split(strButton,"->")
            from = parse(Int64, values[1][2:end])
            to = parse(Int64, values[2][1:end-1])
            return Replace(from, to)
        else # Simple number
            value = parse(Int64, strButton[2:end-1])
            return Append(value)
        end
    end

    function parse_inputs(lines::Vector{String})::Vector{Button}
        line = first(lines)
        strButtons = split(line, ' ')
        buttons = Button[]
        sizehint!(buttons, length(strButtons))

        for strButton in strButtons
            button = create_button(strButton)
            push!(buttons, button)
        end
        return buttons
    end

    function solve_part_1(buttons::Vector{Button})
        values = Int64[]
        nb = length(buttons)
        sizehint!(values, nb * (nb+1) * (nb+1))

        for btn1 in buttons, btn2 in buttons, btn3 in buttons
            value::Int64 = 0

            value = press(btn1, value)
            push!(values, value)

            value = press(btn2, value)
            push!(values, value)

            value = press(btn3, value)
            push!(values, value)
        end
        unique_values = unique(values)
        return sum(unique_values)
    end

    function solve_part_2(buttons::Vector{Button})
        achieved_values = fill(false, 10000)
        achieved_values[1] = true
        total = Int64(0)
        q = [Int64(0)]

        @inbounds while !isempty(q)
            input = popfirst!(q)
            for button in buttons
                output = press_guarded(button, input)

                achieved_values[output+1] && continue

                achieved_values[output+1] = true
                push!(q, output)
                total += output
            end
        end

        return total
    end

    function solve(btest::Bool = false; use_input_cache::Bool = false)::Tuple{Any, Any}
        lines  = @getinputs(btest, "", use_input_cache, LINE_TYPE)
        # lines2      = @getinputs(btest, "_2", use_input_cache, LINE_TYPE) # Use if 2nd problem test case inputs are different
        buttons      = parse_inputs(lines)

        part1       = solve_part_1(buttons)
        part2       = solve_part_2(buttons)

        return (part1, part2);
    end

    # @time (part1, part2) = solve(true) # Test
    @time (part1, part2) = solve()
    println("\nPart 1 answer: $(part1)")
    println("\nPart 2 answer: $(part2)\n")
end

# 23141
# 40354128
