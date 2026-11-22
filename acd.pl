/*  acd.pl -- Anti-Compression Dimension (ACD)

    Anti-compression: instead of compressing a state into fewer numbers,
    lift it into MORE numbers (here the monomial lift x -> [1,x,...,x^N])
    so that the target behaviour becomes a LINEAR read-out <C, lift(x)>.

    The Anti-Compression Dimension is the smallest lift size that does the
    job.  Two settings are implemented:

      1. Approximation:  acd(F, R, Eps, D)
         least D = N+1 such that a CERTIFIED bound guarantees
         |F(x) - <C, lift(x,N)>| =< Eps for all |x| =< R.

      2. Simulation:     acd_dyn(P, K, D)
         least D such that K steps of the polynomial map x -> P(x) are
         reproduced EXACTLY by one linear read-out of lift(x0, D-1).

    All arithmetic is exact (rationals).  See PROOFS.md for the theorems.
    Requires SWI-Prolog with GMP (rational support), version >= 8.2.
*/
:- module(acd,
          [ lift/3, taylor_coeffs/3, remainder_bound/4,
            acd/4, acd_model/5, eval_lifted/3,
            poly_trim/2, poly_add/3, poly_mul/3, poly_eval/3,
            poly_compose/3, poly_iterate/3, poly_degree/2,
            acd_dyn/3, acd_dyn_closed/3,
            simulate_direct/4, simulate_lifted/4
          ]).

:- set_prolog_flag(prefer_rationals, true).

%   q(+Expr, -Q): evaluate an arithmetic expression to an exact number.
q(X0, X) :- X is X0.

fact(N, F) :- fact_(N, 1, F).
fact_(0, A, A) :- !.
fact_(N, A0, A) :- N > 0, A1 is A0*N, N1 is N-1, fact_(N1, A1, A).

% ------------------------------------------------------------------
% The anti-compression map
% ------------------------------------------------------------------

%   lift(+X, +N, -Ys): Ys = [X^0, X^1, ..., X^N]  (dimension N+1)
lift(X0, N, Ys) :-
    integer(N), N >= 0,
    q(X0, X),
    lift_(0, N, X, 1, Ys).

lift_(I, N, _, _, []) :- I > N, !.
lift_(I, N, X, P, [P|Ys]) :-
    I1 is I+1, P1 is P*X,
    lift_(I1, N, X, P1, Ys).

dot([], [], 0).
dot([A|As], [B|Bs], S) :- dot(As, Bs, S0), S is S0 + A*B.

%   eval_lifted(+Cs, +X, -Y): Y = <Cs, lift(X, length(Cs)-1)>
eval_lifted([], _, 0) :- !.
eval_lifted(Cs, X, Y) :-
    length(Cs, L), N is L-1,
    lift(X, N, Ys),
    dot(Cs, Ys, Y).

% ------------------------------------------------------------------
% Setting 1: approximation (functions exp, sin, cos, geom = 1/(1-x))
% ------------------------------------------------------------------

taylor_coeffs(F, N, Cs) :-
    integer(N), N >= 0,
    numlist(0, N, Ks),
    maplist(coeff(F), Ks, Cs).

coeff(exp, K, C)  :- fact(K, Fk), C is 1/Fk.
coeff(sin, K, C)  :- fact(K, Fk), M is K mod 4,
    ( M =:= 1 -> C is 1/Fk ; M =:= 3 -> C is -1/Fk ; C = 0 ).
coeff(cos, K, C)  :- fact(K, Fk), M is K mod 4,
    ( M =:= 0 -> C is 1/Fk ; M =:= 2 -> C is -1/Fk ; C = 0 ).
coeff(geom, _, 1).

%   remainder_bound(+F, +R, +N, -B): certified sup_{|x|=<R} |F(x)-T_N(x)| =< B
remainder_bound(exp, R0, N, B) :-
    q(R0, R), R > 0,
    C is ceiling(R),                 % e^R =< 3^ceil(R) since e < 3
    N1 is N+1, fact(N1, F1),
    B is 3^C * R^N1 / F1.
remainder_bound(sin, R0, N, B) :- trig_bound(R0, N, B).
remainder_bound(cos, R0, N, B) :- trig_bound(R0, N, B).
remainder_bound(geom, R0, N, B) :-
    q(R0, R), R > 0, R < 1,          % exact: x^(N+1)/(1-x)
    N1 is N+1,
    B is R^N1 / (1-R).

trig_bound(R0, N, B) :-
    q(R0, R), R > 0,
    N1 is N+1, fact(N1, F1),
    B is R^N1 / F1.

%   acd(+F, +R, +Eps, -D): least D whose certified bound is =< Eps
acd(F, R, Eps0, D) :-
    q(Eps0, Eps), Eps > 0,
    once(( between(0, inf, N),
           remainder_bound(F, R, N, B),
           B =< Eps )),
    D is N+1.

%   acd_model(+F, +R, +Eps, -D, -Cs): the dimension and the linear read-out
acd_model(F, R, Eps, D, Cs) :-
    acd(F, R, Eps, D),
    N is D-1,
    taylor_coeffs(F, N, Cs).

% ------------------------------------------------------------------
% Polynomials: little-endian lists of rationals, [a0,a1,...]
% ------------------------------------------------------------------

poly_trim(P, T) :-
    reverse(P, RP), drop_zeros(RP, RT), reverse(RT, T).
drop_zeros([X|Xs], Ys) :- X =:= 0, !, drop_zeros(Xs, Ys).
drop_zeros(Xs, Xs).

poly_add([], B, B) :- !.
poly_add(A, [], A) :- !.
poly_add([X|Xs], [Y|Ys], [Z|Zs]) :- Z is X+Y, poly_add(Xs, Ys, Zs).

poly_scale(_, [], []).
poly_scale(K, [X|Xs], [Y|Ys]) :- Y is K*X, poly_scale(K, Xs, Ys).

poly_mul([], _, []).
poly_mul([A|As], B, C) :-
    poly_scale(A, B, AB),
    poly_mul(As, B, C1),
    ( C1 == [] -> C = AB ; poly_add(AB, [0|C1], C) ).

poly_eval([], _, 0).
poly_eval([A|As], X, Y) :- poly_eval(As, X, Y1), Y is A + X*Y1.

%   poly_compose(+P, +Q, -R): R(x) = P(Q(x))  (Horner)
poly_compose([], _, []).
poly_compose([A|As], Q, R) :-
    poly_compose(As, Q, R1),
    poly_mul(Q, R1, R2),
    poly_add([A], R2, R3),
    poly_trim(R3, R).

%   poly_degree(+P, -D): degree, with -1 for the zero polynomial
poly_degree(P, D) :-
    poly_trim(P, T),
    ( T == [] -> D = -1 ; length(T, L), D is L-1 ).

%   poly_iterate(+P, +K, -R): R = P composed with itself K times
poly_iterate(P0, K, R) :-
    integer(K), K >= 0,
    maplist(q, P0, P),
    iterate_(P, K, R).
iterate_(_, 0, [0,1]) :- !.
iterate_(P, K, R) :-
    K1 is K-1, iterate_(P, K1, R1),
    poly_compose(P, R1, R).

% ------------------------------------------------------------------
% Setting 2: exact simulation of x_{k+1} = P(x_k) in the lifted space
% ------------------------------------------------------------------

%   acd_dyn(+P, +K, -D): computed by actually composing the polynomial
acd_dyn(P, K, D) :-
    poly_iterate(P, K, R),
    poly_degree(R, Dg),
    D is Dg+1.

%   acd_dyn_closed(+P, +K, -D): closed form from Theorem 5 (PROOFS.md)
acd_dyn_closed(_, 0, 2) :- !.
acd_dyn_closed(P0, K, D) :-
    K > 0,
    maplist(q, P0, P),
    poly_degree(P, Dp),
    (   Dp >= 1 -> D is Dp^K + 1
    ;   Dp =:= 0 -> D = 1
    ;   D = 0
    ).

simulate_direct(P0, K, X0, Y) :-
    maplist(q, P0, P), q(X0, X),
    sim_(K, P, X, Y).
sim_(0, _, X, X) :- !.
sim_(K, P, X, Y) :-
    poly_eval(P, X, X1), K1 is K-1, sim_(K1, P, X1, Y).

%   simulate_lifted(+P, +K, +X0, -Y): one linear read-out of the lift of X0
simulate_lifted(P, K, X0, Y) :-
    poly_iterate(P, K, Cs),
    eval_lifted(Cs, X0, Y).
