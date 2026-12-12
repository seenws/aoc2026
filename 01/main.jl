function part1(input)
    lines = split(strip(input), '\n')
    counts = Dict{Int, Int}()

    for line in lines
        n = parse(Int, line)
        counts[n] = get(counts, n, 0) + 1
    end

    return prod(x -> x[1], sort!(collect(counts), by=x -> x[2], rev=true)[1:3])
end

function part2(input)
    lines = split(strip(input), '\n')
    counts = Dict{Int, Int}()

    for line in lines
        n = parse(Int, line)
        counts[n] = get(counts, n, 0) + 1
    end

    return prod(x -> x[1], sort!(collect(counts), by=x -> x[2])[1:3])
end

println(part1(read("input.txt", String)))
println(part2(read("input.txt", String)))
