/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ScalarTangentStep

/-! A scalar sidecar trace. Explicit rational rows and cumulative bounds
are checked in lockstep with the quadratic tangent trace; no rounding algorithm
is trusted as a mathematical premise. -/

set_option autoImplicit false
namespace ABCFlow.ScalarTangentTrace
open ScalarTangentStep QuadraticStepCertificate

structure Slice where
  row : RationalVector
  bounds : Fin 2 → RationalInterval

def finish (initial : Slice) : List Slice → Slice
  | [] => initial
  | p :: ps => finish p ps

def check (initial : Slice) : List QuadraticTangentStepCertificate → List Slice → Bool
  | [], [] => true
  | c :: cs, p :: ps =>
      decide (∀ j, ((initial.bounds j).add (defect c j p.row initial.row)).Included (p.bounds j)) &&
      check p cs ps
  | _, _ => false

theorem sound (S : QuadraticTangentState) (initial : Slice)
    (cs : List QuadraticTangentStepCertificate) (ps : List Slice)
    (hc : QuadraticTangentTrace.check S cs = true) (hp : check initial cs ps = true)
    {ξ : Fin 2 → ℝ} {x u : Space} {j : Fin 2}
    (hx : Carries S initial.row (initial.bounds j) ξ x j u) :
    Carries (QuadraticTangentTrace.finish S cs) (finish initial ps).row
      ((finish initial ps).bounds j) ξ (coverFlow (QuadraticTangentTrace.elapsed cs : ℝ) x) j
      (flowDerivative (QuadraticTangentTrace.elapsed cs : ℝ) x u) := by
  induction cs generalizing S initial ps x u with
  | nil =>
    cases ps with
    | nil => simpa [finish] using hx
    | cons p ps => simp [check] at hp
  | cons c cs ih =>
    cases ps with
    | nil => simp [check] at hp
    | cons p ps =>
      simp only [check, Bool.and_eq_true] at hp
      simp only [QuadraticTangentTrace.check_cons, Bool.and_eq_true] at hc
      have he : S = c.input := of_decide_eq_true hc.1
      rw [he] at hx
      have hb : ∀ j, ((initial.bounds j).add (defect c j p.row initial.row)).Included (p.bounds j) :=
        of_decide_eq_true hp.1
      have ht := carries_step c hc.2.1 (hb j) hx
      rw [QuadraticTangentTrace.finish_cons, QuadraticTangentTrace.elapsed_cons,
        Rat.cast_add, add_comm (c.position.base.position.time : ℝ), Flow.map_add,
        flowDerivative_add, ContinuousLinearMap.comp_apply]
      exact ih c.output p ps hc.2.2 hp.2 ht

structure Witness where
  initial : Slice
  steps : List Slice

def Witness.check (w : Witness) (S : QuadraticTangentState)
    (cs : List QuadraticTangentStepCertificate) : Bool :=
  decide (∀ j, (rowBox w.initial.row (S.tangentBox j)).Included (w.initial.bounds j)) &&
    ScalarTangentTrace.check w.initial cs w.steps

def Witness.finish (w : Witness) : Slice := ScalarTangentTrace.finish w.initial w.steps

theorem Witness.sound (w : Witness) (S : QuadraticTangentState)
    (cs : List QuadraticTangentStepCertificate) (hc : QuadraticTangentTrace.check S cs = true)
    (hw : w.check S cs = true)
    {ξ : Fin 2 → ℝ} {x u : Space} {j : Fin 2} (hx : S.Represents ξ x j u) :
    Carries (QuadraticTangentTrace.finish S cs) w.finish.row (w.finish.bounds j) ξ
      (coverFlow (QuadraticTangentTrace.elapsed cs : ℝ) x) j
      (flowDerivative (QuadraticTangentTrace.elapsed cs : ℝ) x u) := by
  simp only [Witness.check, Bool.and_eq_true] at hw
  have hi : ∀ j, (rowBox w.initial.row (S.tangentBox j)).Included (w.initial.bounds j) :=
    of_decide_eq_true hw.1
  obtain ⟨hpos, ζ, hζ, hu⟩ := hx
  apply ScalarTangentTrace.sound S w.initial cs w.steps hc hw.2
  exact ⟨hpos, ζ, hζ, hu, RationalInterval.mem_of_included (hi j) (rowBox_mem _ hζ)⟩

end ABCFlow.ScalarTangentTrace
