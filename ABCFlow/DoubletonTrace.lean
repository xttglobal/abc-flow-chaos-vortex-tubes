/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.DoubletonStep

/-!
# Composition of checked moving-frame steps in physical time

Exact equality of consecutive finite rational states is checked. The
soundness conclusion preserves the original parameter vector throughout
the trace, and every step tube encloses the same actual trajectory.
-/

set_option autoImplicit false

namespace ABCFlow.DoubletonTrace

def finish {m : ℕ} (initial : Doubleton m) : List (DoubletonStepCertificate m) → Doubleton m
  | [] => initial
  | c :: cs => finish c.output cs

def elapsed {m : ℕ} : List (DoubletonStepCertificate m) → ℚ
  | [] => 0
  | c :: cs => c.position.time + elapsed cs

def check {m : ℕ} (initial : Doubleton m) : List (DoubletonStepCertificate m) → Bool
  | [] => true
  | c :: cs => decide (initial = c.input) && (c.check && check c.output cs)

@[simp] theorem finish_nil {m : ℕ} (initial : Doubleton m) : finish initial [] = initial := rfl
@[simp] theorem finish_cons {m : ℕ} (initial : Doubleton m) (c : DoubletonStepCertificate m) (cs) :
    finish initial (c :: cs) = finish c.output cs := rfl
@[simp] theorem elapsed_nil {m : ℕ} : elapsed (m := m) [] = 0 := rfl
@[simp] theorem elapsed_cons {m : ℕ} (c : DoubletonStepCertificate m) (cs) :
    elapsed (c :: cs) = c.position.time + elapsed cs := rfl
@[simp] theorem check_nil {m : ℕ} (initial : Doubleton m) : check initial [] = true := rfl
@[simp] theorem check_cons {m : ℕ} (initial : Doubleton m) (c : DoubletonStepCertificate m) (cs) :
    check initial (c :: cs) = (decide (initial = c.input) && (c.check && check c.output cs)) := rfl

theorem sound {m : ℕ} (initial : Doubleton m) (cs : List (DoubletonStepCertificate m))
    (h : check initial cs = true) {ξ : Fin m → ℝ} {x : Space} (hx : initial.MemAt ξ x) :
    (finish initial cs).MemAt ξ (coverFlow (elapsed cs : ℝ) x) := by
  induction cs generalizing initial x with
  | nil => simpa using hx
  | cons c cs ih =>
    simp only [check_cons, Bool.and_eq_true] at h
    have he : initial = c.input := of_decide_eq_true h.1
    rw [he] at hx
    have hc := c.sound h.2.1 hx
    rw [finish_cons, elapsed_cons, Rat.cast_add, add_comm (c.position.time : ℝ), Flow.map_add]
    exact ih c.output h.2.2 hc

theorem elapsed_nonneg {m : ℕ} (initial : Doubleton m) (cs : List (DoubletonStepCertificate m))
    (h : check initial cs = true) : 0 ≤ elapsed cs := by
  induction cs generalizing initial with
  | nil => exact le_rfl
  | cons c cs ih =>
    simp only [check_cons, Bool.and_eq_true] at h
    exact add_nonneg (DoubletonStepCertificate.time_nonneg h.2.1) (ih c.output h.2.2)

theorem check_take {m : ℕ} (initial : Doubleton m) (cs : List (DoubletonStepCertificate m))
    (h : check initial cs = true) (n : ℕ) : check initial (cs.take n) = true := by
  induction cs generalizing initial n with
  | nil => simp
  | cons c cs ih =>
    cases n with
    | zero => simp
    | succ n =>
      simp only [check_cons, Bool.and_eq_true] at h
      simp only [List.take_succ_cons, check_cons, Bool.and_eq_true]
      exact ⟨h.1, h.2.1, ih c.output h.2.2 n⟩

theorem prefix_sound {m : ℕ} (initial : Doubleton m) (cs : List (DoubletonStepCertificate m))
    (h : check initial cs = true) {ξ : Fin m → ℝ} {x : Space} (hx : initial.MemAt ξ x) (n : ℕ) :
    (finish initial (cs.take n)).MemAt ξ (coverFlow (elapsed (cs.take n) : ℝ) x) :=
  sound initial (cs.take n) (check_take initial cs h n) hx

theorem check_append {m : ℕ} (initial : Doubleton m) (as bs : List (DoubletonStepCertificate m)) :
    check initial (as ++ bs) = (check initial as && check (finish initial as) bs) := by
  induction as generalizing initial with
  | nil => simp
  | cons c cs ih => simp only [List.cons_append, check_cons, finish_cons, ih, Bool.and_assoc]

theorem elapsed_append {m : ℕ} (as bs : List (DoubletonStepCertificate m)) :
    elapsed (as ++ bs) = elapsed as + elapsed bs := by
  induction as with
  | nil => simp
  | cons c cs ih => simp [ih, add_assoc]

/-- The tube of any constituent step is stated at cumulative physical
times and contains the same actual trajectory as the trace endpoint. -/
theorem tube_sound {m : ℕ} (initial : Doubleton m) (as bs : List (DoubletonStepCertificate m))
    (c : DoubletonStepCertificate m) (h : check initial (as ++ c :: bs) = true)
    {ξ : Fin m → ℝ} {x : Space} (hx : initial.MemAt ξ x) {t : ℝ}
    (ht : t ∈ Set.Icc (elapsed as : ℝ) ((elapsed as : ℝ) + c.position.time)) :
    ∀ i, coverFlow t x i ∈ c.tubeBox i := by
  rw [check_append, Bool.and_eq_true] at h
  have hp := sound initial as h.1 hx
  have hc := h.2
  simp only [check_cons, Bool.and_eq_true] at hc
  have he : finish initial as = c.input := of_decide_eq_true hc.1
  rw [he] at hp
  have hh := c.tube_sound hc.2.1 hp (t := t - (elapsed as : ℝ))
    (by constructor <;> linarith [ht.1, ht.2])
  simpa only [← Flow.map_add, sub_add_cancel] using hh

end ABCFlow.DoubletonTrace
