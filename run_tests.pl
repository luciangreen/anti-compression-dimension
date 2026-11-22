/*  Run with:   swipl run_tests.pl
    Loads acd.pl and the 200 i/o pairs in tests.pl, prints a summary,
    exits 0 if all pass and 1 otherwise.
*/
:- set_prolog_flag(prefer_rationals, true).
:- use_module(acd).

eqlist(Xs, Ys) :- maplist([X,Y]>>(X =:= Y), Xs, Ys).

:- consult(tests).

run :-
    findall(Id-Cat, ( t(Id, Cat, G), \+ catch(once(G), _, fail) ), Fails),
    aggregate_all(count, t(_,_,_), Total),
    length(Fails, NF), NP is Total - NF,
    format("~w / ~w tests passed~n", [NP, Total]),
    forall(member(Id-Cat, Fails), format("  FAIL t(~w, ~w)~n", [Id, Cat])),
    ( NF =:= 0 -> halt(0) ; halt(1) ).

:- initialization(run, main).
