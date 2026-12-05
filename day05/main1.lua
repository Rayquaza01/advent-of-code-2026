-- goal: find all numbers achievable from 3 buttons

bset_add = require("lib.array.bset_add")

buttons = {}
for button in io.read("a"):gmatch("%[(.-)]") do
	--- @cast button string

	-- print(button)

	if button == "bksp" then
		table.insert(buttons, { action="bksp" })
	elseif button == "oct" then
		table.insert(buttons, { action="oct" })
	elseif button:match("^%d$") then
		table.insert(buttons, { action="+", op={ tonumber(button) } })
	elseif button:match("^%*%d$") then
		table.insert(buttons, { action="*", op={ tonumber(button:sub(2, 2)) } })
	elseif button:match("^/%d$") then
		table.insert(buttons, { action="/", op={ tonumber(button:sub(2, 2)) } })
	elseif button:match("^%d%->%d$") then
		table.insert(buttons, { action="s", op={ button:sub(1, 1), button:sub(4, 4) } })
	end
end

function get_values(value, remaining)
	-- if no buttons left to press, return
	if remaining == 0 then
		return { value }
	end

	local values = {}
	for _, b in ipairs(buttons) do
		local new_value = value

		if b.action == "bksp" then
			new_value = math.floor(new_value / 10)
		elseif b.action == "oct" then
			new_value = tonumber(string.format("%o", value))
		elseif b.action == "+" then
			new_value = new_value * 10 + b.op[1]
		elseif b.action == "*" then
			new_value = new_value * b.op[1]
		elseif b.action == "/" then
			new_value = math.floor(new_value / b.op[1])
		elseif b.action == "s" then
			new_value = tonumber(tostring(new_value):gsub(b.op[1], b.op[2]), 10)
		end

		local new_values = get_values(new_value, remaining - 1)
		for _, v in ipairs(new_values) do
			bset_add(values, v)
		end
	end

	return values
end

sum = 0
values = get_values(0, 3)

for _, v in ipairs(values) do
	sum = sum + v
end
print(sum)
