seed = ""
start = 0
length = 0

for s, st, len in io.read("a"):gmatch("Seed: (%a+)\nPassword start: (%d+)\nPassword length: (%d+)") do
	seed = s
	start = tonumber(st) + 100000000000000
	length = tonumber(len)
end

step = 1
while #seed < start + length do
	seed = seed .. seed:sub(step, step + step - 1):reverse()

	step = step + 1
end

print(seed:sub(start, start + length - 1))
