/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreFluxInverse
import ABCFlow.KAMReturnNeighborhood
import Mathlib.Analysis.Calculus.FDeriv.Analytic

/-! Analyticity of the inverse of the stored flux straightening.
The explicit core derivative inverse is retained for the same neighborhood. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM

def coreFluxEquiv (c : Core) (m : Plane) (hm : m ∈ fluxBox c) : Plane ≃L[ℝ] Plane where
  toLinearEquiv :=
    { (fderiv ℝ (straighten c (m 0)) m).toLinearMap with
      invFun := coreFluxInverse c m
      left_inv := straighten_core_left_inverse c m hm
      right_inv := straighten_core_right_inverse c m hm }
  continuous_toFun := (fderiv ℝ (straighten c (m 0)) m).continuous
  continuous_invFun := (coreFluxInverse c m).continuous

theorem coreFluxEquiv_toCLM (c : Core) (m : Plane) (hm : m ∈ fluxBox c) :
    (coreFluxEquiv c m hm : Plane →L[ℝ] Plane)=fderiv ℝ (straighten c (m 0)) m := rfl

namespace AnalyticAreaReturnNeighborhood
variable {c : Core} {m : Plane} {T : ℝ} (N : AnalyticAreaReturnNeighborhood c m T)

theorem straightening_analytic (p : Plane) : AnalyticAt ℝ N.straightening p := by
  rw [N.straightening_eq]
  exact straighten_analyticAt c (m 0) p

theorem straightening_inverse_at_core :
    N.straightening.symm (straighten c (m 0) m)=m := by
  rw [← N.straightening_eq]
  exact N.straightening.left_inv N.core_in_source

theorem straightening_inverse_analytic (hm : m ∈ fluxBox c) :
    AnalyticAt ℝ N.straightening.symm (straighten c (m 0) m) := by
  have he : fderiv ℝ N.straightening m=(coreFluxEquiv c m hm : Plane →L[ℝ] Plane) := by
    rw [N.straightening_eq,coreFluxEquiv_toCLM]
  have hi := N.straightening.analyticAt_symm' N.core_in_source (N.straightening_analytic m) he
  simpa only [N.straightening_eq] using hi

end AnalyticAreaReturnNeighborhood
end ABCFlow.KAM

