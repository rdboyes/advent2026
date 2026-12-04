function solve(str)
    p = [findall(k, str) for k in "roygbv" if findall(k, str) != []]
    isempty(p) && return 1

    for l in length(keys(p)):length(str) 
        allunique(vcat([unique(v .% l) for v in p]...)) && return l
    end
end

lines = readlines("data/4.txt")
p1(lines) = sum(solve.(lines)) # Part 1
p2(lines) = solve(*(lines...)) # Part 2