# Illustrated reader guide

Open index.html in a browser. The explorer computes exact rational probabilities for binary words of length three through nine.

The animation compares A = 00110, the eligible but noncandidate reply B = 11000 and the constant reply 11111. The shared length-three block 110 contributes e = 8. The flipped odds are 1 for B and 31/17 for 11111. The proof bounds b + 2e by 2ⁿ−2 using the longest possible overlap, which makes the comparison strict for every noncandidate.

Run \`python3 render.py\` with Pillow 11 or later to reproduce the GIF.

The explorer passed offline Chrome replay at 324, 390 and 1280 pixels, including a constant-word edge case.
