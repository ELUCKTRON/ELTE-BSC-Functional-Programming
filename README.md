# 🧮 Functional Programming — Course Materials

<p align="center">
  <img alt="University: ELTE" src="https://img.shields.io/badge/University-ELTE-1F4E79?style=for-the-badge">
  <img alt="Program: BSc Computer Science" src="https://img.shields.io/badge/Program-BSc%20Computer%20Science-1F4E79?style=for-the-badge">
  <img alt="Semester: 1" src="https://img.shields.io/badge/Semester-1-6A1B9A?style=for-the-badge">
  <img alt="Summaries: 17" src="https://img.shields.io/badge/Summaries-17-B26A00?style=for-the-badge">
  <img alt="Status: Completed" src="https://img.shields.io/badge/Status-Completed-2E7D32?style=for-the-badge">
</p>

<p align="center">
  <img alt="Clean" src="https://img.shields.io/badge/Clean-2C5F8A?style=for-the-badge">
  <img alt="Haskell" src="https://img.shields.io/badge/Haskell-5D4F85?style=for-the-badge&amp;logo=haskell&amp;logoColor=white">
</p>

> **Lecture summaries, practice summaries, homework and exam practice for the course Functional Programming, sorted class by class.** Made for students who take this course now, prepare for the exam, or want to learn the topic on their own.

---

## 📖 Table of Contents

- [📚 About the Course](#-about-the-course)
- [🧠 Topics Covered](#-topics-covered)
- [📅 Class by Class](#-class-by-class)
- [📂 Repository Structure](#-repository-structure)
- [🚀 Getting Started](#-getting-started)
- [🧩 Code Explained](#-code-explained)
- [📌 Notes](#-notes)
- [🔗 External Resources](#-external-resources)
- [📜 Disclaimer](#-disclaimer)
- [🌟 Star This Repo](#-star-this-repo)

---

## 📚 About the Course

| Detail | Info |
|---|---|
| **🏫 University** | Eötvös Loránd University (ELTE), Budapest |
| **🎓 Program** | BSc Computer Science |
| **📆 Semester** | 1 |
| **📘 Lectures** | 8 summaries (PDF and Markdown) |
| **📝 Practices** | 9 summaries (PDF and Markdown) |
| **🏠 Homework** | 18 files in [`homework/`](homework) |
| **🧾 Exams** | 68 files in [`exams/`](exams) |
| **🧰 Tools** | Clean, Haskell |

Semester 1 introduction to functional programming in the Clean language. It covers defining functions, lists, higher-order functions and recursion, tuples, list comprehensions and infinite lists, sorting, records, arrays, algebraic types and trees, abstract data types, and type classes. The folder `exams/haskell-self-practice` has solutions of similar tasks in Haskell.

🎯 In this course we learned to solve problems with functions, recursion and lists instead of loops and changing variables.

---

## 🧠 Topics Covered

- **Functions** — definitions, guards and patterns, no changing variables
- **Lists** — take, drop, map, filter, foldr and lists of lists
- **Recursion and higher-order functions** — accumulators, folding, composition and partial application
- **Tuples and list comprehensions** — also with infinite lists
- **Sorting and primes** — classic algorithms in a few lines
- **Records and arrays** — named fields and direct access by index
- **Algebraic types and trees** — your own types, search trees and abstract data types
- **Type classes** — one name for many types, with instances

---

## 📅 Class by Class

The number of a class is also the number at the start of the file names, so every file with `01-` belongs to class 1. A missing number means that there is no summary for this class.

| Class | Lecture | Practice |
|:---:|---|---|
| **01** | [Introduction and Defining Functions](<lectures/01-introduction-defining-functions.pdf>) | [Introduction: a First Clean Program](<practices/01-first-clean-program.pdf>) |
| **02** | [Lists](<lectures/02-lists.pdf>) | [Defining Simple Functions](<practices/02-defining-simple-functions.pdf>) |
| **03** | [Higher-Order Functions and Recursion](<lectures/03-higher-order-functions-and-recursion.pdf>) | [Higher-Order Functions and Recursion](<practices/03-higher-order-functions-and-recursion.pdf>) |
| **04** | [Tuples, List Comprehensions and Infinite Lists](<lectures/04-tuples-list-comprehensions-infinite-lists.pdf>) | [Working with Lists: take, drop, map and Lists of Lists](<practices/04-lists-take-drop-map.pdf>) |
| **05** | [Sorting and Primes](<lectures/05-sorting-and-primes.pdf>) | [List Comprehensions, map, filter and foldr](<practices/05-list-comprehensions-map-filter-foldr.pdf>) |
| **06** | – | [Higher-Order Functions Practice: Tuples and Generated Lists](<practices/06-tuples-and-generated-lists.pdf>) |
| **08** | [Records, Arrays, Trees and Abstract Data Types](<lectures/08-records-arrays-trees-adt.pdf>) | [Records and Arrays](<practices/08-records-and-arrays.pdf>) |
| **09** | – | [Algebraic Types and Trees](<practices/09-algebraic-types-and-trees.pdf>) |
| **10** | [Type Classes and Instances](<lectures/10-type-classes-and-instances.pdf>) | [Type Classes and Instances](<practices/10-type-classes-and-instances.pdf>) |
| **11** | [Revision](<lectures/11-revision.pdf>) | – |

---

## 📂 Repository Structure

Click a name to open it. ✅ is in this repository, 🔒 is not included.

<details>
<summary><b>Open the file tree</b> (90 lines)</summary>

<pre>
<b>Functional Programming/</b>
│
├── ✅ <a href="README.md">README.md</a>
│
├── <b>lectures/</b>  <i>8 summaries (PDF + md)</i>
│   ├── ✅ <a href="lectures/01-introduction-defining-functions.pdf">01-introduction-defining-functions</a>  (<a href="lectures/01-introduction-defining-functions.md">md</a>)
│   ├── ✅ <a href="lectures/02-lists.pdf">02-lists</a>  (<a href="lectures/02-lists.md">md</a>)
│   ├── ✅ <a href="lectures/03-higher-order-functions-and-recursion.pdf">03-higher-order-functions-and-recursion</a>  (<a href="lectures/03-higher-order-functions-and-recursion.md">md</a>)
│   ├── ✅ <a href="lectures/04-tuples-list-comprehensions-infinite-lists.pdf">04-tuples-list-comprehensions-infinite-lists</a>  (<a href="lectures/04-tuples-list-comprehensions-infinite-lists.md">md</a>)
│   ├── ✅ <a href="lectures/05-sorting-and-primes.pdf">05-sorting-and-primes</a>  (<a href="lectures/05-sorting-and-primes.md">md</a>)
│   ├── ✅ <a href="lectures/08-records-arrays-trees-adt.pdf">08-records-arrays-trees-adt</a>  (<a href="lectures/08-records-arrays-trees-adt.md">md</a>)
│   ├── ✅ <a href="lectures/10-type-classes-and-instances.pdf">10-type-classes-and-instances</a>  (<a href="lectures/10-type-classes-and-instances.md">md</a>)
│   └── ✅ <a href="lectures/11-revision.pdf">11-revision</a>  (<a href="lectures/11-revision.md">md</a>)
│
├── <b>practices/</b>  <i>9 summaries (PDF + md) + code</i>
│   ├── ✅ <a href="practices/01-first-clean-program.pdf">01-first-clean-program</a>  (<a href="practices/01-first-clean-program.md">md</a>)
│   ├── ✅ <a href="practices/01-first-clean-program-lab">01-first-clean-program-lab/</a>
│   │   ├── ✅ <a href="practices/01-first-clean-program-lab/lab01_first_program.exe">lab01_first_program.exe</a>
│   │   └── ✅ <a href="practices/01-first-clean-program-lab/lab01_first_program.icl">lab01_first_program.icl</a>
│   ├── ✅ <a href="practices/02-defining-simple-functions.pdf">02-defining-simple-functions</a>  (<a href="practices/02-defining-simple-functions.md">md</a>)
│   ├── ✅ <a href="practices/02-defining-simple-functions-lab">02-defining-simple-functions-lab/</a>
│   │   ├── ✅ <a href="practices/02-defining-simple-functions-lab/lab02_simple_functions.exe">lab02_simple_functions.exe</a>
│   │   └── ✅ <a href="practices/02-defining-simple-functions-lab/lab02_simple_functions.icl">lab02_simple_functions.icl</a>
│   ├── ✅ <a href="practices/03-higher-order-functions-and-recursion.pdf">03-higher-order-functions-and-recursion</a>  (<a href="practices/03-higher-order-functions-and-recursion.md">md</a>)
│   ├── ✅ <a href="practices/03-higher-order-functions-and-recursion-lab">03-higher-order-functions-and-recursion-lab/</a>
│   │   ├── ✅ <a href="practices/03-higher-order-functions-and-recursion-lab/lab03_recursion_and_lists.exe">lab03_recursion_and_lists.exe</a>
│   │   └── ✅ <a href="practices/03-higher-order-functions-and-recursion-lab/lab03_recursion_and_lists.icl">lab03_recursion_and_lists.icl</a>
│   ├── ✅ <a href="practices/04-lists-take-drop-map.pdf">04-lists-take-drop-map</a>  (<a href="practices/04-lists-take-drop-map.md">md</a>)
│   ├── ✅ <a href="practices/04-lists-take-drop-map-lab">04-lists-take-drop-map-lab/</a>
│   │   ├── ✅ <a href="practices/04-lists-take-drop-map-lab/lab04_lists_take_drop_map.exe">lab04_lists_take_drop_map.exe</a>
│   │   ├── ✅ <a href="practices/04-lists-take-drop-map-lab/lab04_lists_take_drop_map.icl">lab04_lists_take_drop_map.icl</a>
│   │   └── ✅ <a href="practices/04-lists-take-drop-map-lab/operator_notes.icl">operator_notes.icl</a>
│   ├── ✅ <a href="practices/05-list-comprehensions-map-filter-foldr.pdf">05-list-comprehensions-map-filter-foldr</a>  (<a href="practices/05-list-comprehensions-map-filter-foldr.md">md</a>)
│   ├── ✅ <a href="practices/05-list-comprehensions-map-filter-foldr-lab">05-list-comprehensions-map-filter-foldr-lab/</a>  <i>5 files</i>
│   ├── ✅ <a href="practices/06-tuples-and-generated-lists.pdf">06-tuples-and-generated-lists</a>  (<a href="practices/06-tuples-and-generated-lists.md">md</a>)
│   ├── ✅ <a href="practices/06-tuples-and-generated-lists-lab">06-tuples-and-generated-lists-lab/</a>
│   │   ├── ✅ <a href="practices/06-tuples-and-generated-lists-lab/lab06_tuples_and_generated_lists.exe">lab06_tuples_and_generated_lists.exe</a>
│   │   └── ✅ <a href="practices/06-tuples-and-generated-lists-lab/lab06_tuples_and_generated_lists.icl">lab06_tuples_and_generated_lists.icl</a>
│   ├── ✅ <a href="practices/08-records-and-arrays.pdf">08-records-and-arrays</a>  (<a href="practices/08-records-and-arrays.md">md</a>)
│   ├── ✅ <a href="practices/08-records-and-arrays-lab">08-records-and-arrays-lab/</a>
│   │   ├── ✅ <a href="practices/08-records-and-arrays-lab/lab08_records_and_arrays.exe">lab08_records_and_arrays.exe</a>
│   │   └── ✅ <a href="practices/08-records-and-arrays-lab/lab08_records_and_arrays.icl">lab08_records_and_arrays.icl</a>
│   ├── ✅ <a href="practices/09-algebraic-types-and-trees.pdf">09-algebraic-types-and-trees</a>  (<a href="practices/09-algebraic-types-and-trees.md">md</a>)
│   ├── ✅ <a href="practices/09-algebraic-types-and-trees-lab">09-algebraic-types-and-trees-lab/</a>
│   │   ├── ✅ <a href="practices/09-algebraic-types-and-trees-lab/lab09_binary_trees.exe">lab09_binary_trees.exe</a>
│   │   ├── ✅ <a href="practices/09-algebraic-types-and-trees-lab/lab09_binary_trees.icl">lab09_binary_trees.icl</a>
│   │   ├── ✅ <a href="practices/09-algebraic-types-and-trees-lab/lab09_types_arrays_and_records_exercises.exe">lab09_types_arrays_and_records_exercises.exe</a>
│   │   └── ✅ <a href="practices/09-algebraic-types-and-trees-lab/lab09_types_arrays_and_records_exercises.icl">lab09_types_arrays_and_records_exercises.icl</a>
│   ├── ✅ <a href="practices/10-type-classes-and-instances.pdf">10-type-classes-and-instances</a>  (<a href="practices/10-type-classes-and-instances.md">md</a>)
│   └── ✅ <a href="practices/10-type-classes-and-instances-lab">10-type-classes-and-instances-lab/</a>
│       ├── ✅ <a href="practices/10-type-classes-and-instances-lab/lab10_type_classes_and_instances.exe">lab10_type_classes_and_instances.exe</a>
│       └── ✅ <a href="practices/10-type-classes-and-instances-lab/lab10_type_classes_and_instances.icl">lab10_type_classes_and_instances.icl</a>
│
├── <b>homework/</b>  <i>homework and projects</i>
│   ├── ✅ <a href="homework/hw1_last_digit_and_even_odd_check.exe">hw1_last_digit_and_even_odd_check.exe</a>
│   ├── ✅ <a href="homework/hw1_last_digit_and_even_odd_check.icl">hw1_last_digit_and_even_odd_check.icl</a>
│   ├── ✅ <a href="homework/hw2_sum_odd_digits_and_number_to_words.exe">hw2_sum_odd_digits_and_number_to_words.exe</a>
│   ├── ✅ <a href="homework/hw2_sum_odd_digits_and_number_to_words.icl">hw2_sum_odd_digits_and_number_to_words.icl</a>
│   ├── ✅ <a href="homework/hw3_split_list_and_sublist_averages.exe">hw3_split_list_and_sublist_averages.exe</a>
│   ├── ✅ <a href="homework/hw3_split_list_and_sublist_averages.icl">hw3_split_list_and_sublist_averages.icl</a>
│   ├── ✅ <a href="homework/hw4_string_ascii_sum_and_apply_functions.exe">hw4_string_ascii_sum_and_apply_functions.exe</a>
│   ├── ✅ <a href="homework/hw4_string_ascii_sum_and_apply_functions.icl">hw4_string_ascii_sum_and_apply_functions.icl</a>
│   ├── ✅ <a href="homework/hw5_sum_tuples_and_even_numbers_in_matrix.exe">hw5_sum_tuples_and_even_numbers_in_matrix.exe</a>
│   ├── ✅ <a href="homework/hw5_sum_tuples_and_even_numbers_in_matrix.icl">hw5_sum_tuples_and_even_numbers_in_matrix.icl</a>
│   ├── ✅ <a href="homework/hw6_smallest_age_and_its_index.exe">hw6_smallest_age_and_its_index.exe</a>
│   ├── ✅ <a href="homework/hw6_smallest_age_and_its_index.icl">hw6_smallest_age_and_its_index.icl</a>
│   ├── ✅ <a href="homework/hw7_employees_by_salary_and_array_index.exe">hw7_employees_by_salary_and_array_index.exe</a>
│   ├── ✅ <a href="homework/hw7_employees_by_salary_and_array_index.icl">hw7_employees_by_salary_and_array_index.icl</a>
│   ├── ✅ <a href="homework/hw8_salary_categories_and_balanced_tree.exe">hw8_salary_categories_and_balanced_tree.exe</a>
│   ├── ✅ <a href="homework/hw8_salary_categories_and_balanced_tree.icl">hw8_salary_categories_and_balanced_tree.icl</a>
│   ├── ✅ <a href="homework/hw_extra_operator_instances_and_dictionary.exe">hw_extra_operator_instances_and_dictionary.exe</a>
│   └── ✅ <a href="homework/hw_extra_operator_instances_and_dictionary.icl">hw_extra_operator_instances_and_dictionary.icl</a>
│
├── <b>exams/</b>  <i>exam papers and solutions</i>
│   ├── ✅ <a href="exams/endterms">endterms/</a>  <i>14 files</i>
│   ├── ✅ <a href="exams/haskell-self-practice">haskell-self-practice/</a>  <i>24 files</i>
│   ├── ✅ <a href="exams/midterms">midterms/</a>  <i>16 files</i>
│   └── ✅ <a href="exams/progress-tests">progress-tests/</a>  <i>14 files</i>
│
├── ✅ <a href="KNOWN-ISSUES.md">KNOWN-ISSUES.md</a>
│
└── <b>university/</b>  <i>course sheets and class notes</i>
    ├── <b>materials/</b>
    │   ├── ✅ <a href="university/materials/fp-syllabus.pdf">fp-syllabus.pdf</a>
    │   └── 🔒 <i>the rest is not included</i>
    ├── <b>practices/</b>
    │   ├── ✅ <a href="university/practices/03-higher-order-functions-and-recursion-board.pdf">03-higher-order-functions-and-recursion-board.pdf</a>
    │   ├── ✅ <a href="university/practices/05-list-comprehensions-map-filter-foldr-board.pdf">05-list-comprehensions-map-filter-foldr-board.pdf</a>
    │   └── 🔒 <i>6 files not included</i>
    └── 🔒 <i>other folders: 11 files not included</i>
</pre>

</details>

---

## 🚀 Getting Started

```bash
# Clean: open the .icl file in the Clean IDE and choose Project > Update and Run

# Haskell (needs GHC)
runghc exams/haskell-self-practice/haskell-basics.hs

# only want to see the result? Every program is also here as a finished .exe
# (Windows, no Clean or Haskell needed)
# start it in a terminal, so the window stays open
.\homework\hw1_last_digit_and_even_odd_check.exe
```

---

## 🧩 Code Explained

What every program does, in one sentence. Most files have several exercises, and the task is written as a comment above each solution.

### How to read Clean code

These lines are from [pt6_divisor_pairs.icl](exams/progress-tests/pt6_divisor_pairs.icl):

```clean
divisors :: Int -> [Int]
divisors x = [a \\ a <-[1..(x-1)] | x rem a == 0 ]

PT6 :: [Int] -> [(Int,Int)]
PT6 list = [( x , y ) \\ x <-list , y<-(divisors x) ]

//Start = PT6 [10,8] 		// [(10,1),(10,2),(10,5),(8,1),(8,2),(8,4)]
Start = PT6 []			// []
```

- `divisors :: Int -> [Int]` is the type: one number goes in, a list of numbers comes out.
- `[a \\ a <- [1..(x-1)] | ...]` is a list comprehension: take every `a` from 1 to x-1 and keep it if the condition after `|` is true.
- `x rem a == 0` means that the remainder is 0, so `a` divides `x`.
- `PT6` uses two generators: for every `x` in the list, and for every divisor `y` of it, make the pair `(x, y)`.
- `Start` is what the program prints. The other `//Start` lines are more examples: remove the `//` from one, and put `//` before the active one.

### Practices

| File | What it does | Result |
|---|---|---|
| [lab01_first_program.icl](practices/01-first-clean-program-lab/lab01_first_program.icl) | The smallest Clean program: it only prints the number 4. | [.exe](practices/01-first-clean-program-lab/lab01_first_program.exe) |
| [lab02_simple_functions.icl](practices/02-defining-simple-functions-lab/lab02_simple_functions.icl) | First own functions with numbers, strings and `Bool`: add, multiply, remainder, even or odd with guards. | [.exe](practices/02-defining-simple-functions-lab/lab02_simple_functions.exe) |
| [lab03_recursion_and_lists.icl](practices/03-higher-order-functions-and-recursion-lab/lab03_recursion_and_lists.icl) | Recursion on numbers (sum, factorial, digits, powers) and on lists (product, double, delete a value). | [.exe](practices/03-higher-order-functions-and-recursion-lab/lab03_recursion_and_lists.exe) |
| [lab04_lists_take_drop_map.icl](practices/04-lists-take-drop-map-lab/lab04_lists_take_drop_map.icl) | Cuts and changes lists with `take`, `drop`, `map`, `filter` and patterns, for example a palindrome check. | [.exe](practices/04-lists-take-drop-map-lab/lab04_lists_take_drop_map.exe) |
| [operator_notes.icl](practices/04-lists-take-drop-map-lab/operator_notes.icl) | Only notes: what `++`, `+++`, `<>` and `_` mean. | – |
| [lab05_list_exercises.icl](practices/05-list-comprehensions-map-filter-foldr-lab/lab05_list_exercises.icl) | 20 list exercises, most of them with list comprehensions: divisors, minimum, greatest common divisor, delete every third element. | [.exe](practices/05-list-comprehensions-map-filter-foldr-lab/lab05_list_exercises.exe) |
| [lab05_map_filter_foldr_exercises.icl](practices/05-list-comprehensions-map-filter-foldr-lab/lab05_map_filter_foldr_exercises.icl) | List exercises written with `map`, `filter`, `foldr` and `takeWhile`, with lambda functions. | [.exe](practices/05-list-comprehensions-map-filter-foldr-lab/lab05_map_filter_foldr_exercises.exe) |
| [lab05_useful_functions_notes.icl](practices/05-list-comprehensions-map-filter-foldr-lab/lab05_useful_functions_notes.icl) | Only notes: a short list of useful standard functions. | – |
| [lab06_tuples_and_generated_lists.icl](practices/06-tuples-and-generated-lists-lab/lab06_tuples_and_generated_lists.icl) | Works with tuples and generates lists with comprehensions: dominoes, Pythagorean triples, all days of a year. | [.exe](practices/06-tuples-and-generated-lists-lab/lab06_tuples_and_generated_lists.exe) |
| [lab08_records_and_arrays.icl](practices/08-records-and-arrays-lab/lab08_records_and_arrays.icl) | Records (person, fraction, student) and arrays with array comprehensions, for example students with more than n grades. | [.exe](practices/08-records-and-arrays-lab/lab08_records_and_arrays.exe) |
| [lab09_binary_trees.icl](practices/09-algebraic-types-and-trees-lab/lab09_binary_trees.icl) | A binary tree type with recursive functions: size, depth, sum, search and the three ways to walk through a tree. | [.exe](practices/09-algebraic-types-and-trees-lab/lab09_binary_trees.exe) |
| [lab09_types_arrays_and_records_exercises.icl](practices/09-algebraic-types-and-trees-lab/lab09_types_arrays_and_records_exercises.icl) | Own types for days and shapes, array exercises, points, and a check for a binary search tree. | [.exe](practices/09-algebraic-types-and-trees-lab/lab09_types_arrays_and_records_exercises.exe) |
| [lab10_type_classes_and_instances.icl](practices/10-type-classes-and-instances-lab/lab10_type_classes_and_instances.icl) | Type class instances: gives `+`, `-`, `*`, `==` and `toString` a meaning for lists, students and trees, plus a small dictionary. | [.exe](practices/10-type-classes-and-instances-lab/lab10_type_classes_and_instances.exe) |

### Homework

| File | What it does | Result |
|---|---|---|
| [hw1_last_digit_and_even_odd_check.icl](homework/hw1_last_digit_and_even_odd_check.icl) | Checks with guards if the second last digit is even or odd, and if a number fits the word "even" or "odd". | [.exe](homework/hw1_last_digit_and_even_odd_check.exe) |
| [hw2_sum_odd_digits_and_number_to_words.icl](homework/hw2_sum_odd_digits_and_number_to_words.icl) | Adds the odd digits of a number and writes a number in words (4342 is "four-three-four-two"), with recursion. | [.exe](homework/hw2_sum_odd_digits_and_number_to_words.exe) |
| [hw3_split_list_and_sublist_averages.icl](homework/hw3_split_list_and_sublist_averages.icl) | Splits a list into parts of given lengths, and takes the average of every sublist without negative numbers. | [.exe](homework/hw3_split_list_and_sublist_averages.exe) |
| [hw4_string_ascii_sum_and_apply_functions.icl](homework/hw4_string_ascii_sum_and_apply_functions.icl) | Adds the even ASCII codes of a string with `foldr`, and applies a list of functions to a list of lists. | [.exe](homework/hw4_string_ascii_sum_and_apply_functions.exe) |
| [hw5_sum_tuples_and_even_numbers_in_matrix.icl](homework/hw5_sum_tuples_and_even_numbers_in_matrix.icl) | Adds up tuples, and finds all even numbers in a matrix together with their row and column. | [.exe](homework/hw5_sum_tuples_and_even_numbers_in_matrix.exe) |
| [hw6_smallest_age_and_its_index.icl](homework/hw6_smallest_age_and_its_index.icl) | Finds the person with the smallest age, and the position in the list, with a recursive helper function. | [.exe](homework/hw6_smallest_age_and_its_index.exe) |
| [hw7_employees_by_salary_and_array_index.icl](homework/hw7_employees_by_salary_and_array_index.icl) | Selects employees by salary from a list of records, and numbers the odd values of an array. | [.exe](homework/hw7_employees_by_salary_and_array_index.exe) |
| [hw8_salary_categories_and_balanced_tree.icl](homework/hw8_salary_categories_and_balanced_tree.icl) | Lists the employees of a city with their salary category, and checks that every tree node has two children or none. | [.exe](homework/hw8_salary_categories_and_balanced_tree.exe) |
| [hw_extra_operator_instances_and_dictionary.icl](homework/hw_extra_operator_instances_and_dictionary.icl) | An own `+++` for employees, insert for a dictionary, and a small calculator with an algebraic type. | [.exe](homework/hw_extra_operator_instances_and_dictionary.exe) |

### Progress tests

| File | What it does | Result |
|---|---|---|
| [pt1_pt2_yes_no_and_sum_of_odds.icl](exams/progress-tests/pt1_pt2_yes_no_and_sum_of_odds.icl) | A yes/no function with guards, and the sum of the odd numbers up to n with recursion. | [.exe](exams/progress-tests/pt1_pt2_yes_no_and_sum_of_odds.exe) |
| [pt3_remove_middle_of_sublists.icl](exams/progress-tests/pt3_remove_middle_of_sublists.icl) | Removes the middle element of every sublist with `take`, `drop` and `map`. | [.exe](exams/progress-tests/pt3_remove_middle_of_sublists.exe) |
| [pt4_pt5_apply_function_and_tuples_to_lists.icl](exams/progress-tests/pt4_pt5_apply_function_and_tuples_to_lists.icl) | Applies a function to the sublists without negative numbers, and turns (start, end, step) into a list. | [.exe](exams/progress-tests/pt4_pt5_apply_function_and_tuples_to_lists.exe) |
| [pt6_divisor_pairs.icl](exams/progress-tests/pt6_divisor_pairs.icl) | Pairs every number with each of its divisors, with list comprehensions. | [.exe](exams/progress-tests/pt6_divisor_pairs.exe) |
| [pt7_students_who_failed_twice.icl](exams/progress-tests/pt7_students_who_failed_twice.icl) | Finds the students with at least two failed subjects in an array of records. | [.exe](exams/progress-tests/pt7_students_who_failed_twice.exe) |
| [pt8_tree_even_left_odd_right.icl](exams/progress-tests/pt8_tree_even_left_odd_right.icl) | Checks with recursion if every left child in a tree is even and every right child is odd. | [.exe](exams/progress-tests/pt8_tree_even_left_odd_right.exe) |
| [pt_extra_student_order_and_ascii_strings.icl](exams/progress-tests/pt_extra_student_order_and_ascii_strings.icl) | Defines `<` for students (type class instance), and removes strings with an even ASCII sum. | [.exe](exams/progress-tests/pt_extra_student_order_and_ascii_strings.exe) |

### Midterms

| File | What it does | Result |
|---|---|---|
| [midterm_2021_04.icl](exams/midterms/midterm_2021_04.icl) | 10 tasks with lists, tuples and numbers: prime factors, Euler's phi function, intervals, sorting. | [.exe](exams/midterms/midterm_2021_04.exe) |
| [midterm_2021_09_a.icl](exams/midterms/midterm_2021_09_a.icl) | 10 tasks, group A: numbers that appear often, search in a list, symmetric difference, co-primes, a recursive sequence. | [.exe](exams/midterms/midterm_2021_09_a.exe) |
| [midterm_2021_09_b.icl](exams/midterms/midterm_2021_09_b.icl) | 10 tasks, group B: Armstrong numbers, palindromes, primes, an own `zipWith`, the Collatz steps. | [.exe](exams/midterms/midterm_2021_09_b.exe) |
| [midterm_2021_09_c.icl](exams/midterms/midterm_2021_09_c.icl) | 10 tasks, group C: parasitic numbers, list difference, super digit, powers, twin primes. | [.exe](exams/midterms/midterm_2021_09_c.exe) |
| [midterm_2022_03.icl](exams/midterms/midterm_2022_03.icl) | 13 tasks: Disarium and Harshad numbers, valid triangles, a simple cipher, reachable points, polynomials. | [.exe](exams/midterms/midterm_2022_03.exe) |
| [midterm_2022_10.icl](exams/midterms/midterm_2022_10.icl) | 13 tasks, most of them solved in two ways: unique digits, Fibonacci lists, least common multiple, salary statistics. | [.exe](exams/midterms/midterm_2022_10.exe) |
| [midterm_2023_06_retake.icl](exams/midterms/midterm_2023_06_retake.icl) | 12 tasks: two cheapest chocolates, longest working time, tournament matches, binary to decimal. | [.exe](exams/midterms/midterm_2023_06_retake.exe) |
| [midterm_2023_07_second_retake.icl](exams/midterms/midterm_2023_07_second_retake.icl) | 10 tasks: change lists, put family data into tuples and search it, compare the two halves of a number. | [.exe](exams/midterms/midterm_2023_07_second_retake.exe) |

### Endterms

| File | What it does | Result |
|---|---|---|
| [endterm1.icl](exams/endterms/endterm1.icl) | Records, operators for lists, tree height, and an own linked list with insert, reverse, delete and concatenation. | [.exe](exams/endterms/endterm1.exe) |
| [endterm2.icl](exams/endterms/endterm2.icl) | A letter shift cipher, a library with records and operators, a check for balanced (AVL) trees, tree diameter. | [.exe](exams/endterms/endterm2.exe) |
| [endterm3.icl](exams/endterms/endterm3.icl) | Shops with records, a vector type with its operations, an own type class, a binary search tree, a tree with 0 to 3 children. | [.exe](exams/endterms/endterm3.exe) |
| [endterm_a.icl](exams/endterms/endterm_a.icl) | Group A, 12 tasks: strings and arrays, dates with own types, student records, tree changes, the path to a value in a search tree. | [.exe](exams/endterms/endterm_a.exe) |
| [endterm_a_second_solution.icl](exams/endterms/endterm_a_second_solution.icl) | Another solution of the same exam (group A), good for comparing two ways to solve a task. | [.exe](exams/endterms/endterm_a_second_solution.exe) |
| [endterm_b.icl](exams/endterms/endterm_b.icl) | Group B, 12 tasks: hide letters, anagrams, sort arrays, student records, dates, tree changes, the path in a search tree. | [.exe](exams/endterms/endterm_b.exe) |
| [tree_exercises.icl](exams/endterms/tree_exercises.icl) | Extra training with trees: count and collect nodes, check a condition for all nodes, replace values. | [.exe](exams/endterms/tree_exercises.exe) |

### Haskell self-practice

| File | What it does | Result |
|---|---|---|
| [haskell-basics.hs](exams/haskell-self-practice/haskell-basics.hs) | A tour of the Haskell basics; most examples are switched off as comments. The active one finds the first number above 5 with recursion. | [.exe](exams/haskell-self-practice/haskell-basics.exe) |
| [midterm-2021-09-a.hs](exams/haskell-self-practice/midterm-2021-09-a.hs) | The midterm of September 2021, group A, written in Haskell, with tests in `main`. | [.exe](exams/haskell-self-practice/midterm-2021-09-a.exe) |
| [midterm-2021-09-b.hs](exams/haskell-self-practice/midterm-2021-09-b.hs) | The same midterm, group B, in Haskell, with tests in `main`. | [.exe](exams/haskell-self-practice/midterm-2021-09-b.exe) |
| [midterm-2021-09-c.hs](exams/haskell-self-practice/midterm-2021-09-c.hs) | The same midterm, group C, in Haskell, with tests in `main`. | [.exe](exams/haskell-self-practice/midterm-2021-09-c.exe) |
| [progress-tests-1-2.hs](exams/haskell-self-practice/progress-tests-1-2.hs) | Progress tests 1 and 2 in Haskell: the yes/no function and the sum of odd numbers. | [.exe](exams/haskell-self-practice/progress-tests-1-2.exe) |
| [progress-test-3.hs](exams/haskell-self-practice/progress-test-3.hs) | Progress test 3 in Haskell: removes the middle element of every sublist. | [.exe](exams/haskell-self-practice/progress-test-3.exe) |
| [progress-tests-4-5.hs](exams/haskell-self-practice/progress-tests-4-5.hs) | Progress tests 4 and 5 in Haskell: a function as a parameter, and lists made from tuples. | [.exe](exams/haskell-self-practice/progress-tests-4-5.exe) |
| [progress-test-6.hs](exams/haskell-self-practice/progress-test-6.hs) | Progress test 6 in Haskell: pairs of a number and its divisors. | [.exe](exams/haskell-self-practice/progress-test-6.exe) |
| [progress-test-7.hs](exams/haskell-self-practice/progress-test-7.hs) | Progress test 7 in Haskell: students who failed twice, with a record type. | [.exe](exams/haskell-self-practice/progress-test-7.exe) |
| [progress-test-8.hs](exams/haskell-self-practice/progress-test-8.hs) | Progress test 8 in Haskell: the even left, odd right check for a tree. | [.exe](exams/haskell-self-practice/progress-test-8.exe) |
| [progress-test-extra.hs](exams/haskell-self-practice/progress-test-extra.hs) | The extra progress test in Haskell: compares students with the type classes `Eq` and `Ord`. | [.exe](exams/haskell-self-practice/progress-test-extra.exe) |
| [repeated-letters.hs](exams/haskell-self-practice/repeated-letters.hs) | Keeps the letters that appear more than two times in a word, with a list comprehension and `filter`. | [.exe](exams/haskell-self-practice/repeated-letters.exe) |

---

## 📌 Notes

Some small mistakes in the programs are known, see [KNOWN-ISSUES.md](KNOWN-ISSUES.md).

---

## 🔗 External Resources

| Resource | What it is good for |
|---|---|
| [Clean Language Home](https://clean.cs.ru.nl/Clean) | Download, documentation and language report |
| [Learn You a Haskell](https://learnyouahaskell.github.io/) | Friendly book, most ideas are the same in Clean |
| [Cloogle](https://cloogle.org/) | Search engine for Clean functions |

---

## 📜 Disclaimer

This repository is for learning only. It is a student project, not an official page of ELTE, and not connected to it.

- Slides, exercise sheets, official solutions and exam papers belong to the university and their authors.
- There can be mistakes. Check important things with the official course material.
- Use this material to learn, not to submit it as homework.

---

## 🌟 Star This Repo

If these materials help you, please give this repository a ⭐. It costs one click and helps other students to find it.

Found a mistake? Open an issue, every correction is welcome.

---

<p align="center">
  Made with 🧮 by <a href="https://github.com/ELUCKTRON">ELUCKTRON</a> for computer science students
</p>
