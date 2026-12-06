First day I DNF'd part 2.

Putting the nodes on the grid seems fiddly, so I don't want to do that. I recognize we have a graph, and we need to find the center of that graph. I search "find center of graph", which leads me to [Graph center on Wikipedia](https://en.wikipedia.org/wiki/Graph_center), which in turn leads me to the [Floyd-Warshall algorithm](https://en.wikipedia.org/wiki/Floyd%E2%80%93Warshall_algorithm). Basically, it's building a table of every node and its distance to every other node. From there, we find the center by finding the max distance for each node, and the center is the node with the smallest max distance. It takes five minutes to run, but it works!

Part 2 says "haha, nice try, make the grid". And to that I say, "no". (Okay, I did try a little bit, but it *is* fiddly, and I don't really want to spend more time on it.)

- **Part 1** - 🪙 298 (409) 🕐 5m37.760s
- **Part 2** - 🪙 DNF 🕐 DNF
