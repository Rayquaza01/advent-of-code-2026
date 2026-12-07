coords = {}
unresolved = {}

for l in io.read("a"):gmatch("(.+)$") do
	for name, x, y in l:gmatch("(%a+) is at (%d+),(%d+)") do
		coords[name] = {tonumber(x), tonumber(y)}
	end

	for name, x, y, start in l:gmatch("(%a+) is ([+-]%d+),([+-]%d+) from (%a+)") do
		unresolved[name] = {
			action = "offset",
			x_offset = tonumber(x),
			y_offset = tonumber(y),
			start = start
		}
	end

	for name, start, finish in l:gmatch("(%a+) is between (%a+) and (%a+)") do
		unresolved[name] = {
			action = "midpoint",
			start = start,
			finish = finish
		}
	end
end

function resolve_coords(name)
	-- print("Resolving " .. name)
	if coords[name] ~= nil then
		-- print("Found in table")
		return table.unpack(coords[name])
	end

	local resolve = unresolved[name]
	if resolve.action == "offset" then
		-- print("x", resolve.x_offset, "y", resolve.y_offset)
		-- print("Getting offset with ", resolve.start)
		local start_x, start_y = resolve_coords(resolve.start)
		coords[name] = { start_x + resolve.x_offset, start_y + resolve.y_offset }
		return table.unpack(coords[name])
	end

	if resolve.action == "midpoint" then
		-- print("Getting midpoint with ", resolve.start, " and ", resolve.finish)
		local x1, y1 = resolve_coords(resolve.start)
		local x2, y2 = resolve_coords(resolve.finish)

		local x = math.floor((x1 + x2) / 2)
		local y = math.floor((y1 + y2) / 2)

		coords[name] = { x, y }
		return table.unpack(coords[name])
	end
end

print(("%d,%d"):format(resolve_coords("SHOVEL")))

-- for k, v in pairs(coords) do
-- 	print(("%s: %d,%d"):format(k, v[1], v[2]))
-- end
