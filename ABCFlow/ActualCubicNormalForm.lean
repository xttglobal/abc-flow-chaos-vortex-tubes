/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnalyticNearIdentityInverse

/-! The actual analytic conjugated germ has zero quadratic term and the
displayed resonant cubic term. Cancellation of the outer coordinate map avoids
computing any higher derivative of its inverse. No area or twist claim. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalForm
open LocalJet ComplexRealTaylor Filter
open scoped Topology

theorem term_eq_of_eventuallyEq {f g : ℂ → ℂ} (h : f =ᶠ[𝓝 (0 : ℂ)] g) (n : ℕ) (w : ℂ) :
    term f 0 n w=term g 0 n w := by
  unfold term
  rw [(h.iteratedFDeriv ℝ n).self_of_nhds]

theorem cancel_coordinate_jets {K : ℂ → ℂ} {z : ℂ}
    (ha : AnalyticAt ℝ K 0) (h0 : K 0=0) (hf : ∀ w, fderiv ℝ K 0 w=z*w)
    (P : Fin 3 → ℂ) (S R : Fin 4 → ℂ)
    (h2 : ∀ w, term (polynomialMap 1 P S ∘ K) 0 2 w=quadraticPoly P (z*w))
    (h3 : ∀ w, term (polynomialMap 1 P S ∘ K) 0 3 w=cubicPoly S (z*w)+cubicPoly R w) :
    (∀ w, term K 0 2 w=0) ∧ (∀ w, term K 0 3 w=cubicPoly R w) := by
  have hs : ∀ w, second K 0 w w=0 := by
    intro w
    have hc := second_comp (f := polynomialMap 1 P S) (g := K) (x := 0)
      (by simpa [h0] using (polynomialMap_contDiff 1 P S 2).contDiffAt)
      (ha.contDiffAt : ContDiffAt ℝ 2 K 0) w w
    simp only [h0,hf,polynomialMap_first,polynomialMap_second,one_mul] at hc
    have ht := h2 w
    rw [term_two,hc] at ht
    linear_combination 2*ht
  constructor
  · intro w
    rw [term_two,hs,zero_div]
  · intro w
    have hc := third_comp (f := polynomialMap 1 P S) (g := K) (x := 0)
      (by simpa [h0] using (polynomialMap_contDiff 1 P S 3).contDiffAt)
      (ha.contDiffAt : ContDiffAt ℝ 3 K 0) w w w
    simp only [h0,hf,hs,polynomialMap_first,polynomialMap_third,one_mul] at hc
    simp only [second,map_zero,zero_apply,add_zero] at hc
    have ht := h3 w
    rw [term_three,hc] at ht
    rw [term_three]
    linear_combination ht

/-- The inverse and transformed map are actual functions with local identities.
The cubic formula specifies a Taylor term, leaving all higher terms intact. -/
theorem actual_cubic_normal_form {f : ℂ → ℂ} {z : ℂ}
    (ha : AnalyticAt ℝ f 0) (h0 : f 0=0) (hf : ∀ v, fderiv ℝ f 0 v=z*v)
    (hz : ‖z‖=1) (hd : ∀ j : Fin 8, denominator z j ≠ 0) :
    let Q := quadraticCoefficients f 0
    let D := cubicCoefficients f 0
    let H := coordinateChange z Q D
    ∃ I : ℂ → ℂ, I 0=0 ∧ AnalyticAt ℝ I 0 ∧
      (∀ᶠ w in 𝓝 (0 : ℂ), I (H w)=w) ∧
      (∀ᶠ w in 𝓝 (0 : ℂ), H (I w)=w) ∧
      let K := I ∘ (f ∘ H)
      K 0=0 ∧ AnalyticAt ℝ K 0 ∧ (∀ w, fderiv ℝ K 0 w=z*w) ∧
        (H ∘ K =ᶠ[𝓝 (0 : ℂ)] f ∘ H) ∧
        (∀ w, term K 0 2 w=0) ∧
        (∀ w, term K 0 3 w=resonantExpression z ![Q 0,Q 1,Q 2,D 1]*w^2*star w) := by
  let Q := quadraticCoefficients f 0
  let D := cubicCoefficients f 0
  let P := quadraticCorrection z Q
  let S := cubicCorrection z (correctedCubic Q D P)
  let R : Fin 4 → ℂ := ![0,resonantExpression z ![Q 0,Q 1,Q 2,D 1],0,0]
  let H := coordinateChange z Q D
  have hHa : AnalyticAt ℝ H 0 := polynomialMap_analytic 1 P S 0
  obtain ⟨hH0,hH1⟩ := coordinateChange_tangent z Q D
  obtain ⟨I,hI0,hIa,hIl,hIr,hK0,hKa,hK1,hinter⟩ :=
    analytic_conjugated_germ ha h0 hf hHa hH0 hH1
  let K := I ∘ (f ∘ H)
  have hQ : ∀ w, term f 0 2 w=quadraticPoly Q w := quadratic_term ha
  have hD : ∀ w, term f 0 3 w=cubicPoly D w := cubic_term ha
  have h2 : ∀ w, term (polynomialMap 1 P S ∘ K) 0 2 w=quadraticPoly P (z*w) := by
    intro w
    calc
      term (polynomialMap 1 P S ∘ K) 0 2 w = term (f ∘ H) 0 2 w :=
        term_eq_of_eventuallyEq hinter 2 w
      _ = term (H ∘ normalModel z Q D) 0 2 w := jet_conjugacy_second ha hf hQ hz hd w
      _ = quadraticPoly P (z*w) := right_composition_second z P S R w
  have h3 : ∀ w, term (polynomialMap 1 P S ∘ K) 0 3 w=cubicPoly S (z*w)+cubicPoly R w := by
    intro w
    calc
      term (polynomialMap 1 P S ∘ K) 0 3 w = term (f ∘ H) 0 3 w :=
        term_eq_of_eventuallyEq hinter 3 w
      _ = term (H ∘ normalModel z Q D) 0 3 w := jet_conjugacy_third ha hf hQ hD hd w
      _ = cubicPoly S (z*w)+cubicPoly R w := right_composition_third z P S R w
  obtain ⟨hk2,hk3⟩ := cancel_coordinate_jets hKa hK0 hK1 P S R h2 h3
  refine ⟨I,hI0,hIa,hIl,hIr,hK0,hKa,hK1,hinter,hk2,?_⟩
  intro w
  simpa [R,cubicPoly] using hk3 w

end ABCFlow.NormalForm

