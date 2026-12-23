# 03 - Higher-Order Functions and Recursion

> Summary of practice class 03 of Functional Programming. Not official material.

The lab is almost entirely about **recursion**: first on numbers (sums, factorial, digits, powers), then on lists (transforming, filtering, building lists). It also shows the *accumulator* style, which prepares the folds of the lecture.

## Recursion on numbers
> **Method.** 1) Write the base case (the smallest input, usually `0` or `n < 1`). 2) Write the general case: do one step of work and call the function on a smaller input. 3) Check that every call really gets closer to the base case.

```
sumTo :: Int -> Int
sumTo n
  | n < 1 = 0
  = n + sumTo (n - 1)
```

> **Example.** `sumTo 4` $\to$ `4 + sumTo 3` $\to$ `4 + 3 + sumTo 2` $\to$ `4 + 3 + 2 + 1 + 0` = `10`.

The same skeleton solved most number tasks; only the step changes:

| Task | Base | Step |
|---|---|---|
| factorial | `fac 0 = 1` | `n * fac (n-1)` |
| power $x^n$ | `pow x 0 = 1` | `x * pow x (n-1)` |
| $1^2 + \dots + n^2$ | `0` | `n*n + f (n-1)` |
| $\sum 2i(2i+1)$ | `0` | `2*n*(2*n+1) + f (n-1)` |
| $1^1 + 2^2 + \dots + n^n$ | `0` | `n^n + f (n-1)` |

### Digits of a number
`rem 10` gives the last digit, `/ 10` removes it. Recursing on `n / 10` walks through the digits from right to left.
```
digitSum :: Int -> Int
digitSum 0 = 0
digitSum n = n rem 10 + digitSum (n / 10)
```
> **Example.** `digitSum 907` $\to$ `7 + digitSum 90` $\to$ `7 + 0 + digitSum 9` $\to$ `7 + 0 + 9 + 0` = `16`. Counting digits is the same with `1 +` instead of `n rem 10 +`.

> **Pitfall.** `countDigits 0 = 0` makes the count of the number 0 itself zero, and for negative numbers `rem` gives negative digits (`digitSum -54` is `-9`). Decide what the task expects for these inputs.

## Recursion on lists
A list is `[]` or `[x : xs]`, so a list function usually has exactly these two equations.

| Task | Empty case | `[x : xs]` case |
|---|---|---|
| add 3 to every element | `[]` | `[x + 3 : f xs]` |
| product | `1` | `x * f xs` |
| double only positives | `[]` | guard: skip `x` if negative, else `[2*x : f xs]` |
| remove all `n` | `[]` | guard: skip if `x == n`, else keep |

```
keepPos :: [Int] -> [Int]
keepPos [] = []
keepPos [x : xs]
  | x < 0 = keepPos xs
  = [2 * x : keepPos xs]
```
> **Example.** `keepPos [3, -1, 5]` = `[6 : keepPos [-1,5]]` = `[6 : keepPos [5]]` = `[6, 10]`.

### Building lists from numbers
`copies a b` returns `b` copies of `a`: base `b < 1` gives `[]`, otherwise `[a : copies a (b - 1)]`. A second function can reuse it on every element of a list, e.g. turn `[7, 8]` into `[[7,7,7],[8,8,8]]` by putting `copies x 3` in front of the result for the tail.

### The middle element
Index into the list with `!!` (indices start at 0): for a non-empty list the middle is `l !! (length l / 2)`; the empty list returns the agreed value `-1`. For `[1..4]` this picks index 2, the element `3`.

## Accumulators (tail recursion)
Instead of building `n + (n-1 + (...))`, carry the partial result in an extra parameter and return it at the end:
```
sumAcc :: Int Int -> Int
sumAcc 0 acc = acc
sumAcc n acc = sumAcc (n - 1) (acc + n)
```
`sumAcc 4 0` passes `(3,4)`, `(2,7)`, `(1,9)`, `(0,10)` and returns `10`. The same idea on lists: `sumL [] acc = acc` and `sumL [x : xs] acc = sumL xs (acc + x)`. This is exactly what `foldl` does, and the lecture's higher-order functions replace such hand-written loops.

A counter parameter limits how far recursion goes, e.g. add only the first `k` elements: stop when the list is empty *or* `k` is 0.

## Common mistakes
> **Mistake.** Missing or unreachable base case: `f n = n + f (n - 1)` with no stop runs forever, and `f 0 = 0` never stops for negative inputs. Use `n < 1` when negatives are possible.

> **Mistake.** Writing `x ++ rest` with an element `x`. `++` joins two *lists*: use `[x : rest]` or `[x] ++ rest`.

> **Mistake.** Using `hd` and `tl` on a list that might be empty, or a pattern like `[x]` only: the function crashes on inputs the patterns do not cover.

> **Pitfall.** A counter larger than the list: `takeSum 10 [1,2]` must stop at `[]`, so the empty-list equation has to come before (or alongside) the counter check.

## In one minute
- Recursion = base case + one step on a smaller input.
- Numbers shrink by `n - 1` or `n / 10`; `rem 10` takes the last digit.
- Lists: one equation for `[]`, one for `[x : xs]`; guards decide keep or skip.
- `[x : xs]` adds an element, `++` joins lists, `!!` indexes from 0.
- An accumulator parameter turns the recursion into a loop (like `foldl`).
- Always test the edge cases: `0`, negatives, `[]`, a counter that is too big.
