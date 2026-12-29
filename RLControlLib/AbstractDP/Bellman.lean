module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import RLControlLib.AbstractDP.Basic
import Mathlib.Order.ConditionallyCompleteLattice.Indexed

/-!
# Bellman operators

Following Bertsekas, *Abstract Dynamic Programming*, §1.2.1, we write `Tμ`
for the policy operator that evaluates one stage using an admissible rule `μ`.
We write `T` for the Bellman operator that takes the infimum over all feasible
controls at each state.
-/

@[expose] public section

namespace RLControlLib.AbstractDP

variable {X U : Type*} {feasibleControls : X → Set U}
variable (H : AbstractMapping X U)

/-- At state `x`, the policy operator uses the control chosen by `μ`
and the continuation value function `J`. -/
def policyOperator (μ : AdmissibleRule feasibleControls)
    (J : ValueFunction X) : ValueFunction X :=
  fun x => H x (μ.val x) J

variable (feasibleControls) (J : ValueFunction X)

/-- The infimum of the one-step costs over the controls feasible at each state.
For the usual real-valued infimum, the feasible set must be nonempty and the
costs bounded below. No control needs to attain the infimum. -/
noncomputable def bellmanOperator : ValueFunction X :=
  fun x => ⨅ u : feasibleControls x, H x u.val J

/-- For each state, the one-step costs of feasible controls have a lower bound.
The bound may depend on the state. -/
def OneStepCostsBoundedBelow : Prop :=
  ∀ x, BddBelow (Set.range (fun u : feasibleControls x => H x u.val J))

variable (μ : AdmissibleRule feasibleControls)

local notation "T" => bellmanOperator feasibleControls H
local notation "Tμ" => policyOperator H μ

/-- At each state, the infimum of the feasible one-step costs is at most
the cost of the control chosen by any admissible rule `μ`. -/
theorem bellmanOperator_le_policyOperator
    (hBddBelow : OneStepCostsBoundedBelow feasibleControls H J) :
    T J ≤ Tμ J := by
  intro x
  exact ciInf_le (hBddBelow x) ⟨μ.val x, μ.property x⟩

/-- A rule `μ` is greedy with respect to `J` if it minimizes the one-step cost
over the feasible controls at every state. -/
def IsGreedy : Prop :=
  ∀ x, ∀ u ∈ feasibleControls x,
    H x (μ.val x) J ≤ H x u J

/-- At each state, the cost of the control chosen by a greedy rule is a lower
bound for all feasible one-step costs. -/
theorem IsGreedy.oneStepCostsBoundedBelow
    (hGreedy : IsGreedy feasibleControls H J μ) :
    OneStepCostsBoundedBelow feasibleControls H J := by
  intro x
  refine ⟨H x (μ.val x) J, ?_⟩
  rintro _ ⟨u, rfl⟩
  exact hGreedy x u.val u.property

/-- A rule that is greedy with respect to `J` attains the Bellman infimum
at every state. -/
theorem IsGreedy.policyOperator_eq_bellmanOperator
    (hGreedy : IsGreedy feasibleControls H J μ) :
    Tμ J = T J := by
  have hBddBelow := IsGreedy.oneStepCostsBoundedBelow feasibleControls H J μ hGreedy
  have hBellman : T J ≤ Tμ J :=
    bellmanOperator_le_policyOperator feasibleControls H J μ hBddBelow
  have hPolicy : Tμ J ≤ T J := by
    intro x
    have : Nonempty (feasibleControls x) := ⟨⟨μ.val x, μ.property x⟩⟩
    exact le_ciInf fun u => hGreedy x u.val u.property
  exact le_antisymm hPolicy hBellman

/-- When feasible one-step costs are bounded below at each state, a rule is greedy
with respect to `J` exactly when its policy operator agrees with the Bellman operator
at `J`. -/
theorem isGreedy_iff_policyOperator_eq_bellmanOperator
    (hBddBelow : OneStepCostsBoundedBelow feasibleControls H J) :
    IsGreedy feasibleControls H J μ ↔ Tμ J = T J := by
  constructor
  · exact IsGreedy.policyOperator_eq_bellmanOperator feasibleControls H J μ
  · intro hEq x u hu
    change Tμ J x ≤ H x u J
    rw [hEq]
    exact ciInf_le (hBddBelow x) ⟨u, hu⟩

end RLControlLib.AbstractDP
