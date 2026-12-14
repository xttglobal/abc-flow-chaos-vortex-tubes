/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ComplexCubicExtension
import ABCFlow.RealConjugateSeries

/-! Paired holomorphic outputs for the same real cubic normal-form map.
The common radius and fourth-order bound are derived by intersection and max. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalForm
open ComplexRealTaylor RealComplexMultilinear

def cartesianConjugateCubic (z : ℂ) (γ : ℝ) (Z : ℂ × ℂ) : ℂ :=
  star z*(Z.1-Complex.I*Z.2)-
    Complex.I*star z*(γ : ℂ)*(Z.1-Complex.I*Z.2)^2*(Z.1+Complex.I*Z.2)

theorem cartesianConjugateCubic_realSlice (z : ℂ) (γ : ℝ) (w : ℂ) :
    cartesianConjugateCubic z γ (realSlice w)=star (cartesianCubic z γ (realSlice w)) := by
  have hp : (w.re : ℂ)+Complex.I*(w.im : ℂ)=w := by
    apply Complex.ext <;> simp
  have hm : (w.re : ℂ)-Complex.I*(w.im : ℂ)=star w := by
    apply Complex.ext <;> simp
  rw [cartesianCubic_realSlice]
  simp only [cartesianConjugateCubic, realSlice, hp, hm, star_add, star_mul, star_pow,
    star_star, Complex.star_def, map_mul, map_pow, Complex.conj_I, Complex.conj_ofReal,
    Complex.conj_conj]
  ring

theorem cartesianConjugateCubic_analyticAt (z : ℂ) (γ : ℝ) (Z : ℂ × ℂ) :
    AnalyticAt ℂ (cartesianConjugateCubic z γ) Z := by
  have hp : AnalyticAt ℂ (fun V : ℂ × ℂ => V.1+Complex.I*V.2) Z :=
    analyticAt_fst.add (analyticAt_const.mul analyticAt_snd)
  have hm : AnalyticAt ℂ (fun V : ℂ × ℂ => V.1-Complex.I*V.2) Z :=
    analyticAt_fst.sub (analyticAt_const.mul analyticAt_snd)
  have hlin : AnalyticAt ℂ (fun V : ℂ × ℂ => star z*(V.1-Complex.I*V.2)) Z :=
    analyticAt_const.mul hm
  have hcub : AnalyticAt ℂ (fun V : ℂ × ℂ =>
      Complex.I*star z*(γ : ℂ)*(V.1-Complex.I*V.2)^2*(V.1+Complex.I*V.2)) Z :=
    (analyticAt_const.mul (hm.pow 2)).mul hp
  exact hlin.sub hcub

theorem actual_complex_conjugate_cubic_extension {K : ℂ → ℂ} {z : ℂ} {γ : ℝ}
    (ha : AnalyticAt ℝ K 0) (h0 : K 0=0) (h1 : ∀ w, fderiv ℝ K 0 w=z*w)
    (h2 : ∀ w, term K 0 2 w=0)
    (h3 : ∀ w, term K 0 3 w=Complex.I*z*(γ : ℂ)*w^2*star w) :
    ∃ F : (ℂ × ℂ) → ℂ, ∃ C>0, ∃ r>0,
      AnalyticOnNhd ℂ F (Metric.closedBall 0 r) ∧
      (∀ w : ℂ, ‖w‖≤r → F (realSlice w)=star (K w)) ∧
      (∀ Z : ℂ × ℂ, ‖Z‖≤r → ‖F Z-cartesianConjugateCubic z γ Z‖≤C*‖Z‖^4) := by
  obtain ⟨p,r₀,hp⟩ := ha
  apply complexifyTail_extension 4 (realConjugateSeries_hasFPowerSeriesOnBall hp)
    (cartesianConjugateCubic z γ) (fun Z _ => cartesianConjugateCubic_analyticAt z γ Z)
  intro w
  rw [cartesianConjugateCubic_realSlice, cartesianCubic_realSlice,
    realConjugateSeries_partialSum, actual_cubic_partialSum hp.hasFPowerSeriesAt h0 h1 h2 h3]

theorem actual_complex_cubic_pair {K : ℂ → ℂ} {z : ℂ} {γ : ℝ}
    (ha : AnalyticAt ℝ K 0) (h0 : K 0=0) (h1 : ∀ w, fderiv ℝ K 0 w=z*w)
    (h2 : ∀ w, term K 0 2 w=0)
    (h3 : ∀ w, term K 0 3 w=Complex.I*z*(γ : ℂ)*w^2*star w) :
    ∃ F G : (ℂ × ℂ) → ℂ, ∃ C>0, ∃ r>0,
      AnalyticOnNhd ℂ F (Metric.closedBall 0 r) ∧
      AnalyticOnNhd ℂ G (Metric.closedBall 0 r) ∧
      (∀ w : ℂ, ‖w‖≤r → F (realSlice w)=K w ∧ G (realSlice w)=star (K w)) ∧
      (∀ Z : ℂ × ℂ, ‖Z‖≤r →
        ‖F Z-cartesianCubic z γ Z‖≤C*‖Z‖^4 ∧
        ‖G Z-cartesianConjugateCubic z γ Z‖≤C*‖Z‖^4) := by
  obtain ⟨F,CF,hCF,rF,hrF,hFa,hFt,hFb⟩ := actual_complex_cubic_extension ha h0 h1 h2 h3
  obtain ⟨G,CG,hCG,rG,hrG,hGa,hGt,hGb⟩ :=
    actual_complex_conjugate_cubic_extension ha h0 h1 h2 h3
  refine ⟨F,G,max CF CG,hCF.trans_le (le_max_left _ _),min rF rG,
    lt_min hrF hrG,?_,?_,?_,?_⟩
  · intro Z hZ
    exact hFa Z (Metric.closedBall_subset_closedBall (min_le_left _ _) hZ)
  · intro Z hZ
    exact hGa Z (Metric.closedBall_subset_closedBall (min_le_right _ _) hZ)
  · intro w hw
    exact ⟨hFt w (hw.trans (min_le_left _ _)),hGt w (hw.trans (min_le_right _ _))⟩
  · intro Z hZ
    exact ⟨(hFb Z (hZ.trans (min_le_left _ _))).trans
        (mul_le_mul_of_nonneg_right (le_max_left CF CG) (by positivity)),
      (hGb Z (hZ.trans (min_le_right _ _))).trans
        (mul_le_mul_of_nonneg_right (le_max_right CF CG) (by positivity))⟩

end ABCFlow.NormalForm

