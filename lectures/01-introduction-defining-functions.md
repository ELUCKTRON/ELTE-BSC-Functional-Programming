# 01 - Introduction and Defining Functions

> Summary of lecture 01 of Functional Programming. Not official material.

## What functional programming is
In functional programming (FP) a program is a collection of function definitions, and running it means **evaluating one expression** until nothing is left to compute. There are no assignments that change state: you build bigger functions by combining (composing) smaller ones, much like in mathematics.

Why people like it:
- programs are short and close to the mathematical specification;
- high abstraction level, so pieces are easy to reuse;
- pure functions are easier to reason about and to prove correct;
- quick to prototype, and independent sub-expressions could be evaluated in parallel.

A short history: Lisp (early 1960s) already treated functions as values that can be passed around; later languages (ML, Miranda, Haskell, Clean) added static type checking, so many errors are caught before the program runs, and *lazy* evaluation. The course uses **Clean**.

## A Clean program
Every program is a module that imports the standard library and defines `Start`; the value of `Start` is what gets printed.

```
module hello
import StdEnv

Start = 7 * 6          // 42
```

Function application is written by putting arguments next to the function, without brackets or commas. Brackets are only for grouping.

| Math notation | Clean |
|---|---|
| $f(a)$ | `f a` |
| $f(a,b) + c\cdot d$ | `f a b + c * d` |
| $f(g(b))$ | `f (g b)` |
| $f(a)\cdot g(b)$ | `f a * g b` |

> **Rule.** Application binds tighter than any operator: `f a + 1` means `(f a) + 1`.

## Evaluation by reduction
> **Definition.** A *redex* (reducible expression) is a part of an expression that matches the left side of a definition. A *reduction step* replaces it by the right side. An expression with no redex left is in *normal form* - that is the result.

> **Example.** With `sq x = x * x - 1`:
> `Start` $\to$ `sq 3` $\to$ `3 * 3 - 1` $\to$ `9 - 1` $\to$ `8` (normal form).

**Lazy vs eager.** Eager evaluation computes all arguments before calling a function. Lazy evaluation computes an argument only when its value is actually needed. Clean is a *pure, lazy* language: this saves work and makes infinite lists possible (only the part you use is ever built).

## Basic types and operators
| Type | Values | Typical operations |
|---|---|---|
| `Int` | `18`, `0`, `-23` | `+ - * /`, `rem`, `abs`, `gcd`, `sign` |
| `Real` | `1.5`, `1.2e3` | `+ - * /`, `sqrt`, `sin`, `exp` |
| `Bool` | `True`, `False` | and, or, not (below) |

Logic: `&&` (and), `||` (or), `not`. Comparisons: `<`, `<=`, `>`, `>=`, `==` (equal), `<>` (not equal). Comments: `// ...` to end of line or `/* ... */`. Useful built-ins from `StdEnv`: `sum [1..10]`, `prod [1..n]`, constant `pi`.

**Names** of your own functions start with a letter followed by letters, digits or `_`; upper and lower case are different, and you cannot reuse a name already defined in `StdEnv`.

> **Example.** Small definitions built from each other:
> `next x = x + 1`, `twice x = x + x`, `fourTimes x = twice (twice x)`.
> `fourTimes 3` $\to$ `twice (twice 3)` $\to$ `twice 6` $\to$ `12`.

## Definitions by cases: guards
A function can have several alternatives, each guarded by a Boolean condition after `|`. The guards are tried **top to bottom**; the first true one wins. `otherwise` is a guard that is always true (and may even be left out on the last line).

```
classify n
  | n < 0     = "negative"
  | n == 0    = "zero"
  | otherwise = "positive"

Start = classify 17          // "positive"
```

> **Mistake.** If no guard is true for some input, the program stops with a run-time error. Make sure the last guard covers everything that is left.

Negation of a number is written `~x` in Clean (e.g. `myAbs x | x < 0 = ~x`).

## Recursive functions
A recursive function calls itself on a *smaller* argument. It needs:
1. a **base case** that is answered directly, and
2. a **recursive case** that moves towards the base case.

```
sumTo :: Int -> Int
sumTo n
  | n == 0 = 0
  | n > 0  = n + sumTo (n - 1)
```

> **Example.** `sumTo 3` $\to$ `3 + sumTo 2` $\to$ `3 + (2 + sumTo 1)` $\to$ `3 + (2 + (1 + sumTo 0))` $\to$ `6`.

The same pattern gives factorial ($n! = n\cdot(n-1)!$, $0! = 1$) and integer powers ($x^n = x\cdot x^{n-1}$, $x^0 = 1$): `power 3 4` gives `81`.

> **Pitfall.** Forgetting the base case, or a recursive call that does not shrink the argument, gives an endless computation. A negative argument to `sumTo` matches no guard and fails.

## In one minute
- An FP program is a set of functions; running it = evaluating `Start`.
- Application is `f x y`, no brackets/commas; it binds tighter than operators.
- Evaluation is repeated reduction of redexes until normal form.
- Clean is pure and lazy: arguments are computed only when needed.
- Basic types `Int`, `Real`, `Bool`; `<>` is "not equal", `~` is negation.
- Guards `| cond = result` are tried in order; `otherwise` catches the rest.
- Recursion = base case + step towards it.
