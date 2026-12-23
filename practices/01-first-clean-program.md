# 01 - Introduction: a First Clean Program

> Summary of practice class 01 of Functional Programming. Not official material.

## What the first lab was about
The first practice class is about getting the tools running: create a module, compile it in the Clean IDE and see a result. The smallest working program is enough for that. Writing functions starts in the next lab.

## The smallest Clean program
```
module first
import StdEnv

Start = 4
```

- `module first`: the module name. It must be the same as the file name (`first.icl`), or the compiler refuses the file.
- `import StdEnv`: loads the standard environment, i.e. the basic types, the arithmetic operators and the usual list functions. Without it even `+` is unknown.
- `Start = ...`: the program's entry point. Running the program means *evaluating* the expression on the right of `Start` and printing its value.

> **Definition.** `Start` is the one expression a Clean program computes. There is no `main` procedure and no sequence of statements: the result of the program is the value of `Start`.

> **Example.** `Start = 4` prints `4`; `Start = 3 * 7 + 1` prints `22`; `Start = "hi"` prints `hi`; `Start = (1, True)` prints the tuple.

## Working with the IDE
1. Create a new `.icl` file and write the module header.
2. Create a project for it (the IDE stores this in a `.prj` file).
3. Compile and run. The IDE builds an executable and keeps intermediate files in a `Clean System Files` folder; neither needs editing by hand.
4. To try a different expression, change the `Start` line and run again.

> **Tip.** During the labs it is common to keep many `Start` lines in the file and comment all but one out with `//`. Only one `Start` may be active at a time.

## Common mistakes
> **Mistake.** Module name and file name differ (`module lab1` in `lab01.icl`): the compiler reports an error before looking at any code.

> **Mistake.** Two active `Start` definitions in the same module: Clean sees two definitions of the same name and stops. Comment the old one out.

> **Pitfall.** Forgetting `import StdEnv`: numbers still parse, but operators like `+`, `*` or `==` are undefined.

## In one minute
- A program = `module` line + `import StdEnv` + one `Start` expression.
- The module name must match the file name.
- Running a program means evaluating `Start` and printing the value.
- The IDE keeps a project file and a build folder; leave them alone.
- Keep test expressions as commented-out `Start` lines and enable one at a time.
