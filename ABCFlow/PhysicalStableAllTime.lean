/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalFlightTimes

/-! Forward physical-time contraction from the actual return sections.
The return frame, and therefore the full derivative enclosure needed to
construct it, remain explicit. Intrinsic flow-set bundles are separate.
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

theorem short_flight_derivative_bound : ∃ M : ℝ, 0 < M ∧
    ∀ x : Base, ∀ s ∈ Icc (0 : ℝ) tauPlus, ‖flowDerivative s (phase x)‖ ≤ M := by
  let D : (Icc (0 : ℝ) tauPlus × Base) →ᵇ (Space →L[ℝ] Space) :=
    BoundedContinuousFunction.mkOfCompact
      ⟨fun p => flowDerivative p.1 (phase p.2),
        flowDerivative_continuous.comp ((continuous_subtype_val.comp continuous_fst).prodMk
          (phase_continuous.comp continuous_snd))⟩
  refine ⟨‖D‖ + 1, by positivity, ?_⟩
  intro x s hs
  exact (D.norm_coe_le_norm (⟨s, hs⟩, x)).trans (by linarith)

theorem derivative_after_flight (n : ℕ) (x : Base) (s : ℝ) :
    flowDerivative (flightTime n x + s) (phase x) =
      (flowDerivative s (phase (baseMap^[n] x))).comp
        (flowDerivative (flightTime n x) (phase x)) := by
  rw [add_comm, flowDerivative_add, flow_at_flightTime, flowDerivative_deck]

theorem half_pow_physical_bound (n : ℕ) {t : ℝ}
    (ht : t ≤ ((n : ℝ) + 1) * tauPlus) :
    (1 / 2 : ℝ) ^ n ≤ 2 * Real.exp (-(Real.log 2 / tauPlus) * t) := by
  have hlog : 0 < Real.log (2 : ℝ) := Real.log_pos (by norm_num)
  have hquot : t / tauPlus ≤ (n : ℝ) + 1 := (div_le_iff₀ tauPlus_pos).mpr ht
  have hmul := mul_le_mul_of_nonneg_left hquot hlog.le
  rw [show Real.log 2 * (t / tauPlus) = (Real.log 2 / tauPlus) * t by ring,
    mul_add, mul_one] at hmul
  have hexp : (1 / 2 : ℝ) ^ n = Real.exp (-Real.log 2 * (n : ℝ)) := by
    rw [mul_comm (-Real.log 2) (n : ℝ), Real.exp_nat_mul, Real.exp_neg,
      Real.exp_log (by norm_num : (0 : ℝ) < 2)]
    norm_num
  rw [hexp]
  calc
    Real.exp (-Real.log 2 * (n : ℝ)) ≤ Real.exp (Real.log 2 + (-(Real.log 2 / tauPlus) * t)) :=
      Real.exp_le_exp.mpr (by linarith)
    _ = _ := by rw [Real.exp_add, Real.exp_log (by norm_num : (0 : ℝ) < 2)]

/-- Actual ABC derivative contraction at every nonnegative physical time,
starting on the actual return sections. The rate is exact and positive. -/
theorem stable_all_nonneg_time (F : CertifiedPhysicalReturnDirections.ReturnFrame) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Base) (t : ℝ), 0 ≤ t → ∀ r : ℝ,
      ‖flowDerivative t (phase x) (r • F.stable x)‖ ≤
        C * Real.exp (-(Real.log 2 / tauPlus) * t) * ‖r • F.stable x‖ := by
  obtain ⟨M, hM, hMb⟩ := short_flight_derivative_bound
  obtain ⟨C, hC, hCb⟩ := stable_at_flightTime F
  refine ⟨2 * M * C, by positivity, ?_⟩
  intro x t ht r
  obtain ⟨n, hn, _⟩ := exists_unique_flight_index x ht
  have hrem := flight_remainder_bounds x hn
  have hD := hMb (baseMap^[n] x) (t - flightTime n x) ⟨hrem.1, hrem.2.1⟩
  have he : flowDerivative t (phase x) =
      (flowDerivative (t - flightTime n x) (phase (baseMap^[n] x))).comp
        (flowDerivative (flightTime n x) (phase x)) := by
    convert derivative_after_flight n x (t - flightTime n x) using 1 <;> congr 1 <;> ring
  have hp := half_pow_physical_bound n
    (show t ≤ ((n : ℝ) + 1) * tauPlus by
      have hh := hn.2.le.trans (flightTime_bounds (n + 1) x).2
      simpa only [Nat.cast_add, Nat.cast_one] using hh)
  rw [he, ContinuousLinearMap.comp_apply]
  calc
    ‖flowDerivative (t - flightTime n x) (phase (baseMap^[n] x))
        (flowDerivative (flightTime n x) (phase x) (r • F.stable x))‖ ≤
        ‖flowDerivative (t - flightTime n x) (phase (baseMap^[n] x))‖ *
          ‖flowDerivative (flightTime n x) (phase x) (r • F.stable x)‖ :=
      ContinuousLinearMap.le_opNorm _ _
    _ ≤ M * (C * (1 / 2 : ℝ) ^ n * ‖r • F.stable x‖) :=
      mul_le_mul hD (hCb x r n) (norm_nonneg _) hM.le
    _ ≤ M * (C * (2 * Real.exp (-(Real.log 2 / tauPlus) * t)) * ‖r • F.stable x‖) := by
      gcongr
    _ = _ := by ring

theorem physical_stable_rate_pos : 0 < Real.log 2 / tauPlus :=
  div_pos (Real.log_pos (by norm_num)) tauPlus_pos

end
end ABCFlow.PhysicalReturnCocycle
