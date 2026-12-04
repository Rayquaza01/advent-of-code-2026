This one seemed like it was going to be tricky, but honestly, it was pretty simple.

I decided to try and keep the unknowns intact as long as possible. So, we generate a sequence by slicing the barcode for a certain length. Then we check that sequence against the barcode, making it loop with modulus. Comparing the characters, there are 4 cases:

1. The characters match. The sequence is OK (so far).
2. There is an unknown in the barcode. Ignore it.
3. There is an unknown in the sequence. Replace it with the current character from the barcode.
4. The characters don't match. The sequence is a failure.

If the sequence matches every character, then it works! If it doesn't, back to the start to try a longer sequence.

Part 2 is a rare situation where my token count goes *down*. It's a variation of part 1 that actually requires *less*. We just strip the newlines from the input, remove the outer loop (because we only have 1 barcode now), and it's good.

- **Part 1**: 🪙 161 (197) | 🕐 0m0.029s
- **Part 2**: 🪙 134 (170) | 🕐 0m0.185s
