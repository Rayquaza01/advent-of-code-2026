This one was a little tricky. Initial confusion about the input aside, we have a looping field following the pattern r,o,y,g,b,v and a set of instructions on where to travel next.

I made an initial solution using `string.find`, which was very clever, but unfortunately not viable for the real solution. The field just keeps going, so it's (probably) not worth it to expand it out for thousands of characters.

I noticed the distances are never longer than 6 (because the furthest you can ever go is from two of the same letters). So, it can be done with numbers. Assign each letter in the field to a number (r=1, o=2, etc.), then just calc the distance with `distance=target-current`. If the distance is < 1, we need to add 6 (to prevent negatives, and to change a distance of 0 to 6).

Part 2, initially I thought maybe we could just sort the input? But no. While all the letters of the same type *are* grouped in the rearranged list, we want the order of the letters to be assigned by the *current position* (or, previous group), not just their absolute positioning.

What I ended up doing was making a frequency table (just like day 1!) of each of the letters in the input (as well as a total count). While there are still instructions left, we try and find a target that would give a distance of 6. Since `distance=target-current`, we know `target=distance+current`, *subtracting* 6 if the target is > 6. We check to frequency table to see if the target has any left, and if it does, we subtract 1 from the frequency table to mark it off and move on. If there aren't any left for the target, we try a distance of 5, 4, etc. until we find one that works.

- **Part 1**: 🪙 72  | 🕐 0m0.378s
- **Part 2**: 🪙 150 | 🕐 0m0.494s
