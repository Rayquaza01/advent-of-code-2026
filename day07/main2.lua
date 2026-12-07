search = require("lib.search")
copy = require("lib.array.copy")

coords = {}
unresolved = {}

for l in io.read("a"):gmatch("(.+)$") do
	for name, x, y in l:gmatch("(%a+) is at (%d+),(%d+)") do
		coords[name] = {tonumber(x), tonumber(y)}
	end

	for name, x, y, start in l:gmatch("(%a+) is ([+-]%d+),([+-]%d+) from (%a+)") do
		if unresolved[name] == nil then
			unresolved[name] = {}
		end

		table.insert(unresolved[name], {
			action = "offset",
			x_offset = tonumber(x),
			y_offset = tonumber(y),
			start = start
		})
	end

	for name, start, finish in l:gmatch("(%a+) is between (%a+) and (%a+)") do
		if unresolved[name] == nil then
			unresolved[name] = {}
		end

		table.insert(unresolved[name], {
			action = "midpoint",
			start = start,
			finish = finish
		})
	end
end

for name, resolvers in pairs(unresolved) do
	for _, r in ipairs(resolvers) do
		if r.action == "midpoint" then
			if coords[r.start] == nil then
				if unresolved[r.start] == nil then
					unresolved[r.start] = {}
				end

				table.insert(unresolved[r.start], {
					name = r.start,
					action = "extend",
					start = r.finish,
					finish = name
				})
			end

			if coords[r.finish] == nil then
				if unresolved[r.finish] == nil then
					unresolved[r.finish] = {}
				end

				table.insert(unresolved[r.finish], {
					action = "extend",
					start = name,
					finish = r.start
				})
			end
		end

		if r.action == "offset" then
			if coords[r.start] == nil then
				if unresolved[r.start] == nil then
					unresolved[r.start] = {}
				end

				table.insert(unresolved[r.start], {
					action = "offset",
					x_offset = -r.x_offset,
					y_offset = -r.y_offset,
					start = name
				})
			end
		end
	end
end

function resolve_coords(name, deps)
	local current_deps = {}
	if deps ~= nil then
		current_deps = copy(deps)
	end
	table.insert(current_deps, name)

	-- print("Resolving " .. name)
	-- print("Deps: " .. table.concat(current_deps, ", "))
	if coords[name] ~= nil then
		-- print("Found in table")
		return table.unpack(coords[name])
	end

	local resolvers = unresolved[name]
	for _, resolve in ipairs(resolvers) do
		if resolve.action == "offset" then
			-- print("x", resolve.x_offset, "y", resolve.y_offset)
			-- print("Getting offset with ", resolve.start)

			-- if resolve.start is on the current dependency chain, infinite loop, return NaN
			if search(current_deps, resolve.start) > 0 then
				-- print("Cycle, Skipping resolver...")
				goto continue
			end

			local start_x, start_y = resolve_coords(resolve.start, current_deps)
			-- if start_x is normal number, it will equal itself, if it's a nan it won't
			if start_x ~= nil then
				coords[name] = { start_x + resolve.x_offset, start_y + resolve.y_offset }
				return table.unpack(coords[name])
			end
		end

		if resolve.action == "midpoint" then
			-- print("Getting midpoint with ", resolve.start, " and ", resolve.finish)

			if search(current_deps, resolve.start) > 0 or search(current_deps, resolve.finish) > 0 then
				-- print("Cycle, Skipping resolver...")
				goto continue
			end

			local x1, y1 = resolve_coords(resolve.start, current_deps)
			local x2, y2 = resolve_coords(resolve.finish, current_deps)

			if x1 ~= nil and x2 ~= nil then
				local x = math.floor((x1 + x2) / 2)
				local y = math.floor((y1 + y2) / 2)

				coords[name] = { x, y }
				return table.unpack(coords[name])
			end
		end

		if resolve.action == "extend" then
			-- print("Extending from", resolve.start, "to", resolve.finish)
			if search(current_deps, resolve.start) > 0 or search(current_deps, resolve.finish) > 0 then
				-- print("Cycle, Skipping resolver...")
				goto continue
			end

			local start_x, start_y = resolve_coords(resolve.start, current_deps)
			local finish_x, finish_y = resolve_coords(resolve.finish, current_deps)

			if start_x ~= nil and finish_x ~= nil then
				-- get vector finish - start
				-- (SF->)
				local offset_x = finish_x - start_x
				local offset_y = finish_y - start_y

				coords[name] = { finish_x + offset_x, finish_y + offset_y }
				return table.unpack(coords[name])
			end
		end

		::continue::
	end

	-- print("Failed")
	return nil, nil
end

-- for k, v in pairs(unresolved) do
-- 	print("Resolvers for " .. k)
-- 	for _, r in ipairs(v) do
-- 		print(r.action)
-- 	end
-- end

print("Resolving X")
print(("%d,%d"):format(resolve_coords("X")))
