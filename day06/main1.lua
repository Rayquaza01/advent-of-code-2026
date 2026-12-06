sum = require("lib.array.sum")
bsearch = require("lib.binarysearch")
bset_add = require("lib.array.bset_add")

vertecies = {}
graph = {}
for id, connections in io.read("a"):gmatch("(%d+)%-([%d,]+)") do
	nid = tonumber(id)

	bset_add(vertecies, nid)

	if graph[nid] == nil then
		graph[nid] = {}
	end

	for conn_id in connections:gmatch("(%d+)") do
		nconn_id = tonumber(conn_id)
		bset_add(vertecies, nconn_id)
		bset_add(graph[nid], nconn_id)

		if graph[nconn_id] == nil then
			graph[nconn_id] = {}
		end
		bset_add(graph[nconn_id], nid)
	end
end


distances = {}
for i = 1, #vertecies, 1 do
	distances[i] = {}
	for j = 1, #vertecies, 1 do
		distances[i][j] = math.huge
	end
end

-- https://en.wikipedia.org/wiki/Floyd%E2%80%93Warshall_algorithm
-- Floyd-Warshall algorithm
function find_center()
	for vertex = 1, #vertecies, 1 do
		local vertex_id = vertecies[vertex]
		local connections = graph[vertex_id]

		-- for each v
		distances[vertex][vertex] = 0

		-- for each edge
		for _, u in ipairs(connections) do
			conn = bsearch(vertecies, u)

			distances[vertex][conn] = 1
		end
	end

	for k = 1, #vertecies, 1 do
		for i = 1, #vertecies, 1 do
			for j = 1, #vertecies, 1 do
				-- print(i, j, k)
				if distances[i][j] > distances[i][k] + distances[k][j] then
					distances[i][j] = distances[i][k] + distances[k][j]
				end
			end
		end
	end
end

print(#vertecies)
find_center()

row = math.huge
min_row_max = math.huge
for i = 1, #vertecies, 1 do
	row_max = math.max(table.unpack(distances[i]))

	if row_max < min_row_max then
		min_row_max = row_max
		row = i
	end

	print(("%d (id %d, max dist %d): %s"):format(i, vertecies[i], row_max, table.concat(distances[i], ", ")))
end

print(vertecies[row])
