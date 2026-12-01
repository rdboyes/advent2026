using TidierData, DataFrames

str_to_int(x::AbstractString) = parse(Int, x)
str_to_int(x::Vector{String}) = parse.(Int, x) 

df = @chain DataFrame(l = readlines("data/1.txt")) begin
    @count l
    @arrange desc(n)
    @slice(1:3, n() - 2:n())
    @mutate(part = row_number() > 3, l = str_to_int(l))
    @group_by(part)
    @summarize(ans = ~prod(l))
end

