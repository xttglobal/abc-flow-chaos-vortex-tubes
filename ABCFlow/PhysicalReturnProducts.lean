/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CertifiedPhysicalReturnDirections
import ABCFlow.SecondaryRate

/-! Products of the physical return cocycle are the actual spatial derivative
at the summed physical flight time. Deck changes of chart representatives
are accounted for explicitly; they are not abstract matrix products alone.
-/
set_option autoImplicit false
set_option maxHeartbeats 400000
namespace ABCFlow

/-- The spatial derivative is periodic under the same deck translations as
the ABC field. This follows by differentiating the actual flow identity. -/
theorem flowDerivative_deck (t : ℝ) (x : Space) (k : Fin 3 → ℤ) :
    flowDerivative t (x + deck k) = flowDerivative t x := by
  have h1 := (coverFlow_differentiable t (x + deck k)).hasFDerivAt.comp x
    ((hasFDerivAt_id x).add_const (deck k))
  have h2 := ((coverFlow_differentiable t x).hasFDerivAt).add_const (deck k)
  have he : (fun y : Space => coverFlow t (y + deck k)) =
      (fun y => coverFlow t y + deck k) := funext fun y => coverFlow_deck y k t
  have h1' : HasFDerivAt (fun y => coverFlow t y + deck k)
      (flowDerivative t (x + deck k)) x := by
    simpa only [flowDerivative, Function.comp_def, id_eq, ContinuousLinearMap.comp_id, he] using! h1
  exact h1'.unique h2

namespace PhysicalReturnCocycle
noncomputable section
open CertifiedHyperbolicCocycle

def flightTime : ℕ → Base → ℝ
  | 0, _ => 0
  | n + 1, x => time x + flightTime n (baseMap x)

def flightDeck : ℕ → Base → Fin 3 → ℤ
  | 0, _ => 0
  | n + 1, x => (legWindows (edge x)).offset + flightDeck n (baseMap x)

theorem phase_return (x : Base) :
    coverFlow (time x) (phase x) = phase (baseMap x) + deck (legWindows (edge x)).offset := by
  have hh := (legWindows (edge x)).point_eq_chart_add_deck (x.val 0).2
  rw [(edge_properties x).2.2, (edge_properties x).2.1] at hh
  simpa only [time, phase, SectionLegWindow.time, SectionLegWindow.point,
    CrossingWindow.hitPoint, SectionLegWindow.input, (edge_properties x).1, baseMap,
    ClosedOrbits.shift, Int.zero_add] using! hh

theorem flow_at_flightTime (n : ℕ) (x : Base) :
    coverFlow (flightTime n x) (phase x) = phase (baseMap^[n] x) + deck (flightDeck n x) := by
  induction n generalizing x with
  | zero =>
    have hz : deck (0 : Fin 3 → ℤ) = 0 := by ext i; simp [ABCFlow.deck]
    simp [flightTime, flightDeck, hz]
  | succ n ih =>
    rw [flightTime, add_comm, Flow.map_add, phase_return, coverFlow_deck, ih]
    rw [flightDeck, deck_add_vectors, Function.iterate_succ_apply]
    abel

/-- Exact identification with the actual fixed-time derivative at the sum
of the actual flight times, for every initial tangent vector. -/
theorem transport_eq_flowDerivative (n : ℕ) (x : Base) (v : Space) :
    ContractingCohomology.transport baseMap derivative n x v =
      flowDerivative (flightTime n x) (phase x) v := by
  induction n generalizing x v with
  | zero => simp [ContractingCohomology.transport, flightTime]
  | succ n ih =>
    rw [ContractingCohomology.transport, ih, flightTime, add_comm,
      flowDerivative_add, ContinuousLinearMap.comp_apply, phase_return, flowDerivative_deck]
    rfl


/-- Certified physical-time bounds for every finite return segment. -/
theorem flightTime_bounds (n : ℕ) (x : Base) :
    (n : ℝ) * 8 ≤ flightTime n x ∧ flightTime n x ≤ n * EntropyConstants.tauPlus := by
  have hlow (e : Fin 9) : (8 : ℝ) ≤ Geometry.lowerTime e := by
    fin_cases e <;> norm_num [Geometry.lowerTime]
  have ht (y : Base) : 8 ≤ time y ∧ time y ≤ EntropyConstants.tauPlus :=
    ⟨(hlow (edge y)).trans ((legWindows (edge y)).time_bounds (y.val 0).2).1,
      ((legWindows (edge y)).time_bounds (y.val 0).2).2.trans
        (EntropyConstants.upperTime_le_tauPlus (edge y))⟩
  induction n generalizing x with
  | zero => simp [flightTime]
  | succ n ih =>
    have hh := ih (baseMap x)
    have htx := ht x
    simp only [flightTime, Nat.cast_add, Nat.cast_one]
    constructor <;> nlinarith [hh.1, hh.2, htx.1, htx.2]

theorem stable_at_flightTime (F : CertifiedPhysicalReturnDirections.ReturnFrame) :
    ∃ C : ℝ, 0 < C ∧ ∀ x (r : ℝ) (n : ℕ),
      ‖flowDerivative (flightTime n x) (phase x) (r • F.stable x)‖ ≤
        C * (1 / 2 : ℝ) ^ n * ‖r • F.stable x‖ := by
  simpa only [transport_eq_flowDerivative] using F.stable_iterates

theorem unstable_at_flightTime (F : CertifiedPhysicalReturnDirections.ReturnFrame) :
    ∃ C : ℝ, 0 < C ∧ ∀ x (r : ℝ) (n : ℕ),
      (3 : ℝ) ^ n * ‖r • F.unstable x‖ ≤
        C * ‖flowDerivative (flightTime n x) (phase x) (r • F.unstable x)‖ := by
  simpa only [transport_eq_flowDerivative] using F.unstable_iterates

end
end PhysicalReturnCocycle
end ABCFlow

