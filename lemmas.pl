% Machine-checked lemmas for spiralorder: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(permutation_of_cells).
lemma_name(starts_with_top_row).
lemma_name(distinct_labels_visited_once).

lemma(permutation_of_cells, M, Out) :- append(M, Flat), msort(Flat, S), msort(Out, S).
lemma(starts_with_top_row, M, Out) :- M = [Row|_], append(Row, _, Out).
lemma(distinct_labels_visited_once, M, Out) :- append(M, Flat), ( sort(Flat, S), length(S, N), length(Flat, N) -> sort(Out, S2), length(S2, N) ; true ).
