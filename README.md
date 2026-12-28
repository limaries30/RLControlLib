# RLControlLib

## Purpose and Scope

RLControlLib is a Lean 4 library for the formalization of reinforcement
learning and control theory, built on Mathlib.

The library aims to provide reusable mathematical definitions and
machine-verified theorems for theoretical research. It follows a selective,
textbook-guided approach to formalization, with mathematical concepts
determining the organization of the library.

### Primary Reference

- Dimitri P. Bertsekas, [*Abstract Dynamic Programming*](https://web.mit.edu/dimitrib/www/AbstractDP_ED3_TEXT_2021.pdf),
  3rd edition, Athena Scientific, 2022.

## Installation and Build

Install Lean 4 using [Elan](https://github.com/leanprover/elan).

From the repository root, run the following commands.

```bash
lake exe cache get
lake build
```

The required Lean and Mathlib versions are specified in
`lean-toolchain` and `lakefile.toml`, respectively.

## Basic Usage

```lean
import RLControlLib

open RLControlLib.AbstractDP

#check policyOperator
#check bellmanOperator
```

## Roadmap

See [ROADMAP.md](ROADMAP.md) for the planned library structure,
formalization milestones, and development progress.

## Contributing

Contributions are welcome. Please see [CONTRIBUTING.md](CONTRIBUTING.md)
for coding conventions, documentation standards, and contribution
guidelines.

## License

RLControlLib is licensed under the Apache License 2.0.
See [LICENSE](LICENSE) for details.
