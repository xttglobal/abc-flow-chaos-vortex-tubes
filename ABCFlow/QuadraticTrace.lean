/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticStep

/-! # Checked quadratic traces with exact physical times and complete tubes -/

set_option autoImplicit false

namespace ABCFlow.QuadraticTrace

def finish (initial : QuadraticDoubleton) : List QuadraticStepCertificate → QuadraticDoubleton
  | [] => initial
  | c :: cs => finish c.output cs

def elapsed : List QuadraticStepCertificate → ℚ
  | [] => 0
  | c :: cs => c.base.position.time + elapsed cs

def check (initial : QuadraticDoubleton) : List QuadraticStepCertificate → Bool
  | [] => true
  | c :: cs => decide (initial = c.input) && (c.check && check c.output cs)

@[simp] theorem finish_nil (initial : QuadraticDoubleton) : finish initial [] = initial := rfl
@[simp] theorem finish_cons (initial : QuadraticDoubleton) (c : QuadraticStepCertificate) (cs) :
    finish initial (c :: cs) = finish c.output cs := rfl
@[simp] theorem elapsed_nil : elapsed [] = 0 := rfl
@[simp] theorem elapsed_cons (c : QuadraticStepCertificate) (cs) :
    elapsed (c :: cs) = c.base.position.time + elapsed cs := rfl
@[simp] theorem check_nil (initial : QuadraticDoubleton) : check initial [] = true := rfl
@[simp] theorem check_cons (initial : QuadraticDoubleton) (c : QuadraticStepCertificate) (cs) :
    check initial (c :: cs) = (decide (initial = c.input) && (c.check && check c.output cs)) := rfl

theorem check_cons_of_parts (initial : QuadraticDoubleton) (c : QuadraticStepCertificate) (cs)
    (he : initial = c.input) (hc : c.check = true) (ht : check c.output cs = true) :
    check initial (c :: cs) = true := by
  rw [check_cons, Bool.and_eq_true, Bool.and_eq_true]
  exact ⟨decide_eq_true he, hc, ht⟩

theorem sound (initial : QuadraticDoubleton) (cs : List QuadraticStepCertificate)
    (h : check initial cs = true) {ξ : Fin 2 → ℝ} {x : Space} (hx : initial.MemAt ξ x) :
    (finish initial cs).MemAt ξ (coverFlow (elapsed cs : ℝ) x) := by
  induction cs generalizing initial x with
  | nil => simpa using hx
  | cons c cs ih =>
    simp only [check_cons, Bool.and_eq_true] at h
    have he : initial = c.input := of_decide_eq_true h.1
    rw [he] at hx
    have hc := c.sound h.2.1 hx
    rw [finish_cons, elapsed_cons, Rat.cast_add, add_comm (c.base.position.time : ℝ), Flow.map_add]
    exact ih c.output h.2.2 hc

theorem elapsed_nonneg (initial : QuadraticDoubleton) (cs : List QuadraticStepCertificate)
    (h : check initial cs = true) : 0 ≤ elapsed cs := by
  induction cs generalizing initial with
  | nil => exact le_rfl
  | cons c cs ih =>
    simp only [check_cons, Bool.and_eq_true] at h
    exact add_nonneg (QuadraticStepCertificate.time_nonneg h.2.1) (ih c.output h.2.2)

theorem check_take (initial : QuadraticDoubleton) (cs : List QuadraticStepCertificate)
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

theorem prefix_sound (initial : QuadraticDoubleton) (cs : List QuadraticStepCertificate)
    (h : check initial cs = true) {ξ : Fin 2 → ℝ} {x : Space} (hx : initial.MemAt ξ x) (n : ℕ) :
    (finish initial (cs.take n)).MemAt ξ (coverFlow (elapsed (cs.take n) : ℝ) x) :=
  sound initial (cs.take n) (check_take initial cs h n) hx

theorem check_append (initial : QuadraticDoubleton) (as bs : List QuadraticStepCertificate) :
    check initial (as ++ bs) = (check initial as && check (finish initial as) bs) := by
  induction as generalizing initial with
  | nil => simp
  | cons c cs ih => simp only [List.cons_append, check_cons, finish_cons, ih, Bool.and_assoc]

theorem elapsed_append (as bs : List QuadraticStepCertificate) : elapsed (as ++ bs) = elapsed as + elapsed bs := by
  induction as with
  | nil => simp
  | cons c cs ih => simp [ih, add_assoc]

theorem tube_sound (initial : QuadraticDoubleton) (as bs : List QuadraticStepCertificate)
    (c : QuadraticStepCertificate) (h : check initial (as ++ c :: bs) = true)
    {ξ : Fin 2 → ℝ} {x : Space} (hx : initial.MemAt ξ x) {t : ℝ}
    (ht : t ∈ Set.Icc (elapsed as : ℝ) ((elapsed as : ℝ) + c.base.position.time)) :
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

theorem exists_step_of_time (initial : QuadraticDoubleton) (cs : List QuadraticStepCertificate)
    (h : check initial cs = true) (hne : cs ≠ []) {t : ℝ}
    (ht : t ∈ Set.Icc 0 (elapsed cs : ℝ)) :
    ∃ as c bs, cs = as ++ c :: bs ∧
      t ∈ Set.Icc (elapsed as : ℝ) ((elapsed as : ℝ) + c.base.position.time) := by
  induction cs generalizing initial t with
  | nil => exact (hne rfl).elim
  | cons c cs ih =>
    by_cases hfirst : t ≤ (c.base.position.time : ℝ)
    · refine ⟨[], c, cs, rfl, ?_⟩
      simpa using And.intro ht.1 hfirst
    · have hafter : (c.base.position.time : ℝ) < t := lt_of_not_ge hfirst
      have ht' : t ≤ (c.base.position.time : ℝ) + (elapsed cs : ℝ) := by
        simpa only [elapsed_cons, Rat.cast_add] using ht.2
      have hn : cs ≠ [] := by
        intro he
        simp only [he, elapsed_nil, Rat.cast_zero, add_zero] at ht'
        exact (not_le_of_gt hafter) ht'
      simp only [check_cons, Bool.and_eq_true] at h
      obtain ⟨as, d, bs, he, hd⟩ := ih c.output h.2.2 hn
        (t := t - (c.base.position.time : ℝ)) (by constructor <;> linarith)
      refine ⟨c :: as, d, bs, congrArg (List.cons c) he, ?_⟩
      simp only [elapsed_cons, Rat.cast_add]
      constructor <;> linarith [hd.1, hd.2]

/-- Complete physical-time coverage, including shared step endpoints. -/
theorem exists_tube (initial : QuadraticDoubleton) (cs : List QuadraticStepCertificate)
    (h : check initial cs = true) (hne : cs ≠ []) {ξ : Fin 2 → ℝ} {x : Space}
    (hx : initial.MemAt ξ x) {t : ℝ} (ht : t ∈ Set.Icc 0 (elapsed cs : ℝ)) :
    ∃ c ∈ cs, ∀ i, coverFlow t x i ∈ c.tubeBox i := by
  obtain ⟨as, c, bs, he, ht'⟩ := exists_step_of_time initial cs h hne ht
  refine ⟨c, ?_, tube_sound initial as bs c (by rwa [← he]) hx ht'⟩
  rw [he]
  simp

end ABCFlow.QuadraticTrace
