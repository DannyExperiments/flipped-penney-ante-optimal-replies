# Optimal Replies in the Flipped Penney-Ante Game

[![Lean · border and odds lemmas](https://github.com/DannyExperiments/flipped-penney-ante-optimal-replies/actions/workflows/lean.yml/badge.svg?branch=main)](https://github.com/DannyExperiments/flipped-penney-ante-optimal-replies/actions/workflows/lean.yml)
[![Repository verification](https://github.com/DannyExperiments/flipped-penney-ante-optimal-replies/actions/workflows/verify.yml/badge.svg?branch=main)](https://github.com/DannyExperiments/flipped-penney-ante-optimal-replies/actions/workflows/verify.yml)
[![Replay verification](https://github.com/DannyExperiments/flipped-penney-ante-optimal-replies/actions/workflows/replay.yml/badge.svg?branch=main)](https://github.com/DannyExperiments/flipped-penney-ante-optimal-replies/actions/workflows/replay.yml)
[![PDF build](https://github.com/DannyExperiments/flipped-penney-ante-optimal-replies/actions/workflows/pdf.yml/badge.svg?branch=main)](https://github.com/DannyExperiments/flipped-penney-ante-optimal-replies/actions/workflows/pdf.yml)
[![Version DOI](visualization/version-doi.svg)](https://doi.org/10.5281/zenodo.24624858)

Every optimal legal reply to a fixed binary first word in the flipped game is constant or appends one bit to the length-(n−1) suffix of the first word. Every other legal reply is strictly dominated by the constant in the opposite bit to the first bit of the first word. [Original question](https://math.colgate.edu/~integers/v27/v27.pdf#page=25) · [Catalog Q2598](https://github.com/10m-u/open-problems-catalog/blob/ca8d4d44ba3db527f19f28928c240168f545ecfe/problems/game_theory/foundations-zero-sum-matrix-games.md#q2598)

[Read the paper](paper/manuscript.pdf) · [LaTeX](paper/manuscript.tex) · [Full proof](proof/PROBLEM_AND_PROOF.md)

## Illustrated guide

![The constant reply dominates the illustrated noncandidate](visualization/construction.gif)

The animation compares A = 00110, the eligible but noncandidate reply B = 11000 and the constant reply 11111. The shared length-three block 110 contributes e = 8. The flipped odds are 1 for B and 31/17 for 11111. The proof bounds b + 2e by 2ⁿ−2 using the longest possible overlap, which makes the comparison strict for every noncandidate.

[Download the offline explorer](https://raw.githubusercontent.com/DannyExperiments/flipped-penney-ante-optimal-replies/v1.0.0/visualization/construction-explorer.zip) · [Explorer source](visualization/index.html) · [GIF renderer](visualization/render.py)

## Verification

Exhaustive strict domination and overlap-budget replay for n = 3–9, with 259,590 noncandidates at n = 9. The absorbing-chain cross-check covers all 1,288 distinct ordered pairs for n = 3–5. The headline result has an analytic proof. Run \`python3 verification/src/replay.py\` for the finite checks. [Expected output](verification/logs/replay.txt) · [Reproducibility](REPRODUCIBILITY.md) · [Citation](CITATION.cff)

## Lean verification

For every nonempty word over any alphabet, a border one letter shorter than the word forces every letter to be the same. Given the overlap budget and the strict zero-overlap bound, the second lemma proves the strict odds comparison after clearing denominators. The manuscript proves the remaining case analysis establishing that budget for every eligible noncandidate and connects overlaps to the game probabilities. [Lean source and replay](formalization/README.md)
