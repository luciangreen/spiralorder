# spiralorder

Spiral traversal of a matrix

Reads a matrix in clockwise spiral order from the top-left corner. It is implemented as 'take the top row, rotate the rest anticlockwise, repeat'.

Based on: VisSim (camera sweeps), DanceStudio (floor patterns)

## Usage

```prolog
?- consult('spiralorder.pl').

?- run([[1]], Out).
Out = [1].

?- run([[1,2],[3,4]], Out).
Out = [1,2,4,3].

?- run([[1,2,3],[4,5,6],[7,8,9]], Out).
Out = [1,2,3,6,9,8,7,4,5].

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `spiralorder.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
