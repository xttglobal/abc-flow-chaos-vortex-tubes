/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RealComplexTail
import ABCFlow.ComplexRealTaylor
import Mathlib.Analysis.Analytic.Constructions

/-! The actual real cubic normal form has a complex Cartesian extension with
a fourth-order remainder on a common positive closed ball. Constants are
existential; no nonzero twist or numerical radius is inferred. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalForm
open ComplexRealTaylor RealComplexMultilinear

def cartesianCubic (z : ℂ) (γ : ℝ) (Z : ℂ × ℂ) : ℂ :=
  z*(Z.1+Complex.I*Z.2)+
    Complex.I*z*(γ : ℂ)*(Z.1+Complex.I*Z.2)^2*(Z.1-Complex.I*Z.2)

theorem cartesianCubic_realSlice (z : ℂ) (γ : ℝ) (w : ℂ) :
    cartesianCubic z γ (realSlice w)=z*w+Complex.I*z*(γ : ℂ)*w^2*star w := by
  have hp : (w.re : ℂ)+Complex.I*(w.im : ℂ)=w := by
    apply Complex.ext <;> simp
  have hm : (w.re : ℂ)-Complex.I*(w.im : ℂ)=star w := by
    apply Complex.ext <;> simp
  simp only [cartesianCubic, realSlice, hp, hm]

theorem cartesianCubic_analyticAt (z : ℂ) (γ : ℝ) (Z : ℂ × ℂ) :
    AnalyticAt ℂ (cartesianCubic z γ) Z := by
  have hp : AnalyticAt ℂ (fun V : ℂ × ℂ => V.1+Complex.I*V.2) Z :=
    analyticAt_fst.add (analyticAt_const.mul analyticAt_snd)
  have hm : AnalyticAt ℂ (fun V : ℂ × ℂ => V.1-Complex.I*V.2) Z :=
    analyticAt_fst.sub (analyticAt_const.mul analyticAt_snd)
  have hlin : AnalyticAt ℂ (fun V : ℂ × ℂ => z*(V.1+Complex.I*V.2)) Z :=
    analyticAt_const.mul hp
  have hcub : AnalyticAt ℂ (fun V : ℂ × ℂ =>
      Complex.I*z*(γ : ℂ)*(V.1+Complex.I*V.2)^2*(V.1-Complex.I*V.2)) Z :=
    (analyticAt_const.mul (hp.pow 2)).mul hm
  exact hlin.add hcub

theorem actual_cubic_partialSum {K : ℂ → ℂ} {p : FormalMultilinearSeries ℝ ℂ ℂ}
    {z : ℂ} {γ : ℝ} (hp : HasFPowerSeriesAt K p 0)
    (h0 : K 0=0) (h1 : ∀ w, fderiv ℝ K 0 w=z*w)
    (h2 : ∀ w, term K 0 2 w=0)
    (h3 : ∀ w, term K 0 3 w=Complex.I*z*(γ : ℂ)*w^2*star w) (w : ℂ) :
    p.partialSum 4 w=z*w+Complex.I*z*(γ : ℂ)*w^2*star w := by
  have hs : p.partialSum 4 w=∑ k ∈ Finset.range 4, term K 0 k w := by
    unfold FormalMultilinearSeries.partialSum
    apply Finset.sum_congr rfl
    intro k _
    exact (term_eq_series hp k w).symm
  have hzero : term K 0 0 w=0 := by
    simp [term, iteratedFDeriv_zero_apply, h0]
  have hone : term K 0 1 w=z*w := by
    simp [term, iteratedFDeriv_one_apply, h1]
  simpa only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, hzero,
    hone, h2, h3, add_zero] using hs

theorem actual_complex_cubic_extension {K : ℂ → ℂ} {z : ℂ} {γ : ℝ}
    (ha : AnalyticAt ℝ K 0) (h0 : K 0=0) (h1 : ∀ w, fderiv ℝ K 0 w=z*w)
    (h2 : ∀ w, term K 0 2 w=0)
    (h3 : ∀ w, term K 0 3 w=Complex.I*z*(γ : ℂ)*w^2*star w) :
    ∃ F : (ℂ × ℂ) → ℂ, ∃ C>0, ∃ r>0,
      AnalyticOnNhd ℂ F (Metric.closedBall 0 r) ∧
      (∀ w : ℂ, ‖w‖≤r → F (realSlice w)=K w) ∧
      (∀ Z : ℂ × ℂ, ‖Z‖≤r → ‖F Z-cartesianCubic z γ Z‖≤C*‖Z‖^4) := by
  obtain ⟨p,r₀,hp⟩ := ha
  apply complexifyTail_extension 4 hp (cartesianCubic z γ)
    (fun Z _ => cartesianCubic_analyticAt z γ Z)
  intro w
  rw [cartesianCubic_realSlice, actual_cubic_partialSum hp.hasFPowerSeriesAt h0 h1 h2 h3]

end ABCFlow.NormalForm

