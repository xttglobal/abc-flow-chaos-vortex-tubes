/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HomogeneousPolynomialJets

/-! Actual diagonal composition jets through cubic order. The mixed Hessian
is recovered by polarization, preserving real differentiation and factorials.
These statements concern finite jets, not equality of germs or symplecticity. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalForm
open LocalJet ComplexRealTaylor

theorem second_of_term {f : ℂ → ℂ} {Q : Fin 3 → ℂ}
    (hQ : ∀ w, term f 0 2 w=quadraticPoly Q w) (w : ℂ) :
    second f 0 w w=2*quadraticPoly Q w := by
  have h := hQ w
  rw [term_two] at h
  linear_combination 2*h

theorem third_of_term {f : ℂ → ℂ} {D : Fin 4 → ℂ}
    (hD : ∀ w, term f 0 3 w=cubicPoly D w) (w : ℂ) :
    third f 0 w w w=6*cubicPoly D w := by
  have h := hD w
  rw [term_three] at h
  linear_combination 6*h

theorem second_eq_quadraticDirectional {f : ℂ → ℂ} {Q : Fin 3 → ℂ}
    (ha : AnalyticAt ℝ f 0) (hQ : ∀ w, term f 0 2 w=quadraticPoly Q w) (w v : ℂ) :
    second f 0 w v=quadraticDirectional Q w v := by
  have hsum := second_of_term hQ (w+v)
  have hw := second_of_term hQ w
  have hv := second_of_term hQ v
  have he : second f 0 (w+v) (w+v) =
      second f 0 w w+second f 0 w v+second f 0 v w+second f 0 v v := by
    simp only [second,map_add,add_apply]
    abel
  rw [he,second_symm ha v w] at hsum
  have hp : quadraticPoly Q (w+v)-quadraticPoly Q w-quadraticPoly Q v=
      quadraticDirectional Q w v := by
    simp only [quadraticPoly,quadraticDirectional,star_add]
    ring
  linear_combination hsum/2 - hw/2 - hv/2 + hp

theorem left_composition_second {f : ℂ → ℂ} {z : ℂ} {Q : Fin 3 → ℂ}
    (ha : AnalyticAt ℝ f 0) (hf : ∀ v, fderiv ℝ f 0 v=z*v)
    (hQ : ∀ w, term f 0 2 w=quadraticPoly Q w)
    (P : Fin 3 → ℂ) (S : Fin 4 → ℂ) (w : ℂ) :
    term (f ∘ polynomialMap 1 P S) 0 2 w =
      z*quadraticPoly P w+quadraticPoly Q w := by
  have hc := second_comp (f := f) (g := polynomialMap 1 P S) (x := 0)
    (by simpa only [polynomialMap_zero] using (ha.contDiffAt : ContDiffAt ℝ 2 f 0))
    (polynomialMap_contDiff 1 P S 2).contDiffAt w w
  simp only [polynomialMap_zero,polynomialMap_first,one_mul,polynomialMap_second,hf] at hc
  rw [term_two,hc,second_of_term hQ]
  ring

theorem left_composition_third {f : ℂ → ℂ} {z : ℂ} {Q : Fin 3 → ℂ} {D : Fin 4 → ℂ}
    (ha : AnalyticAt ℝ f 0) (hf : ∀ v, fderiv ℝ f 0 v=z*v)
    (hQ : ∀ w, term f 0 2 w=quadraticPoly Q w)
    (hD : ∀ w, term f 0 3 w=cubicPoly D w)
    (P : Fin 3 → ℂ) (S : Fin 4 → ℂ) (w : ℂ) :
    term (f ∘ polynomialMap 1 P S) 0 3 w =
      z*cubicPoly S w+quadraticDirectional Q w (quadraticPoly P w)+cubicPoly D w := by
  have hc := third_comp (f := f) (g := polynomialMap 1 P S) (x := 0)
    (by simpa only [polynomialMap_zero] using (ha.contDiffAt : ContDiffAt ℝ 3 f 0))
    (polynomialMap_contDiff 1 P S 3).contDiffAt w w w
  simp only [polynomialMap_zero,polynomialMap_first,one_mul,polynomialMap_second,
    polynomialMap_third,hf] at hc
  have hs : second f 0 w (2*quadraticPoly P w)=
      2*quadraticDirectional Q w (quadraticPoly P w) := by
    rw [two_mul]
    have he : second f 0 w (quadraticPoly P w+quadraticPoly P w)=
        second f 0 w (quadraticPoly P w)+second f 0 w (quadraticPoly P w) := by
      simp only [second,map_add]
    rw [he,second_eq_quadraticDirectional ha hQ]
    ring
  rw [second_symm ha (2*quadraticPoly P w) w] at hc
  simp only [hs,third_of_term hD] at hc
  rw [term_three,hc]
  ring

theorem right_composition_second (z : ℂ) (P : Fin 3 → ℂ) (S T : Fin 4 → ℂ) (w : ℂ) :
    term (polynomialMap 1 P S ∘ polynomialMap z 0 T) 0 2 w = quadraticPoly P (z*w) := by
  have hc := second_comp (f := polynomialMap 1 P S) (g := polynomialMap z 0 T) (x := 0)
    (by simpa [polynomialMap_zero] using (polynomialMap_contDiff 1 P S 2).contDiffAt)
    (polynomialMap_contDiff z 0 T 2).contDiffAt w w
  simp only [polynomialMap_zero,polynomialMap_first,polynomialMap_second,one_mul] at hc
  rw [term_two,hc]
  simp [quadraticPoly]

theorem right_composition_third (z : ℂ) (P : Fin 3 → ℂ) (S T : Fin 4 → ℂ) (w : ℂ) :
    term (polynomialMap 1 P S ∘ polynomialMap z 0 T) 0 3 w =
      cubicPoly S (z*w)+cubicPoly T w := by
  have hc := third_comp (f := polynomialMap 1 P S) (g := polynomialMap z 0 T) (x := 0)
    (by simpa [polynomialMap_zero] using (polynomialMap_contDiff 1 P S 3).contDiffAt)
    (polynomialMap_contDiff z 0 T 3).contDiffAt w w w
  simp only [polynomialMap_zero,polynomialMap_first,polynomialMap_second,
    polynomialMap_third,one_mul] at hc
  have h0 : quadraticPoly (0 : Fin 3 → ℂ) w=0 := by simp [quadraticPoly]
  rw [h0,mul_zero] at hc
  simp only [second,map_zero,zero_apply,add_zero] at hc
  rw [term_three,hc]
  ring

end ABCFlow.NormalForm

