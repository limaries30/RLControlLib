module

public import Mathlib.Data.Nat.Notation
public import Mathlib.Data.Real.Basic
public import Mathlib.Data.Set.Defs

/-!
# Basic definitions for abstract dynamic programming

Following Bertsekas, *Abstract Dynamic Programming*, §1.2.1, we write
`X` for the state space and `U` for the control space. Both are arbitrary
types. Individual results introduce any additional assumptions they need.

In Lean, `Set U` is the type of all subsets of `U`, corresponding to the
power set $\mathcal{P}(U)$. The function `feasibleControls : X → Set U`
assigns each state $x$ its set of feasible controls $U(x)$. Bertsekas assumes
each $U(x)$ is nonempty. We state this assumption only where needed, for
example when proving that an admissible decision rule exists.
-/

@[expose] public section

namespace RLControlLib.AbstractDP

variable {X U : Type*}

variable (feasibleControls : X → Set U)

/-- A decision rule is admissible if it chooses a feasible control at every state. -/
def IsAdmissible (μ : X → U) : Prop :=
  ∀ x, μ x ∈ feasibleControls x

/-- A decision rule together with a proof that it respects `feasibleControls` at every state. -/
abbrev AdmissibleRule :=
  {μ : X → U // IsAdmissible feasibleControls μ}

/-- A policy assigns an admissible decision rule to each time step. -/
abbrev Policy (X U : Type*) (feasibleControls : X → Set U) :=
  ℕ → AdmissibleRule feasibleControls

/-- A stationary policy uses the same admissible decision rule at every time. -/
def stationaryPolicy (μ : AdmissibleRule feasibleControls) :
    Policy X U feasibleControls :=
  fun _ => μ

/-- The type of real-valued functions on the state space `X`, denoted by $R(X)$ in Bertsekas. -/
abbrev ValueFunction (X : Type*) := X → ℝ

/-- An abstract dynamic programming mapping assigns a real number to a state,
a control, and a continuation value function. -/
abbrev AbstractMapping (X U : Type*) :=
  X → U → ValueFunction X → ℝ

end RLControlLib.AbstractDP
