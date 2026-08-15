% =====================================================
% Family Tree Program in Prolog
% Advanced Programming Languages - Assignment
% =====================================================
%
% This program models a three-generation family tree and
% implements rules for derived relationships (grandparent,
% sibling, cousin, ancestor/descendant) using recursion.

% ---------------------------------------------------
% 1. BASIC FACTS
% ---------------------------------------------------

% parent(Parent, Child).
parent(john, mike).
parent(linda, mike).
parent(john, susan).
parent(linda, susan).

parent(mike, peter).
parent(karen, peter).
parent(mike, amy).
parent(karen, amy).

parent(susan, lucy).
parent(robert, lucy).
parent(susan, tom).
parent(robert, tom).

parent(peter, emma).
parent(rachel, emma).

% male(Person).
male(john).
male(mike).
male(robert).
male(peter).
male(tom).

% female(Person).
female(linda).
female(susan).
female(karen).
female(amy).
female(lucy).
female(rachel).
female(emma).

% ---------------------------------------------------
% 2. DERIVED RELATIONSHIPS (RULES)
% ---------------------------------------------------

% --- father / mother ---
father(F, C) :- parent(F, C), male(F).
mother(M, C) :- parent(M, C), female(M).

% --- child (inverse of parent) ---
child(C, P) :- parent(P, C).

% --- grandparent/2 : recursive, via an intermediate parent ---
% X is a grandparent of Y if X is the parent of some Z,
% and Z is the parent of Y.
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

grandfather(X, Y) :- grandparent(X, Y), male(X).
grandmother(X, Y) :- grandparent(X, Y), female(X).

% --- sibling/2 : X and Y share at least one parent, X \= Y ---
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).

% --- cousin/2 : parents of X and Y are siblings ---
cousin(X, Y) :-
    parent(PX, X),
    parent(PY, Y),
    sibling(PX, PY),
    X \= Y.

% --- ancestor/2 : RECURSIVE definition (base case + recursive case) ---
% Base case: a parent is an ancestor.
ancestor(X, Y) :- parent(X, Y).
% Recursive case: X is an ancestor of Y if X is the parent of
% some Z, and Z is (recursively) an ancestor of Y.
ancestor(X, Y) :-
    parent(X, Z),
    ancestor(Z, Y).

% --- descendant/2 : the inverse of ancestor, also recursive ---
descendant(X, Y) :- ancestor(Y, X).

% --- uncle / aunt : sibling of a parent ---
uncle(X, Y) :- parent(P, Y), sibling(X, P), male(X).
aunt(X, Y)  :- parent(P, Y), sibling(X, P), female(X).

% ---------------------------------------------------
% 3. QUERY HELPERS
% (convenience predicates that print results directly)
% ---------------------------------------------------

% children_of(+Person) : list all children of Person
children_of(Person) :-
    format("Children of ~w:~n", [Person]),
    forall(parent(Person, Child), format("  - ~w~n", [Child])).

% siblings_of(+Person) : list all siblings of Person
% (setof/^ removes duplicates caused by sharing more than one parent)
siblings_of(Person) :-
    format("Siblings of ~w:~n", [Person]),
    ( setof(S, sibling(Person, S), Sibs)
    -> forall(member(S, Sibs), format("  - ~w~n", [S]))
    ;  format("  (none)~n", [])
    ).

% is_cousin(+X, +Y) : report whether X and Y are cousins
is_cousin(X, Y) :-
    ( cousin(X, Y)
    -> format("~w and ~w ARE cousins.~n", [X, Y])
    ;  format("~w and ~w are NOT cousins.~n", [X, Y])
    ).

% descendants_of(+Person) : list all descendants (recursive)
descendants_of(Person) :-
    format("Descendants of ~w:~n", [Person]),
    forall(descendant(D, Person), format("  - ~w~n", [D])).
