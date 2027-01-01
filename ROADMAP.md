# RLControlLib Roadmap

## Planned Library Structure

Create files and directories as work begins on each topic.

```text
RLControlLib/
├── Analysis/
│   └── Normed/
├── AbstractDP/
├── OptimalControl/
├── MDP/
└── ReinforcementLearning/
```

### Modules by milestone

| Milestone | Directory | Lean files |
|---|---|---|
| M1 — Problem Formulation | `AbstractDP/` | `Basic.lean`, `Bellman.lean` |
| M2 — Monotonicity and Contraction Properties | `Analysis/Normed/`, `AbstractDP/` | `SupNorm.lean`, `Bellman.lean`, `Monotonicity.lean`, `Contraction.lean` |
| M3 — Contractive Models | `AbstractDP/` | `Contraction.lean`, `Cost.lean`, `Optimality.lean`, `ValueIteration.lean`, `PolicyIteration.lean` |
| M4 — Optimal Control and Markov Decision Processes | `OptimalControl/`, `MDP/` | To be decided |
| M5 — Reinforcement Learning Theory | `ReinforcementLearning/` | To be decided |

## M1 — Problem Formulation

**Completed.** This milestone covers selected definitions from Bertsekas,
[*Abstract Dynamic Programming*, 3rd ed., §1.2.1](https://web.mit.edu/dimitrib/www/AbstractDP_ED3_TEXT_2021.pdf#page=21).

### Definitions

[Basic.lean](RLControlLib/AbstractDP/Basic.lean) uses `X` and `U` for the state
and control spaces and `feasibleControls` for the controls available at each state.

- [x] Admissibility and admissible decision rules (`IsAdmissible`, `AdmissibleRule`)
- [x] Policies and stationary policies (`Policy`, `stationaryPolicy`)
- [x] Value functions and abstract mappings (`ValueFunction`, `AbstractMapping`)

[Bellman.lean](RLControlLib/AbstractDP/Bellman.lean) defines the two one-step operators.

- [x] Evaluate a given admissible decision rule (`policyOperator`)
- [x] Take the infimum over feasible controls (`bellmanOperator`)

### Deferred definitions

M3 introduces infinite-horizon policy cost, optimal cost, and optimal
policies. Define N-stage cost when a result first needs it.

## M2 — Monotonicity and Contraction Properties

**In progress.** Following Bertsekas, §§1.2.1–1.2.2, establish how properties
of the one-step mapping `H` carry over to the policy and Bellman operators.

### 2.1 Operator comparison

- [x] In [Bellman.lean](RLControlLib/AbstractDP/Bellman.lean),
  `bellmanOperator_le_policyOperator` proves `T J ≤ Tμ J` for every admissible
  rule `μ` when the feasible one-step costs are bounded below at each state.

### 2.2 Greedy decision rules

- [x] In [Bellman.lean](RLControlLib/AbstractDP/Bellman.lean), `IsGreedy`
  means that the rule minimizes the one-step cost at every state for a given `J`.
  When feasible costs are bounded below at each state,
  `isGreedy_iff_policyOperator_eq_bellmanOperator` proves that this is
  equivalent to `Tμ J = T J`.

### 2.3 Monotonicity

- [x] In [Monotonicity.lean](RLControlLib/AbstractDP/Monotonicity.lean),
  `IsMonotoneInValue` states that `H` is monotone in the continuation value.
  For `J ≤ J'`, this gives `Tμ J ≤ Tμ J'` for every admissible rule `μ`.
  If feasible one-step costs at `J` are bounded below at each state, it also
  gives `T J ≤ T J'`. When this bound exists for every `J`, `T` is monotone.

### 2.4 Contraction

Use the **weighted sup norm** from Bertsekas,
[§1.2.2, Assumption 1.2.2](https://web.mit.edu/dimitrib/www/AbstractDP_ED3_TEXT_2021.pdf#page=24).
Fix a weight function `v` with `v(x) > 0` at every state. A value function `J`
belongs to `B(X)` when the ratios `|J(x)| / v(x)` have a common upper bound
over all states. Their supremum is the weighted sup norm of `J`.
Taking `v(x) = 1` everywhere recovers the ordinary sup norm.

- [x] Define `IsWeightedBounded` in [Contraction.lean](RLControlLib/AbstractDP/Contraction.lean)
  to express the condition for membership in `B(X)` with positive weights.
- [x] Represent `B(X)` as the subtype `WeightedBoundedValueFunction v`.
- [x] Define `weightedSupNorm` on `B(X)`.
- [ ] Move weighted boundedness and the weighted sup norm to
  `Analysis/Normed/SupNorm.lean` for general real-valued functions.
  Reuse Mathlib's sup norm by applying it to `x ↦ f x / v x` for positive weights.
- [ ] In `AbstractDP/Contraction.lean`, use the general definitions for `B(X)`
  and state Bertsekas's contraction assumption on `H`.
- [ ] State when `Tμ` and `T` preserve `B(X)`. Prove that a uniform contraction
  bound on `H` gives both operators the same contraction bound.

## M3 — Contractive Models

**Planned.** Use the operator properties from M2 to prove selected results
from Bertsekas, [Chapter 2](https://web.mit.edu/dimitrib/www/AbstractDP_ED3_TEXT_2021.pdf#page=69),
on optimality and convergence.

### 3.1 Fixed-point theory

- [ ] Verify that `B(X)` is nonempty and complete under the weighted sup norm.
- [ ] Apply Mathlib's Banach fixed-point theorem to prove that each policy
  operator `Tμ` has a unique fixed point.
- [ ] Prove that the Bellman operator `T` has a unique fixed point.

### 3.2 Bellman equation and optimality (§2.1)

- [ ] Define infinite-horizon policy cost, optimal cost `J*`, and optimal policies.
- [ ] Prove that `J*` is the unique solution of the Bellman equation `T J* = J*`.
- [ ] Prove that a stationary policy is optimal exactly when its decision
  rule is greedy with respect to `J*`.

### 3.3 Value iteration (§2.3)

- [ ] Define value iteration by repeatedly applying `T`.
- [ ] Prove convergence to `J*` from any initial value in the chosen space.
- [ ] Derive a convergence rate and bounds on the error after each iteration.

### 3.4 Policy iteration (§2.4)

- [ ] Define exact policy evaluation and greedy policy improvement.
- [ ] Prove that an improvement step never increases policy cost.
- [ ] Assuming a greedy rule exists at each step, prove that the policy
  costs converge to `J*`.

### Deferred topics

Revisit approximate value iteration, approximate policy iteration,
optimistic policy iteration, and asynchronous algorithms as research needs arise.

## M4 — Optimal Control and Markov Decision Processes

**Scope under discussion.**
