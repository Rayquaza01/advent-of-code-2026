We're back! Advent of Code 2026!

I managed to resist the allure of solving the puzzle at midnight, so that's good! I'm doing Lua again this year (I really liked doing it in Lua for the past few years, so I'm sticking with it!).

This year, I made a [simple script](https://github.com/Rayquaza01/advent-of-code-2026/blob/main/bin/generate-row) to auto generate the token and execution time counts for the [README](https://github.com/Rayquaza01/advent-of-code-2026/) and social posts. ([Last year](https://github.com/Rayquaza01/advent-of-code-2025/), I did that manually. I should of just written it then lol.) So, hopefully less fiddling with emojis and the like.

Day 1 was simple enough, as it usually is. Find the frequencies of each item, sort them by frequency, and you're done. It's so simple, in fact, you can do it as a bash oneliner: `sort day01/input | uniq -c | sort`

Part 2 is the same as part 1, but the list needs to be in ascending order instead of descending. I actually solved part 2 before part 1! When I went to write the comparision function for sorting the list, I wrote `a[2] < b[2]`. This, of course, puts the list in *ascending* order. Part 1 needs *descending* order, so I flipped the `<` to a `>`. That one comparision operator is the only difference between the solutions.

- **Part 1**: 🪙 110 | 🕐 0m0.357s
- **Part 2**: 🪙 110 | 🕐 0m0.332s
