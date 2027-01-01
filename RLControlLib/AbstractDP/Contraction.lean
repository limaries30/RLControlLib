module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import RLControlLib.AbstractDP.Basic

/-!
# Weighted boundedness and the weighted sup norm

In *Abstract Dynamic Programming*, §1.2.2, Bertsekas fixes a positive weight
function `v`. His space `B(X)` consists of value functions `J` for which
`|J(x)| / v(x)` is bounded over all states. We multiply through by `v(x)`
to express this condition without division.
-/

@[expose] public section

namespace RLControlLib.AbstractDP

variable {X : Type*} (v : X → ℝ)

/-- A single constant `C` bounds the magnitude of `J` relative to `v` at every
state. We state positivity of `v` separately where needed. -/
def IsWeightedBounded (J : ValueFunction X) : Prop :=
  ∃ C : ℝ, ∀ x, |J x| ≤ C * v x

/-- For a positive weight `v`, this is Bertsekas's space `B(X)`. Each element
contains a value function and a proof that it is bounded relative to `v`. -/
abbrev WeightedBoundedValueFunction :=
  {J : ValueFunction X // IsWeightedBounded v J}

variable {v}

/-- For positive weights `v`, the weighted sup norm of `J` is the supremum
of the ratios `|J(x)| / v(x)` over all states. -/
noncomputable def weightedSupNorm (J : WeightedBoundedValueFunction v) : ℝ :=
  ⨆ x, |J.val x| / v x

end RLControlLib.AbstractDP
