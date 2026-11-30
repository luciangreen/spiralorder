%% spiralorder - Spiral traversal of a matrix
%% Based on: VisSim (camera sweeps), DanceStudio (floor patterns)
%% Author: Lucian Green, with Claude (Opus 5.5)

run(M, Out) :- spiral(M, Out).

spiral([], []) :- !.
spiral([Row|Rows], Out) :- rotate_ccw(Rows, Rot), spiral(Rot, Rest), append(Row, Rest, Out).

rotate_ccw([], []) :- !.
rotate_ccw(M, R) :- cols(M, Cs), reverse(Cs, R).

cols([[]|_], []) :- !.
cols(M, [C|Cs]) :- maplist(split_head, M, C, Rest), cols(Rest, Cs).
split_head([H|T], H, T).
