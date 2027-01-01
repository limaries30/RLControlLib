# Contributing to RLControlLib

## Naming Conventions

We follow the [Mathlib naming conventions](https://mathlib.org/contribute/naming.html).

| Convention | Example | Used for |
|---|---|---|
| `lowerCamelCase` | `feasibleControls`, `stationaryPolicy` | Functions and ordinary values |
| `UpperCamelCase` (PascalCase) | `AdmissibleRule`, `IsAdmissible` | Types, structures and predicates |
| `snake_case` | `exists_admissible_policy` | Theorems and lemmas |

A function's name follows its return type. For example, `feasibleControls`
returns a set, while `IsAdmissible` returns a proposition (`Prop`).

## Module Conventions

Place `@[expose] public section` after the imports and module documentation,
before the namespace, in each mathematical module. This lets importing
modules unfold definitions and use theorems. Mark internal declarations
as `private`.

```lean
module

public import Mathlib.Data.Set.Defs

/-!
# Module title

Module description.
-/

@[expose] public section

namespace RLControlLib.AbstractDP

-- Definitions and theorems

end RLControlLib.AbstractDP
```

## Variables and Assumptions

- Use `variable` for types and parameters shared by several declarations.
- If only one declaration uses a parameter, write it directly in that declaration.
- State assumptions only where needed.
- Use `section ... end` to limit shared variables to the declarations that use them.

In [Basic.lean](RLControlLib/AbstractDP/Basic.lean), several declarations
share `X`, `U`, and `feasibleControls`. The parameter `μ` is local to
`IsAdmissible`.

```lean
variable {X U : Type*}
variable (feasibleControls : X → Set U)

def IsAdmissible (μ : X → U) : Prop :=
  ∀ x, μ x ∈ feasibleControls x
```

## Directory and File Organization

- Organize directories by mathematical area.
- Organize files by mathematical concept.
- Use `UpperCamelCase` for directory and file names.
- Follow the planned library structure in [ROADMAP.md](ROADMAP.md).
- Reuse Mathlib definitions and theorems whenever possible.
- When adding general mathematics missing from Mathlib, follow Mathlib's
  directory hierarchy for the corresponding area.
- Keep general mathematical modules independent of domain-specific modules.

For example, `AbstractDP/Contraction.lean` can import
`Analysis/Normed/SupNorm.lean`. The sup norm module should work with
general functions without importing `AbstractDP`.

## Mathematical Documentation and References

- Begin each module with a brief description of its mathematical purpose.
- Document public definitions and theorems using `/-- ... -/`.
- Cite the textbook section, definition, or proposition when applicable.
- Explain any differences between the textbook formulation and our formalization.

For example, [Bellman.lean](RLControlLib/AbstractDP/Bellman.lean) opens
with this module comment.

```lean
/-!
# Bellman operators

Following Bertsekas, *Abstract Dynamic Programming*, §1.2.1, we write `Tμ`
for the policy operator that evaluates one stage using an admissible rule `μ`.
We write `T` for the Bellman operator that takes the infimum over all feasible
controls at each state.
-/
```

## Proof Guidelines

- Prefer short, readable proofs.
- Break long proofs into meaningful intermediate lemmas.
- State assumptions explicitly and only where needed.
- Do not include `sorry` or `admit` in completed proofs.

## Issues

You can [open an issue](https://github.com/limaries30/RLControlLib/issues/new)
even if you're new to Lean.

- **Questions** about Lean syntax, mathematical definitions, or library usage.
- **Formalization requests** for definitions or theorems you'd like to see in the library.
- **Bug reports** about incorrect definitions, build failures, or unexpected behavior.
- **Suggestions** for improving proofs, documentation, or library organization.

No specific issue template is required. Use whatever format best communicates
your question or suggestion. Include mathematical references or Lean code
when they help explain the issue.

## Git and Pull Requests

- Keep each pull request focused on one topic.
- Write clear, descriptive commit messages.
- Run `lake build` before submitting Lean changes.
- Explain the mathematical motivation for new definitions and theorems.
- Update relevant documentation when necessary.
