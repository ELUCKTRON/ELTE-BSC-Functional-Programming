# 09 - Algebraic Types and Trees

> Summary of practice class 09 of Functional Programming. Not official material.

The lab defines **algebraic data types** (enumerations and types whose constructors carry data), works with the polymorphic **binary tree**, and combines trees with records.

## Algebraic types
> **Definition.** `:: Colour = Red | Green | Blue` lists all possible values (an enumeration). Constructors can also carry arguments: `:: Shape = Circle Real | Square Real | Rect Real Real`.

A function on such a type has one equation per constructor (or a `_` catch-all):
```
:: Day = Mon | Tue | Wed | Thu | Fri | Sat | Sun

isWeekend :: Day -> Bool
isWeekend Sat = True
isWeekend Sun = True
isWeekend _   = False
```

> **Example (shapes).** `area (Circle r) = 3.14 * r * r`, `area (Square a) = a * a`, `area (Rect a b) = a * b`. Applied to an array: `{(area s, perimeter s) \\ s <-: shapes}`. For `Rect 2.0 3.0` this gives `(6.0, 10.0)`.

## Binary trees
```
:: Tree a = Node a (Tree a) (Tree a) | Leaf
```
A tree is either empty (`Leaf`) or a `Node` with a value and two subtrees. Every tree function follows that shape: one equation for `Leaf`, one for `Node x l r` that recurses into `l` and `r`.

| Task | `Leaf` | `Node x l r` |
|---|---|---|
| number of nodes | `0` | `1 + f l + f r` |
| depth | `0` | `1 + max (f l) (f r)` |
| sum of values | `0` | `x + f l + f r` |
| occurrences of `n` | `0` | `(if x == n 1 0) + f l + f r` |
| search for `n` | `False` | `x == n \|\| f l \|\| f r` |
| replace `n` by 0 | `Leaf` | `Node (if x == n 0 x) (f l) (f r)` |

> **Example.** For `t = Node 5 (Node 2 Leaf Leaf) (Node 8 Leaf (Node 9 Leaf Leaf))`: size 4, depth 3, sum 24.

### Traversals
| Order | Definition | For `t` above |
|---|---|---|
| inorder | `f l ++ [x] ++ f r` | `[2,5,8,9]` |
| preorder | `[x] ++ f l ++ f r` | `[5,2,8,9]` |
| postorder | `f l ++ f r ++ [x]` | `[2,9,8,5]` |

A traversal turns a tree into a list, after which list tools apply. "Is every element of a list in the tree?" becomes `and [isMember v (inorder t) \\ v <- vs]`.

### Looking at the children
Some tasks need the values of the direct children. A small helper returns a node's value with a default for `Leaf`:
```
valueOr :: Int (Tree Int) -> Int
valueOr d Leaf = d
valueOr _ (Node v _ _) = v
```
With it, "for each odd node give (value, left child, right child), leaf = -1" is `[(x, valueOr (-1) l, valueOr (-1) r)] ++ f l ++ f r` for odd `x`, and only `f l ++ f r` otherwise. "Sum of the children of every node equal to n" uses `valueOr 0`.

## Trees of records
A tree can hold records, e.g. `Tree Person` with `:: Person = { name :: String, born :: (Int, Int, Int) }`. Updating a field in every matching node combines tree recursion with record update:
```
mark :: (Tree Person) -> Tree Person
mark Leaf = Leaf
mark (Node p l r)
  | adult p = Node { p & name = p.name +++ "_adult" } (mark l) (mark r)
  = Node p (mark l) (mark r)
```
Here `adult` compares the birth date with a fixed reference date.

## Binary search trees
> **Definition.** A tree is a binary search tree (BST) if, at **every** node, all values in the left subtree are smaller than the node and all values in the right subtree are larger (or equal, depending on the convention).

A correct check passes bounds down the tree, or compares with the whole subtree:
```
isBST :: (Tree Int) -> Bool
isBST Leaf = True
isBST (Node x l r) =
  all ((>) x) (inorder l) && all ((<=) x) (inorder r) && isBST l && isBST r
```
Equivalent and faster: a tree is a BST exactly when its inorder list is sorted.

## Common mistakes
> **Mistake.** Checking only the *direct* children for the BST property. `Node 5 (Node 2 Leaf (Node 7 Leaf Leaf)) Leaf` passes that test, yet `7` sits left of `5`. The condition must hold for whole subtrees.

> **Mistake.** Forgetting brackets around constructor arguments: `size Node 1 Leaf Leaf` passes four arguments to `size`; write `size (Node 1 Leaf Leaf)`.

> **Pitfall.** Defining a type twice in one module (e.g. `Tree` near the top and again further down for another exercise) is a compile error; define it once.

> **Pitfall.** Float equality: in a right-angle test, $a^2 + b^2 = c^2$ on Reals from `sqrt` can fail by rounding. Compare squared distances directly, or allow a small tolerance.

## In one minute
- `:: T = C1 | C2 args | ...`: one equation per constructor, `_` for the rest.
- `:: Tree a = Node a (Tree a) (Tree a) | Leaf`; every function: `Leaf` case + `Node x l r` case.
- Size `1 + f l + f r`, depth `1 + max`, sum `x + ...`, search with `||`.
- In-, pre-, postorder decide where `[x]` goes between `f l` and `f r`.
- Trees can hold records; update with `{ p & field = v }`.
- BST: the order condition is about whole subtrees; inorder must be sorted.
