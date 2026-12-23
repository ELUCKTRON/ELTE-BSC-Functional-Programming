# 05 - Sorting and Primes

> Summary of lecture 05 of Functional Programming. Not official material.

## Sorting in general
`StdEnv` already offers `sort` (`sort [4,2,9,1]` = `[1,2,4,9]`). Writing sorts yourself is good practice for recursion. All sorts here have a type like `[a] -> [a] | Ord a`: they work for **any** element type that has an ordering (`<`).

## Insertion sort
**Idea.** Inserting one element into an *already sorted* list is easy: walk along until you meet an element that is not smaller, and put the new one in front of it. Sorting = inserting the elements one by one into an initially empty list.
```
insert :: a [a] -> [a] | Ord a
insert e []      = [e]
insert e [y : ys]
  | e <= y       = [e, y : ys]        // found the spot
  | otherwise    = [y : insert e ys]  // keep looking

isort :: [a] -> [a] | Ord a
isort []       = []
isort [x : xs] = insert x (isort xs)
```
> **Example.** `isort [3,1,2]` = `insert 3 (insert 1 (insert 2 []))` = `insert 3 (insert 1 [2])` = `insert 3 [1,2]` = `[1,2,3]`.

Cost: up to $n$ steps per insertion, so $O(n^2)$ in the worst case. Equivalently `isort = foldr insert []`.

## Merge sort
**Merging** two *sorted* lists: compare the two heads, output the smaller, continue with what is left. When one list runs out, the rest of the other is appended.
```
merge :: [a] [a] -> [a] | Ord a
merge [] ys = ys
merge xs [] = xs
merge [x : xs] [y : ys]
  | x <= y    = [x : merge xs [y : ys]]
  | otherwise = [y : merge [x : xs] ys]
```
**Merge sort**: split the list in two halves, sort each half recursively, merge the results. Lists of length 0 or 1 are already sorted.
```
msort :: [a] -> [a] | Ord a
msort xs
  | n <= 1    = xs
  | otherwise = merge (msort (take h xs)) (msort (drop h xs))
where
  n = length xs
  h = n / 2
```
> **Note.** A `where` block defines local helper values visible in all guards of that equation, so `n` is computed once.

> **Example.** `msort [5,2,8,1]` $\to$ `merge (msort [5,2]) (msort [8,1])` $\to$ `merge [2,5] [1,8]` $\to$ `[1,2,5,8]`. Cost $O(n \log n)$.

> **Mistake.** `merge` assumes both inputs are already sorted; on unsorted input it just interleaves: `merge [3,1] [2,0]` = `[2,0,3,1]`.

## Quicksort
Take the first element as the **pivot**; sort the smaller elements and the others separately (two comprehensions) and put the pivot in between.
```
qsort :: [a] -> [a] | Ord a
qsort []      = []
qsort [p : r] = qsort [ s \\ s <- r | s < p ]
                ++ [p] ++
                qsort [ b \\ b <- r | b >= p ]
```
> **Example.** `qsort [4,6,1,4,2]`: pivot 4, small part `[1,2]`, big part `[6,4]`. Recursively `qsort [1,2]` = `[1,2]` and `qsort [6,4]` = `[4,6]`, so the result is `[1,2] ++ [4] ++ [4,6]` = `[1,2,4,4,6]`.

Average $O(n \log n)$; an already sorted input makes every split one-sided and gives $O(n^2)$.

> **Pitfall.** Use `<` on one side and `>=` on the other. Using `<` and `>` loses duplicates of the pivot; using `<=` and `>=` counts them twice.

## Prime numbers
**By divisors.** A number $n > 1$ is prime exactly when its only divisors are $1$ and $n$.
```
divides d n = n rem d == 0
divisors n  = filter (\d = divides d n) [1..n]
isPrime n   = divisors n == [1, n]
primesUpTo m = filter isPrime [1..m]
```
> **Example.** `divisors 12` = `[1,2,3,4,6,12]`, not prime; `divisors 13` = `[1,13]`, prime. Note `divisors 1` = `[1]`, which is not `[1,1]`, so 1 is correctly *not* prime.

**Sieve of Eratosthenes** on an infinite list: the head of the list is prime; remove all its multiples from the rest and repeat.
```
sieve [p : xs] = [p : sieve [ k \\ k <- xs | k rem p <> 0 ]]
Start = take 10 (sieve [2..])    // [2,3,5,7,11,13,17,19,23,29]
```
Laziness makes this work: each prime is produced as soon as it is needed.

> **Mistake.** The sieve condition must *keep* non-multiples (`<> 0`); with `== 0` you keep exactly the wrong numbers.

## Practice: duplicates
- `exists x l`: is `x` in `l`? `False` for `[]`, else `y == x || exists x ys`.
- `hasDup l`: for `[x : xs]`, true if `x` occurs in `xs` or `xs` itself has a duplicate.
- `removeAll x l`: drop every element equal to `x`, keep the others in order.
- `nub l`: keep the head, then remove all copies of it from the tail and continue; `nub [3,1,3,2,1]` = `[3,1,2]`.

## Guards, where and tuples together
Solving $ax^2+bx+c=0$ shows guards, local definitions and a tuple result `(String, [Real])` in one function: with discriminant $D = b^2 - 4ac$ in a `where` block, the guards distinguish $a = 0$ (not quadratic), $D < 0$ (no real roots), $D = 0$ (one root $-b/2a$) and $D > 0$ (two roots).

> **Formula.** $x_{1,2} = \dfrac{-b \pm \sqrt{D}}{2a}$, $D = b^2 - 4ac$. E.g. $x^2 - 5x + 6$: $D = 1$, roots 3 and 2.

## In one minute
- Sorts have type `[a] -> [a] | Ord a`.
- Insertion sort: insert each element into a sorted list, $O(n^2)$.
- Merge sort: halve, sort, merge; $O(n\log n)$; `merge` needs sorted inputs.
- Quicksort: pivot + two comprehensions (`<` and `>=`); worst case on sorted input.
- `where` defines local values shared by all guards.
- Prime test: divisors are exactly `[1, n]`; the sieve filters multiples of each head out of `[2..]`.
- Removing duplicates: keep the head, delete its copies from the tail, recurse.
