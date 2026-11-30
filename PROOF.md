# Proof: spiralorder

## Specification

`run(M, Out)`: Out is the clockwise spiral reading of M, starting at the top-left corner: the top row left to right, then the right column top to bottom, and so on.

## Proof

**Termination.** Each step removes a row, so the total number of cells decreases.

**Correctness.** Reading the top row and then rotating the rest anticlockwise brings the right column to the top, ordered top to bottom, so that it is read next, left to right. That is exactly the next leg of the clockwise spiral. By induction on the number of cells, the spiral of M is its top row followed by the spiral of the rotated rest.

**Lemmas.** The output is a permutation of the cells, it begins with the top row, and on matrices with distinct labels every cell is visited exactly once.

**Determinism.** Cuts on the base cases.

## Lemmas (machine-checked on all 200 pairs)

- `permutation_of_cells`
- `starts_with_top_row`
- `distinct_labels_visited_once`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
