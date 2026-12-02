-- goal: find distance it would take to travel when always choosing longest possible instruction

lookup = { r=1, o=2, y=3, g=4, b=5, v=6 }

distance = 0
current = 1

total_instructions = 0
prg = {}
for c in io.read("a"):gmatch("(%a)") do
	v = lookup[c]
	if prg[v] == nil then
		prg[v] = 1
	else
		prg[v] = prg[v] + 1
	end

	total_instructions = total_instructions + 1
end

while total_instructions > 0 do
	for d = 6, 1, -1 do
		-- find target
		-- distance is calculated with
		--	d = target - current, add 6 if less than 1
		-- reverse this, and we get
		--	target = d + current, minus 6 if greater than 6
		target = d + current
		if target > 6 then
			target = target - 6
		end

		-- print(prg[target])

		if prg[target] ~= nil and prg[target] > 0 then
			prg[target] = prg[target] - 1
			total_instructions = total_instructions - 1

			print(("Moving to %d for distance of %d"):format(target, d))

			distance = distance + d
			current = target
			break
		end
	end
end

print(distance)
