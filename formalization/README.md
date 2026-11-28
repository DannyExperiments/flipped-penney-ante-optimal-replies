# Lean certificate

`FlippedPenney.strict_odds` is checked using Lean 4.30.0 and its standard library.

For every nonempty word over any alphabet, a border one letter shorter than the word forces every letter to be the same. Given the overlap budget and the strict zero-overlap bound, the second lemma proves the strict odds comparison after clearing denominators. The manuscript proves the remaining case analysis establishing that budget for every eligible noncandidate and connects overlaps to the game probabilities.

[Source](Q2598Overlap.lean) · [Verification workflow](../.github/workflows/lean.yml)

To replay from the repository root with Lean 4.30.0 installed, run

```sh
lean -DwarningAsError=true formalization/Q2598Overlap.lean
```

The source requests an axiom report. The GitHub Actions workflow downloads the pinned compiler, verifies its SHA-256 and checks the source with warnings treated as errors.
