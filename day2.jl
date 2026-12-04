using DataFrames, ShiftedArrays, TidierData

distance_dict = Dict()

for c1 in "roygbv"
    for c2 in "roygbv"
        distance_dict[(c1, c2)] = length(match(Regex(c1 * ".*?" * c2), "roygbvroygbv").match) - 1
    end
end

lookup(x, y) = distance_dict[(only(x), only(y))]
lookup(x::Missing, y) = distance_dict[('r', only(y))]

function p1(input::String)
    df = DataFrame(v = split(input, ""))
    transform!(df, :v => ShiftedArrays.lag => :vl)
    sum(lookup.(df.vl, df.v))
end

p1(readlines("data/2.txt")[1])
cycle_length(s) = findfirst(==(s), split("rvbgyo", "")) - 1

function p2(input::String)
    df = @chain DataFrame(l = split(input, "")) begin
        @count l
        @mutate(c = cycle_length(l))
        @summarize(ans = sum(n)*6 - maximum(c))
    end
end

p2(readlines("data/2.txt")[1])

