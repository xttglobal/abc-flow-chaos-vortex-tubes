/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FlowStepChecker

/-!
# Composition of checked flow steps in exact physical time

Every link checks that the previous output box is contained in the next
input box. Endpoints and the whole tube of each step refer to the same
actual trajectory, with exact rational cumulative times and no time gaps.
-/

namespace ABCFlow.FlowTrace

abbrev Box := JetChecker.Box

def finish (initial : Box) : List FlowStepCertificate → Box
  | [] => initial
  | c :: cs => finish c.outputBox cs

def elapsed : List FlowStepCertificate → ℚ
  | [] => 0
  | c :: cs => c.time + elapsed cs

def check (initial : Box) : List FlowStepCertificate → Bool
  | [] => true
  | c :: cs => decide (∀ i : Fin 3, (initial i).Included (c.initialBox i)) &&
      (c.check && check c.outputBox cs)

@[simp] theorem finish_nil (initial : Box) : finish initial [] = initial := rfl
@[simp] theorem finish_cons (initial : Box) (c : FlowStepCertificate) (cs) :
    finish initial (c :: cs) = finish c.outputBox cs := rfl
@[simp] theorem elapsed_nil : elapsed [] = 0 := rfl
@[simp] theorem elapsed_cons (c : FlowStepCertificate) (cs) :
    elapsed (c :: cs) = c.time + elapsed cs := rfl
@[simp] theorem check_nil (initial : Box) : check initial [] = true := rfl
@[simp] theorem check_cons (initial : Box) (c : FlowStepCertificate) (cs) :
    check initial (c :: cs) = (decide (∀ i : Fin 3, (initial i).Included (c.initialBox i)) &&
      (c.check && check c.outputBox cs)) := rfl

theorem sound (initial : Box) (cs : List FlowStepCertificate) (h : check initial cs = true)
    (x : Space) (hx : ∀ i, x i ∈ initial i) :
    ∀ i, coverFlow (elapsed cs : ℝ) x i ∈ finish initial cs i := by
  induction cs generalizing initial x with
  | nil => simpa using hx
  | cons c cs ih =>
    simp only [check_cons, Bool.and_eq_true] at h
    have hb : ∀ i, (initial i).Included (c.initialBox i) := of_decide_eq_true h.1
    have hc := c.sound h.2.1 x (fun i => RationalInterval.mem_of_included (hb i) (hx i))
    rw [finish_cons, elapsed_cons, Rat.cast_add, add_comm (c.time : ℝ), Flow.map_add]
    exact ih c.outputBox h.2.2 _ hc

theorem elapsed_nonneg (initial : Box) (cs : List FlowStepCertificate) (h : check initial cs = true) :
    0 ≤ elapsed cs := by
  induction cs generalizing initial with
  | nil => exact le_rfl
  | cons c cs ih =>
    simp only [check_cons, Bool.and_eq_true] at h
    exact add_nonneg (c.time_nonneg h.2.1) (ih c.outputBox h.2.2)

theorem check_take (initial : Box) (cs : List FlowStepCertificate) (h : check initial cs = true)
    (n : ℕ) : check initial (cs.take n) = true := by
  induction cs generalizing initial n with
  | nil => simp
  | cons c cs ih =>
    cases n with
    | zero => simp
    | succ n =>
      simp only [check_cons, Bool.and_eq_true] at h
      simp only [List.take_succ_cons, check_cons, Bool.and_eq_true]
      exact ⟨h.1, h.2.1, ih c.outputBox h.2.2 n⟩

theorem prefix_sound (initial : Box) (cs : List FlowStepCertificate) (h : check initial cs = true)
    (x : Space) (hx : ∀ i, x i ∈ initial i) (n : ℕ) :
    ∀ i, coverFlow (elapsed (cs.take n) : ℝ) x i ∈ finish initial (cs.take n) i :=
  sound initial (cs.take n) (check_take initial cs h n) x hx

theorem check_append (initial : Box) (as bs : List FlowStepCertificate) :
    check initial (as ++ bs) = (check initial as && check (finish initial as) bs) := by
  induction as generalizing initial with
  | nil => simp
  | cons c cs ih => simp only [List.cons_append, check_cons, finish_cons, ih, Bool.and_assoc]

/-- The complete tube of any step of an accepted trace encloses the same
trajectory as the trace endpoints. Times are global elapsed times. -/
theorem tube_sound (initial : Box) (as bs : List FlowStepCertificate) (c : FlowStepCertificate)
    (h : check initial (as ++ c :: bs) = true) (x : Space) (hx : ∀ i, x i ∈ initial i)
    {t : ℝ} (ht : t ∈ Set.Icc (elapsed as : ℝ) ((elapsed as : ℝ) + c.time)) :
    ∀ i, coverFlow t x i ∈ c.tubeBox i := by
  rw [check_append, Bool.and_eq_true] at h
  have hp := sound initial as h.1 x hx
  have hc := h.2
  simp only [check_cons, Bool.and_eq_true] at hc
  have hb : ∀ i, (finish initial as i).Included (c.initialBox i) := of_decide_eq_true hc.1
  have hh := c.tube_sound hc.2.1 (coverFlow (elapsed as : ℝ) x)
    (fun i => RationalInterval.mem_of_included (hb i) (hp i))
    (t := t - (elapsed as : ℝ)) (by constructor <;> linarith [ht.1, ht.2])
  simpa only [← Flow.map_add, sub_add_cancel] using hh

end ABCFlow.FlowTrace
