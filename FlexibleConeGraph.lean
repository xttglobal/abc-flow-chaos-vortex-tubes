/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ConeGraphTransform

/-! A second sufficient matrix gate, for small vertical rows. The existing
graph fixed-point theorem is reused unchanged. Both gates give contraction
2/3, unstable slopes at most1/6, expansion at least3, and contraction at most1/2. -/
set_option autoImplicit false
namespace ABCFlow.FlexibleConeGraph
noncomputable section
open ConeGraphTransform

def ThinBounds (A : Mat) : Prop :=
  2 ≤ |A.a| - |A.b| ∧ 3 ≤ |A.a| - |A.c| ∧
  |A.c| + |A.d| ≤ 1 / 3 ∧ |determinant A| ≤ 8 / 3 ∧
  3 ≤ |A.a| - |A.b| / 6

def Bounds (A : Mat) : Prop := ConeGraphTransform.Bounds A ∨ ThinBounds A

theorem horizontal_gap (A : Mat) (h : Bounds A) : 2 ≤ |A.a| - |A.b| := by
  rcases h with h | h <;> linarith [h.1]

theorem vertical_gap (A : Mat) (h : Bounds A) : 3 ≤ |A.a| - |A.c| :=
  h.elim (fun h => h.2.1) (fun h => h.2.1)

theorem vertical_bound (A : Mat) (h : Bounds A) : |A.c| + |A.d| ≤ 1 / 2 := by
  rcases h with h | h <;> linarith [h.2.2.1]

theorem determinant_bound (A : Mat) (h : Bounds A) : |determinant A| ≤ 6 := by
  rcases h with h | h
  · exact h.2.2.2
  · linarith [h.2.2.2.1]

theorem thin_slope_lipschitz (A : Mat) (h : ThinBounds A)
    {s t : ℝ} (hs : |s| ≤ 1) (ht : |t| ≤ 1) :
    |slope A s - slope A t| ≤ (2 / 3 : ℝ) * |s - t| := by
  have hds := h.1.trans (denominator_lower A hs)
  have hdt := h.1.trans (denominator_lower A ht)
  have hsn : A.a + A.b * s ≠ 0 := by
    intro he; rw [he, abs_zero] at hds; linarith
  have htn : A.a + A.b * t ≠ 0 := by
    intro he; rw [he, abs_zero] at hdt; linarith
  rw [slope_difference A hsn htn, abs_div, abs_mul, abs_mul]
  apply (div_le_iff₀ (mul_pos (by linarith : 0 < |A.a + A.b * s|)
    (by linarith : 0 < |A.a + A.b * t|))).mpr
  have hp : 4 ≤ |A.a + A.b * s| * |A.a + A.b * t| := by nlinarith
  have h1 := mul_le_mul_of_nonneg_right h.2.2.2.1 (abs_nonneg (s-t))
  have h2 := mul_le_mul_of_nonneg_left hp (show 0 ≤ (2/3 : ℝ) * |s-t| by positivity)
  nlinarith

theorem unstable_maps (A : Mat) (h : Bounds A) {s : ℝ} (hs : |s| ≤ 1) :
    |slope A s| ≤ 1 / 6 := by
  rcases h with h | h
  · exact ConeGraphTransform.unstable_maps A h hs
  have hd := h.1.trans (denominator_lower A hs)
  have hm : |A.d * s| ≤ |A.d| := by
    simpa [abs_mul] using mul_le_mul_of_nonneg_left hs (abs_nonneg A.d)
  have hn := (abs_add_le A.c (A.d*s)).trans (add_le_add_right hm |A.c|)
  rw [slope, abs_div]
  apply (div_le_iff₀ (by linarith : 0 < |A.a+A.b*s|)).mpr
  linarith [h.2.2.1]

theorem stable_maps (A : Mat) (h : Bounds A) {s : ℝ} (hs : |s| ≤ 1) :
    |slope (stableMatrix A) s| ≤ 1 := by
  have hd : |A.a| - |A.c| ≤ |A.a + -A.c*s| := by
    simpa [stableMatrix] using denominator_lower (stableMatrix A) hs
  have hm : |A.d*s| ≤ |A.d| := by
    simpa [abs_mul] using mul_le_mul_of_nonneg_left hs (abs_nonneg A.d)
  have hn := (abs_add_le (-A.b) (A.d*s)).trans (add_le_add_right hm |-A.b|)
  rw [abs_neg] at hn
  change |(-A.b+A.d*s)/(A.a+-A.c*s)| ≤ 1
  rw [abs_div]
  apply (div_le_iff₀ (by linarith [vertical_gap A h] : 0 < |A.a+-A.c*s|)).mpr
  linarith [horizontal_gap A h, vertical_bound A h]

def unstable (A : Mat) (h : Bounds A) (s : UnitInterval) : UnitInterval :=
  ⟨slope A s, abs_le.mp ((unstable_maps A h (unit_abs s)).trans (by norm_num))⟩
def stable (A : Mat) (h : Bounds A) (s : UnitInterval) : UnitInterval :=
  ⟨slope (stableMatrix A) s, abs_le.mp (stable_maps A h (unit_abs s))⟩

theorem unstable_contracting (A : Mat) (h : Bounds A) :
    ContractingWith (2/3) (unstable A h) := by
  refine ⟨by norm_num, LipschitzWith.of_dist_le_mul fun s t => ?_⟩
  rcases h with h | h
  · simpa [Subtype.dist_eq, Real.dist_eq, unstable] using
      slope_lipschitz_of_bounds A h.1 h.2.2.2 (unit_abs s) (unit_abs t)
  · simpa [Subtype.dist_eq, Real.dist_eq, unstable] using
      thin_slope_lipschitz A h (unit_abs s) (unit_abs t)

theorem stable_contracting (A : Mat) (h : Bounds A) :
    ContractingWith (2/3) (stable A h) := by
  have hd : determinant (stableMatrix A) = determinant A := by
    simp [determinant, stableMatrix]; ring
  refine ⟨by norm_num, LipschitzWith.of_dist_le_mul fun s t => ?_⟩
  simpa [Subtype.dist_eq, Real.dist_eq, stable] using
    slope_lipschitz_of_bounds (stableMatrix A)
      (by simpa [stableMatrix] using vertical_gap A h)
      (by simpa [hd] using determinant_bound A h) (unit_abs s) (unit_abs t)

section Sections
open scoped BoundedContinuousFunction
variable {X : Type*} [TopologicalSpace X]

theorem unstable_continuous (A : X → Mat) (h : ∀ x, Bounds (A x))
    (ha : Continuous fun x => (A x).a) (hb : Continuous fun x => (A x).b)
    (hc : Continuous fun x => (A x).c) (hd : Continuous fun x => (A x).d) :
    Continuous fun p : X × UnitInterval => unstable (A p.1) (h p.1) p.2 := by
  apply Continuous.subtype_mk
  apply ((hc.comp continuous_fst).add ((hd.comp continuous_fst).mul
    (continuous_subtype_val.comp continuous_snd))).div
    ((ha.comp continuous_fst).add ((hb.comp continuous_fst).mul
      (continuous_subtype_val.comp continuous_snd)))
  intro p he
  have hh := (horizontal_gap (A p.1) (h p.1)).trans (denominator_lower (A p.1) (unit_abs p.2))
  change (A p.1).a + (A p.1).b*(p.2 : ℝ) = 0 at he
  rw [he, abs_zero] at hh
  linarith

theorem stable_continuous (A : X → Mat) (h : ∀ x, Bounds (A x))
    (ha : Continuous fun x => (A x).a) (hb : Continuous fun x => (A x).b)
    (hc : Continuous fun x => (A x).c) (hd : Continuous fun x => (A x).d) :
    Continuous fun p : X × UnitInterval => stable (A p.1) (h p.1) p.2 := by
  apply Continuous.subtype_mk
  apply ((hb.comp continuous_fst).neg.add ((hd.comp continuous_fst).mul
    (continuous_subtype_val.comp continuous_snd))).div
    ((ha.comp continuous_fst).add ((hc.comp continuous_fst).neg.mul
      (continuous_subtype_val.comp continuous_snd)))
  intro p he
  have hh := denominator_lower (stableMatrix (A p.1)) (unit_abs p.2)
  simp only [stableMatrix, abs_neg] at hh
  change (A p.1).a + -(A p.1).c*(p.2 : ℝ) = 0 at he
  rw [he, abs_zero] at hh
  linarith [vertical_gap (A p.1) (h p.1)]

theorem exists_invariant_slopes (P : X ≃ₜ X) (A : X → Mat) (h : ∀ x, Bounds (A x))
    (ha : Continuous fun x => (A x).a) (hb : Continuous fun x => (A x).b)
    (hc : Continuous fun x => (A x).c) (hd : Continuous fun x => (A x).d) :
    ∃ u s : X →ᵇ UnitInterval, ∀ x,
      slope (A x) (u x) = u (P x) ∧
      slope (stableMatrix (A x)) (s (P x)) = s x ∧ |((u x : UnitInterval) : ℝ)| ≤ 1/6 := by
  have hucont := unstable_continuous (fun x => A (P.symm x))
    (fun x => h (P.symm x)) (ha.comp P.symm.continuous)
    (hb.comp P.symm.continuous) (hc.comp P.symm.continuous) (hd.comp P.symm.continuous)
  obtain ⟨u, hu⟩ := ConeGraphTransform.exists_invariant_section P.symm P.symm.continuous
    (fun x => unstable (A (P.symm x)) (h (P.symm x))) hucont
    (fun x => unstable_contracting (A (P.symm x)) (h (P.symm x)))
  obtain ⟨s, hs⟩ := ConeGraphTransform.exists_invariant_section P P.continuous
    (fun x => stable (A x) (h x)) (stable_continuous A h ha hb hc hd)
    (fun x => stable_contracting (A x) (h x))
  refine ⟨u, s, fun x => ?_⟩
  have hux := congrArg Subtype.val (hu (P x))
  have hsx := congrArg Subtype.val (hs x)
  simp only [unstable, P.symm_apply_apply] at hux
  refine ⟨hux, hsx, ?_⟩
  have hh := congrArg Subtype.val (hu x)
  rw [← hh]
  exact unstable_maps _ (h (P.symm x)) (unit_abs _)
end Sections

theorem unstable_multiplier_bound (A : Mat) (h : Bounds A) {u : ℝ} (hu : |u| ≤ 1/6) :
    3 ≤ |A.a + A.b*u| := by
  rcases h with h | h
  · exact h.1.trans (denominator_lower A (hu.trans (by norm_num)))
  have hm := mul_le_mul_of_nonneg_left hu (abs_nonneg A.b)
  have ha := abs_add_le (A.a + A.b*u) (-(A.b*u))
  rw [add_neg_cancel_right, abs_neg, abs_mul] at ha
  linarith [h.2.2.2.2]

theorem unstable_invariant (A : Mat) (h : Bounds A) {u v : ℝ}
    (hu : |u| ≤ 1) (he : slope A u = v) :
    act A (unstableVector u) = (A.a+A.b*u) • unstableVector v := by
  have hn : A.a+A.b*u ≠ 0 := by
    have hh := (horizontal_gap A h).trans (denominator_lower A hu)
    intro hz; rw [hz, abs_zero] at hh; linarith
  have hh : A.c+A.d*u = v*(A.a+A.b*u) := (div_eq_iff hn).mp he
  ext i
  fin_cases i <;> simp [act, unstableVector] <;> nlinarith [hh]

theorem stable_invariant (A : Mat) (h : Bounds A) {s t : ℝ}
    (ht : |t| ≤ 1) (he : slope (stableMatrix A) t = s) :
    act A (stableVector s) = (A.c*s+A.d) • stableVector t := by
  have hn : A.a + -A.c*t ≠ 0 := by
    have hh := denominator_lower (stableMatrix A) ht
    simp only [stableMatrix, abs_neg] at hh
    intro hz; rw [hz, abs_zero] at hh; linarith [vertical_gap A h]
  have hh : -A.b+A.d*t = s*(A.a+-A.c*t) := (div_eq_iff hn).mp he
  ext i
  fin_cases i <;> simp [act, stableVector] <;> nlinarith [hh]

namespace Box
open RationalInterval ConeHullCertificate ConeGraphTransform.Box
def ThinCheck (D : ConeHullCertificate.Box) : Prop :=
  2 ≤ lowerAbs D.a - upperAbs D.b ∧ 3 ≤ lowerAbs D.a - upperAbs D.c ∧
  upperAbs D.c + upperAbs D.d ≤ 1/3 ∧
  upperAbs (sub (mul D.a D.d) (mul D.b D.c)) ≤ 8/3 ∧
  3 ≤ lowerAbs D.a - upperAbs D.b / 6

theorem thin_sound {D : ConeHullCertificate.Box} (h : ThinCheck D) (A : Mat)
    (ha : A.a ∈ D.a) (hb : A.b ∈ D.b) (hc : A.c ∈ D.c) (hd : A.d ∈ D.d) : ThinBounds A := by
  have h1 : (2 : ℝ) ≤ (lowerAbs D.a : ℝ)-(upperAbs D.b : ℝ) := by exact_mod_cast h.1
  have h2 : (3 : ℝ) ≤ (lowerAbs D.a : ℝ)-(upperAbs D.c : ℝ) := by exact_mod_cast h.2.1
  have h3 : (upperAbs D.c : ℝ)+(upperAbs D.d : ℝ) ≤ (1/3 : ℝ) := by
    have hh : ((upperAbs D.c + upperAbs D.d : ℚ) : ℝ) ≤ ((1/3 : ℚ) : ℝ) :=
      Rat.cast_le.mpr h.2.2.1
    norm_num only [Rat.cast_add, Rat.cast_div, Rat.cast_one, Rat.cast_ofNat] at hh
    exact hh
  have h4 : (upperAbs (sub (mul D.a D.d) (mul D.b D.c)) : ℝ) ≤ (8/3 : ℝ) := by
    have hh : (upperAbs (sub (mul D.a D.d) (mul D.b D.c)) : ℝ) ≤ ((8/3 : ℚ) : ℝ) :=
      Rat.cast_le.mpr h.2.2.2.1
    norm_num only [Rat.cast_div, Rat.cast_ofNat] at hh
    exact hh
  have h5 : (3 : ℝ) ≤ (lowerAbs D.a : ℝ)-(upperAbs D.b : ℝ)/6 := by exact_mod_cast h.2.2.2.2
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · linarith [lowerAbs_le ha, abs_le_upperAbs hb]
  · linarith [lowerAbs_le ha, abs_le_upperAbs hc]
  · linarith [abs_le_upperAbs hc, abs_le_upperAbs hd]
  · exact (abs_le_upperAbs (sub_mem (mul_mem ha hd) (mul_mem hb hc))).trans h4
  · linarith [lowerAbs_le ha, abs_le_upperAbs hb]
end Box

end
end ABCFlow.FlexibleConeGraph
