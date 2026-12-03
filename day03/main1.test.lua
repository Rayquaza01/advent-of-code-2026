-- failed p1 attempt using combinations

function distance(p1, p2)
	return (p2.y - p1.y) ^ 2 + (p2.x - p1.x) ^ 2
end

points = {}
y = 1
for line in io.read("a"):gmatch("(%p+)") do
	x = 1
	for col in line:gmatch("(%p)") do
		if col == "#" then
			table.insert(points, {x=x, y=y})
		end

		x = x + 1
	end

	y = y + 1
end



squares = 0
for i = 1, #points - 3 , 1 do
	for j = i + 1, #points - 2, 1 do
		for k = j + 1, #points - 1, 1 do
			for l = k + 1, #points, 1 do
				pi = points[i]
				pj = points[j]
				pk = points[k]
				pl = points[l]
				-- ij, jl, ik, kl

				ij = distance(pi, pj)
				jl = distance(pj, pl)
				ik = distance(pi, pk)
				kl = distance(pk, pl)


				if ij == jl and kl == ik and ij == kl then
					if pi.y == pj.y and pk.y == pl.y and pi.x == pk.x and pj.x == pl.x then
						squares = squares + 1

						-- print(pi, pj, pk, pl)
						print(("(%d, %d)"):format(pi.x, pi.y))
						print(("(%d, %d)"):format(pj.x, pj.y))
						print(("(%d, %d)"):format(pk.x, pk.y))
						print(("(%d, %d)"):format(pl.x, pl.y))
						print(ij, jl, kl, kl)
					end
				end
			end
		end
	end
end
print(squares)
