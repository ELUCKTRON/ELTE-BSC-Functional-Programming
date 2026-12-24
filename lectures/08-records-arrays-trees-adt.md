# 08 - Records, Arrays, Trees and Abstract Data Types

> Summary of lecture 08 of Functional Programming. Not official material.

## Records
> **Definition.** A record is a tuple whose components have **names** (fields). It is declared with `::` and curly braces.

```
:: Book = { title  :: String
          , pages  :: Int
          , isRead :: Bool
          }

novel :: Book
novel = { title = "Dune", pages = 600, isRead = False }
```

| What | Syntax | Example |
|---|---|---|
| select a field | `r.field` | `novel.pages` = 600 |
| match a field value | `{field = value}` in a pattern | `done {isRead = True} = ...` |
| bind a field to a name | `{field}` in a pattern | `size {pages} = pages` |
| copy with changes | `{r & field = new}` | `{novel & isRead = True}` |

> **Rule.** Records are values: the update `{r & f = v}` builds a **new** record and leaves `r` unchanged. Several fields can change at once: `{p & x = p.x + 1.0, y = 0.0}`.

A record pattern only needs the fields it cares about; a catch-all `_` equation handles the rest, e.g. `done {isRead = True} = "yes"` and `done _ = "no"`.

> **Example (geometry).** With `:: Pt = {x :: Real, y :: Real, shown :: Bool}` and `:: Vec = {dx :: Real, dy :: Real}`, scaling a point is `scale k p = {p & x = k * p.x, y = k * p.y}`; moving it adds `v.dx` and `v.dy` to the coordinates the same way, and hiding it is `{p & shown = False}`.

**Rational numbers as a record** `:: Q = {nom :: Int, den :: Int}`. A constructor `mkQ n d` always stores the *simplified* form: divide both parts by $\gcd(n,d)$ (Euclid: $\gcd(x,0)=x$, $`\gcd(x,y)=\gcd(y, x \bmod y)`$), move a negative sign to the numerator, and `abort` if $d = 0$.

> **Example.** `mkQ 12 (-18)`: $\gcd = 6$, sign moved up, result `{nom = -2, den = 3}`.

## Arrays
An array `{T}` stores elements of type `T` in a fixed block of memory, so any position can be read directly (lists must be walked from the head).

- literal: `nums :: {Int}`, `nums = {10, 20, 30}`;
- indexing from 0: `nums.[1]` = 20;
- array comprehension, generator `<-:` reads from an array: `{ e * 2 \\ e <-: nums }` = `{20,40,60}`;
- conversion: `{ e \\ e <- someList }` turns a list into an array, `[ e \\ e <-: someArray ]` the other way.

> **Mistake.** `<-` draws from a **list**, `<-:` from an **array**; mixing them up is a type error. Indices start at 0.

## Algebraic data types
> **Definition.** An algebraic type lists its alternatives (constructors) separated by `|`. Each constructor may carry arguments, possibly of the type being defined (recursion).

- Enumeration: `:: Colour = Red | Green | Blue`.
- Binary tree with values in the nodes: `:: Tree a = Node a (Tree a) (Tree a) | Leaf`.

Functions on trees mirror the type - one equation per constructor:
```
count :: (Tree a) -> Int                 // number of values
count Leaf         = 0
count (Node _ l r) = 1 + count l + count r

height :: (Tree a) -> Int
height Leaf         = 0
height (Node _ l r) = 1 + max (height l) (height r)
```
> **Example.** `t = Node 5 (Node 3 Leaf Leaf) Leaf`: `count t` = 2, `height t` = 2.

**Binary search tree and tree sort.** Insert each element: smaller-or-equal goes left, larger goes right. Reading the tree *in order* (left subtree, root, right subtree) lists the values sorted.
```
add e Leaf = Node e Leaf Leaf
add e (Node v l r)
  | e <= v    = Node v (add e l) r
  | otherwise = Node v l (add e r)

inorder Leaf         = []
inorder (Node v l r) = inorder l ++ [v] ++ inorder r

treeSort = inorder o foldr add Leaf     // treeSort [4,1,3] = [1,3,4]
```

## Other tree shapes
| Type | Idea |
|---|---|
| `Node2 a (T a) (T a)`, `Leaf2 a` | values in nodes **and** leaves |
| `Node3 a (T a b) (T a b)`, `Leaf3 b` | nodes and leaves hold **different types** |
| node with three subtrees | ternary tree |
| `Rose a = RNode a [Rose a]` | *rose tree*: any number of children, no leaf constructor (a leaf has `[]`) |
| one subtree per node | degenerates into a list |

> **Example.** For a tree whose leaves are `Leaf3 1.5`, `Leaf3 2.0`, `Leaf3 0.5`, a `sumLeaves` that ignores node values and adds leaf values gives 4.0.

**map and fold on trees.** For `:: BTree a = Bin (BTree a) (BTree a) | Tip a` (values only at the tips):
- `mapT f` replaces every `Tip x` by `Tip (f x)` and keeps the shape;
- `foldT op` returns `x` for `Tip x` and combines the two subresults with `op` at every `Bin`.

> **Example.** For `Bin (Tip 2) (Bin (Tip 3) (Tip 4))`: `foldT (+)` = 9, `foldT max` = 4, `mapT inc` gives tips 3, 4, 5.

## Abstract data types (ADT)
> **Definition.** An ADT exposes only a type name and its operations; the representation is hidden. In Clean the **definition module** (`.dcl`) lists the type and the signatures, the **implementation module** (`.icl`) gives the representation and code.

**Stack** (last in, first out). Interface: `newStack`, `empty`, `push`, `pop`, `top`. Implementation: a list, with the top at the head - written as a type synonym `:: Stack a :== [a]`; `push e s = [e : s]`, `pop` drops the head, `top` returns it.

> **Example.** `top (pop (push 3 (push 7 newStack)))` = 7.

**Bag (multiset)**: like a set, but counts how often each element occurs. Representation: a list of `(count, element)` pairs, `:: Bag a :== [(Int, a)]`.
- `insertB e`: if `e` is already there, increase its count; otherwise add `(1, e)`.
- `removeB e`: decrease the count; when it would reach 0, remove the pair.
- `sizeB`: sum of all counts. Element operations need `| Eq a`.

> **Example.** Insert 'a', 'a', 'b' into an empty bag: `[(2,'a'), (1,'b')]`, size 3. Remove 'a' once: `[(1,'a'), (1,'b')]`.

> **Pitfall.** Users of an ADT must use only the listed operations. Code that pattern-matches on the hidden list would break as soon as the implementation changes.

## In one minute
- Record: named fields; `r.f` selects, `{r & f = v}` copies with a change; patterns name only needed fields.
- Array `{T}`: direct access `a.[i]` from 0; comprehensions use `<-:`.
- Algebraic types: constructors separated by `|`; one equation per constructor.
- Search tree + in-order traversal = tree sort; `map`/`fold` generalize to all tree shapes.
- ADT = definition module (interface) + implementation module (hidden representation); Stack and Bag as examples.
