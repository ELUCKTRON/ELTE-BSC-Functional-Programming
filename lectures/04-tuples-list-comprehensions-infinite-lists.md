# 04 - Tuples, List Comprehensions and Infinite Lists

> Summary of lecture 04 of Functional Programming. Not official material.

## Warm-up: folds and maps
Typical one-liners combining last lecture's tools (variants):
- product of 1..6: `foldr (*) 1 [1..6]` = 720;
- join inner lists: `foldr (++) [] [[1],[2,3]]` = `[1,2,3]`;
- total number of elements in a list of lists: `foldr (+) 0 (map length ls)`;
- first element of every inner list: `map hd ls`.

## Tuples
> **Definition.** A tuple groups a **fixed** number of values that may have **different types**, written in round brackets: `(3, 'z')` has type `(Int, Char)`.

- Any size from 2 up: pairs, triples, ... A "1-tuple" does not exist: `(8)` is just the number 8.
- Tuples can nest and hold lists or even functions: `([0,5], cos)` has type `([Int], Real -> Real)`, and `('a', (True, 2))` has type `(Char, (Bool, Int))`.
- Take them apart by **pattern matching**: `addPair (a, b) = a + b`.
- Standard selectors for pairs: `fst (x, y) = x`, `snd (x, y) = y`; for triples `fst3`, `snd3`, `thd3`.

> **Example.** `toInt 'a'` is 97, so `shift (n, c) = n + toInt c` gives `shift (3, 'a')` = 100.

Tuples are the usual way to **return several results**:
```
splitAt :: Int [a] -> ([a], [a])
splitAt n xs = (take n xs, drop n xs)    // splitAt 2 [7,8,9] = ([7,8],[9])
```
A list of pairs works as a small lookup table:
```
lookup :: [(k, v)] k -> v | == k
lookup [(key, val) : rest] wanted
  | key == wanted = val
  | otherwise     = lookup rest wanted
// lookup [('a',1), ('b',2)] 'b' = 2   (no entry -> run-time error)
```

## Zipping
`zip2` pairs up the elements of two lists position by position and stops at the end of the **shorter** list.
```
zip2 :: [a] [b] -> [(a, b)]
zip2 [x : xs] [y : ys] = [(x, y) : zip2 xs ys]
zip2 _        _        = []
```
> **Example.** `zip2 [1,2,3] ['p','q']` = `[(1,'p'), (2,'q')]`. The StdEnv `zip` takes the two lists *as one pair*: `zip ([1,2], "ab")`. `unzip` goes the other way, giving a pair of lists.

## List comprehensions
> **Definition.** `[ e \\ x <- xs | cond ]` builds the list of values `e`, one for every `x` drawn from `xs` (the *generator*) for which `cond` (the *filter*) is true.

> **Example.** `[ n * n \\ n <- [1..6] | isOdd n ]` = `[1, 9, 25]`. Without the filter it is the same as `map (\n = n * n) [1..6]`.

Several generators:

| Combinator | Meaning | For `a <- [1,2]`, `b <- [7,8]` |
|---|---|---|
| `,` nested | every combination, last one changes fastest | `[(1,7),(1,8),(2,7),(2,8)]` |
| `&` parallel | walk both lists side by side (like zip) | `[(1,7),(2,8)]` |

A later generator may use earlier variables:
```
[ (i, j) \\ i <- [1..3], j <- [i..3] ]
// [(1,1),(1,2),(1,3),(2,2),(2,3),(3,3)]
```

**map, filter and zip as comprehensions**
```
mapC f xs    = [ f x \\ x <- xs ]
filterC p xs = [ x \\ x <- xs | p x ]
zipC xs ys   = [ (a, b) \\ a <- xs & b <- ys ]
```
Functions that need to look at neighbours or accumulate (`sum`, `reverse`, `take`, `isMember`) are awkward as comprehensions - use recursion or folds there.

> **Mistake.** Mixing up `,` and `&`: with `,` you get $m \cdot n$ results, with `&` only $\min(m, n)$.

## Infinite lists
Thanks to lazy evaluation a list may be endless; only the elements that are demanded are ever computed.
- ranges: `[5..]`, `[0,10..]`;
- recursive generators: `from n = [n : from (n + 1)]`;
- `repeat x` = `[x, x, x, ...]` (defined as a list that refers to itself), and `take n (repeat x)` gives `n` copies;
- `iterate f x` = `[x, f x, f (f x), ...]`.

> **Rule.** An infinite intermediate list is fine as long as the **final** result is finite: cut it with `take` or `takeWhile`.

> **Example.** Powers of 2 below 100: `takeWhile ((>) 100) (iterate ((*) 2) 1)` = `[1,2,4,8,16,32,64]`.

> **Example (digits of a number).** `iterate (\x = x / 10) 3071` = `[3071, 307, 30, 3, 0, 0, ...]`. Keep the non-zero part with `takeWhile ((<) 0)`, take each `rem 10`, and reverse: `[3,0,7,1]`.

> **Pitfall.** `length [1..]`, `filter p` with a test that never succeeds again, or `takeWhile` whose test never fails all run forever. Also, the integer `/` truncates, which is what makes the digit trick work.

## Practice: Fibonacci and counting
**Fibonacci.** Writing the recurrence $F_0 = F_1 = 1$, $F_n = F_{n-1} + F_{n-2}$ directly as two recursive calls recomputes the same values many times (exponential time). Carrying the last two values as **accumulators** makes it linear:
```
fibFast n = go n 1 1
where
  go 0 a b = a
  go k a b = go (k - 1) b (a + b)     // fibFast 5 = 8
```
**Counting occurrences** with an accumulator: walk the list, add 1 whenever the element equals the target. Shorter: `length [ y \\ y <- xs | y == x ]`.

## In one minute
- Tuples: fixed size, mixed types, no 1-tuple; use patterns, `fst`, `snd`.
- Return several results as a tuple (`splitAt`); lists of pairs act as lookup tables.
- `zip` pairs elements and stops at the shorter list; `unzip` reverses it.
- Comprehension: `[ e \\ x <- xs | cond ]`; `,` = all combinations, `&` = side by side.
- `map`, `filter`, `zip` are one-line comprehensions.
- Infinite lists (`[n..]`, `repeat`, `iterate`) work by laziness; finish with `take`/`takeWhile`.
- Accumulators turn exponential `fib` into a linear loop.
