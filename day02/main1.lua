-- goal: find distance it would take to travel across the pattern to each symbol given in the input program

-- fields_str = "roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv"
lookup = { r=1, o=2, y=3, g=4, b=5, v=6 }

distance = 0
current = 1

for c in io.read("a"):gmatch("(%a)") do
	-- pos = fields_str:find(c, current + 1)
	-- print(("Found %s at pos %d"):format(c, pos))

	-- distance = distance + (pos - current)
	-- print(("New Distance: %d, Total: %d"):format(pos - current, distance))
	-- current = pos

	-- find distance
	--	target - current, add 6 if less than 1
	-- If target and lookup are same, distance should be 6 (move to next one)
	d = lookup[c] - current
	if d < 1 then
		d = 6 + d
	end

	distance = distance + d
	current = lookup[c]
	print("Current Distance:", d)
end

print(distance)
