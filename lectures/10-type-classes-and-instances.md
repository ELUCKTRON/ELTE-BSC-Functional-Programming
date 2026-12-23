# 10 - Type Classes and Instances

> Summary of lecture 10 of Functional Programming. Not official material.

## Overloading
> **Definition.** A name is *overloaded* when it means different (but related) functions for different types - `+` on `Int` and on `Real`, `==` on numbers and on lists. A **class** is the name of such an overloaded operation (or a group of them); an **instance** gives its definition for one concrete type.

Instances of a predefined class are written with `instance <class> <type> where ...`:
```
instance + String
where
    (+) a b = a +++ b            // +++ is string concatenation

Start = "fun" + "ctional"        // "functional"
```
An instance for a composite type can **require** instances for its parts:
```
instance + (a, b) | + a & + b
where
    (+) (p, q) (r, s) = (p + r, q + s)

Start = (1, 2.5) + (10, 0.5)     // (11, 3.0)
```
> **Rule.** The context `| + a & + b` reads "if `a` and `b` both support `+`". `StdEnv` does the same for equality: `==` on pairs and triples needs `Eq` for every component and compares them one by one.

## Polymorphic functions with class constraints
A function that uses an overloaded operator works for every type with an instance, and its type says so:
```
triple :: a -> a | + a
triple x = x + x + x             // triple 4 = 12, triple 1.5 = 4.5
```
Several constraints are listed with commas: `disc :: a a a -> a | *, -, fromInt a` (the coefficient 4 is written `fromInt 4` so it gets the right type). If the same list keeps returning, give it a name with a **class synonym**:
```
class Arith a | *, -, fromInt a
disc :: a a a -> a | Arith a
disc a b c = b * b - fromInt 4 * a * c    // disc 1.0 3.0 2.0 = 1.0
```

## Defining a new class
A class can introduce its own members; operators may get a fixity (`infixl 6` = left-associative, same level as `+`).
```
class Shift a
where
    (>>>) infixl 6 :: a a -> a
    origin         :: a

instance Shift Char
where
    (>>>) c d = toChar (toInt c + toInt d - toInt 'a')
    origin    = 'a'

Start = 'c' >>> 'b'              // 'd'
```

## Example 1: rational numbers
With `:: Q = {nom :: Int, den :: Int}` and a simplifying constructor `mkQ`, instances make fractions behave like built-in numbers:

| Class | Definition idea |
|---|---|
| `+`, `-` | $\frac{a}{b} \pm \frac{c}{d} = \frac{ad \pm cb}{bd}$, then simplify |
| `fromInt` | `mkQ i 1` |
| `zero`, `one` | `fromInt 0`, `fromInt 1` |
| `<` | $\frac{a}{b} < \frac{c}{d} \iff ad < cb$ (positive denominators) |
| `toString` | `"n/d"`, or just `"n"` when the denominator is 1 |

> **Example.** `mkQ 1 4 + mkQ 1 6` = $\frac{6 + 4}{24} = \frac{5}{12}$; `toString (mkQ 6 3)` = `"2"`.

With `+`, `<`, `zero` etc. available, even ranges work: `[zero, mkQ 1 2 .. one]` gives the fractions 0, 1/2, 1.

> **Mistake.** `toString (zero + zero)` is **ambiguous**: nothing tells the compiler which type's `zero` is meant. Fix it by naming the type, e.g. a local `s :: Q` with `s = zero + zero`, then `toString s`.

## Example 2: complex numbers
`:: C = {re :: Real, im :: Real}` with `mkC r i`:

| Class | Definition |
|---|---|
| `+`, `-` | componentwise |
| `*` | $(a+bi)(c+di) = (ac - bd) + (ad + bc)i$ |
| `/` | here only by a real number; otherwise `abort` |
| `fromReal`, `toReal` | $r \mapsto r + 0i$; back only if the imaginary part is 0 |
| `zero`, `one` | `fromReal 0.0`, `fromReal 1.0` |
| `abs` | $\sqrt{a^2 + b^2}$ as a complex number |
| `~` | used here for the conjugate $a - bi$ |
| `toString`, `==` | `"a+bi"`; equal when both parts are equal |

> **Example.** `mkC 1.0 2.0 * mkC 3.0 (-1.0)` = $(3 + 2) + (-1 + 6)i = 5 + 5i$; `abs (mkC 6.0 8.0)` = 10.

> **Note.** `abort "message"` stops the program; it is the usual way to mark an operation as undefined for some inputs.

## Constructor classes: one map for many containers
A class can range over **type constructors** (things like `[]`, `Maybe`, `Tree` that still need an element type):
```
class Map t :: (a -> b) (t a) -> t b
```
| Instance | What `Map f` does |
|---|---|
| `[]` | ordinary `map` over the list |
| `Maybe` (`Just x` or `Nothing`) | `Just (f x)`; `Nothing` stays `Nothing` |
| binary `Tree` | apply `f` in every node, keep the shape |
| rose tree `Node1 x kids` | apply `f` to `x`, then map recursively over `kids` |
| `((,) a)` - pairs | change only the **second** component: `(x, f y)` |

> **Example.** `Map inc (Just 9)` = `Just 10`; `Map inc ('k', 1)` = `('k', 2)`; `Map inc [1,2]` = `[2,3]`.

> **Pitfall.** For pairs the instance is for `(,) a` with the first type fixed, so `Map` can only touch the second component.

## In one minute
- Class = name of an overloaded operation; instance = its definition for one type.
- `instance + (a,b) | + a & + b`: composite instances depend on the parts' instances.
- Constraints in types: `f :: a -> a | + a`; class synonyms bundle several constraints.
- New classes declare members (with optional fixity); instances implement them.
- Rationals and complex numbers become first-class numbers through instances of `+ - * / zero one toString < ==`.
- Ambiguous overloading (`toString (zero + zero)`) needs a type annotation.
- Constructor classes (`class Map t`) generalize `map` to lists, `Maybe`, trees and pairs.
