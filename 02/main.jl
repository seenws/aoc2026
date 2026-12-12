pattern = "roygbv"

function part1(input)
    current = 1
    distance = 0

    for c in strip(input)
        target = findfirst(==(c), pattern)
        distance += mod(target - current - 1, 6) + 1
        current = target
    end

    return distance
end

function part2(input)
    remaining = collect(strip(input))
    current = 1
    distance = 0

    while !isempty(remaining)
        distances = mod.(findfirst.(remaining, Ref(pattern)) .- current .- 1, 6) .+ 1
        idx = argmax(distances)

        distance += distances[idx]
        current = findfirst(==(remaining[idx]), pattern)
        deleteat!(remaining, idx)
    end

    return distance
end

println(part1(read("input.txt", String)))
println(part2(read("input.txt", String)))
