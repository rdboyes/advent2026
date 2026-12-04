parse_grid(input) = permutedims(hcat(split.(input, "")...))
mat = parse_grid(readlines("data/3.txt"))

global p1 = 0
global p2 = 0

for i in 1:size(mat, 2)
    for j in 1:size(mat, 1)
        if mat[i, j] == "#"

            for l in i:size(mat, 2)
                for k in (j+1):size(mat, 1)
                    if k - j + l <= size(mat, 2) &&
                        j - (l-i) > 0 &&
                        mat[l,k] == "#" &&
                        mat[i + (k-j) + (l-i), j - (l-i) + (k-j)] == "#" &&
                        mat[i + (k-j), j - (l-i)] == "#"
                            i == l && global p1 = p1 + 1
                            global p2 = p2 + 1
                    end
                end
            end

        end
    end
end

println(p1)
println(p2)