# 08 - Records and Arrays

> Summary of practice class 08 of Functional Programming. Not official material.

The lab introduces Clean's **arrays** (written in curly braces), array comprehensions, **records** with named fields, a rational-number record, and a small enumeration type used inside a record.

## Arrays
> **Definition.** `{Int}` is an array of Ints, written `{2, 4, 6}`. Unlike a list it allows direct access by index: `a.[i]`, counting from 0.

| Expression | Meaning |
|---|---|
| `{2, 4, 6}.[1]` | `4` |
| `size a` | number of elements |
| `[x \\ x <-: a]` | array to list (`<-:` reads from an array) |
| `{x \\ x <- l}` | list to array |
| `{f x \\ x <-: a}` | map over an array |
| `"lambda".[2]` | `'m'` - a String is an array of Char |

> **Example.** `{c \\ c <- ['o','k']}` builds the String `"ok"`, because a String is `{#Char}`.

> **Pitfall.** When `Start` returns an array built from a comprehension, the compiler may not know which array kind you mean. Give `Start` a type line, e.g. `Start :: {Int}`.

### Array comprehensions in the exercises
- Powers of 10: `{10 ^ k \\ k <- [1..6]}`.
- Pairs `(0,0)..(n,n)`: `{(k, k) \\ k <- [0..n]}`.
- Repeated halving `{100, 50, 25, 12, 6, 3, 1}`: generate with `iterate (\x = x / 2) 100`, cut with `takeWhile ((<) 0)`, then turn the list into an array.

> **Example.** `takeWhile ((<) 0) (iterate (\x = x / 2) 40)` = `[40, 20, 10, 5, 2, 1]`; `iterate` alone would be infinite.

### Two arrays at once
Parallel generators walk two arrays together: the element-wise maximum is `{max x y \\ x <-: a & y <-: b}`. Removing all copies of the maximum: compute `m = maxList [x \\ x <-: a]` once, then `{x \\ x <-: a | x <> m}`.

## Records
> **Definition.** A record type has named fields: `:: Book = { title :: String, pages :: Int, done :: Bool }`. A value lists all fields: `{ title = "Sample", pages = 120, done = False }`. Field access is `b.pages`.

Patterns can mention only the fields they need:
```
status :: Book -> String
status { done = True } = "done"
status _               = "to do"
```

> **Rule.** A record is updated by copying it with some fields changed: `{ b & pages = 130 }` is a new record; `b` itself is unchanged.

### Rational numbers as a record
`:: Q = { num :: Int, den :: Int }` stores a fraction. A constructor function keeps every value in normal form:
```
mkQ :: Int Int -> Q
mkQ n d
  | d == 0    = abort "zero denominator"
  | d < 0     = mkQ (~n) (~d)
  = { num = n / g, den = d / g }
where g = gcd n d
```
`mkQ 6 (-8)` gives `{num = -3, den = 4}`. Equality of two fractions does not need simplifying at all: $\frac{a}{b} = \frac{c}{d}$ exactly when $a \cdot d = b \cdot c$, so `eqQ p q = p.num * q.den == p.den * q.num`.

## Enumerations inside records
`:: Campus = North | South | East` defines a type with three constant values (constructor names start with a capital letter). A record can use it as a field type:
```
:: Learner = { code :: Int, campus :: Campus, marks :: [Int] }
```
Task: from an array of such records, return `(code, campus)` of everyone with more than `k` marks.
```
busy :: {Learner} Int -> [(Int, Campus)]
busy arr k = [(s.code, s.campus) \\ s <-: arr | length s.marks > k]
```
The same can be written with `filter` and `map` on the list `[s \\ s <-: arr]`.

## Typical practice tasks
- Remove a character from a String: `{c \\ c <-: s | c <> ch}`.
- Keep lists whose (max - min) squared exceeds a bound: a comprehension over `<-:` with `maxList` and `minList`.
- Every value appears at least twice: for each `x`, count its occurrences with a comprehension and require `>= 2` for all.
- Monotonic array: compare neighbours `a.[i]` and `a.[i+1]`; it is monotonic if all pairs are `<=` or all pairs are `>=`.
- Values at given indices: keep only indices `i` with `0 <= i < size a`, then read `a.[i]`.

## Common mistakes
> **Mistake.** Using `<-` on an array or `<-:` on a list: `<-` reads lists, `<-:` reads arrays.

> **Mistake.** Misspelling a field or parameter name (`s.grade` for `s.marks`, `arrStudents` for `arr`): the compiler reports an undefined name, which is easy to miss in a long comprehension.

> **Pitfall.** `a.[i]` with an index outside `0 .. size a - 1` is a run-time error; filter invalid indices first.

> **Pitfall.** Negating an expression is written `~n` in Clean; `-` is binary subtraction (or part of a literal such as `-3`).

## In one minute
- Arrays `{...}`, index `a.[i]` from 0, `size a`, Strings are Char arrays.
- `<-:` reads an array, `<-` a list; `{e \\ ...}` builds an array.
- Records: `{ f = v, ... }`, access `r.f`, update `{ r & f = v }`, partial patterns.
- Keep rationals normalised in `mkQ`; compare by cross-multiplication.
- Enumeration types (`A | B | C`) make good record fields.
