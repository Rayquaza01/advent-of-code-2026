local function search(list, item)
	for i, v in ipairs(list) do
		if v == item then
			return i
		end
	end

	return -1
end

return search
