/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTrace
import ABCFlow.QuadraticTrace

/-! # Position tubes of a checked position-and-tangent trace -/

set_option autoImplicit false

namespace ABCFlow.QuadraticTangentTrace

def positions (cs : List (QuadraticTangentStepCertificate)) :
    List (QuadraticStepCertificate) := cs.map (fun c => c.position)

theorem positions_elapsed (cs : List (QuadraticTangentStepCertificate)) :
    QuadraticTrace.elapsed (positions cs) = elapsed cs := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    simpa only [positions, List.map_cons, QuadraticTrace.elapsed_cons, elapsed_cons] using
      congrArg (fun t => c.position.base.position.time + t) ih

theorem positions_checked (initial : QuadraticTangentState)
    (cs : List (QuadraticTangentStepCertificate)) (h : check initial cs = true) :
    QuadraticTrace.check initial.position (positions cs) = true := by
  induction cs generalizing initial with
  | nil => rfl
  | cons c cs ih =>
    simp only [check_cons, Bool.and_eq_true] at h
    have he : initial = c.input := of_decide_eq_true h.1
    simp only [positions, List.map_cons, QuadraticTrace.check_cons, Bool.and_eq_true]
    exact ⟨decide_eq_true (congrArg QuadraticTangentState.position he),
      QuadraticTangentStepCertificate.position_checked h.2.1, ih c.output h.2.2⟩

theorem exists_position_tube (initial : QuadraticTangentState)
    (cs : List (QuadraticTangentStepCertificate)) (h : check initial cs = true) (hne : cs ≠ [])
    {ξ : Fin 2 → ℝ} {x : Space} (hx : initial.position.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (elapsed cs : ℝ)) :
    ∃ c ∈ cs, ∀ i, coverFlow t x i ∈ c.position.tubeBox i := by
  obtain ⟨d, hd, hh⟩ := QuadraticTrace.exists_tube initial.position (positions cs)
    (positions_checked initial cs h) (by simpa [positions] using hne) hx
    (by simpa only [positions_elapsed] using ht)
  obtain ⟨c, hc, rfl⟩ := List.mem_map.mp hd
  exact ⟨c, hc, hh⟩

end ABCFlow.QuadraticTangentTrace
