-- goal: find frequency of each number on list
-- find bottom 3 frequent items and multiply them together

freq_table = {}

for l in io.read("a"):gmatch("(%d+)") do
	n = tonumber(l)
	if freq_table[n] ~= nil then
		freq_table[n] = freq_table[n] + 1
	else
		freq_table[n] = 1
	end
end

-- transfer frequency table to list to allow for sorting
freqs = {}
for k, v in pairs(freq_table) do
	table.insert(freqs, {k, v})
end
table.sort(freqs, function (a, b) return a[2] < b[2] end)

product = 1
for i = 1, 3, 1 do
	id, freq = table.unpack(freqs[i])
	print(("ID %d: freq %d"):format(id, freq))
	product = product * id
end
print(product)
