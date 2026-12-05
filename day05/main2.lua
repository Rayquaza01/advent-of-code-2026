-- goal: find all numbers available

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

function process_button(value, b)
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

	-- no op if greater that 4 digits
	if new_value > 9999 then
		return value
	end

	return new_value
end

sum = 0

values = {0}
stack = {0}
while #stack > 0 do
	local top = table.remove(stack)

	for _, b in ipairs(buttons) do
		local new_value = process_button(top, b)
		if bset_add(values, new_value) < 0 then
			table.insert(stack, new_value)
		end
	end
end

for _, v in ipairs(values) do
	sum = sum + v
end
print(sum)
