# 05 - List Comprehensions, map, filter and foldr

> Summary of practice class 05 of Functional Programming. Not official material.

This lab solves list tasks with **list comprehensions** and with the higher-order functions `map`, `filter`, `foldr` and `takeWhile`. It also covers divisors and the greatest common divisor, the building blocks of prime tests.

## List comprehensions
> **Definition.** `[expr \\ x <- list | condition]` builds a list: take each `x` from `list`, keep it if `condition` holds, and put `expr` into the result.

| Task | Comprehension |
|---|---|
| double the non-zero elements | `[2*x \\ x <- l \| x <> 0]` |
| odd $+2$, even $-2$ | `[if (isEven x) (x-2) (x+2) \\ x <- l]` |
| smaller than the head | `[x \\ x <- l \| x < hd l]` |
| drop long sublists | `[s \\ s <- ls \| length s < 10]` |
| divisors of `n` | `[d \\ d <- [1..n] \| n rem d == 0]` |
| powers $x^1..x^n$ | `[x ^ i \\ i <- [1..n]]` |
| `n` copies of a list | `[l \\ _ <- [1..n]]` |

> **Example.** Divisors of 12: `[d \\ d <- [1..12] | 12 rem d == 0]` = `[1,2,3,4,6,12]`. A number `n > 1` is prime exactly when this list is `[1, n]`.

### Using positions: zip with an index
To act on "every second" or "every third" element, pair each element with its position:
```
everyOther :: [Int] -> [Int]
everyOther l = [x \\ (x, i) <- zip (l, [0..]) | isEven i]
```
`everyOther [5,6,7,8,9]` = `[5,7,9]`. With `[1..]` and `i rem 3 <> 0` you delete every third element; with `map` over a list of lists you do it inside each sublist.

## where and helper accumulators
A local helper in a `where` block can carry extra state, e.g. the smallest value seen so far:
```
smallest :: [Int] -> Int
smallest [x : xs] = go xs x
where
  go [] m = m
  go [y : ys] m
    | y < m = go ys y
    = go ys m
```
The greatest common divisor is a two-line recursion (Euclid): `gcdE x 0 = x`, `gcdE x y = gcdE y (x rem y)`. For `(48, 18)`: `(18, 12)`, `(12, 6)`, `(6, 0)`, so the answer is `6`.

## map, filter, foldr
The same kind of tasks with higher-order functions only:

| Task | Higher-order version |
|---|---|
| add 100 to all | `map ((+) 100) l` |
| last digits | `map (\x = x rem 10) l` |
| reverse each sublist | `map reverse ls` |
| keep positives, then double | `map ((*) 2) (filter ((<) 0) l)` |
| sum of $1..n$ | `foldr (+) 0 [1..n]` |
| product | `foldr (*) 1 l` |
| sum of each sublist | `map (foldr (+) 0) ls` |
| drop empty sublists | `filter (\s = s <> []) ls` |

> **Rule (foldr).** `foldr f e [a, b, c]` = `f a (f b (f c e))`. Choose `e` as the neutral value of `f`: `0` for `+`, `1` for `*`, `True` for `&&`.

> **Rule (all / any).** `and (map isEven l)` is "all elements are even" (`True` for `[]`); `or (map isEven l)` is "at least one is even" (`False` for `[]`).

### Partial application
`(+) 100` is `+` with its first argument fixed: a function waiting for one more number. Careful with non-symmetric operators: `(<) 0` means `\x = 0 < x` ("positive"), and `(>) n` means `\x = n > x` ("smaller than n"). Likewise `map (copies 3) l` fixes the first parameter of a two-parameter function.

> **Example.** `(^) 3` is $x \mapsto 3^x$, so `map ((^) 3) [1,2,3]` = `[3,9,27]`, while `map (\x = x ^ 3) [1,2,3]` = `[1,8,27]`. Do not confuse the two.

### Tuples in comprehensions
Pattern-match tuples directly in the generator: averages of pairs `[toReal (a + b) / 2.0 \\ (a, b) <- ps]`, or extending pairs to triples `[(a, b, a + b) \\ (a, b) <- ps]`.

## Common mistakes
> **Mistake.** "Remove the element at position k" written as `[y \\ y <- l | y <> l !! k]` removes every element *equal* to that value, not just the one at position k. Use the index: `[y \\ (y, i) <- zip (l, [0..]) | i <> k]`.

> **Mistake.** Comparing neighbours by starting from a fixed index like `l !! 1`: on short lists this crashes. Pair the list with its own tail instead: `zip (l, tl l)`.

> **Pitfall.** Reading `(<) 0` as "less than zero". The operator's *left* argument is fixed, so it tests `0 < x`.

> **Pitfall.** An average needs Reals: `toReal (a + b) / 2.0`, not `(a + b) / 2`.

## In one minute
- `[e \\ x <- l | cond]`: generator, filter, result expression.
- `zip (l, [0..])` gives each element its index for position-based tasks.
- `map f`, `filter p`, `foldr f e`, `and`/`or` cover most list tasks in one line.
- Partial application fixes the *first* argument: `(<) 0` = "is positive".
- `where` holds helpers with accumulators; gcd by `gcd y (x rem y)`.
- Divisors via a comprehension; a prime has exactly two divisors.
