Okay, I'll admit it. This one got me good.

I was *convinced* that this was a trick, that processing it as a grid was bait. I tried to be clever, and it backfired. I thought, "Oh, I'll just save the list of all points, then check each combination of 4. That'll work!" And it does. For the test data. But it takes way too long for the real data.

Then I realized it was probably way easier to just treat it like a grid lol. Oh, well. So, starting at a point, we try to find another point on the same row. If we find one, we check the other two corners of the square to see if those points exist. And if they do, then that's a square!

Part 2, I briefly had hope again. Could my failed solution be useful here? Well, kinda. (Not really.) I had found a bug while working on the failed solution that was counting misaligned squares (and equidistant straight lines). But no, that takes too long. However, a hybrid approach works okay.

We store both the grid and the list of points. We check each pair of points, calculating the x and y offsets between the points. To keep things simple, p1 is always the top left corner, and p2 is always the top right corner. In practice, this means we only check the points if the x offset is > 0. We apply the offsets in reverse to check the other two corners, and if they exist... Square! (Same thing I did in part 1, technically. Part 1 was just a special case where the y offset is always 0.)

At least I got there in the end!

(Quick note about the token count: the first number is the token count for the solution, and the one in parenthesis is the solution token count + grid library token count.)

- **Part 1**: 🪙 157 (333) | 🕐 0m0.016s
- **Part 2**: 🪙 214 (390) | 🕐 0m0.496s
