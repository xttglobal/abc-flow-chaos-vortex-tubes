/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalStableAllTime

/-! Forward physical-time expansion of the actual unstable return direction.
Uniformly bounded short inverse derivatives control the time between returns.
Intrinsic bundles on the full invariant flow set remain separate.
-/
set_option autoImplicit false
set_option maxHeartbeats 600000
namespace ABCFlow.PhysicalReturnCocycle
noncomputable section
open Set
open scoped BoundedContinuousFunction
open CertifiedHyperbolicCocycle EntropyConstants

local instance : CompactSpace HSet.square := isCompact_iff_compactSpace.mp isCompact_Icc
local instance : CompactSpace Base := isCompact_iff_compactSpace.mp
  (ClosedOrbits.orbits_compact (ChartSymbolicSystem.relation_closed certifiedLegData))
local instance : CompactSpace (Icc (0 : ℝ) tauPlus) := isCompact_iff_compactSpace.mp isCompact_Icc

theorem short_inverse_derivative_bound : ∃ M : ℝ, 0 < M ∧
    ∀ x : Base, ∀ s ∈ Icc (0 : ℝ) tauPlus,
      ‖flowDerivative (-s) (coverFlow s (phase x))‖ ≤ M := by
  have hs : Continuous fun p : Icc (0 : ℝ) tauPlus × Base => (p.1 : ℝ) :=
    continuous_subtype_val.comp continuous_fst
  have hx : Continuous fun p : Icc (0 : ℝ) tauPlus × Base => phase p.2 :=
    phase_continuous.comp continuous_snd
  let D : (Icc (0 : ℝ) tauPlus × Base) →ᵇ (Space →L[ℝ] Space) :=
    BoundedContinuousFunction.mkOfCompact
      ⟨fun p => flowDerivative (-(p.1 : ℝ)) (coverFlow p.1 (phase p.2)),
        flowDerivative_continuous.comp (hs.neg.prodMk (coverFlow.cont'.comp (hs.prodMk hx)))⟩
  refine ⟨‖D‖ + 1, by positivity, ?_⟩
  intro x s hs'
  exact (D.norm_coe_le_norm (⟨s, hs'⟩, x)).trans (by linarith)

theorem inverse_derivative_cancel (s : ℝ) (p v : Space) :
    flowDerivative (-s) (coverFlow s p) (flowDerivative s p v) = v := by
  have hh := congrArg (fun A : Space →L[ℝ] Space => A v) (flowDerivative_add (-s) s p)
  simpa only [neg_add_cancel, flowDerivative_zero, ContinuousLinearMap.id_apply,
    ContinuousLinearMap.comp_apply] using hh.symm

theorem three_pow_physical_bound (n : ℕ) {t : ℝ}
    (ht : t ≤ ((n : ℝ) + 1) * tauPlus) :
    Real.exp ((Real.log 3 / tauPlus) * t) ≤ 3 * (3 : ℝ) ^ n := by
  have hlog : 0 < Real.log (3 : ℝ) := Real.log_pos (by norm_num)
  have hquot : t / tauPlus ≤ (n : ℝ) + 1 := (div_le_iff₀ tauPlus_pos).mpr ht
  have hmul := mul_le_mul_of_nonneg_left hquot hlog.le
  rw [show Real.log 3 * (t / tauPlus) = (Real.log 3 / tauPlus) * t by ring,
    mul_add, mul_one] at hmul
  calc
    Real.exp ((Real.log 3 / tauPlus) * t) ≤ Real.exp (Real.log 3 + (n : ℝ) * Real.log 3) :=
      Real.exp_le_exp.mpr (by nlinarith)
    _ = _ := by rw [Real.exp_add, Real.exp_nat_mul, Real.exp_log (by norm_num : (0 : ℝ) < 3)]

/-- Actual ABC unstable expansion at every nonnegative physical time from
the actual return sections, with an exact positive exponential rate. -/
theorem unstable_all_nonneg_time (F : CertifiedPhysicalReturnDirections.ReturnFrame) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Base) (t : ℝ), 0 ≤ t → ∀ r : ℝ,
      Real.exp ((Real.log 3 / tauPlus) * t) * ‖r • F.unstable x‖ ≤
        C * ‖flowDerivative t (phase x) (r • F.unstable x)‖ := by
  obtain ⟨M, hM, hMb⟩ := short_inverse_derivative_bound
  obtain ⟨C, hC, hCb⟩ := unstable_at_flightTime F
  refine ⟨3 * C * M, by positivity, ?_⟩
  intro x t ht r
  obtain ⟨n, hn, _⟩ := exists_unique_flight_index x ht
  have hrem := flight_remainder_bounds x hn
  have hD := hMb (baseMap^[n] x) (t - flightTime n x) ⟨hrem.1, hrem.2.1⟩
  have he : flowDerivative t (phase x) =
      (flowDerivative (t - flightTime n x) (phase (baseMap^[n] x))).comp
        (flowDerivative (flightTime n x) (phase x)) := by
    convert derivative_after_flight n x (t - flightTime n x) using 1 <;> congr 1 <;> ring
  have hinv : flowDerivative (flightTime n x) (phase x) (r • F.unstable x) =
      flowDerivative (-(t - flightTime n x))
        (coverFlow (t - flightTime n x) (phase (baseMap^[n] x)))
        (flowDerivative t (phase x) (r • F.unstable x)) := by
    rw [he, ContinuousLinearMap.comp_apply, inverse_derivative_cancel]
  have hnorm : ‖flowDerivative (flightTime n x) (phase x) (r • F.unstable x)‖ ≤
      M * ‖flowDerivative t (phase x) (r • F.unstable x)‖ := by
    rw [hinv]
    exact (ContinuousLinearMap.le_opNorm _ _).trans
      (mul_le_mul_of_nonneg_right hD (norm_nonneg _))
  have hp := three_pow_physical_bound n
    (show t ≤ ((n : ℝ) + 1) * tauPlus by
      have hh := hn.2.le.trans (flightTime_bounds (n + 1) x).2
      simpa only [Nat.cast_add, Nat.cast_one] using hh)
  calc
    Real.exp ((Real.log 3 / tauPlus) * t) * ‖r • F.unstable x‖ ≤
        (3 * (3 : ℝ) ^ n) * ‖r • F.unstable x‖ :=
      mul_le_mul_of_nonneg_right hp (norm_nonneg _)
    _ = 3 * ((3 : ℝ) ^ n * ‖r • F.unstable x‖) := by ring
    _ ≤ 3 * (C * ‖flowDerivative (flightTime n x) (phase x) (r • F.unstable x)‖) :=
      mul_le_mul_of_nonneg_left (hCb x r n) (by norm_num)
    _ ≤ 3 * (C * (M * ‖flowDerivative t (phase x) (r • F.unstable x)‖)) := by
      gcongr
    _ = _ := by ring

theorem physical_unstable_rate_pos : 0 < Real.log 3 / tauPlus :=
  div_pos (Real.log_pos (by norm_num)) tauPlus_pos

end
end ABCFlow.PhysicalReturnCocycle
