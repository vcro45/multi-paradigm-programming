
% Part 1
% Base case: empty lists shuffle to empty list
shuffle([], [], []).

% Recursive case: takes first element from each list and add to result
shuffle([X|Xs], [Y|Ys], [X,Y|Zs]) :-
    shuffle(Xs, Ys, Zs).

% Part 2
% Base case: empty list doubles to empty list
double([], []).

% Recursive case: takes first element and put it twice in result
double([X|Xs], [X,X|Ys]) :-
    double(Xs, Ys).


% Part 3
% Base case: empty list has no duplicates
no_duplicates([], []).

% Case 1: if X appears later in the list, skip it
no_duplicates([X|Xs], L2) :-
    member(X, Xs),
    no_duplicates(Xs, L2).

% Case 2: if X does not appear later, include it in result
no_duplicates([X|Xs], [X|Ys]) :-
    \+ member(X, Xs),
    no_duplicates(Xs, Ys).

% Part 4
% Base case: two empty lists have the same elements
same_elements([], []).

% Recursive case: take element X from L2, find and remove it from L1
same_elements(L1, [X|Xs]) :-
    select(X, L1, Rest),
    same_elements(Rest, Xs).

% Part 5: Sudoku Solver
% uses the minidoku approach from lecture but for 9x9

validval(1). validval(2). validval(3).
validval(4). validval(5). validval(6).
validval(7). validval(8). validval(9).

% It checks element if valid digit
valid([]).
valid([H|T]) :- validval(H), valid(T).
% checks all elements if different
diff([]).
diff([H|T]) :- not(member(H, T)), diff(T).
worthy(L) :- valid(L), diff(L).
% checks diff on each lis
all_diff([]).
all_diff([H|T]) :- diff(H), all_diff(T).
% checks columns have no duplicates
cols_diff(Rows) :-
    transpose(Rows, Cols),
    all_diff(Cols).

% fills in each row then check columns and blocks
sudoku(L) :-
    L = [R1,R2,R3,R4,R5,R6,R7,R8,R9],
    % make each row have valid digits and all different
    worthy(R1), worthy(R2), worthy(R3),
    worthy(R4), worthy(R5), worthy(R6),
    worthy(R7), worthy(R8), worthy(R9),
    % check all columns are different
    transpose(L, Cols),
    all_diff(Cols),
    blocks3(R1,R2,R3, B1), all_diff(B1),
    blocks3(R4,R5,R6, B2), all_diff(B2),
    blocks3(R7,R8,R9, B3), all_diff(B3).

% get the 3x3 blocks from 3 rows
blocks3([], [], [], []).
blocks3([A1,A2,A3|As],
        [B1,B2,B3|Bs],
        [C1,C2,C3|Cs],
        [[A1,A2,A3,B1,B2,B3,C1,C2,C3] | Rest]) :-
    blocks3(As, Bs, Cs, Rest).

transpose([], []).
transpose([[]|_], []).
transpose(M, [Row|Rows]) :-
    first_column(M, Row, Rest),
    transpose(Rest, Rows).

% gets first column from each row
first_column([], [], []).
first_column([[H|T]|Rows], [H|Hs], [T|Ts]) :-
    first_column(Rows, Hs, Ts).




% ----------------------------
% Test predicates
% ----------------------------

% print sudoku table
printsudoku([]).
printsudoku([H|T]) :-
    write(H),nl,
    printsudoku(T).

% This runs all the simple tests
test :-
    test0, nl,
    test0a, nl,
    test0b, nl,
    test0c.

% This is a completly solved solution
test0 :-
    L = [
             [9,6,3,1,7,4,2,5,8],
             [1,7,8,3,2,5,6,4,9],
             [2,5,4,6,8,9,7,3,1],
             [8,2,1,4,3,7,5,9,6],
             [4,9,6,8,5,2,3,1,7],
             [7,3,5,9,6,1,8,2,4],
             [5,8,9,7,1,3,4,6,2],
             [3,1,7,2,4,6,9,8,5],
             [6,4,2,5,9,8,1,7,3]],
        sudoku(L),
        printsudoku(L).

% This has a solution (the one in test0) which should be found very quickly
test0a :-
    L = [
             [9,_,3,1,7,4,2,5,8],
             [_,7,_,3,2,5,6,4,9],
             [2,5,4,6,8,9,7,3,1],
             [8,2,1,4,3,7,5,_,6],
             [4,9,6,8,5,2,3,1,7],
             [7,3,_,9,6,1,8,2,4],
             [5,8,9,7,1,3,4,6,2],
             [3,1,7,2,4,6,9,8,5],
             [6,4,2,5,9,8,1,7,3]],
        sudoku(L),
        printsudoku(L).

% This has a solution (the one in test0) and may take a few seconds to find
test0b :-
    L = [
             [9,_,3,1,7,4,2,5,_],
             [_,7,_,3,2,5,6,4,9],
             [2,5,4,6,_,9,_,3,1],
             [_,2,1,4,3,_,5,_,6],
             [4,9,_,8,_,2,3,1,_],
             [_,3,_,9,6,_,8,2,_],
             [5,8,9,7,1,3,4,6,2],
             [_,1,7,2,_,6,_,8,5],
             [6,4,2,5,9,8,1,7,3]],
        sudoku(L),
        printsudoku(L).

% This one obviously has no solution (column 2 has two nines in it)
test0c :-
    L = [
             [_,9,3,1,7,4,2,5,8],
             [_,7,_,3,2,5,6,4,9],
             [2,5,4,6,8,9,7,3,1],
             [8,2,1,4,3,7,5,_,6],
             [4,9,6,8,5,2,3,1,7],
             [7,3,_,9,6,1,8,2,4],
             [5,8,9,7,1,3,4,6,2],
             [3,1,7,2,4,6,9,8,5],
             [6,4,2,5,9,8,1,7,3]],
        sudoku(L),
        printsudoku(L).
