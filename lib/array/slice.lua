--- Makes a slice of a table
--- @param tbl table
--- @param s number start index
--- @param e? number end index
--- @return table
local function slice(tbl, s, e)
	if e == nil then
		e = #tbl
	end

	local res = {}

	for i = s, e, 1 do
		table.insert(res, tbl[i])
	end

	return res
end

return slice
