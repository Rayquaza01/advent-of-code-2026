-- goal: find squares. given one point, check with other points, and see if other corners exist at matching offset

-- 1515 too high
g = require("lib.grid")

points = {}
grid = {}
for line in io.read("a"):gmatch("(%p+)") do
	table.insert(grid, {})
	for col in line:gmatch("(%p)") do
		table.insert(grid[#grid], col)

		if col == "#" then
			table.insert(points, {y=#grid, x=#grid[#grid]})
		end
	end
end
height = #grid
width = #grid[1]

squares = 0

for i = 1, #points - 1, 1 do
	for j = i + 1, #points, 1 do
		p1 = points[i]
		p2 = points[j]

		deltay = p2.y - p1.y
		deltax = p2.x - p1.x

		-- print("Delta Y", deltay)
		-- print("Delta X", deltax)

		-- p1 is always top left corner, and p2 is always top right corner
		-- if deltax is 0, then p2 is bottom right, so skip
		-- if deltax is < 0, then p2 is to the left of p1, so skip
		if deltax >= 1 then
			p3 = { x=p1.x - deltay, y=p1.y + deltax }
			p4 = { x=p2.x - deltay, y=p2.y + deltax }

			if g.is_in_bounds(p3.x, p3.y, width, height) and g.is_in_bounds(p4.x, p4.y, width, height) then
				if grid[p3.y][p3.x] == "#" and grid[p4.y][p4.x] == "#" then
					print(("Found square with offset x=%d, y=%d"):format(deltax, deltay))
					squares = squares + 1
				end
			end
		end
	end
end

print(squares)
