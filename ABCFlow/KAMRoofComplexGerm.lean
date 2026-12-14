/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RealComplexTail
import ABCFlow.KAMCircleReturnData

/-! Bounded complexification of a full planar germ, applied to the retained
physical-time roof. The order-zero tail retains the constant term. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow
open RealComplexMultilinear

theorem bounded_complexification_at_zero {f : ℂ → ℂ} (hf : AnalyticAt ℝ f 0) :
    ∃ B : (ℂ × ℂ) → ℂ, ∃ M > 0, ∃ r > 0,
      AnalyticOnNhd ℂ B (Metric.closedBall 0 r) ∧
      (∀ w : ℂ, ‖w‖ ≤ r → B (realSlice w)=f w) ∧
      (∀ Z : ℂ × ℂ, ‖Z‖ ≤ r → ‖B Z‖ ≤ M) := by
  obtain ⟨p,r₀,hp⟩ := hf
  obtain ⟨B,M,hM,r,hr,ha,ht,hb⟩ :=
    complexifyTail_extension 0 hp (fun _ => 0)
      (fun _ _ => analyticAt_const) (fun w => by simp [FormalMultilinearSeries.partialSum])
  exact ⟨B,M,hM,r,hr,ha,ht,fun Z hZ => by simpa using hb Z hZ⟩

namespace KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)

include C in
theorem roof_bounded_complex_germ :
    ∃ B : (ℂ × ℂ) → ℂ, ∃ M > 0, ∃ r > 0,
      AnalyticOnNhd ℂ B (Metric.closedBall 0 r) ∧
      (∀ w : ℂ, ‖w‖ ≤ r →
        B (realSlice w)=(N.time (N.normalFormSectionChart z H w) : ℂ)) ∧
      (∀ Z : ℂ × ℂ, ‖Z‖ ≤ r → ‖B Z‖ ≤ M) := by
  apply bounded_complexification_at_zero
  exact (Complex.ofRealCLM.analyticAt _).fun_comp (C.section_return_event C.zero_mem).1

end KAM.NormalFormChartNeighborhood
end ABCFlow

