module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import RLControlLib.AbstractDP.Basic

/-!
# Bellman operators

Following Bertsekas, *Abstract Dynamic Programming*, §1.2.1, the policy
operator evaluates one stage using an admissible decision rule. The
Bellman operator takes the infimum over all feasible controls at each state.
-/

@[expose] public section

namespace RLControlLib.AbstractDP

/-- At state `x`, the policy operator uses the control chosen by `μ`
and the continuation value function `J`. -/
def policyOperator {X U : Type*} {feasibleControls : X → Set U}
    (H : AbstractMapping X U) (μ : AdmissibleRule feasibleControls)
    (J : ValueFunction X) : ValueFunction X :=
  fun x => H x (μ.val x) J

/-- The infimum of the one-step costs over the controls feasible at each state.
For the usual real-valued infimum, the feasible set must be nonempty and the
costs bounded below. No control needs to attain the infimum. -/
noncomputable def bellmanOperator {X U : Type*} (feasibleControls : X → Set U)
    (H : AbstractMapping X U) (J : ValueFunction X) : ValueFunction X :=
  fun x => ⨅ u : feasibleControls x, H x u.val J

end RLControlLib.AbstractDP
