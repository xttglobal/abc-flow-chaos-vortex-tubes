/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ConeHullCertificate
import Mathlib.Topology.ContinuousMap.Bounded.Basic
import Mathlib.Topology.MetricSpace.Contracting

/-! Explicit graph transforms for the ABC chart boxes.

The bounds are data-independent analytic implications; the recorded-box
consumer proves them by rational arithmetic. Actual derivative membership
is treated separately. No invariant-manifold theorem is assumed.
-/
set_option autoImplicit false
namespace ABCFlow.ConeGraphTransform
noncomputable section

structure Mat where
  a : ℝ
  b : ℝ
  c : ℝ
  d : ℝ

def determinant (A : Mat) : ℝ := A.a * A.d - A.b * A.c
def slope (A : Mat) (s : ℝ) : ℝ := (A.c + A.d * s) / (A.a + A.b * s)
def stableMatrix (A : Mat) : Mat := ⟨A.a, -A.c, -A.b, A.d⟩

def Bounds (A : Mat) : Prop :=
  3 ≤ |A.a| - |A.b| ∧ 3 ≤ |A.a| - |A.c| ∧
  |A.c| + |A.d| ≤ 1 / 2 ∧ |determinant A| ≤ 6

theorem denominator_lower (A : Mat) {s : ℝ} (hs : |s| ≤ 1) :
    |A.a| - |A.b| ≤ |A.a + A.b * s| := by
  have h := abs_add_le (A.a + A.b * s) (-(A.b * s))
  rw [add_neg_cancel_right, abs_neg, abs_mul] at h
  have hb := mul_le_mul_of_nonneg_left hs (abs_nonneg A.b)
  nlinarith

theorem slope_difference (A : Mat) {s t : ℝ}
    (hs : A.a + A.b * s ≠ 0) (ht : A.a + A.b * t ≠ 0) :
    slope A s - slope A t = determinant A * (s - t) /
      ((A.a + A.b * s) * (A.a + A.b * t)) := by
  unfold slope determinant
  rw [div_sub_div _ _ hs ht]
  congr 1
  ring

theorem slope_lipschitz_of_bounds (A : Mat)
    (hden : 3 ≤ |A.a| - |A.b|) (hdet : |determinant A| ≤ 6)
    {s t : ℝ} (hs : |s| ≤ 1) (ht : |t| ≤ 1) :
    |slope A s - slope A t| ≤ (2 / 3 : ℝ) * |s - t| := by
  have hds := hden.trans (denominator_lower A hs)
  have hdt := hden.trans (denominator_lower A ht)
  have hsn : A.a + A.b * s ≠ 0 := by
    intro he; rw [he, abs_zero] at hds; linarith
  have htn : A.a + A.b * t ≠ 0 := by
    intro he; rw [he, abs_zero] at hdt; linarith
  rw [slope_difference A hsn htn, abs_div, abs_mul, abs_mul]
  apply (div_le_iff₀ (mul_pos (by linarith : 0 < |A.a + A.b * s|)
    (by linarith : 0 < |A.a + A.b * t|))).mpr
  have hd : 9 ≤ |A.a + A.b * s| * |A.a + A.b * t| := by nlinarith
  have h1 := mul_le_mul_of_nonneg_right hdet (abs_nonneg (s - t))
  have h2 := mul_le_mul_of_nonneg_left hd (show 0 ≤ (2 / 3 : ℝ) * |s - t| by positivity)
  nlinarith

theorem unstable_maps (A : Mat) (hA : Bounds A) {s : ℝ} (hs : |s| ≤ 1) :
    |slope A s| ≤ 1 / 6 := by
  have hd := hA.1.trans (denominator_lower A hs)
  have hm : |A.d * s| ≤ |A.d| := by
    simpa [abs_mul] using mul_le_mul_of_nonneg_left hs (abs_nonneg A.d)
  have hn := (abs_add_le A.c (A.d * s)).trans (add_le_add_right hm |A.c|)
  rw [slope, abs_div]
  apply (div_le_iff₀ (by linarith : 0 < |A.a + A.b * s|)).mpr
  linarith [hA.2.2.1]

theorem stable_maps (A : Mat) (hA : Bounds A) {s : ℝ} (hs : |s| ≤ 1) :
    |slope (stableMatrix A) s| ≤ 1 := by
  have hd : |A.a| - |A.c| ≤ |A.a + -A.c * s| := by
    simpa [stableMatrix] using denominator_lower (stableMatrix A) hs
  have hm : |A.d * s| ≤ |A.d| := by
    simpa [abs_mul] using mul_le_mul_of_nonneg_left hs (abs_nonneg A.d)
  have hn := (abs_add_le (-A.b) (A.d * s)).trans (add_le_add_right hm |-A.b|)
  rw [abs_neg] at hn
  change |(-A.b + A.d * s) / (A.a + -A.c * s)| ≤ 1
  rw [abs_div]
  apply (div_le_iff₀ (by linarith [hA.2.1] : 0 < |A.a + -A.c * s|)).mpr
  linarith [hA.1, hA.2.2.1]

abbrev UnitInterval := Set.Icc (-1 : ℝ) 1

theorem unit_abs (s : UnitInterval) : |(s : ℝ)| ≤ 1 := abs_le.mpr s.property

def unstable (A : Mat) (hA : Bounds A) (s : UnitInterval) : UnitInterval :=
  ⟨slope A s, abs_le.mp ((unstable_maps A hA (unit_abs s)).trans (by norm_num))⟩

def stable (A : Mat) (hA : Bounds A) (s : UnitInterval) : UnitInterval :=
  ⟨slope (stableMatrix A) s, abs_le.mp (stable_maps A hA (unit_abs s))⟩

theorem unstable_contracting (A : Mat) (hA : Bounds A) :
    ContractingWith (2 / 3) (unstable A hA) := by
  refine ⟨by norm_num, LipschitzWith.of_dist_le_mul fun s t => ?_⟩
  simpa [Subtype.dist_eq, Real.dist_eq, unstable] using
    slope_lipschitz_of_bounds A hA.1 hA.2.2.2 (unit_abs s) (unit_abs t)

theorem stable_contracting (A : Mat) (hA : Bounds A) :
    ContractingWith (2 / 3) (stable A hA) := by
  have hd : determinant (stableMatrix A) = determinant A := by
    simp [determinant, stableMatrix]; ring
  refine ⟨by norm_num, LipschitzWith.of_dist_le_mul fun s t => ?_⟩
  simpa [Subtype.dist_eq, Real.dist_eq, stable] using
    slope_lipschitz_of_bounds (stableMatrix A)
      (by simpa [stableMatrix] using hA.2.1) (by simpa [hd] using hA.2.2.2)
      (unit_abs s) (unit_abs t)

section ContinuousSections
open scoped BoundedContinuousFunction
variable {X : Type*} [TopologicalSpace X]

theorem unit_dist_le (s t : UnitInterval) : dist s t ≤ 2 := by
  rw [Subtype.dist_eq, Real.dist_eq, abs_le]
  constructor <;> linarith [s.property.1, s.property.2, t.property.1, t.property.2]

/-- The graph transform acts on a complete space of bounded continuous
sections, with its uniform metric. The domain need not be compact. -/
def transform (T : X → X) (hT : Continuous T)
    (G : X → UnitInterval → UnitInterval)
    (hG : Continuous fun p : X × UnitInterval => G p.1 p.2)
    (s : X →ᵇ UnitInterval) : X →ᵇ UnitInterval where
  toFun x := G x (s (T x))
  continuous_toFun := hG.comp (continuous_id.prodMk (s.continuous.comp hT))
  map_bounded' := ⟨2, fun _ _ => unit_dist_le _ _⟩

theorem transform_contracting (T : X → X) (hT : Continuous T)
    (G : X → UnitInterval → UnitInterval)
    (hG : Continuous fun p : X × UnitInterval => G p.1 p.2)
    (hC : ∀ x, ContractingWith (2 / 3) (G x)) :
    ContractingWith (2 / 3) (transform T hT G hG) := by
  refine ⟨by norm_num, LipschitzWith.of_dist_le_mul fun s t => ?_⟩
  apply (BoundedContinuousFunction.dist_le (by positivity)).mpr
  intro x
  exact ((hC x).2.dist_le_mul _ _).trans
    (mul_le_mul_of_nonneg_left (BoundedContinuousFunction.dist_coe_le_dist (T x))
      (by positivity))

theorem exists_invariant_section (T : X → X) (hT : Continuous T)
    (G : X → UnitInterval → UnitInterval)
    (hG : Continuous fun p : X × UnitInterval => G p.1 p.2)
    (hC : ∀ x, ContractingWith (2 / 3) (G x)) :
    ∃ s : X →ᵇ UnitInterval, ∀ x, G x (s (T x)) = s x := by
  letI : Nonempty (X →ᵇ UnitInterval) :=
    ⟨BoundedContinuousFunction.const X ⟨0, by constructor <;> norm_num⟩⟩
  let hc := transform_contracting T hT G hG hC
  refine ⟨hc.fixedPoint (transform T hT G hG), fun x => ?_⟩
  exact congrArg (fun f : X →ᵇ UnitInterval => f x) hc.fixedPoint_isFixedPt

theorem unstable_continuous (A : X → Mat) (hA : ∀ x, Bounds (A x))
    (ha : Continuous fun x => (A x).a) (hb : Continuous fun x => (A x).b)
    (hc : Continuous fun x => (A x).c) (hd : Continuous fun x => (A x).d) :
    Continuous fun p : X × UnitInterval => unstable (A p.1) (hA p.1) p.2 := by
  apply Continuous.subtype_mk
  apply ((hc.comp continuous_fst).add ((hd.comp continuous_fst).mul
    (continuous_subtype_val.comp continuous_snd))).div
    ((ha.comp continuous_fst).add ((hb.comp continuous_fst).mul
      (continuous_subtype_val.comp continuous_snd)))
  intro p
  have h := (hA p.1).1.trans (denominator_lower (A p.1) (unit_abs p.2))
  intro he
  change (A p.1).a + (A p.1).b * (p.2 : ℝ) = 0 at he
  rw [he, abs_zero] at h
  linarith

theorem stable_continuous (A : X → Mat) (hA : ∀ x, Bounds (A x))
    (ha : Continuous fun x => (A x).a) (hb : Continuous fun x => (A x).b)
    (hc : Continuous fun x => (A x).c) (hd : Continuous fun x => (A x).d) :
    Continuous fun p : X × UnitInterval => stable (A p.1) (hA p.1) p.2 := by
  apply Continuous.subtype_mk
  apply ((hb.comp continuous_fst).neg.add ((hd.comp continuous_fst).mul
    (continuous_subtype_val.comp continuous_snd))).div
    ((ha.comp continuous_fst).add ((hc.comp continuous_fst).neg.mul
      (continuous_subtype_val.comp continuous_snd)))
  intro p
  have hh := denominator_lower (stableMatrix (A p.1)) (unit_abs p.2)
  simp only [stableMatrix, abs_neg] at hh
  have h := (hA p.1).2.1.trans hh
  intro he
  change (A p.1).a + -(A p.1).c * (p.2 : ℝ) = 0 at he
  rw [he, abs_zero] at h
  linarith

/-- Continuous invariant unstable and stable slopes constructed by Banach's
theorem, for any homeomorphism and any continuous matrix field satisfying
the explicit inequalities. Their existence is a conclusion, not a premise. -/
theorem exists_invariant_slopes (P : X ≃ₜ X) (A : X → Mat)
    (hA : ∀ x, Bounds (A x))
    (ha : Continuous fun x => (A x).a) (hb : Continuous fun x => (A x).b)
    (hc : Continuous fun x => (A x).c) (hd : Continuous fun x => (A x).d) :
    ∃ u s : X →ᵇ UnitInterval, ∀ x,
      slope (A x) (u x) = u (P x) ∧
      slope (stableMatrix (A x)) (s (P x)) = s x ∧
      |((u x : UnitInterval) : ℝ)| ≤ 1 / 6 := by
  have hucont := unstable_continuous (fun x => A (P.symm x))
    (fun x => hA (P.symm x)) (ha.comp P.symm.continuous)
    (hb.comp P.symm.continuous) (hc.comp P.symm.continuous) (hd.comp P.symm.continuous)
  obtain ⟨u, hu⟩ := exists_invariant_section P.symm P.symm.continuous
    (fun x => unstable (A (P.symm x)) (hA (P.symm x))) hucont
    (fun x => unstable_contracting (A (P.symm x)) (hA (P.symm x)))
  obtain ⟨s, hs⟩ := exists_invariant_section P P.continuous
    (fun x => stable (A x) (hA x)) (stable_continuous A hA ha hb hc hd)
    (fun x => stable_contracting (A x) (hA x))
  refine ⟨u, s, fun x => ?_⟩
  have hux := congrArg Subtype.val (hu (P x))
  have hsx := congrArg Subtype.val (hs x)
  simp only [unstable, P.symm_apply_apply] at hux
  refine ⟨hux, hsx, ?_⟩
  have hh := congrArg Subtype.val (hu x)
  rw [← hh]
  exact unstable_maps _ (hA (P.symm x)) (unit_abs _)

end ContinuousSections

abbrev Plane := Fin 2 → ℝ

def act (A : Mat) (v : Plane) : Plane :=
  ![A.a * v 0 + A.b * v 1, A.c * v 0 + A.d * v 1]
def unstableVector (u : ℝ) : Plane := ![1, u]
def stableVector (s : ℝ) : Plane := ![s, 1]

theorem act_smul (A : Mat) (t : ℝ) (v : Plane) : act A (t • v) = t • act A v := by
  ext i
  fin_cases i <;> simp [act] <;> ring

theorem unstableVector_norm {u : ℝ} (hu : |u| ≤ 1) : ‖unstableVector u‖ = 1 := by
  apply le_antisymm
  · apply (pi_norm_le_iff_of_nonneg (by norm_num)).mpr
    intro i
    fin_cases i <;> simpa [unstableVector, Real.norm_eq_abs]
  · simpa [unstableVector] using norm_le_pi_norm (unstableVector u) 0

theorem stableVector_norm {s : ℝ} (hs : |s| ≤ 1) : ‖stableVector s‖ = 1 := by
  apply le_antisymm
  · apply (pi_norm_le_iff_of_nonneg (by norm_num)).mpr
    intro i
    fin_cases i <;> simpa [stableVector, Real.norm_eq_abs]
  · simpa [stableVector] using norm_le_pi_norm (stableVector s) 1

theorem unstable_invariant (A : Mat) (hA : Bounds A) {u v : ℝ}
    (hu : |u| ≤ 1) (he : slope A u = v) :
    act A (unstableVector u) = (A.a + A.b * u) • unstableVector v := by
  have hn : A.a + A.b * u ≠ 0 := by
    have h := hA.1.trans (denominator_lower A hu)
    intro hh; rw [hh, abs_zero] at h; linarith
  have hh : A.c + A.d * u = v * (A.a + A.b * u) := (div_eq_iff hn).mp he
  ext i
  fin_cases i <;> simp [act, unstableVector] <;> nlinarith [hh]

theorem stable_invariant (A : Mat) (hA : Bounds A) {s t : ℝ}
    (ht : |t| ≤ 1) (he : slope (stableMatrix A) t = s) :
    act A (stableVector s) = (A.c * s + A.d) • stableVector t := by
  have hn : A.a + -A.c * t ≠ 0 := by
    have h := denominator_lower (stableMatrix A) ht
    simp only [stableMatrix, abs_neg] at h
    intro hh; rw [hh, abs_zero] at h; linarith [hA.2.1]
  have hh : -A.b + A.d * t = s * (A.a + -A.c * t) := (div_eq_iff hn).mp he
  ext i
  fin_cases i <;> simp [act, stableVector] <;> nlinarith [hh]

/-- Uniform expansion on every vector in the unstable line, in the sup norm. -/
theorem unstable_expansion (A : Mat) (hA : Bounds A) {u v : ℝ}
    (hu : |u| ≤ 1) (hv : |v| ≤ 1) (he : slope A u = v) (t : ℝ) :
    3 * ‖t • unstableVector u‖ ≤ ‖act A (t • unstableVector u)‖ := by
  rw [act_smul, unstable_invariant A hA hu he]
  simp only [norm_smul, Real.norm_eq_abs, unstableVector_norm hu, unstableVector_norm hv, mul_one]
  have h := mul_le_mul_of_nonneg_left (hA.1.trans (denominator_lower A hu)) (abs_nonneg t)
  linarith

/-- Uniform contraction on every vector in the stable line, in the sup norm. -/
theorem stable_contraction (A : Mat) (hA : Bounds A) {s t : ℝ}
    (hs : |s| ≤ 1) (ht : |t| ≤ 1)
    (he : slope (stableMatrix A) t = s) (r : ℝ) :
    ‖act A (r • stableVector s)‖ ≤ (1 / 2 : ℝ) * ‖r • stableVector s‖ := by
  rw [act_smul, stable_invariant A hA ht he]
  simp only [norm_smul, Real.norm_eq_abs, stableVector_norm hs, stableVector_norm ht, mul_one]
  have hcs : |A.c * s| ≤ |A.c| := by
    simpa [abs_mul] using mul_le_mul_of_nonneg_left hs (abs_nonneg A.c)
  have hh : |A.c * s + A.d| ≤ 1 / 2 :=
    ((abs_add_le _ _).trans (add_le_add_left hcs |A.d|)).trans hA.2.2.1
  nlinarith [abs_nonneg r]

/-- The invariant directions span the whole plane; the coefficient formula
also records the quantitative separation of the two lines. -/
theorem splitting (u s : ℝ) (hu : |u| ≤ 1 / 6) (hs : |s| ≤ 1) :
    (5 / 6 : ℝ) ≤ 1 - u * s ∧
    ∀ v : Plane, ∃ a b : ℝ, v = a • unstableVector u + b • stableVector s := by
  have hmul : |u * s| ≤ 1 / 6 := by
    rw [abs_mul]
    exact (mul_le_mul hu hs (abs_nonneg s) (by norm_num)).trans (by norm_num)
  have hd : (5 / 6 : ℝ) ≤ 1 - u * s := by linarith [(le_abs_self (u * s)).trans hmul]
  refine ⟨hd, fun v => ?_⟩
  have hn : 1 - u * s ≠ 0 := by linarith
  refine ⟨(v 0 - s * v 1) / (1 - u * s), (v 1 - u * v 0) / (1 - u * s), ?_⟩
  ext i
  fin_cases i <;> simp [unstableVector, stableVector]
  · rw [div_mul_eq_mul_div, ← add_div]
    apply (eq_div_iff hn).mpr
    ring
  · rw [div_mul_eq_mul_div, ← add_div]
    apply (eq_div_iff hn).mpr
    ring

theorem splitting_unique (u s : ℝ) (hu : |u| ≤ 1 / 6) (hs : |s| ≤ 1)
    {a b c d : ℝ}
    (he : a • unstableVector u + b • stableVector s =
      c • unstableVector u + d • stableVector s) : a = c ∧ b = d := by
  have h0 := congrFun he 0
  have h1 := congrFun he 1
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, unstableVector, stableVector,
    Matrix.cons_val_zero, Matrix.cons_val_one, mul_one] at h0 h1
  have hh : (a - c) * (1 - u * s) = 0 := by
    nlinarith [congrArg (fun z : ℝ => z * s) h1]
  have hn : 1 - u * s ≠ 0 := by linarith [(splitting u s hu hs).1]
  have hac := sub_eq_zero.mp ((mul_eq_zero.mp hh).resolve_right hn)
  exact ⟨hac, by rw [hac] at h1; linarith⟩

/-- A matrix with nonzero determinant maps the stable line onto the stable
line. The preceding contraction result alone permits a zero determinant. -/
theorem stable_multiplier_ne_zero (A : Mat) (hA : Bounds A)
    (hdet : determinant A ≠ 0) {s t : ℝ}
    (ht : |t| ≤ 1) (he : slope (stableMatrix A) t = s) : A.c * s + A.d ≠ 0 := by
  have hh := congrFun (stable_invariant A hA ht he) 0
  simp only [act, stableVector, Pi.smul_apply, smul_eq_mul,
    Matrix.cons_val_zero, Matrix.cons_val_one, mul_one] at hh
  intro hz
  rw [hz, zero_mul] at hh
  apply hdet
  dsimp [determinant]
  nlinarith [congrArg (fun z : ℝ => z * A.c) hh,
    congrArg (fun z : ℝ => z * A.a) hz]

def iterateAct {X : Type*} (P : X → X) (A : X → Mat) : ℕ → X → Plane → Plane
  | 0, _, v => v
  | n + 1, x, v => act (A (P^[n] x)) (iterateAct P A n x v)

theorem stable_iterates {X : Type*} (P : X → X) (A : X → Mat)
    (hA : ∀ x, Bounds (A x)) (s : X → ℝ) (hs : ∀ x, |s x| ≤ 1)
    (he : ∀ x, slope (stableMatrix (A x)) (s (P x)) = s x)
    (x : X) (r : ℝ) (n : ℕ) :
    (∃ q : ℝ, iterateAct P A n x (r • stableVector (s x)) =
      q • stableVector (s (P^[n] x))) ∧
    ‖iterateAct P A n x (r • stableVector (s x))‖ ≤
      (1 / 2 : ℝ) ^ n * ‖r • stableVector (s x)‖ := by
  induction n with
  | zero => exact ⟨⟨r, rfl⟩, by simp [iterateAct]⟩
  | succ n ih =>
    obtain ⟨q, hq⟩ := ih.1
    have hnext : P^[n + 1] x = P (P^[n] x) := Function.iterate_succ_apply' P n x
    constructor
    · refine ⟨q * ((A (P^[n] x)).c * s (P^[n] x) + (A (P^[n] x)).d), ?_⟩
      rw [iterateAct, hq, act_smul, stable_invariant _ (hA _) (hs _) (he _), hnext]
      simp only [smul_smul]
    · calc
        _ ≤ (1 / 2 : ℝ) * ‖iterateAct P A n x (r • stableVector (s x))‖ := by
          rw [iterateAct, hq]
          exact stable_contraction _ (hA _) (hs _) (hs _) (he _) q
        _ ≤ (1 / 2 : ℝ) * ((1 / 2 : ℝ) ^ n * ‖r • stableVector (s x)‖) :=
          mul_le_mul_of_nonneg_left ih.2 (by norm_num)
        _ = _ := by rw [pow_succ]; ring

theorem unstable_iterates {X : Type*} (P : X → X) (A : X → Mat)
    (hA : ∀ x, Bounds (A x)) (u : X → ℝ) (hu : ∀ x, |u x| ≤ 1)
    (he : ∀ x, slope (A x) (u x) = u (P x))
    (x : X) (r : ℝ) (n : ℕ) :
    (∃ q : ℝ, iterateAct P A n x (r • unstableVector (u x)) =
      q • unstableVector (u (P^[n] x))) ∧
    (3 : ℝ) ^ n * ‖r • unstableVector (u x)‖ ≤
      ‖iterateAct P A n x (r • unstableVector (u x))‖ := by
  induction n with
  | zero => exact ⟨⟨r, rfl⟩, by simp [iterateAct]⟩
  | succ n ih =>
    obtain ⟨q, hq⟩ := ih.1
    have hnext : P^[n + 1] x = P (P^[n] x) := Function.iterate_succ_apply' P n x
    constructor
    · refine ⟨q * ((A (P^[n] x)).a + (A (P^[n] x)).b * u (P^[n] x)), ?_⟩
      rw [iterateAct, hq, act_smul, unstable_invariant _ (hA _) (hu _) (he _), hnext]
      simp only [smul_smul]
    · calc
        _ = 3 * ((3 : ℝ) ^ n * ‖r • unstableVector (u x)‖) := by rw [pow_succ]; ring
        _ ≤ 3 * ‖iterateAct P A n x (r • unstableVector (u x))‖ :=
          mul_le_mul_of_nonneg_left ih.2 (by norm_num)
        _ ≤ _ := by
          rw [iterateAct, hq]
          exact unstable_expansion _ (hA _) (hu _) (hu _) (he _) q

namespace Box
open RationalInterval ConeHullCertificate

def lowerAbs (I : RationalInterval) : ℚ := max I.lo (-I.hi)
def upperAbs (I : RationalInterval) : ℚ := max (-I.lo) I.hi

theorem lowerAbs_le {I : RationalInterval} {x : ℝ} (hx : x ∈ I) :
    (lowerAbs I : ℝ) ≤ |x| := by
  rw [lowerAbs, Rat.cast_max, Rat.cast_neg]
  exact max_le (hx.1.trans (le_abs_self x))
    ((neg_le_neg hx.2).trans (neg_le_abs x))

theorem abs_le_upperAbs {I : RationalInterval} {x : ℝ} (hx : x ∈ I) :
    |x| ≤ (upperAbs I : ℝ) := by
  rw [abs_le, upperAbs, Rat.cast_max, Rat.cast_neg]
  constructor
  · have h := le_max_left (-(I.lo : ℝ)) (I.hi : ℝ)
    linarith [hx.1]
  · exact hx.2.trans (le_max_right _ _)

def Check (D : ConeHullCertificate.Box) : Prop :=
  3 ≤ lowerAbs D.a - upperAbs D.b ∧
  3 ≤ lowerAbs D.a - upperAbs D.c ∧
  upperAbs D.c + upperAbs D.d ≤ 1 / 2 ∧
  upperAbs (sub (mul D.a D.d) (mul D.b D.c)) ≤ 6

theorem sound {D : ConeHullCertificate.Box} (h : Check D) (A : Mat)
    (ha : A.a ∈ D.a) (hb : A.b ∈ D.b) (hc : A.c ∈ D.c) (hd : A.d ∈ D.d) :
    Bounds A := by
  have h1 : (3 : ℝ) ≤ (lowerAbs D.a : ℝ) - (upperAbs D.b : ℝ) := by exact_mod_cast h.1
  have h2 : (3 : ℝ) ≤ (lowerAbs D.a : ℝ) - (upperAbs D.c : ℝ) := by exact_mod_cast h.2.1
  have h3 : (upperAbs D.c : ℝ) + (upperAbs D.d : ℝ) ≤ (1 / 2 : ℝ) := by
    have hh : ((upperAbs D.c + upperAbs D.d : ℚ) : ℝ) ≤ ((1 / 2 : ℚ) : ℝ) :=
      Rat.cast_le.mpr h.2.2.1
    norm_num only [Rat.cast_add, Rat.cast_div, Rat.cast_one, Rat.cast_ofNat] at hh
    exact hh
  have h4 : (upperAbs (sub (mul D.a D.d) (mul D.b D.c)) : ℝ) ≤ 6 := by exact_mod_cast h.2.2.2
  refine ⟨?_, ?_, ?_, ?_⟩
  · linarith [lowerAbs_le ha, abs_le_upperAbs hb]
  · linarith [lowerAbs_le ha, abs_le_upperAbs hc]
  · linarith [abs_le_upperAbs hc, abs_le_upperAbs hd]
  · exact (abs_le_upperAbs (sub_mem (mul_mem ha hd) (mul_mem hb hc))).trans h4

set_option maxRecDepth 40000 in
set_option maxHeartbeats 4000000 in
theorem recorded_check (e : Fin 9) : Check (recorded e) := by
  fin_cases e <;>
    norm_num [Check, recorded, lowerAbs, upperAbs, sub,
      RationalInterval.mul, RationalInterval.add, RationalInterval.neg]

end Box
end
end ABCFlow.ConeGraphTransform
