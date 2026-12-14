/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentStep
import ABCFlow.QuadraticTrace

/-!
# Linked enclosures of positions and actual initial-direction derivatives

Every step checks equality of both the position representation and the
tangent remainder boxes. The chain rule identifies the transported
vectors with derivatives of the actual flow from the original point.
-/

set_option autoImplicit false

namespace ABCFlow

structure QuadraticTangentState where
  position : QuadraticDoubleton
  tangentBox : Fin 2 → JetChecker.Box
  deriving DecidableEq

def QuadraticTangentState.Represents (S : QuadraticTangentState)
    (ξ : Fin 2 → ℝ) (x : Space) (j : Fin 2) (u : Space) : Prop :=
  S.position.MemAt ξ x ∧ S.position.TangentMem S.tangentBox ξ j u

def QuadraticTangentStepCertificate.input (c : QuadraticTangentStepCertificate) :
    QuadraticTangentState := ⟨c.position.input, c.inputBox⟩

def QuadraticTangentStepCertificate.output (c : QuadraticTangentStepCertificate) :
    QuadraticTangentState := ⟨c.position.output, c.outputBox⟩

namespace QuadraticTangentTrace

def finish (initial : QuadraticTangentState) :
    List (QuadraticTangentStepCertificate) → QuadraticTangentState
  | [] => initial
  | c :: cs => finish c.output cs

def elapsed : List (QuadraticTangentStepCertificate) → ℚ
  | [] => 0
  | c :: cs => c.position.base.position.time + elapsed cs

def check (initial : QuadraticTangentState) : List (QuadraticTangentStepCertificate) → Bool
  | [] => true
  | c :: cs => decide (initial = c.input) && (c.check && check c.output cs)

@[simp] theorem finish_nil (initial : QuadraticTangentState) : finish initial [] = initial := rfl
@[simp] theorem finish_cons (initial : QuadraticTangentState)
    (c : QuadraticTangentStepCertificate) (cs) : finish initial (c :: cs) = finish c.output cs := rfl
@[simp] theorem elapsed_nil : elapsed [] = 0 := rfl
@[simp] theorem elapsed_cons (c : QuadraticTangentStepCertificate) (cs) :
    elapsed (c :: cs) = c.position.base.position.time + elapsed cs := rfl
@[simp] theorem check_nil (initial : QuadraticTangentState) : check initial [] = true := rfl
@[simp] theorem check_cons (initial : QuadraticTangentState)
    (c : QuadraticTangentStepCertificate) (cs) :
    check initial (c :: cs) = (decide (initial = c.input) && (c.check && check c.output cs)) := rfl

theorem check_cons_of_parts (initial : QuadraticTangentState)
    (c : QuadraticTangentStepCertificate) (cs : List (QuadraticTangentStepCertificate))
    (he : initial = c.input) (hc : c.check = true) (ht : check c.output cs = true) :
    check initial (c :: cs) = true := by
  rw [check_cons, Bool.and_eq_true, Bool.and_eq_true]
  exact ⟨decide_eq_true he, hc, ht⟩

theorem sound (initial : QuadraticTangentState)
    (cs : List (QuadraticTangentStepCertificate)) (h : check initial cs = true)
    {ξ : Fin 2 → ℝ} {x u : Space} {j : Fin 2} (hx : initial.Represents ξ x j u) :
    (finish initial cs).Represents ξ (coverFlow (elapsed cs : ℝ) x) j
      (flowDerivative (elapsed cs : ℝ) x u) := by
  induction cs generalizing initial x u with
  | nil => simpa using hx
  | cons c cs ih =>
    simp only [check_cons, Bool.and_eq_true] at h
    have he : initial = c.input := of_decide_eq_true h.1
    rw [he] at hx
    have hc : c.output.Represents ξ (coverFlow (c.position.base.position.time : ℝ) x) j
        (flowDerivative (c.position.base.position.time : ℝ) x u) :=
      ⟨c.position.sound (QuadraticTangentStepCertificate.position_checked h.2.1) hx.1,
        c.sound h.2.1 hx.1 hx.2⟩
    rw [finish_cons, elapsed_cons, Rat.cast_add, add_comm (c.position.base.position.time : ℝ),
      Flow.map_add, flowDerivative_add, ContinuousLinearMap.comp_apply]
    exact ih c.output h.2.2 hc

theorem check_take (initial : QuadraticTangentState)
    (cs : List (QuadraticTangentStepCertificate)) (h : check initial cs = true) (n : ℕ) :
    check initial (cs.take n) = true := by
  induction cs generalizing initial n with
  | nil => simp
  | cons c cs ih =>
    cases n with
    | zero => simp
    | succ n =>
      simp only [check_cons, Bool.and_eq_true] at h
      simp only [List.take_succ_cons, check_cons, Bool.and_eq_true]
      exact ⟨h.1, h.2.1, ih c.output h.2.2 n⟩

theorem prefix_sound (initial : QuadraticTangentState)
    (cs : List (QuadraticTangentStepCertificate)) (h : check initial cs = true)
    {ξ : Fin 2 → ℝ} {x u : Space} {j : Fin 2} (hx : initial.Represents ξ x j u) (n : ℕ) :
    (finish initial (cs.take n)).Represents ξ (coverFlow (elapsed (cs.take n) : ℝ) x) j
      (flowDerivative (elapsed (cs.take n) : ℝ) x u) :=
  sound initial (cs.take n) (check_take initial cs h n) hx

theorem check_append (initial : QuadraticTangentState)
    (as bs : List (QuadraticTangentStepCertificate)) :
    check initial (as ++ bs) = (check initial as && check (finish initial as) bs) := by
  induction as generalizing initial with
  | nil => simp
  | cons c cs ih => simp only [List.cons_append, check_cons, finish_cons, ih, Bool.and_assoc]

theorem elapsed_append (as bs : List (QuadraticTangentStepCertificate)) :
    elapsed (as ++ bs) = elapsed as + elapsed bs := by
  induction as with
  | nil => simp
  | cons c cs ih => simp [ih, add_assoc]

/-- The derivative tube is measured from the original initial point and
direction, even when the certified step starts at a later physical time. -/
theorem tube_sound (initial : QuadraticTangentState)
    (as bs : List (QuadraticTangentStepCertificate)) (c : QuadraticTangentStepCertificate)
    (h : check initial (as ++ c :: bs) = true)
    {ξ : Fin 2 → ℝ} {x u : Space} {j : Fin 2} (hx : initial.Represents ξ x j u) {t : ℝ}
    (ht : t ∈ Set.Icc (elapsed as : ℝ) ((elapsed as : ℝ) + c.position.base.position.time)) :
    ∀ i, flowDerivative t x u i ∈ c.tubeBox j i := by
  rw [check_append, Bool.and_eq_true] at h
  have hp := sound initial as h.1 hx
  have hc := h.2
  simp only [check_cons, Bool.and_eq_true] at hc
  have he : finish initial as = c.input := of_decide_eq_true hc.1
  rw [he] at hp
  have hh := c.tube_sound hc.2.1 hp.1 hp.2 (t := t - (elapsed as : ℝ))
    (by constructor <;> linarith [ht.1, ht.2])
  have hd : flowDerivative (t - (elapsed as : ℝ)) (coverFlow (elapsed as : ℝ) x)
      (flowDerivative (elapsed as : ℝ) x u) = flowDerivative t x u := by
    rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, sub_add_cancel]
  simpa only [hd] using hh

theorem exists_step_of_time (initial : QuadraticTangentState)
    (cs : List (QuadraticTangentStepCertificate)) (h : check initial cs = true) (hne : cs ≠ [])
    {t : ℝ} (ht : t ∈ Set.Icc 0 (elapsed cs : ℝ)) :
    ∃ as c bs, cs = as ++ c :: bs ∧
      t ∈ Set.Icc (elapsed as : ℝ) ((elapsed as : ℝ) + c.position.base.position.time) := by
  induction cs generalizing initial t with
  | nil => exact (hne rfl).elim
  | cons c cs ih =>
    by_cases hfirst : t ≤ (c.position.base.position.time : ℝ)
    · refine ⟨[], c, cs, rfl, ?_⟩
      simpa using And.intro ht.1 hfirst
    · have hafter : (c.position.base.position.time : ℝ) < t := lt_of_not_ge hfirst
      have ht' : t ≤ (c.position.base.position.time : ℝ) + (elapsed cs : ℝ) := by
        simpa only [elapsed_cons, Rat.cast_add] using ht.2
      have hn : cs ≠ [] := by
        intro he
        simp only [he, elapsed_nil, Rat.cast_zero, add_zero] at ht'
        exact (not_le_of_gt hafter) ht'
      simp only [check_cons, Bool.and_eq_true] at h
      obtain ⟨as, d, bs, he, hd⟩ := ih c.output h.2.2 hn
        (t := t - (c.position.base.position.time : ℝ)) (by constructor <;> linarith)
      refine ⟨c :: as, d, bs, congrArg (List.cons c) he, ?_⟩
      simp only [elapsed_cons, Rat.cast_add]
      constructor <;> linarith [hd.1, hd.2]

/-- The initial-direction derivative is enclosed at every physical time
in a nonempty checked trace, with no gaps between the step tubes. -/
theorem exists_tube (initial : QuadraticTangentState)
    (cs : List (QuadraticTangentStepCertificate)) (h : check initial cs = true) (hne : cs ≠ [])
    {ξ : Fin 2 → ℝ} {x u : Space} {j : Fin 2} (hx : initial.Represents ξ x j u)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (elapsed cs : ℝ)) :
    ∃ c ∈ cs, ∀ i, flowDerivative t x u i ∈ c.tubeBox j i := by
  obtain ⟨as, c, bs, he, ht'⟩ := exists_step_of_time initial cs h hne ht
  refine ⟨c, ?_, tube_sound initial as bs c (by rwa [← he]) hx ht'⟩
  rw [he]
  simp

end QuadraticTangentTrace
end ABCFlow
