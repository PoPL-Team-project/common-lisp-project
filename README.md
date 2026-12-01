# Project 3 – Functional Programming with Common Lisp

## Team Information

Team Name: 3musketeers

Team Members:
- Nathan Kauffman
- Matthew Hanna
- Rebeca Soto

## Program Structure

The project is divided into five functional components: set operations, Boolean logic, recursive list processing, merge sort, and the Student Course Analyzer.

All function implementations and helper functions are contained in `3musketeers_project3.lisp`. The implementations use recursion and avoid modifying existing data. Functions reuse previously implemented functions where appropriate to reduce code duplication. For example, the Student Course Analyzer uses `set-intersection` to determine which courses two students have in common.

The `tests.lisp` file loads the main implementation and executes automated tests. Each test displays the function being tested, input values, expected result, actual result, and pass or fail status. A summary of the results is displayed after all tests have completed.

Implementations of 18 functional programming functions in Common Lisp, written with recursion (no loops and no built-in list helpers like `append`, `reverse`, or `remove-duplicates`).

| File | What it contains |
| --- | --- |
| `3musketeers_project3.lisp` | All function definitions |
| `tests.lisp` | Test suite (loads the main file and prints PASS/FAIL for each test) |

## Requirements

- A Common Lisp implementation. These instructions use [SBCL](https://www.sbcl.org/) (Steel Bank Common Lisp).
- Optional: Emacs with SLIME (see [Running in Emacs](#running-in-emacs)).

## Quick start (terminal)

From the project folder:

```sh
# Run the test suite
sbcl --non-interactive --load tests.lisp
```

The last lines show the totals:

```
TOTAL PASSED: 59 | TOTAL FAILED: 0
```

To try functions yourself, start an interactive REPL:

```sh
sbcl
```

```lisp
(load "3musketeers_project3.lisp")
(set-union '(1 2 3) '(2 3 4))   ; => (1 2 3 4)
(quit)
```

## Running in Emacs

### 1. One-time setup

1. Install SBCL and make sure `sbcl` works in a terminal.
2. Install SLIME (the Lisp mode for Emacs). Add this to your init file (`~/.emacs` or `~/.emacs.d/init.el`):

   ```elisp
   (require 'package)
   (add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
   (package-initialize)
   (setq inferior-lisp-program "sbcl")
   ```

3. Restart Emacs, then run `M-x package-refresh-contents` and `M-x package-install RET slime RET`.

### 2. Load and use the functions

1. Open the code: `C-x C-f` and choose `3musketeers_project3.lisp`.
2. Start Lisp: `M-x slime`. A `*slime-repl sbcl*` window opens.
3. Go back to the code buffer and press `C-c C-k` to compile and load the whole file.
4. Type calls in the REPL, for example `(list-reverse '(1 2 3))`, and press `RET`.

### 3. Run the tests in Emacs

The REPL must be in the project folder for `load` to find the files. In the SLIME REPL, type `,` (comma), then `cd`, and choose the project folder. Then run:

```lisp
(load "tests.lisp")
```

### Useful SLIME keys

| Keys | What it does |
| --- | --- |
| `M-x slime` | Start the Lisp REPL |
| `C-c C-k` | Compile and load the current file |
| `C-c C-c` | Compile only the function under the cursor (after editing one function) |
| `C-x C-e` | Evaluate the expression right before the cursor |
| `M-p` / `M-n` | Previous / next command in the REPL |
| `q` | Close the debugger window after an error |
| `,quit` | Exit SLIME (type in the REPL) |

**No SLIME?** You can use the built-in Lisp mode instead: `M-x run-lisp` starts SBCL (using `inferior-lisp-program`), and `C-c C-l` loads a file.

## Function reference

In Lisp, `T` means true and `NIL` means false or the empty list. Put a `'` (quote) before a list so Lisp treats it as data instead of a function call.

### Sets

A set is a plain list, for example `'(1 2 3)`.

| Function | Description | Example | Result |
| --- | --- | --- | --- |
| `(set-member set item)` | `T` if `item` is in `set` | `(set-member '(1 2 3) 2)` | `T` |
| `(set-union set-1 set-2)` | All items in either set, without duplicates | `(set-union '(1 2 3) '(2 3 4))` | `(1 2 3 4)` |
| `(set-intersection set-1 set-2)` | Items in both sets | `(set-intersection '(1 2 3) '(2 3 4))` | `(2 3)` |
| `(set-diff set-1 set-2)` | Items in `set-1` but not in `set-2` | `(set-diff '(1 2 3) '(2 3 4))` | `(1)` |
| `(set-symmetric-diff set-1 set-2)` | Items in exactly one of the sets | `(set-symmetric-diff '(1 2 3) '(2 3 4))` | `(1 4)` |

### Student records

The student functions take a list of students. Each student is a list of an ID followed by `(course grade)` pairs:

```lisp
(defparameter *students*
  '((101 (cs101 90) (ma201 80))
    (102 (cs101 70) (ph100 100))))
```

The student list always comes **first**, then the student ID(s).

| Function | Description | Example | Result |
| --- | --- | --- | --- |
| `(get-student-courses students student-id)` | The course names for a student | `(get-student-courses *students* 101)` | `(CS101 MA201)` |
| `(student-average students student-id)` | The average grade for a student | `(student-average *students* 101)` | `85` |
| `(common-courses students student-1 student-2)` | Courses both students take | `(common-courses *students* 101 102)` | `(CS101)` |

Notes:
- `student-average` returns an exact fraction when the average is not a whole number, for example `175/2`. Use `(float (student-average *students* 101))` to get a decimal.
- `student-average` on a student ID that is not in the list causes a division-by-zero error, because that student has no grades.
- **Known limitation:** because of this error, `tests.lisp` does not test `student-average` with an unknown student ID. That case crashes with a divide-by-zero error, which would stop the test run before the remaining tests and the summary are printed.

### Boolean logic

| Function | Description | Example | Result |
| --- | --- | --- | --- |
| `(boolean-xor a b)` | True when exactly one of `a`, `b` is true | `(boolean-xor t nil)` | `T` |
| `(boolean-implies a b)` | "If `a` then `b`": false only when `a` is true and `b` is false | `(boolean-implies t nil)` | `NIL` |
| `(boolean-iff a b)` | True when `a` and `b` are the same | `(boolean-iff nil nil)` | `T` |
| `(boolean-eval exp)` | Evaluates a nested expression using `not`, `and`, `or`, `xor`, `implies`, `iff` | `(boolean-eval '(and t (or nil t)))` | `T` |
| `(boolean-simplify exp)` | Simplifies an expression that can contain variables | `(boolean-simplify '(and (or x nil) t))` | `X` |

`boolean-eval` expressions use only `t` and `nil` as values. `and`, `or`, `xor`, `implies` and `iff` take two arguments, and `not` takes one.

`boolean-simplify` applies these rules until nothing changes:

| Rule | Example | Result |
| --- | --- | --- |
| `(and x t)` → `x` | `(boolean-simplify '(and x t))` | `X` |
| `(and x nil)` → `nil` | `(boolean-simplify '(and x nil))` | `NIL` |
| `(or x nil)` → `x` | `(boolean-simplify '(or x nil))` | `X` |
| `(or x t)` → `t` | `(boolean-simplify '(or x t))` | `T` |
| `(and x x)`, `(or x x)` → `x` | `(boolean-simplify '(or x x))` | `X` |
| `(not (not x))` → `x` | `(boolean-simplify '(not (not x)))` | `X` |

### Lists

| Function | Description | Example | Result |
| --- | --- | --- | --- |
| `(list-reverse lst)` | Reverses a list | `(list-reverse '(1 2 3))` | `(3 2 1)` |
| `(my-append lst1 lst2)` | Joins two lists | `(my-append '(1 2) '(3 4))` | `(1 2 3 4)` |
| `(list-flatten lst)` | Removes all nesting | `(list-flatten '(1 (2 (3 4)) 5))` | `(1 2 3 4 5)` |
| `(list-remove-duplicates lst)` | Keeps the first copy of each item | `(list-remove-duplicates '(1 2 1 3 2))` | `(1 2 3)` |
| `(list-palindrome lst)` | `T` if the list reads the same both ways | `(list-palindrome '(1 2 1))` | `T` |
| `(merge-sort lst pred)` | Sorts using a comparison function | `(merge-sort '(3 1 2) #'<)` | `(1 2 3)` |

For `merge-sort`, `#'<` sorts ascending and `#'>` sorts descending: `(merge-sort '(3 1 2) #'>)` returns `(3 2 1)`.

### Helper functions

These are used internally by the functions above. You normally don't call them directly.

| Function | Used by |
| --- | --- |
| `list-reverse-helper` | `list-reverse` |
| `remove-dups-helper` | `list-remove-duplicates` |
| `split-even`, `split-odd`, `merge-lists` | `merge-sort` |
| `simple-term-p`, `simplify-not`, `simplify-binary`, `simplify-once` | `boolean-simplify` |
