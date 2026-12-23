# 04 - Working with Lists: take, drop, map and Lists of Lists

> Summary of practice class 04 of Functional Programming. Not official material.

This lab trains the standard list functions, the first higher-order functions (`map`, `takeWhile`, `filter`) with lambda expressions, functions on *lists of lists*, and pattern order. Tuples and comprehensions follow in the next labs.

## Cutting lists with take, drop, init, tl
| Call | Result |
|---|---|
| `take 2 [4,5,6,7]` | `[4,5]` |
| `drop 2 [4,5,6,7]` | `[6,7]` |
| `tl [4,5,6,7]` | `[5,6,7]` |
| `init [4,5,6,7]` | `[4,5,6]` |

Exercises in this group:
- **Cut in the middle:** with `h = length l / 2`, return `[take h l, drop h l]`. For an odd length the second half is the longer one.
- **First two and last two:** `take 2 l ++ drop (length l - 2) l`, with a guard returning `[]` when the list is shorter than 4.
- **Remove first and last:** `init (tl l)`, guarded for lists shorter than 2.

> **Example.** `length [1..7] / 2 = 3`, so cutting `[1..7]` gives `[[1,2,3],[4,5,6,7]]`.

## map, takeWhile and lambdas
> **Definition.** `map f l` applies `f` to every element; `takeWhile p l` keeps elements from the front as long as `p` holds and stops at the first failure; `filter p l` keeps *all* elements where `p` holds.

A *lambda* writes a small function inline: `\x = x * 2` (or `\x -> x * 2`).

> **Example.** "Keep elements up to the first 0, then halve them": `map (\x = x / 2) (takeWhile (\x = x <> 0) [6, 3, -4, 0, 8])` = `map ... [6,3,-4]` = `[3, 1, -2]`. The `8` after the zero is never reached.

The same task can be written by hand: stop with `[]` when the head is 0, otherwise `[x / 2 : f xs]`. Both versions were practised; the `map`/`takeWhile` one is shorter.

## Functions on lists of lists
For `[[Int]]` the pattern is `[list : lists]`: `list` is the first inner list, `lists` the rest.

| Task | Step for `[l : ls]` | With `map` |
|---|---|---|
| heads of sublists | `[hd l : f ls]` | `map hd` |
| tails of sublists | `[tl l : f ls]` | `map tl` |
| last of each | `[last l : f ls]` | `map last` |
| put 0 in front | `[[0 : l] : f ls]` | `map (\l = [0 : l])` |
| drop last of each | `[init l : f ls]` | `map init` |
| flatten | `l ++ f ls` | `flatten` |
| square everything | `[sq l : f ls]` | `map (map (\x = x*x))` |

> **Example.** Squaring inside sublists needs a map inside a map: `map (map (\x = x * x)) [[2,3],[4]]` = `[[4,9],[16]]`.

## Pattern order matters
Equations are tried top to bottom and the first match wins.
```
kind :: [Int] -> Int
kind []     = 0
kind [1, _] = 1     // two elements, starting with 1
kind [_, 9] = 2     // two elements, ending with 9
kind _      = 3
```
`kind [1, 9]` gives `1`, not `2`, because the second equation matches first. Swapping those two lines changes the answer.

## Palindrome numbers
Turn the number into its digit list, then compare with the reversed list:
```
digits :: Int -> [Int]
digits 0 = []
digits n = digits (n / 10) ++ [n rem 10]

isPal :: Int -> Bool
isPal n = digits n == reverse (digits n)
```
> **Example.** `digits 4054` = `[4,0,5,4]`, reversed `[4,5,0,4]`, so `isPal 4054` is `False`; `isPal 727` is `True`.

## Common mistakes
> **Mistake.** A recursive call that does not shrink the input: writing `f n l` again instead of `f n (tl l)` (or `f n xs`) in the "skip" case never terminates. This happened in a first try of "keep elements smaller than n".

> **Mistake.** Giving a function parameter a name in a pattern position by accident: `f notempty [[x:xs]]` matches only a list with *one* inner list. To drop empty sublists just use `filter (\l = l <> []) ls`.

> **Pitfall.** `hd`, `tl`, `last`, `init` crash on `[]`. Heads and lasts of sublists are only safe when no sublist is empty.

> **Pitfall.** `takeWhile` stops at the first failure, `filter` checks every element: on `[1, 0, 2]` with `<> 0` they give `[1]` and `[1, 2]`.

## In one minute
- `take`/`drop` cut by position, `init`/`tl` drop one end; guard short lists.
- `map f`, `filter p`, `takeWhile p` with lambdas `\x = ...` replace most hand-written recursion.
- On `[[a]]`, pattern `[l : ls]`; inner work often is `map (map f)`.
- First matching equation wins: order special patterns before general ones.
- Digits via `rem 10` and `/ 10`; palindrome = list equals its reverse.
- Make sure every recursive call works on a smaller list.
