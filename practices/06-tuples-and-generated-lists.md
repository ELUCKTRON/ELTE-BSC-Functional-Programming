# 06 - Higher-Order Functions Practice: Tuples and Generated Lists

> Summary of practice class 06 of Functional Programming. Not official material.

A practice sheet that mixes `map` over tuples with many "generate this list" tasks. Most of them are one list comprehension; the skill is choosing the generators and the condition.

## Tuples with map and patterns
A tuple groups values of possibly different types: `(3, True)`, `(1, 2, 3)`. Take it apart with a pattern, either in a lambda or in a generator.

| Task | Method |
|---|---|
| average of each pair | `map (\(a, b) = toReal (a + b) / 2.0) ps` |
| pair to triple with sum | `[(a, b, a + b) \\ (a, b) <- ps]` |
| first, middle, last of sublists | `[(hd s, s !! (length s / 2), last s) \\ s <- ls]` |
| neighbouring sublists as pairs | recursion: `[a, b : r]` gives `(a, b)`, a single `[a]` gives `(a, [])` |

> **Example.** `[(a, b, a + b) \\ (a, b) <- [(2, 5), (4, 4)]]` = `[(2,5,7), (4,4,8)]`.

### Summing a list of pairs
Carry both totals in a tuple accumulator:
```
sumPairs :: [(Int, Int)] -> (Int, Int)
sumPairs l = go l (0, 0)
where
  go [] acc = acc
  go [(a, b) : r] (s, t) = go r (s + a, t + b)
```
`sumPairs [(1, 4), (2, 5)]` = `(3, 9)`. A shorter version: `(sum (map fst l), sum (map snd l))`.

## Generating lists with comprehensions
> **Rule.** Generators separated by `,` are **nested** (the right one runs fastest, like inner loops). Generators separated by `&` run **in parallel** (like `zip`) and stop at the shortest.

| Target | Comprehension |
|---|---|
| 7 repeated 5 times | `[7 \\ _ <- [1..5]]` |
| all pairs over `{1,2}` | `[(a, b) \\ a <- [1..2], b <- [1..2]]` |
| `(0,6),(1,5),...,(6,0)` | `[(i, 6 - i) \\ i <- [0..6]]` |
| second component counting down | `[(a, b) \\ a <- [1..3], b <- [3,2..1]]` |
| number with letter | `[(i, c) \\ i <- [1..] & c <- ['a'..'e']]` |
| `[1,2,2,3,3,3]` | `[i \\ i <- [1..3], _ <- [1..i]]` |
| `[[1],[2,2],[3,3,3]]` | `[[i \\ _ <- [1..i]] \\ i <- [1..3]]` |
| first 20 even numbers | `[2 * i \\ i <- [1..20]]` |
| squares of evens | `[x * x \\ x <- [2,4..20]]` |
| alternating `False, True, ...` | `[isEven i \\ i <- [1..10]]` |
| dominoes without repeats | `[(a, b) \\ b <- [0..6], a <- [0..b]]` |

> **Example.** The domino trick: letting the inner generator depend on the outer one (`a <- [0..b]`) produces each unordered pair once, so `(1,0)` never appears next to `(0,1)`.

> **Example.** Grouping consecutive numbers into triples: `[(3*k+1, 3*k+2, 3*k+3) \\ k <- [0..3]]` = `[(1,2,3),(4,5,6),(7,8,9),(10,11,12)]`.

### Number tasks
- Divisors of 45: `[d \\ d <- [1..45] | 45 rem d == 0]` = `[1,3,5,9,15,45]`.
- Prime test: `isPrime n = n > 1 && [d \\ d <- [2..n-1] | n rem d == 0] == []`. Checking up to $\sqrt{n}$ is enough and much faster.
- Pythagorean triples with $a \le b$: `[(a, b, c) \\ c <- [1..], b <- [1..c], a <- [1..b] | a*a + b*b == c*c]`; take as many as needed with `take`, since the list is infinite.
- All (hour, minute) pairs: `[(h, m) \\ h <- [0..23], m <- [0..59]]`. For (month, day) pairs, the inner range depends on a helper `daysIn month`.

### Neighbour duplicates
Compare each element with the next one by zipping the list with its own tail:
```
hasTwins :: [Int] -> Bool
hasTwins l = or [a == b \\ a <- l & b <- tl l]
```
`hasTwins [3, 1, 1, 4]` = `True`. To *remove* neighbour duplicates, keep `x` only when it differs from the element before it (recursion with pattern `[a, b : r]`). Flattening one level of a list of lists of lists is `[s \\ group <- lll, s <- group]`.

## Common mistakes
> **Mistake.** Using `,` where `&` was meant: `[(i, c) \\ i <- [1..3], c <- ['a'..'c']]` gives all 9 combinations, not the 3 pairs `(1,'a'), (2,'b'), (3,'c')`.

> **Mistake.** Generating from an infinite list without a bound in the right place: `[x \\ x <- [1..] | x < 10]` never finishes, because the filter does not stop the generator. Use `takeWhile` or a finite range.

> **Pitfall.** `tl []` crashes, so `hasTwins []` needs its own case (or use a pattern-based recursion).

> **Pitfall.** Order of nested generators changes the output order: `a <- ..., b <- ...` varies `b` fastest.

## In one minute
- Tuples are taken apart by patterns, in lambdas `\(a, b) = ...` or generators `(a, b) <- ps`.
- A tuple accumulator sums several things in one pass.
- `,` nests generators, `&` zips them; inner ranges may depend on outer variables.
- Repetition: `_ <- [1..k]`; dominoes: `a <- [0..b]`.
- Divisors and primes are one comprehension each.
- Neighbours: zip the list with its tail.
