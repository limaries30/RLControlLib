module

public import Mathlib.Order.Monotone.Defs
public import RLControlLib.AbstractDP.Bellman
import Mathlib.Order.ConditionallyCompleteLattice.Indexed

/-!
# Monotonicity in the continuation value

Bertsekas, *Abstract Dynamic Programming*, §1.2.2, Assumption 1.2.1, compares
two continuation values `J ≤ J'` pointwise while holding the state and control fixed.
We show how this assumption gives monotonicity of the policy operator `Tμ`
and, under a lower bound on feasible costs, the Bellman operator `T`.

Bertsekas assumes each feasible set is nonempty. The Bellman comparison also
holds for an empty set because both sides use the same empty infimum.
-/

@[expose] public section

namespace RLControlLib.AbstractDP

variable {X U : Type*}

/-- Increasing the continuation value cannot lower the one-step cost at any
state `x` and feasible control `u`. -/
def IsMonotoneInValue (feasibleControls : X → Set U)
    (H : AbstractMapping X U) : Prop :=
  ∀ x, ∀ u ∈ feasibleControls x, Monotone (H x u)

variable {feasibleControls : X → Set U} {H : AbstractMapping X U}

/-- If `H` is monotone in the continuation value, then every admissible rule
`μ` preserves the pointwise order of values through its policy operator `Tμ`. -/
theorem IsMonotoneInValue.monotone_policyOperator
    (hMono : IsMonotoneInValue feasibleControls H) (μ : AdmissibleRule feasibleControls) :
    Monotone (policyOperator H μ) := by
  intro J J' hJJ' x
  exact hMono x (μ.val x) (μ.property x) hJJ'

local notation "T" => bellmanOperator feasibleControls H

/-- For `J ≤ J'`, a lower bound on feasible costs at `J` suffices to compare
the Bellman values. Monotonicity of `H` preserves that bound at `J'`. -/
theorem IsMonotoneInValue.bellmanOperator_le
    (hMono : IsMonotoneInValue feasibleControls H)
    {J J' : ValueFunction X}
    (hBddBelow : OneStepCostsBoundedBelow feasibleControls H J)
    (hJJ' : J ≤ J') :
    T J ≤ T J' := by
  intro x
  exact ciInf_mono (hBddBelow x) fun u =>
    hMono x u.val u.property hJJ'

/-- The Bellman operator is monotone when `H` is monotone in the continuation
value and feasible costs are bounded below at each state for every `J`. -/
theorem IsMonotoneInValue.monotone_bellmanOperator
    (hMono : IsMonotoneInValue feasibleControls H)
    (hBddBelow : ∀ J, OneStepCostsBoundedBelow feasibleControls H J) :
    Monotone T := by
  intro J J' hJJ'
  exact hMono.bellmanOperator_le (hBddBelow J) hJJ'

end RLControlLib.AbstractDP
