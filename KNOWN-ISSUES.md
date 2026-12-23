# Known issues

Small mistakes in the programs, and the right behaviour.

## Midterms, endterms and homework (Clean)

| File | Problem |
|---|---|
| `exams/midterms/midterm_2021_09_a.icl` | `gap2C` compares only the first two numbers, not the whole list. |
| `exams/midterms/midterm_2021_09_b.icl` | `elementInInterval` compares values, not positions. It is only right for sorted lists without repeated values. |
| `exams/midterms/midterm_2023_07_second_retake.icl` | `LorNot` does not check that all other cells are 0. |
| `exams/endterms/endterm_a.icl` | `isAnagram` does not count the letters, so "aab" and "abb" count as anagrams. |
| `exams/endterms/tree_exercises.icl` | `check10` uses `&&` between the two branches. For "at least one node" it must be `\|\|`. |
| `homework/hw7_employees_by_salary_and_array_index.icl` | `employeeByCategory` does not count a salary of exactly 2001. It must be `>= 2001`. |

## Haskell self-practice

| File | Problem |
|---|---|
| `exams/haskell-self-practice/midterm-2021-09-a.hs` | `findPrev 5 [1,2,3,4,5,6]` gives 1, but 4 is right. |
| `exams/haskell-self-practice/midterm-2021-09-b.hs` | `getRidPal` also removes numbers with one digit, but the expected results in the comments keep them. |
| `exams/haskell-self-practice/progress-test-3.hs` | Some expected results in the comments are wrong: for `[3]` the code gives `[3]`, for `[3,4]` it gives `[3]`. |

Not a mistake: `pt6_divisor_pairs.exe` and `endterm_a.exe` print only `[]`, because the active example has an empty result.
