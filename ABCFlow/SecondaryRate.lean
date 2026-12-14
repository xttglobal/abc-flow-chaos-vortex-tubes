/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EntropyConstants
import ABCFlow.Statements

/-!
# The secondary rate `(log λ_A)/τ⁺`

Besides the entropy bound `0.0131`, the paper uses the coarser common-roof
estimate `(log λ_A)/τ⁺ > 0.00887226` (Theorem A.2 and Appendix A.2), with
`τ⁺ = 23.520849252` the certified common declared upper bound for every
single-return time. Both halves are proved here: that `τ⁺` really does dominate
all nine declared brackets, and the numerical rate. The entropy consequence
`h_top > 0.00887226` is stated as an implication from `EntropyClaim`, which is
the form the main goal supplies.
-/

set_option autoImplicit false

namespace ABCFlow.EntropyConstants

/-- `τ⁺`: the common declared upper bound for a single return time. -/
noncomputable def tauPlus : ℝ := 23520849252 / 1000000000

theorem tauPlus_pos : 0 < tauPlus := by norm_num [tauPlus]

theorem tauPlus_eq_upperTime : tauPlus = Geometry.upperTime 6 := by
  show tauPlus = (5880212313 : ℝ) / 250000000
  norm_num [tauPlus]

/-- `τ⁺` dominates every declared single-return bracket, so it is a common upper
bound as the paper states. -/
theorem upperTime_le_tauPlus (e : Fin 9) : Geometry.upperTime e ≤ tauPlus := by
  fin_cases e <;> norm_num [tauPlus, Geometry.upperTime]

/-- The secondary numerical rate: `(log λ_A)/τ⁺ > 0.00887226`. -/
theorem rate_secondary_gt : (887226 : ℝ) / 100000000 < Real.log root / tauPlus := by
  apply (lt_div_iff₀ tauPlus_pos).mpr
  have h : (887226 : ℝ) / 100000000 * tauPlus < 20868320 / 100000000 := by
    norm_num [tauPlus]
  exact h.trans log_root_gt

end ABCFlow.EntropyConstants

namespace ABCFlow

/-- The secondary entropy bound `h_top > 0.00887226`: the bound `0.0131` of
`EntropyClaim` already gives it. -/
theorem entropy_gt_secondary (h : EntropyClaim) :
    ((887226 : ℝ) / 100000000 : EReal) < flowEntropy := by
  refine lt_trans ?_ h
  have e1 : ((887226 : ℝ) / 100000000 : EReal) = (((887226 : ℝ) / 100000000 : ℝ) : EReal) := by
    norm_cast
  have e2 : ((131 : ℝ) / 10000 : EReal) = (((131 : ℝ) / 10000 : ℝ) : EReal) := by
    norm_cast
  rw [e1, e2]
  exact EReal.coe_lt_coe_iff.mpr (by norm_num)

end ABCFlow
