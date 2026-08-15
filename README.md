# Prolog Family Tree

A simple family tree program in Prolog demonstrating facts, rules, and
recursive logical inference (parent, grandparent, sibling, cousin,
ancestor/descendant relationships).

## Requirements
- [SWI-Prolog](https://www.swi-prolog.org/) (tested on 9.0.4)

## Running

```bash
swipl -q -f family_tree.pl
```

Then, at the `?-` prompt, try queries such as:

```prolog
?- parent(mike, X).
?- grandparent(john, X).
?- sibling(peter, X).
?- cousin(peter, lucy).
?- descendant(X, john).
?- children_of(susan).
?- siblings_of(lucy).
?- descendants_of(mike).
```

## Family tree modeled

```
        john --- linda
         |          |
      +--+----------+--+
      |                |
     mike---karen    susan---robert
      |                |
   +--+--+           +-+--+
   |     |            |    |
 peter  amy         lucy  tom
   |
 (with rachel)
   |
  emma
```

See the accompanying report for sample queries and expected output.
