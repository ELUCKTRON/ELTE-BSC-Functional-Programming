# 10 - Type Classes and Instances

> Summary of practice class 10 of Functional Programming. Not official material.

The lab gives existing operators (`+`, `-`, `*`, `==`, `toString`) new meanings for new types by writing **instances**, works on nested records, and builds a small dictionary **abstract data type**.

## Instances of existing classes
> **Definition.** An operator like `+` belongs to a *class*: a name plus a type signature that many types can implement. An `instance` gives the implementation for one type.

```
instance + String
where
  (+) a b = a +++ b
```
After this, `"ab" + "cd"` is `"abcd"`. The same works for lists of Ints:

| Instance | Meaning | Example |
|---|---|---|
| `-` on `[Int]` | drop elements that occur in the second list | `[4,5,6] - [5,5]` = `[4,6]` |
| `+` on `[Int]` | pairwise sum, shortest length | `[1,2,3] + [10,20]` = `[11,22]` |
| `*` on `[a]` | pairwise product, keep the longer tail | `[2,3] * [4,5,6]` = `[8,15,6]` |

The pairwise ones use parallel generators: `[x + y \\ x <- a & y <- b]`.

### Instances with a context
The list product works for any element type that itself has `*`:
```
instance * [a] | * a
where
  (*) xs ys
    | length xs >= length ys = [x * y \\ x <- xs & y <- ys] ++ drop (length ys) xs
    = ys * xs
```
`| * a` is a *class constraint*: "provided `a` has `*`". The last line swaps the arguments so the longer list always comes first.

> **Pitfall.** A test like `Start = [1,2] * [3]` can be ambiguous about the element type; add `Start :: [Int]` so the compiler picks the instance.

## Equality and printing for records
Nested records describe a small school model (made-up data):
```
:: Tutor   = { tname :: String, topic :: String }
:: Pupil   = { pname :: String, marks :: {Int}, fav :: Tutor }
:: School  = { sname :: String, pupils :: [Pupil], tutors :: [Tutor] }
```
Field access can be chained: `p.fav.topic`.

**Equality instance.** Two pupils count as equal if their averages differ by less than 0.3 and they have the same favourite tutor:
```
instance == Pupil
where
  (==) p q = abs (avgR p.marks - avgR q.marks) < 0.3 && p.fav.tname == q.fav.tname
```
where `avgR m = avg [toReal x \\ x <-: m]`. Using `abs` replaces the three-case comparison of which average is larger.

**toString instance.** `toString p = p.pname +++ " " +++ toString (avgR p.marks) +++ " " +++ p.fav.tname`; for marks `{4,5,3}` and a tutor called "T1" a pupil named "A" prints `A 4 T1`.

### Queries over the records
- Names of pupils with average at least 4 whose favourite tutor teaches a given topic: a comprehension over `s.pupils` with both conditions, turned into an array.
- All pupil and tutor names shorter than 6 characters: two comprehensions joined with `++`, using `size` on the String.
- The school with the highest overall average: compute a score per school, take `maxList`, then pick the first school with that score; handle the empty array separately.

## Equality for a polymorphic tree
```
instance == (Tree a) | == a
where
  (==) Leaf Leaf = True
  (==) (Node x l r) (Node y m s) = x == y && l == m && r == s
  (==) _ _ = False
```
This lets a test compare a result with the expected tree directly: `Start = prune t isEven == expected` prints `True` when correct.

**Pruning.** `prune` keeps a node only if the predicate holds, otherwise it cuts the node *with its subtrees*:
```
prune :: (Tree a) (a -> Bool) -> Tree a
prune Leaf _ = Leaf
prune (Node x l r) p
  | p x = Node x (prune l p) (prune r p)
  = Leaf
```

## A dictionary ADT
`:: Dict k v :== [(k, v)]` is a *type synonym*: a dictionary is represented as a list of key-value pairs. Operations:

| Operation | Idea |
|---|---|
| `keysNum d` | `length d` |
| `lookupKey d k` | walk the list; `abort` if the key is missing |
| `insertKey d (k, v)` | `abort` if `k` is in `[k2 \\ (k2, _) <- d]`, else `d ++ [(k, v)]` |
| `removeKey d k` | `[(k2, v) \\ (k2, v) <- d \| k2 <> k]`; error if nothing was removed |

A set of rationals, a stack (LIFO) and a queue (FIFO) can be built with the same kind of operation list.

## Common mistakes
> **Mistake.** Ignoring the parameter and using a global value: `keysNum d = length sample` always counts the sample dictionary. Use the argument `d`.

> **Mistake.** Integer average for grades: `avg` on Ints truncates (`{4,4,5}` gives 4). Convert with `toReal` first when decimals matter.

> **Mistake.** Unreachable equations after a catch-all: once `(==) p q = ...` matches everything, later equations for the same function are never used.

> **Pitfall.** `toString` of a Real can print many digits; format or round if an exact output string is expected.

## In one minute
- `instance op Type where (op) a b = ...` gives an operator a meaning for a new type.
- Constraints like `| * a` make an instance work for every element type that supports the operation.
- `==` and `toString` instances let records and trees be compared and printed.
- An `==` instance for `Tree a` makes tests self-checking.
- An ADT = a representation (here a list of pairs) plus a set of operations; report errors with `abort`.
