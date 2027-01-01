module

public import RLControlLib.Analysis.Normed.SupNorm

/-!
# Weighted bounded value functions

In *Abstract Dynamic Programming*, §1.2.2, Bertsekas fixes a positive weight
function `v`. His space `B(X)` consists of value functions `J` for which
`|J(x)| / v(x)` is bounded over all states. Given `hPos : ∀ x, 0 < v x`,
the weighted sup norm of `J` is `Analysis.weightedSupNorm hPos J`.
-/

@[expose] public section

namespace RLControlLib.AbstractDP

/-- Bertsekas's space `B(X)` for a positive weight function `v`. -/
abbrev WeightedBoundedValueFunction {X : Type*} (v : X → ℝ) :=
  Analysis.WeightedBoundedFunction v

end RLControlLib.AbstractDP
