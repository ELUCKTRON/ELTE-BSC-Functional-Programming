# 03 - Higher-Order Functions and Recursion

> Summary of lecture 03 of Functional Programming. Not official material.

## More recursive list functions
`init` and `last` are mirror images: both stop at the one-element list `[x]`.
```
init :: [a] -> [a]
init [x]      = []
init [x : xs] = [x : init xs]     // keep heads, drop the very last one

last :: [a] -> a
last [x]      = x
last [x : xs] = last xs           // skip heads until one is left
```
`flatten` concatenates the inner lists one by one: `flatten [l : ls] = l ++ flatten ls`.

## Comparing lists
Operators are ordinary functions written between their arguments; `(==)` in brackets is the prefix form. Two lists are equal when both are empty, or both are non-empty with equal heads and equal tails.

> **Rule (lexicographic order).** `[] < ys` is true for non-empty `ys`; nothing is smaller than `[]`; and `[x:xs] < [y:ys]` holds if `x < y`, or `x == y` and `xs < ys`. This is dictionary order: `[1,9] < [2,0]` and `[4,1] < [4,2]`.

Once `<` and `==` exist, the other comparisons come for free: `<>` is the negation of `==`; `a > b` is just `b < a`; `>=` negates `<`; and `a <= b` negates `b < a`. The type of list `<` needs `| <, == a`: the elements themselves must be comparable.

## Higher-order functions
> **Definition.** A *higher-order function* takes a function as an argument or returns one as its result.

**map** applies a function to every element:
```
map :: (a -> b) [a] -> [b]
map f []       = []
map f [x : xs] = [f x : map f xs]
```
> **Example.** `map (\n = n * 10) [1,2,3]` = `[10,20,30]`. `\n = ...` is a *lambda*: a function without a name, written on the spot.

You can also apply a *list of functions* to one value: `applyAll [f : fs] v = [f v : applyAll fs v]`, so `applyAll [inc, (*) 2] 5` = `[6,10]`.

**filter** keeps the elements that satisfy a predicate (a function returning `Bool`):
```
filter :: (a -> Bool) [a] -> [a]
filter p []  = []
filter p [x : xs]
  | p x       = [x : filter p xs]
  | otherwise = filter p xs
```

**takeWhile / dropWhile** split a list at the *first* element that fails the test.

| Call on `[1,3,4,5,7]` with `isOdd` | Result |
|---|---|
| `filter isOdd` | `[1,3,5,7]` (looks at all) |
| `takeWhile isOdd` | `[1,3]` (stops at 4) |
| `dropWhile isOdd` | `[4,5,7]` (rest from 4) |

> **Mistake.** `takeWhile` is not `filter`: after the first failure it stops, even if later elements would pass.

## Folding
`foldr` replaces every `:` of the list by an operator and the final `[]` by a start value.
```
foldr :: (a b -> b) b [a] -> b
foldr op e []       = e
foldr op e [x : xs] = op x (foldr op e xs)
```
> **Formula.** `foldr (+) 0 [a,b,c]` = $a + (b + (c + 0))$ - the brackets nest to the **right**.

> **Example.** `foldr (*) 1 [2,3,4]` = $2\cdot(3\cdot(4\cdot 1)) = 24$; with start value 5: `foldr (+) 5 [1,2]` = 8.

Many standard functions are just folds:

| Function | As a fold |
|---|---|
| `sum` | `foldr (+) 0` |
| `prod` | `foldr (*) 1` |
| `and` | `foldr (&&) True` |
| `flatten` | `foldr (++) []` |

> **Pitfall.** The start value must be the neutral element of the operator (0 for `+`, 1 for `*`, `True` for `&&`), otherwise the result is shifted. And in a hand-written recursive version, the recursive call must call the same function (`sum` calls `sum`, not `prod`).

## Composition
`o` composes two functions: `(f o g) x = f (g x)`.
```
twice :: (a -> a) a -> a
twice f x = f (f x)          // twice inc 7 -> inc (inc 7) -> 9

Twice :: (t -> t) -> (t -> t)
Twice f = f o f              // returns a new function
```
A chain `h = f o g o k` is easier to read than `h x = f (g (k x))`.

## Partial application and currying
Calling a function with fewer arguments than it takes gives back a function that waits for the rest.
```
add x y = x + y
addTen = add 10              // addTen :: Int -> Int
Start = map (add 10) [1,2]   // [11,12]
```
> **Rule (currying).** A type `Int Int -> Int` is treated the same as `Int -> (Int -> Int)`: a two-argument function is a one-argument function that returns a function.

Operators work the same way when written in prefix form: `(+) 1` is the successor function, `(*) 2` doubles.

> **Mistake.** The supplied argument goes on the **left** of the operator: `(<) 10` means `\x = 10 < x` ("greater than 10"), not "less than 10". Likewise `(-) 1` is `\x = 1 - x`.

## Iteration
- `until p f x` applies `f` again and again, starting from `x`, until `p` holds; e.g. `until ((<) 50) ((*) 3) 1` = 81 (1, 3, 9, 27, 81).
- `iterate f x` builds the infinite list `[x, f x, f (f x), ...]`; e.g. `iterate ((*) 2) 1` = `[1,2,4,8,...]`. Laziness makes this usable, as long as you only take a finite part.

## In one minute
- `init`/`last` stop at `[x]`; list `==` and `<` are defined element by element (dictionary order).
- Higher-order: functions as arguments/results. Lambdas: `\x = ...`.
- `map` transforms each element, `filter` keeps matching ones, `takeWhile`/`dropWhile` cut at the first failure.
- `foldr op e` nests to the right; `sum`, `prod`, `and`, `flatten` are folds.
- `f o g` composes; `twice f = f o f`.
- Partial application: `add 10` is a function; `(<) 10 x` means `10 < x`.
- `until` loops until a test holds; `iterate` gives an infinite list of repeated applications.
