sum = require("lib.array.sum")
bsearch = require("lib.binarysearch")
bset_add = require("lib.array.bset_add")
g = require("lib.grid")

graph = {}
for id, connections in io.read("a"):gmatch("(%d+)%-([%d,]+)") do
	nid = tonumber(id)

	if graph[nid] == nil then
		graph[nid] = {}
	end

	for conn_id in connections:gmatch("(%d+)") do
		nconn_id = tonumber(conn_id)
		bset_add(graph[nid], nconn_id)

		if graph[nconn_id] == nil then
			graph[nconn_id] = {}
		end
		bset_add(graph[nconn_id], nid)
	end
end

for k, v in pairs(graph) do
	for _, u in ipairs(v) do
		print(("%d-%d"):format(k, u))
	end
end
os.exit()



-- from the part 1 output
grid_size = 41
grid = {}
for i = 1, grid_size, 1 do
	grid[i] = {}
	for j = 1, grid_size, 1 do
		grid[i][j] = 0
	end
end

for k, v in pairs(graph) do
	if #v == 2 then
		grid[1][1] = k
		break
	end
end

stack = graph[grid[1][1]]
while #stack > 1 do
	top = table.remove(stack)
	connections = grid[top]

	for _, c in ipairs(connections) do

	end
end
