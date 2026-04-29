# Lab 10 — Inheritance and Polymorphism

**CS 214 · Concepts of Programming Languages · Calvin University**

## Overview

In this lab you will implement a simple bird class hierarchy in four languages: **Java**, **Ada**, **Clojure**, and **Ruby**. The hierarchy consists of a `Bird` base class and three derived classes — `Duck`, `Goose`, and `Owl` — each overriding the bird's call. The `print` method is defined once in `Bird` and uses the overridden `call` via polymorphism.

## Repository Structure

```
.
├── java/
│   ├── Bird.java        ← complete this
│   ├── Duck.java        ← complete this
│   ├── Goose.java       ← complete this
│   ├── Owl.java         ← complete this
│   ├── Birds.java       (driver — do not modify)
│   └── BirdsTest.java   (autograder — do not modify)
├── ada/
│   ├── bird_package.ads ← complete this
│   ├── bird_package.adb ← complete this
│   ├── duck_package.ads ← complete this
│   ├── duck_package.adb ← complete this
│   ├── goose_package.ads← complete this
│   ├── goose_package.adb← complete this
│   ├── owl_package.ads  ← complete this
│   ├── owl_package.adb  ← complete this
│   ├── birds.adb        (driver — do not modify)
│   └── birds_test.adb   (autograder — do not modify)
├── clojure/
│   └── src/
│       ├── Bird.clj     ← complete this
│       ├── Duck.clj     (provided as a model — do not modify)
│       ├── Goose.clj    ← complete this
│       ├── Owl.clj      ← complete this
│       ├── birds.clj    (driver — do not modify)
│       └── birdsTest.clj(autograder — do not modify)
└── ruby/
    ├── Bird.rb          ← complete this
    ├── Duck.rb          ← complete this
    ├── Goose.rb         ← complete this
    ├── Owl.rb           ← complete this
    ├── birds.rb         (driver — do not modify)
    └── birds_test.rb    (autograder — do not modify)
```

## Building and Running

A `Makefile` is provided. From the repository root:

| Command | Effect |
|---------|--------|
| `make java` | Build and run Java demo + tests |
| `make ada` | Build and run Ada demo + tests |
| `make clojure` | Run Clojure demo + tests |
| `make ruby` | Run Ruby demo + tests |
| `make all` | Run all four languages |
| `make grade` | Show a local grade estimate (points per language + total) |
| `make clean` | Remove compiled artifacts |

You can also run each language individually from its subdirectory using `make`.

## Expected Output

When fully implemented, the demo programs produce output similar to:

```
Welcome to the Bird Park!

Hawkeye Bird says Squaaaaaaawk!
Donald Duck says Quack!
Mother Goose says Honk!
Woodsey Owl says Whoo-hoo

Goodbye, and come again!
```

*(Exact wording varies slightly per language.)*

## Grading

Grades are assigned automatically by GitHub Actions on each push. The autograder checks:

| Test | Points |
|------|--------|
| Java: Bird base call | 5 |
| Java: Duck, Goose, Owl call overrides | 5 each |
| Java: Polymorphism (BirdsTest) | 5 |
| Ada: Bird base call | 5 |
| Ada: Duck, Goose, Owl call overrides | 5 each |
| Ada: Polymorphism (birds_test) | 5 |
| Clojure: Bird base call | 5 |
| Clojure: Duck, Goose, Owl call overrides | 5 each |
| Clojure: Polymorphism (birdsTest) | 5 |
| Ruby: Bird base call | 5 |
| Ruby: Duck, Goose, Owl call overrides | 5 each |
| Ruby: Polymorphism (birds_test) | 5 |
| **Total** | **100** |

## Check Your Score Locally

Before pushing, run `make grade` from the repository root to get a local estimate of your score:

```
make grade
```

This compiles each language and runs its autograder, then prints a point total based on the same criteria as the GitHub Actions grader. **Use this to verify your work passes all tests before you submit.**

## Submission

Commit and push your completed files to this repository. The autograder runs automatically on every push. Check the **Actions** tab on GitHub to see your results.

> Labs are done in **teams of two** and are due on **Tuesday at 11:59 pm** of the week after they are assigned.
