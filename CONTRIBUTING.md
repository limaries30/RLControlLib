# Contributing to RLControlLib

## Naming Conventions

We follow the [Mathlib naming conventions](https://mathlib.org/contribute/naming.html).

| Convention | Example | Used for |
|---|---|---|
| `lowerCamelCase` | `feasibleControls` | Functions and ordinary values |
| `UpperCamelCase` (PascalCase) | `DecisionRule`, `IsAdmissible` | Types, structures and predicates |
| `snake_case` | `exists_admissible_policy` | Theorems and lemmas |

A function's name follows its return type. For example, `feasibleControls`
returns a set, while `IsAdmissible` returns a proposition (`Prop`).

## Module Conventions

Place `@[expose] public section` after the imports and module documentation,
before the namespace, in each mathematical module. This lets importing
modules unfold definitions and use theorems. Mark internal declarations
as `private`.

## Variables and Assumptions

- Use `variable` for types and parameters shared by several declarations.
- If only one declaration uses a parameter, write it directly in that declaration.
- State assumptions only where needed.
- Use `section ... end` to limit shared variables to the declarations that use them.
