# 02 - Lists

> Summary of lecture 02 of Functional Programming. Not official material.

## What a list is
> **Definition.** A list is an ordered sequence of values that all have the **same type**. It is written in square brackets with commas: `[3, 1, 4]`. Its type is written `[T]` for elements of type `T`.

In Clean a list is a *linked* structure: each cell holds one element and a reference to the rest. That makes it a **recursive type** - a list is either

- empty: `[]`, or
- a head element in front of a smaller list: `[x : xs]`.

> **Rule.** `[1,2,3]` is only short for `[1 : [2 : [3 : []]]]`, and `[1 : [2,3]]` is the same list too.

Some typed examples:
```
digits :: [Int]
digits = [4, 0, 7]

flags :: [Bool]
flags = [True, 3 > 5]

grid :: [[Int]]                  // a list of lists
grid = [[1, 2], [], [9]]

ops :: [Real -> Real]            // even functions can be elements
ops = [sqrt, sin]
```
Elements may be computed expressions (`[2+2, length [7,8]]`), but they must all have one type: `[1, True]` is a type error. There is no limit on the length, and one-element lists like `[[5,6]]` are fine.

**The empty list** `[]` is *polymorphic*: its element type is fixed by the context. In `sum []` it is a list of numbers, in `and []` of Booleans, in `[[], [4,5]]` of `Int`s.

## Generating lists with ranges
| Expression | Result |
|---|---|
| `[3..7]` | `[3,4,5,6,7]` |
| `[0,5..20]` | `[0,5,10,15,20]` (step = 5) |
| `[10,7..0]` | `[10,7,4,1]` (counting down) |
| `[1,4..9]` | `[1,4,7]` (stops before passing 9) |
| `[6..2]` | `[]` (default step is +1) |
| `[4..]` | `[4,5,6,...]` infinite |

> **Pitfall.** Counting down needs an explicit second element: `[5..1]` is empty, `[5,4..1]` is `[5,4,3,2,1]`.

## Standard list functions
| Call | Result | Meaning |
|---|---|---|
| `hd [7,8,9]` | `7` | first element |
| `tl [7,8,9]` | `[8,9]` | all but the first |
| `last [7,8,9]` | `9` | last element |
| `init [7,8,9]` | `[7,8]` | all but the last |
| `take 2 [7,8,9]` | `[7,8]` | first n elements |
| `drop 2 [7,8,9]` | `[9]` | without the first n |
| `[7,8] ++ [1]` | `[7,8,1]` | concatenation |
| `reverse [7,8,9]` | `[9,8,7]` | reversed |
| `length [7,8,9]` | `3` | number of elements |
| `[7,8,9] !! 1` | `8` | indexing, starts at 0 |
| `isMember 8 [7,8,9]` | `True` | membership test |
| `flatten [[1],[2,3]]` | `[1,2,3]` | join a list of lists |

> **Mistake.** `hd []`, `tl []` and `last []` are not defined and crash the program.

## Defining list functions by recursion
Almost every list function follows the shape of the type: one equation for `[]` and one for `[x : xs]` that calls itself on `xs`.

**take vs drop.** Both stop when the list is empty or `n` reaches 0. `take` *keeps* the heads it walks past, `drop` *throws them away* and returns what is left at the end.
```
take :: Int [a] -> [a]
take n []       = []
take n [x : xs]
  | n < 1       = []
  | otherwise   = [x : take (n - 1) xs]

drop :: Int [a] -> [a]
drop n []       = []
drop n [x : xs]
  | n < 1       = [x : xs]
  | otherwise   = drop (n - 1) xs
```

> **Example.** `take 2 [5,6,7]` $\to$ `[5 : take 1 [6,7]]` $\to$ `[5 : [6 : take 0 [7]]]` $\to$ `[5 : [6 : []]]` = `[5,6]`, while `drop 2 [5,6,7]` $\to$ `drop 1 [6,7]` $\to$ `drop 0 [7]` $\to$ `[7]`.

**reverse** puts the reversed tail in front of the head: `reverse [x : xs] = reverse xs ++ [x]`, with `reverse [] = []`.

> **Example.** `reverse [4,5,6]` $\to$ `reverse [5,6] ++ [4]` $\to$ `reverse [6] ++ [5] ++ [4]` $\to$ `[] ++ [6] ++ [5] ++ [4]` = `[6,5,4]`.

**isMember** checks the head and otherwise searches the tail: `isMember e [y : ys] = y == e || isMember e ys`, and `False` for `[]`. Because it uses `==`, its type carries a constraint: `isMember :: a [a] -> Bool | Eq a` ("for any `a` that has equality").

**flatten** glues the first inner list to the flattened rest: `flatten [l : ls] = l ++ flatten ls`.

## Patterns on lists
The left-hand side of an equation can take a list apart:

| Pattern | Matches |
|---|---|
| `[]` | only the empty list |
| `[x]` | exactly one element |
| `[a, b, c]` | exactly three elements |
| `[x : xs]` | at least one element (head `x`, tail `xs`) |
| `[a, b : rest]` | at least two elements |
| `_` | anything, value not used |

> **Example.** `firstTwo [a, b : rest] = a * b` gives `firstTwo [3,4,10] = 12`; `final [x] = x` and `final [x : xs] = final xs` find the last element.

You can write the same function with guards and `hd`/`tl` (`f l | l == [] = ... | otherwise = ... hd l ... tl l`), but the pattern version is shorter and cannot forget the empty case as easily. `_` is handy when the value is irrelevant: `count [_ : rest] = 1 + count rest`.

> **Mistake.** `[x : xs]` (head and tail) is not `[x, xs]` (a list of exactly two elements). And `++` joins two lists: write `[x] ++ ys`, not `x ++ ys`.

> **Pitfall.** A pattern like `[a, b, c]` makes the function *partial*: calling it on a list of another length is a run-time error.

## Practice evaluations
- `take 4 l ++ drop 4 l` gives back `l` for every list `l`.
- `length (flatten [[1],[2,3],[],[4]])` = `4`.
- `isMember (length [1..3]) [5..9]` = `False`, since 3 is not in `[5..9]`.
- `[1..3] ++ [0] ++ reverse [1..3]` = `[1,2,3,0,3,2,1]`.

## In one minute
- A list holds values of one type; `[]` or `[x : xs]` - a recursive type.
- `[1,2,3]` = `[1:[2:[3:[]]]]`; `[]` takes its type from the context.
- Ranges: `[a..b]`, `[a,b..c]` (step `b-a`), `[a..]` infinite.
- Know `hd tl last init take drop ++ reverse length !! isMember flatten`.
- Recursive list functions: one case for `[]`, one for `[x : xs]`.
- Patterns fix length (`[a,b]`) or a minimum length (`[a,b:r]`); `_` ignores.
- `take` keeps heads, `drop` discards them; `hd []` crashes.
