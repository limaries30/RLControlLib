module

public import Mathlib.Analysis.Normed.Lp.lpSpace

/-!
# Weighted sup norms

For a positive weight function `v`, dividing a weighted bounded function `f`
by `v` gives a bounded function. Its ordinary sup norm in Mathlib's ℓ∞ space
is the weighted sup norm of `f`.
-/

@[expose] public section

open scoped ENNReal

namespace RLControlLib.Analysis

variable {X : Type*} (v : X → ℝ)

/-- A single constant bounds the magnitude of `f` relative to `v` on all of `X`. -/
def IsWeightedBounded (f : X → ℝ) : Prop :=
  ∃ C : ℝ, ∀ x, |f x| ≤ C * v x

/-- A real-valued function together with a proof that it is bounded relative to `v`. -/
abbrev WeightedBoundedFunction :=
  {f : X → ℝ // IsWeightedBounded v f}

variable {v} (hPos : ∀ x, 0 < v x) (f : WeightedBoundedFunction v)

/-- Dividing by the positive weight gives a bounded function in ℓ∞. -/
noncomputable def WeightedBoundedFunction.normalized : lp (fun _ : X => ℝ) ∞ :=
  ⟨fun x => f.val x / v x, by
    rcases f.property with ⟨C, hC⟩
    change Memℓp (E := fun _ : X => ℝ) (fun x => f.val x / v x) ∞
    refine memℓp_infty ⟨C, ?_⟩
    rintro _ ⟨x, rfl⟩
    change ‖f.val x / v x‖ ≤ C
    rw [Real.norm_eq_abs, abs_div, abs_of_pos (hPos x)]
    exact (div_le_iff₀ (hPos x)).2 (hC x)⟩

/-- The weighted sup norm is the ordinary sup norm after division by `v`. -/
noncomputable def weightedSupNorm : ℝ :=
  ‖f.normalized hPos‖

/-- The weighted sup norm is the supremum of the pointwise ratios. -/
theorem weightedSupNorm_eq_iSup :
    weightedSupNorm hPos f = ⨆ x, |f.val x| / v x := by
  rw [weightedSupNorm, lp.norm_eq_ciSup]
  apply iSup_congr
  intro x
  change ‖f.val x / v x‖ = _
  rw [Real.norm_eq_abs, abs_div, abs_of_pos (hPos x)]

end RLControlLib.Analysis
