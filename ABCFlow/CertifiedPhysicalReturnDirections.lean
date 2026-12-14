/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalReturnCocycle

/-! Continuous physical stable/unstable directions at the actual returns.
The sole numerical premise is the same full derivative-enclosure
predicate. This is a return-section frame, not a flow-set bundle or a
physical-time hyperbolicity theorem.
-/
set_option autoImplicit false
set_option maxHeartbeats 800000
namespace ABCFlow.CertifiedPhysicalReturnDirections
noncomputable section
open Set
open scoped BoundedContinuousFunction
open CertifiedHyperbolicCocycle ConeGraphTransform PhysicalReturnCocycle

local instance : CompactSpace HSet.square := isCompact_iff_compactSpace.mp isCompact_Icc
local instance : CompactSpace Base := isCompact_iff_compactSpace.mp
  (ClosedOrbits.orbits_compact (ChartSymbolicSystem.relation_closed certifiedLegData))

structure ReturnFrame where
  stable : Base → Space
  unstable : Base → Space
  stable_continuous : Continuous stable
  unstable_continuous : Continuous unstable
  stable_ne_zero : ∀ x, stable x ≠ 0
  unstable_ne_zero : ∀ x, unstable x ≠ 0
  stableMultiplier : Base → ℝ
  unstableMultiplier : Base → ℝ
  stable_bound : ∀ x, |stableMultiplier x| ≤ 1 / 2
  unstable_bound : ∀ x, 3 ≤ |unstableMultiplier x|
  stable_transport : ∀ x, derivative x (stable x) = stableMultiplier x • stable (baseMap x)
  unstable_transport : ∀ x, derivative x (unstable x) = unstableMultiplier x • unstable (baseMap x)
  span : ∀ x (w : Space), ∃ a b c : ℝ, w = a • unstable x + b • stable x + c • fieldAt x
  unique : ∀ x (a b c d e f : ℝ),
    a • unstable x + b • stable x + c • fieldAt x =
      d • unstable x + e • stable x + f • fieldAt x → a = d ∧ b = e ∧ c = f

/-- Continuous, nonzero, independent physical directions transported by the
actual flow at every return; the two scalar multipliers have the uniform
section rates. The enclosure premise is retained explicitly. -/
theorem exists_return_frame (h : CertifiedConeDerivativeBounds) : Nonempty ReturnFrame := by
  obtain ⟨hma, hmb, hmc, hmd⟩ := matrix_entries_continuous
  obtain ⟨u, s, hh⟩ := exists_invariant_slopes baseMap matrix (matrix_bounds h) hma hmb hmc hmd
  let vU : Base → Plane := fun x => unstableVector (u x)
  let vS : Base → Plane := fun x => stableVector (s x)
  have hu : Continuous fun x : Base => (u x : ℝ) := continuous_subtype_val.comp u.continuous
  have hs : Continuous fun x : Base => (s x : ℝ) := continuous_subtype_val.comp s.continuous
  have hvU : Continuous vU := by
    apply continuous_pi
    intro i
    fin_cases i
    · exact continuous_const
    · exact hu
  have hvS : Continuous vS := by
    apply continuous_pi
    intro i
    fin_cases i
    · exact hs
    · exact continuous_const
  have hvU0 : ∀ x, vU x ≠ 0 := by
    intro x he
    have hh0 : vU x 0 = 1 := rfl
    rw [he] at hh0
    norm_num at hh0
  have hvS0 : ∀ x, vS x ≠ 0 := by
    intro x he
    have hh1 : vS x 1 = 1 := rfl
    rw [he] at hh1
    norm_num at hh1
  let aU : Base →ᵇ ℝ := BoundedContinuousFunction.mkOfCompact
    ⟨fun x => (matrix x).a + (matrix x).b * (u x : ℝ), hma.add (hmb.mul hu)⟩
  let aS : Base →ᵇ ℝ := BoundedContinuousFunction.mkOfCompact
    ⟨fun x => (matrix x).c * (s x : ℝ) + (matrix x).d, (hmc.mul hs).add hmd⟩
  have hUbound : ∀ x, (3 : ℝ) ≤ |aU x| := fun x =>
    (matrix_bounds h x).1.trans (denominator_lower (matrix x) (unit_abs (u x)))
  have hSbound : ∀ x, |aS x| ≤ (1 / 2 : ℝ) := by
    intro x
    change |(matrix x).c * (s x : ℝ) + (matrix x).d| ≤ 1 / 2
    have hcs : |(matrix x).c * (s x : ℝ)| ≤ |(matrix x).c| := by
      simpa only [abs_mul, mul_one] using
        mul_le_mul_of_nonneg_left (unit_abs (s x)) (abs_nonneg (matrix x).c)
    calc
      |(matrix x).c * (s x : ℝ) + (matrix x).d| ≤
          |(matrix x).c * (s x : ℝ)| + |(matrix x).d| := abs_add_le _ _
      _ ≤ |(matrix x).c| + |(matrix x).d| := add_le_add hcs le_rfl
      _ ≤ 1 / 2 := (matrix_bounds h x).2.2.1
  have hU0 : ∀ x, aU x ≠ 0 := by
    intro x hz
    have hb := hUbound x
    rw [hz, abs_zero] at hb
    norm_num at hb
  have hUinv : ∀ x, |(aU x)⁻¹| ≤ (1 / 3 : NNReal) := by
    intro x
    simp only [NNReal.coe_div, NNReal.coe_one, NNReal.coe_ofNat, abs_inv]
    simpa only [one_div] using
      one_div_le_one_div_of_le (by norm_num : (0 : ℝ) < 3) (hUbound x)
  have hSU : ∀ x, act (matrix x) (vU x) = aU x • vU (baseMap x) := fun x =>
    unstable_invariant (matrix x) (matrix_bounds h x) (unit_abs (u x)) (hh x).1
  have hSS : ∀ x, act (matrix x) (vS x) = aS x • vS (baseMap x) := fun x =>
    stable_invariant (matrix x) (matrix_bounds h x) (unit_abs (s (baseMap x))) (hh x).2.1
  obtain ⟨fS, hSc, hSn, hSi, _⟩ := exists_contracting_direction vS hvS hvS0 aS
    (q := (1 / 2 : NNReal)) (by norm_num)
    (by intro x; simpa only [NNReal.coe_div, NNReal.coe_one, NNReal.coe_ofNat] using hSbound x) hSS
  obtain ⟨fU, hUc, hUn, hUi, _⟩ := exists_expanding_direction vU hvU hvU0 aU hU0
    (q := (1 / 3 : NNReal)) (by norm_num) hUinv hSU
  refine ⟨{
    stable := corrected vS fS
    unstable := corrected vU fU
    stable_continuous := hSc
    unstable_continuous := hUc
    stable_ne_zero := hSn
    unstable_ne_zero := hUn
    stableMultiplier := aS
    unstableMultiplier := aU
    stable_bound := hSbound
    unstable_bound := hUbound
    stable_transport := hSi
    unstable_transport := hUi
    span := ?_
    unique := ?_ }⟩
  · intro x w
    exact (PhysicalSectionSplitting.actual_rectangle (x.val 0).1 (x.val 0).2
      (u x) (s x) (hh x).2.2 (unit_abs (s x)) (fU x) (fS x)).1 w
  · intro x a b c d e f he
    exact (PhysicalSectionSplitting.actual_rectangle (x.val 0).1 (x.val 0).2
      (u x) (s x) (hh x).2.2 (unit_abs (s x)) (fU x) (fS x)).2 a b c d e f he

/-- The stable line is mapped onto the stable line. Invertibility comes
from the actual flow inverse, not merely from the contraction estimate. -/
theorem ReturnFrame.stableMultiplier_ne_zero (F : ReturnFrame) (x : Base) :
    F.stableMultiplier x ≠ 0 := by
  intro hz
  have hd : derivative x (F.stable x) = 0 := by
    rw [F.stable_transport, hz, zero_smul]
  have hh := congrArg (fun A : Space →L[ℝ] Space => A (F.stable x))
    (flowDerivative_add (-PhysicalReturnCocycle.time x) (PhysicalReturnCocycle.time x) (phase x))
  rw [neg_add_cancel, flowDerivative_zero] at hh
  simp only [ContinuousLinearMap.id_apply, ContinuousLinearMap.comp_apply] at hh
  change F.stable x = flowDerivative (-PhysicalReturnCocycle.time x)
    (coverFlow (PhysicalReturnCocycle.time x) (phase x)) (derivative x (F.stable x)) at hh
  rw [hd, map_zero] at hh
  exact F.stable_ne_zero x hh

/-- A continuous nonzero direction on this compact base has uniform upper
and strictly positive lower physical norm bounds, even if the base is empty. -/
theorem norm_comparison (L : Base → Space) (hL : Continuous L) (hL0 : ∀ x, L x ≠ 0) :
    ∃ m M : ℝ, 0 < m ∧ 0 ≤ M ∧ ∀ x, m ≤ ‖L x‖ ∧ ‖L x‖ ≤ M := by
  obtain ⟨m, hm, hml⟩ := isCompact_univ.exists_forall_le'
    hL.norm.continuousOn (fun x _ => norm_pos_iff.mpr (hL0 x))
  let B := BoundedContinuousFunction.mkOfCompact ⟨L, hL⟩
  exact ⟨m, ‖B‖, hm, norm_nonneg _, fun x => ⟨hml x (mem_univ x), B.norm_coe_le_norm x⟩⟩

/-- Uniform physical norm contraction along all finite return products.
This still counts returns; passage to all real physical times is separate. -/
theorem ReturnFrame.stable_iterates (F : ReturnFrame) :
    ∃ C : ℝ, 0 < C ∧ ∀ x (r : ℝ) (n : ℕ),
      ‖ContractingCohomology.transport baseMap derivative n x (r • F.stable x)‖ ≤
        C * (1 / 2 : ℝ) ^ n * ‖r • F.stable x‖ := by
  obtain ⟨m, M, hm, hM, hb⟩ := norm_comparison F.stable F.stable_continuous F.stable_ne_zero
  refine ⟨(M + 1) / m, div_pos (by linarith) hm, ?_⟩
  intro x r n
  have hh := ContractingCohomology.transport_norm_bound baseMap derivative F.stable
    F.stableMultiplier F.stable_transport (q := (1 / 2 : ℝ)) (M := M)
    (by norm_num) F.stable_bound (fun x => (hb x).2) n x r
  refine hh.trans ?_
  rw [norm_smul, Real.norm_eq_abs]
  have hC : M ≤ ((M + 1) / m) * ‖F.stable x‖ := by
    have hC0 : 0 ≤ (M + 1) / m := div_nonneg (by linarith) hm.le
    have hmul := mul_le_mul_of_nonneg_left (hb x).1 hC0
    have he : (M + 1) / m * m = M + 1 := div_mul_cancel₀ _ hm.ne'
    linarith
  have hp : 0 ≤ |r| * (1 / 2 : ℝ) ^ n := mul_nonneg (abs_nonneg _) (by positivity)
  nlinarith [mul_le_mul_of_nonneg_left hC hp]


/-- The lower expansion estimate permits signed multipliers. -/
theorem multiplier_lower (T : Base → Base) (a : Base → ℝ) {q : ℝ}
    (hq : 0 ≤ q) (ha : ∀ x, q ≤ |a x|) (n : ℕ) (x : Base) :
    q ^ n ≤ |ContractingCohomology.multiplier T a n x| := by
  induction n generalizing x with
  | zero => simp [ContractingCohomology.multiplier]
  | succ n ih =>
    simpa only [ContractingCohomology.multiplier, abs_mul, pow_succ, mul_comm] using
      mul_le_mul (ha x) (ih (T x)) (pow_nonneg hq n) (abs_nonneg (a x))

/-- Uniform physical norm expansion along all finite return products. -/
theorem ReturnFrame.unstable_iterates (F : ReturnFrame) :
    ∃ C : ℝ, 0 < C ∧ ∀ x (r : ℝ) (n : ℕ),
      (3 : ℝ) ^ n * ‖r • F.unstable x‖ ≤
        C * ‖ContractingCohomology.transport baseMap derivative n x (r • F.unstable x)‖ := by
  obtain ⟨m, M, hm, hM, hb⟩ := norm_comparison F.unstable
    F.unstable_continuous F.unstable_ne_zero
  let C : ℝ := (M + 1) / m
  have hC : 0 < C := div_pos (by linarith) hm
  refine ⟨C, hC, ?_⟩
  intro x r n
  have hh : |r| * (3 : ℝ) ^ n * m ≤
      ‖ContractingCohomology.transport baseMap derivative n x (r • F.unstable x)‖ := by
    rw [ContractingCohomology.transport_invariant_direction baseMap derivative
      F.unstable F.unstableMultiplier F.unstable_transport, norm_smul, Real.norm_eq_abs, abs_mul]
    exact mul_le_mul
      (mul_le_mul_of_nonneg_left (multiplier_lower baseMap F.unstableMultiplier
        (by norm_num : (0 : ℝ) ≤ 3) F.unstable_bound n x) (abs_nonneg r))
      (hb _).1 hm.le (mul_nonneg (abs_nonneg r) (abs_nonneg _))
  have hCm : M ≤ C * m := by
    change M ≤ (M + 1) / m * m
    rw [div_mul_cancel₀ _ hm.ne']
    linarith
  have hp : 0 ≤ |r| * (3 : ℝ) ^ n := mul_nonneg (abs_nonneg r) (by positivity)
  calc
    (3 : ℝ) ^ n * ‖r • F.unstable x‖ = |r| * (3 : ℝ) ^ n * ‖F.unstable x‖ := by
      rw [norm_smul, Real.norm_eq_abs]
      ring
    _ ≤ |r| * (3 : ℝ) ^ n * M := mul_le_mul_of_nonneg_left (hb x).2 hp
    _ ≤ |r| * (3 : ℝ) ^ n * (C * m) := mul_le_mul_of_nonneg_left hCm hp
    _ = C * (|r| * (3 : ℝ) ^ n * m) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left hh hC.le

end
end ABCFlow.CertifiedPhysicalReturnDirections


