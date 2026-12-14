/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ActualCubicCompositionJets
import ABCFlow.ComplexTaylorCoefficients

/-! Explicit near-identity polynomial coordinates put the actual analytic
germ in cubic normal form at the level of Taylor terms. The equality is through
degree three, not an equality of maps. A local inverse and area constraints are
separate obligations. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalForm
open ComplexRealTaylor

def coordinateChange (z : ℂ) (Q : Fin 3 → ℂ) (D : Fin 4 → ℂ) : ℂ → ℂ :=
  polynomialMap 1 (quadraticCorrection z Q)
    (cubicCorrection z (correctedCubic Q D (quadraticCorrection z Q)))

def normalModel (z : ℂ) (Q : Fin 3 → ℂ) (D : Fin 4 → ℂ) : ℂ → ℂ :=
  polynomialMap z 0 ![0,resonantExpression z ![Q 0,Q 1,Q 2,D 1],0,0]

theorem normalModel_apply (z : ℂ) (Q : Fin 3 → ℂ) (D : Fin 4 → ℂ) (w : ℂ) :
    normalModel z Q D w=z*w+resonantExpression z ![Q 0,Q 1,Q 2,D 1]*w^2*star w := by
  simp [normalModel,polynomialMap,quadraticPoly,cubicPoly]

theorem coordinateChange_tangent (z : ℂ) (Q : Fin 3 → ℂ) (D : Fin 4 → ℂ) :
    coordinateChange z Q D 0=0 ∧ ∀ w, fderiv ℝ (coordinateChange z Q D) 0 w=w := by
  exact ⟨polynomialMap_zero _ _ _,fun w => by simp [coordinateChange,polynomialMap_first]⟩

theorem jet_conjugacy_second {f : ℂ → ℂ} {z : ℂ} {Q : Fin 3 → ℂ} {D : Fin 4 → ℂ}
    (ha : AnalyticAt ℝ f 0) (hf : ∀ v, fderiv ℝ f 0 v=z*v)
    (hQ : ∀ w, term f 0 2 w=quadraticPoly Q w) (hz : ‖z‖=1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0) (w : ℂ) :
    term (f ∘ coordinateChange z Q D) 0 2 w =
      term (coordinateChange z Q D ∘ normalModel z Q D) 0 2 w := by
  unfold coordinateChange normalModel
  rw [left_composition_second ha hf hQ,right_composition_second]
  exact quadratic_homological z hz Q hd w

theorem jet_conjugacy_third {f : ℂ → ℂ} {z : ℂ} {Q : Fin 3 → ℂ} {D : Fin 4 → ℂ}
    (ha : AnalyticAt ℝ f 0) (hf : ∀ v, fderiv ℝ f 0 v=z*v)
    (hQ : ∀ w, term f 0 2 w=quadraticPoly Q w)
    (hD : ∀ w, term f 0 3 w=cubicPoly D w)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0) (w : ℂ) :
    term (f ∘ coordinateChange z Q D) 0 3 w =
      term (coordinateChange z Q D ∘ normalModel z Q D) 0 3 w := by
  unfold coordinateChange normalModel
  rw [left_composition_third ha hf hQ hD,right_composition_third]
  have hc := cubic_homological z (correctedCubic Q D (quadraticCorrection z Q)) hd w
  rw [← corrected_cubic_identity,corrected_resonant_eq_expression] at hc
  have ht : cubicPoly ![0,resonantExpression z ![Q 0,Q 1,Q 2,D 1],0,0] w =
      resonantExpression z ![Q 0,Q 1,Q 2,D 1]*w^2*star w := by simp [cubicPoly]
  rw [ht]
  linear_combination hc

private theorem composition_first {f : ℂ → ℂ} {z : ℂ}
    (hf : DifferentiableAt ℝ f 0) (hd : ∀ v, fderiv ℝ f 0 v=z*v)
    (a : ℂ) (Q : Fin 3 → ℂ) (D : Fin 4 → ℂ) (w : ℂ) :
    fderiv ℝ (f ∘ polynomialMap a Q D) 0 w=z*(a*w) := by
  have hg := ((polynomialMap_contDiff a Q D 1).differentiable (by norm_num)).differentiableAt (x := 0)
  rw [fderiv_comp 0 (by simpa only [polynomialMap_zero] using hf) hg]
  simp only [ContinuousLinearMap.comp_apply,polynomialMap_zero,polynomialMap_first,hd]

theorem jet_conjugacy_zero_first {f : ℂ → ℂ} {z : ℂ} {Q : Fin 3 → ℂ} {D : Fin 4 → ℂ}
    (ha : AnalyticAt ℝ f 0) (h0 : f 0=0) (hf : ∀ v, fderiv ℝ f 0 v=z*v) :
    (f ∘ coordinateChange z Q D) 0=(coordinateChange z Q D ∘ normalModel z Q D) 0 ∧
    ∀ w, fderiv ℝ (f ∘ coordinateChange z Q D) 0 w=
      fderiv ℝ (coordinateChange z Q D ∘ normalModel z Q D) 0 w := by
  constructor
  · simp [Function.comp_def,coordinateChange,normalModel,polynomialMap_zero,h0]
  · intro w
    have hh := ((polynomialMap_contDiff 1 (quadraticCorrection z Q)
      (cubicCorrection z (correctedCubic Q D (quadraticCorrection z Q))) 1).differentiable
        (by norm_num)).differentiableAt (x := (0 : ℂ))
    have ht : ∀ v, fderiv ℝ (coordinateChange z Q D) 0 v=(1 : ℂ)*v := by
      intro v
      exact polynomialMap_first _ _ _ v
    change fderiv ℝ (f ∘ polynomialMap 1 _ _) 0 w =
      fderiv ℝ (coordinateChange z Q D ∘ polynomialMap z 0 _) 0 w
    rw [composition_first ha.differentiableAt hf,
      composition_first (f := coordinateChange z Q D) hh ht]
    ring

theorem actual_jet_conjugacy {f : ℂ → ℂ} {z : ℂ}
    (ha : AnalyticAt ℝ f 0) (h0 : f 0=0) (hf : ∀ v, fderiv ℝ f 0 v=z*v)
    (hz : ‖z‖=1) (hd : ∀ j : Fin 8, denominator z j ≠ 0) :
    let H := coordinateChange z (quadraticCoefficients f 0) (cubicCoefficients f 0)
    let G := normalModel z (quadraticCoefficients f 0) (cubicCoefficients f 0)
    H 0=0 ∧ (∀ w, fderiv ℝ H 0 w=w) ∧
      (f ∘ H) 0=(H ∘ G) 0 ∧
      (∀ w, fderiv ℝ (f ∘ H) 0 w=fderiv ℝ (H ∘ G) 0 w) ∧
      (∀ w, term (f ∘ H) 0 2 w=term (H ∘ G) 0 2 w) ∧
      (∀ w, term (f ∘ H) 0 3 w=term (H ∘ G) 0 3 w) := by
  have hQ : ∀ w, term f 0 2 w=quadraticPoly (quadraticCoefficients f 0) w := quadratic_term ha
  have hD : ∀ w, term f 0 3 w=cubicPoly (cubicCoefficients f 0) w := cubic_term ha
  obtain ⟨ht0,ht1⟩ := coordinateChange_tangent z (quadraticCoefficients f 0) (cubicCoefficients f 0)
  obtain ⟨hc0,hc1⟩ := jet_conjugacy_zero_first (Q := quadraticCoefficients f 0)
    (D := cubicCoefficients f 0) ha h0 hf
  exact ⟨ht0,ht1,hc0,hc1,jet_conjugacy_second ha hf hQ hz hd,
    jet_conjugacy_third ha hf hQ hD hd⟩

end ABCFlow.NormalForm

