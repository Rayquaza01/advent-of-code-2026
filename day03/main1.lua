-- goal: find squares. given one point, find another point on the same row, and check if two additional points exist at the other corners

-- 332 too high
g = require("lib.grid")

grid = {}
for line in io.read("a"):gmatch("(%p+)") do
	table.insert(grid, {})
	for col in line:gmatch("(%p)") do
		table.insert(grid[#grid], col)
	end
end
height = #grid
width = #grid[1]

squares = 0
for row = 1, height, 1 do
	for col = 1, width, 1 do
		-- if current row, col is tile, check for others
		if grid[row][col] == "#" then
			-- check in row for other tiles
			for d = 1, width - col, 1 do
				-- if found tile in row, check if other two corners exist
				if grid[row][col + d] == "#" then
					if g.is_in_bounds(col, row + d, width, height) and g.is_in_bounds(col + d, row + d, width, height) then
						if grid[row + d][col] == "#" and grid[row + d][col + d] == "#" then
							print(("Found square of size %d"):format(d))
							squares = squares + 1
						end
					end
				end
			end
		end
	end
end

print(squares)
