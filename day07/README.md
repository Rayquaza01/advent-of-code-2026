Part 1, I read in the given points, and how to resolve unknown points. There are two types of unresolved points: offsets and midpoints. We try to resolve the point "SHOVEL", and recursively resolve any unknown points as we go. I briefly considered trying to resolve all points ahead of time, but decided against it. We only resolve points as needed.

Part 2, we need to resolve the point X. However, there is no rule for X... We need to reverse some of the rules to create new rules. In part 1, we only needed 1 rule per point, but in part 2, there are multiple rules per point, so we try those if the first one fails. In our recursive resolution, we also keep the dependency list, so we can avoid cycles. I have the code running now. It's untested and been going for like 20 mins. We'll see if it ever finishes. It'll be a true miracle if it does. Otherwise, I'll just chalk it up as a failure.

This kinda reminded me of [last year's day 11](https://github.com/Rayquaza01/advent-of-code-2025/tree/main/day11), with how the input changes complexity based on the starting point.

(Alright, I let it run for 4 hours. Time to give up.)

- **Part 1**: 🪙 215 | 🕐 0m0.013s
- **Part 2**: 🪙 DNF | 🕐 DNF
