Made a bad decision and solved this one at midnight :)

Reading in the buttons was a little tricky. I read each button in with the lua pattern `%[(.-)]`. `-` is the non-greedy equivalent of `+`, which I don't think I've ever used in Lua before?

Part 1, I used a recursive function that takes the value and remaining button presses. If there are presses remaining, we press every button and recursively call the function with the new value from each button press and 1 less press remaining. If there are no presses remaining, we returns the value. All the return values are merged together with bset_add (a function that uses binary search to add a value to the list sorted, or skip if it's already present).

I had initially included a memoizer in Part 1, because I was trying to think ahead in case part 2 was "Wait, we need to know all the values from pressing 1000 buttons!" or something like that. I removed it because it wasn't really doing anything for part 1, and that's not actually what part 2 was. A swing and a miss!

Part 2, I ended up rewriting the recursive function as a stack. I know they're equivalent, but some things are just easier to conceptualize as a stack vs a recursive function and vice versa. We pop the stack, and try every button. We include every new value in the list of values, using bset_add. If the value was added to the list, we add it to the stack, and if it was already on the list, we skip it.

I grabbed bset_add from my AoC 2 years ago. I used a lot of stray helpers when I was doing it in Picotron, and not as many last year. I probably could've gotten away with regular set_add, but... I already have it on hand, and using binary search probably makes it a little faster (tbh, I didn't test it), so why not? I did make one modification to it this year: Previously it just added a value to a list without returning anything. Now, it returns the result from the binary search, so I can add to the list and check if it was successful in one go!

- **Part 1**: 🪙 314 (425) | 🕐 0m0.007s
- **Part 2**: 🪙 323 (434) | 🕐 0m0.274s
