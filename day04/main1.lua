-- goal: find a pattern to match each barcode

slice = require("lib.array.slice")

patterns = {}
for l in io.read("a"):gmatch("[%a%p]+") do
	table.insert(patterns, {})
	for c in l:gmatch("(.)") do
		table.insert(patterns[#patterns], c)
	end
end

function test_pattern(p, seq)
	-- print(("Testing sequence %s on pattern %s"):format(table.concat(s, ""), table.concat(p, "")))

	for i = 0, #p - 1, 1 do
		local seq_i = i % #seq + 1
		local pat_i = i + 1

		-- if match failed because of unknown in pattern, continue
		-- if match failed because of unknown in sequence, then resolve the unknown
		-- if match failed because of different chars, pattern is a failure
		if seq[seq_i] ~= p[pat_i] then
			-- print(("Comparing %s with %s"):format(p[pat_i], seq[seq_i]))

			if p[pat_i] == "?" then
				-- continue
			elseif seq[seq_i] == "?" then
				-- print(("Replacing %s at position %d with %s"):format(s[seq_i], seq_i, p[pat_i]))
				seq[seq_i] = p[pat_i]
			else
				-- print("Pattern Failed!")
				return false
			end
		end
	end

	-- print("Pattern OK!")
	return true
end

-- for _, p in ipairs(patterns) do
-- 	print(table.concat(p, ","))
-- end

count = 0
for _, pattern in ipairs(patterns) do
	for length = 1, #pattern, 1 do
		sequence = slice(pattern, 1, length)

		if test_pattern(pattern, sequence) then
			print(("Resolved pattern %s with sequence %s of length %d"):format(table.concat(pattern, ""), table.concat(sequence, ""), length))
			count = count + length
			break
		end
	end
end

print(count)
