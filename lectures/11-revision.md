# 11 - Revision

> Summary of lecture 11 of Functional Programming. Not official material.

This lecture walks through the whole course once more. Below: the key tools per topic, each with a small example, as an exam checklist.

## Functions, guards and recursion on numbers
Numbers are taken apart digit by digit with `rem 10` (last digit) and `/ 10` (drop the last digit; integer division).
```
digitSum :: Int -> Int
digitSum 0 = 0
digitSum n = n rem 10 + digitSum (n / 10)        // digitSum 407 = 11
```
> **Example.** Turning a number into its digit list with an accumulator: `toDigits 0 acc = acc`, `toDigits n acc = toDigits (n / 10) [n rem 10 : acc]`. Then `toDigits 1221 []` = `[1,2,2,1]`, and a number is a palindrome when this list equals its `reverse`.

Other classics: $x^n$ by recursion on $n$; Fibonacci with two recursive calls (slow) or with accumulators (fast). Composition `f o g`, `twice f = f o f`, and `_` for ignored arguments (`second _ y = y`).

## Lists, patterns and recursion
Know by heart: `hd tl take drop ++ flatten reverse length last init isMember`.

Patterns can contain **constants**, so a single equation can treat one value specially:
```
dropZeros []        = []
dropZeros [0 : t]   = dropZeros t          // skip every 0
dropZeros [h : t]   = [h : dropZeros t]    // dropZeros [0,4,0,2] = [4,2]
```
> **Rule.** Equations are tried top to bottom, so the special pattern `[0 : t]` must come **before** the general `[h : t]`.

A recursion that does the same thing to every element is a `map`: "remove the first element of every sublist" is just `map tl` (crashes on an empty sublist; `map (drop 1)` does not). "Put a 0 in front of every sublist" is `map ((++) [0])` or `map (\l = [0 : l])`.

## Higher-order functions
| Task | One-liner |
|---|---|
| $1 + 2 + \dots + n$ | `foldr (+) 0 [1..n]` |
| $n!$ | `foldr (*) 1 [1..n]` |
| $1^2 + \dots + n^2$ | `foldr (+) 0 (map (\x = x*x) [1..n])` |
| flatten | `foldr (++) []` |
| triple the negative numbers | `map ((*) 3) (filter ((>) 0) l)` |
| halve values up to the first 0 | `map (\x = x / 2) (takeWhile ((<>) 0) l)` |
| sum of every sublist | `map (foldr (+) 0) ls` |
| copy each element n times | `map (replicate n) l` |

> **Mistake.** Prefix operator sections put the given argument **first**: `(>) 0` means `0 > x`, i.e. "x is negative".

Use `abort "..."` for inputs where the function is undefined (e.g. a sum up to a negative $n$).

## List comprehensions and tuples
```
staircase = [ [k \\ _ <- [1..k]] \\ k <- [1..4] ]
// [[1],[2,2],[3,3,3],[4,4,4,4]]

divisorsOf n = [ d \\ d <- [1..n] | n rem d == 0 ]

pythag = take 3 [ (p,q,h) \\ h <- [1..], q <- [1..h], p <- [1..q]
                          | p*p + q*q == h*h ]
// [(3,4,5),(6,8,10),(5,12,13)]

labels = [ (i, ch) \\ i <- [1..] & ch <- ['a'..'c'] ]
// [(1,'a'),(2,'b'),(3,'c')]
```
> **Note.** In `pythag` the *outer* generator `h` (hypotenuse) must be the infinite one; an infinite inner generator would never let the outer one advance. Bounding `p <= q <= h` also avoids duplicates.

Tuples: `fst`, `snd`, `fst3`/`snd3`/`thd3`, `zip`, `unzip`. Summing a list of pairs component-wise: `unzip` it, then `(sum xs, sum ys)`; for `[(1,5),(2,6)]` that is `(3,11)`. Extending each pair with its sum: `[ (x, y, x + y) \\ (x, y) <- ps ]`.

## Sorting and primes
- **Insertion sort:** insert each element into an already sorted list.
- **Merge sort:** split in halves, sort, `merge` two sorted lists.
- **Quicksort:** pivot `p`; `qsort` of the elements `< p`, then `[p]`, then `qsort` of those `>= p`.
- **Sieve:** `sieve [p : xs] = [p : sieve [k \\ k <- xs | k rem p <> 0]]` on `[2..]`.

> **Example.** `qsort [3,5,1,3]` = `qsort [1] ++ [3] ++ qsort [5,3]` = `[1,3,3,5]`.

## Records, arrays and trees
Records: declare with named fields, select with `r.f`, match with `{f = v}`, update with `{r & f = v}`. Arrays `{Int}`: `a.[i]` from 0; comprehensions over arrays use `<-:`.

Trees `:: Tree a = Node a (Tree a) (Tree a) | Leaf`: one equation per constructor. Three traversal orders, shown for `t = Node 2 (Node 1 Leaf Leaf) (Node 3 Leaf Leaf)`:

| Order | Visit | Result for `t` |
|---|---|---|
| preorder | root, left, right | `[2,1,3]` |
| inorder | left, root, right | `[1,2,3]` (sorted for a search tree) |
| postorder | left, right, root | `[1,3,2]` |

Tree sort = build a search tree, then read it inorder. Variants: values in leaves, different types for nodes and leaves, three children, rose trees (`Node a [Tree a]`), and `map`/`fold` written for trees.

## Abstract data types
Definition module = type name plus signatures; implementation module = hidden representation. The Bag (multiset) is a list of `(count, element)` pairs: inserting increases a count or adds `(1, e)`; removing decreases it and drops the pair at 0; the size is the sum of the counts.

> **Example.** Bag after inserting 7, 7, 2: `[(2,7),(1,2)]`; remove 2 once: `[(2,7)]`.

## Classes and instances
- Instances for pairs follow one pattern: `instance * (a,b) | * a & * b` multiplies componentwise; the same for `+ - / zero one ~`.
- A class synonym bundles constraints: `class Num3 a | +, *, fromInt a`, then `f :: a -> a | Num3 a`.
- A new class declares members, optionally with a fixity, and instances fill them in.
- Constructor class `class Map t :: (a -> b) (t a) -> t b` with instances for lists, `Maybe`, binary trees, rose trees and pairs (only the second component changes).

> **Example.** `(2, 3) * (4, 5)` = `(8, 15)`; `Map inc (Node 1 Leaf Leaf)` = `Node 2 Leaf Leaf`.

## In one minute
- Numbers: `rem 10` and `/ 10` take digits apart; accumulators build lists in the right order.
- Lists: `[]` and `[x : xs]` cases; constant patterns go before general ones.
- Higher-order: `map`, `filter`, `takeWhile`, `foldr`, composition, partial application.
- Comprehensions: `,` = all combinations, `&` = side by side; put infinite generators outermost.
- Sorts: insertion, merge, quick; primes by divisors or by the sieve.
- Records, arrays, algebraic trees with pre/in/post-order; ADTs hide representations.
- Classes and instances overload operators; `Map` works for any container.
