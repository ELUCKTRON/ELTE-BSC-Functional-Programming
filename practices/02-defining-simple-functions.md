# 02 - Defining Simple Functions

> Summary of practice class 02 of Functional Programming. Not official material.

This lab practises writing small functions on numbers, Booleans and strings, and reusing one function inside another. Lists themselves are not used yet.

## Shape of a function definition
> **Definition.** A function has a *type line* and one or more *equations*: `name :: T1 T2 -> R` says it takes arguments of types `T1` and `T2` and returns `R`; `name a b = expression` says how the result is computed.

```
triple :: Int -> Int
triple n = 3 * n

joinWords :: String String -> String
joinWords a b = a +++ " " +++ b
```

Arguments are separated by spaces, not commas, both in the type and in a call: `joinWords "red" "fox"`. Brackets are only for grouping: `triple (2 + 1)`.

## The operators the exercises needed
| Operator | Types | Example | Result |
|---|---|---|---|
| `+ - *` | Int or Real | `7 * 6` | `42` |
| `/` | Int (whole part) | `17 / 5` | `3` |
| `/` | Real | `7.0 / 2.0` | `3.5` |
| `rem` | Int | `17 rem 5` | `2` |
| `^` | power | `3 ^ 4` | `81` |
| `==`, `<>` | equality | `4 == 4` | `True` |
| `+++` | String | `"ab" +++ "c"` | `"abc"` |

> **Rule.** Int and Real never mix automatically. `halve x = x / 2.0` needs `x :: Real`; with an `Int` you write `x / 2` and get the whole part.

## What the exercises asked
- **Arithmetic on parameters:** sum and product of two numbers, product of three Reals, doubling, halving a Real, integer division.
- **Boolean results:** are two numbers equal, is `y` a factor of `x` (`x rem y == 0`), is a number even.
- **Strings:** join three strings with `+++`.
- **Formulas:** a polynomial like $x^4 + 3x^3 + 4x^2$ written directly with `^`.
- **Reuse:** solve a task by calling an earlier function.

> **Example (reuse).** With `lastBit n = n rem 2` already written, evenness becomes `isEven2 n = lastBit n == 0`. A formula that extends another one only adds the new part: `poly2 x = poly1 x + x - 10`.

> **Example (combining two helpers).** `ratio a b = (a * b) / (a + b)` can also be written `ratio a b = mul a b / add a b`; for `a = 3, b = 6` both give `18 / 9 = 2`.

## A preview: guards and recursion
Two more tools are used everywhere from the next lab on:
```
parity :: Int -> String
parity n
  | n rem 2 == 0 = "even"
  = "odd"

pow :: Int Int -> Int
pow a 0 = 1
pow a b = a * pow a (b - 1)
```
A guard `| condition = result` is tried from top to bottom; the last line without a condition is the "otherwise" case.

## Common mistakes
> **Mistake.** Adding a number to a string: `triple 2 + "x"` is a type error. Convert first with `toString` and join with `+++`.

> **Mistake.** Expecting `/` on Ints to give a fraction: `9 / 2` is `4`. Use Reals (`9.0 / 2.0`) when the fraction matters.

> **Pitfall.** A function call binds tighter than any operator: `triple 2 + 1` is `(triple 2) + 1 = 7`, not `triple 3`. Add brackets when the argument is an expression.

> **Pitfall.** Large powers overflow: `10 ^ 10` does not fit in a 32-bit `Int` and gives a wrong number on such systems.

## In one minute
- Type line `f :: A B -> R`, then equation `f a b = ...`; arguments separated by spaces.
- `/` on Int truncates, `rem` gives the remainder, `^` is power, `+++` joins strings.
- Int and Real do not mix; String and Int do not mix either.
- Reuse earlier functions instead of repeating formulas.
- Guards (`| cond = ...`) pick a case; recursion needs a base equation first.
