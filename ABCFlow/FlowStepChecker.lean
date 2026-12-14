/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.JetChecker
import ABCFlow.TrigInterval

/-!
# Complete rational position-step certificates

Acceptance checks the trigonometric inputs, all coefficient recurrences,
the global analytic remainder, and inclusion in the requested output box.
The conclusion quantifies over every real point of the input box.
This is a position checker; affine and variational transport remain separate.
-/

namespace ABCFlow

structure FlowStepCertificate where
  order : ℕ
  trigOrder : ℕ
  initialBox : JetChecker.Box
  outputBox : JetChecker.Box
  tubeBox : JetChecker.Box
  time : ℚ
  winding : Fin 3 → ℤ
  reflect : Fin 3 → Bool
  sinTable : JetChecker.Table
  cosTable : JetChecker.Table

namespace FlowStepCertificate

def InputValid (c : FlowStepCertificate) : Prop := ∀ i : Fin 3,
  (TrigInterval.reducedSin c.trigOrder (c.initialBox i) (c.winding i) (c.reflect i)).Included
      (c.sinTable 0 i) ∧
  (TrigInterval.reducedCos c.trigOrder (c.initialBox i) (c.winding i) (c.reflect i)).Included
      (c.cosTable 0 i)

def OutputValid (c : FlowStepCertificate) : Prop := ∀ i : Fin 3,
  (JetChecker.step (c.order + 1) c.initialBox c.sinTable c.cosTable
    (RationalInterval.point c.time) i).Included (c.outputBox i)

def TubeValid (c : FlowStepCertificate) : Prop := ∀ i : Fin 3,
  (JetChecker.step (c.order + 1) c.initialBox c.sinTable c.cosTable
    ⟨0, c.time⟩ i).Included (c.tubeBox i)

instance (c : FlowStepCertificate) : Decidable c.InputValid := by unfold InputValid; infer_instance
instance (c : FlowStepCertificate) : Decidable c.OutputValid := by unfold OutputValid; infer_instance
instance (c : FlowStepCertificate) : Decidable c.TubeValid := by unfold TubeValid; infer_instance

def check (c : FlowStepCertificate) : Bool :=
  decide (0 ≤ c.time) && (JetChecker.check c.order c.sinTable c.cosTable &&
    (decide c.InputValid && (decide c.OutputValid && decide c.TubeValid)))

theorem time_nonneg (c : FlowStepCertificate) (h : c.check = true) : 0 ≤ c.time := by
  simp only [check, Bool.and_eq_true] at h
  exact of_decide_eq_true h.1

theorem input_enclosures (c : FlowStepCertificate) (h : c.check = true) (x : Space)
    (hx : ∀ i, x i ∈ c.initialBox i) :
    (∀ i, Real.sin (x i) ∈ c.sinTable 0 i) ∧ (∀ i, Real.cos (x i) ∈ c.cosTable 0 i) := by
  simp only [check, Bool.and_eq_true] at h
  have hinput : c.InputValid := of_decide_eq_true h.2.2.1
  exact ⟨fun i => RationalInterval.mem_of_included (hinput i).1
      (TrigInterval.reducedSin_mem c.trigOrder (hx i) (c.winding i) (c.reflect i)),
    fun i => RationalInterval.mem_of_included (hinput i).2
      (TrigInterval.reducedCos_mem c.trigOrder (hx i) (c.winding i) (c.reflect i))⟩

/-- Every accepted certificate encloses the real time-`c.time` ABC map
on the full real input box. No external verdict is a premise. -/
theorem sound (c : FlowStepCertificate) (h : c.check = true) (x : Space)
    (hx : ∀ i, x i ∈ c.initialBox i) :
    ∀ i, coverFlow (c.time : ℝ) x i ∈ c.outputBox i := by
  obtain ⟨hs, hc⟩ := c.input_enclosures h x hx
  simp only [check, Bool.and_eq_true] at h
  have houtput : c.OutputValid := of_decide_eq_true h.2.2.2.1
  have htime : (0 : ℝ) ≤ c.time := by exact_mod_cast (of_decide_eq_true h.1 : (0 : ℚ) ≤ c.time)
  intro i
  exact RationalInterval.mem_of_included (houtput i)
    (JetChecker.step_mem h.2.1 x hx hs hc (n := c.order + 1) (by omega)
      (RationalInterval.mem_point c.time) htime i)

theorem tube_sound (c : FlowStepCertificate) (h : c.check = true) (x : Space)
    (hx : ∀ i, x i ∈ c.initialBox i) {t : ℝ} (ht : t ∈ Set.Icc 0 (c.time : ℝ)) :
    ∀ i, coverFlow t x i ∈ c.tubeBox i := by
  obtain ⟨hs, hc⟩ := c.input_enclosures h x hx
  simp only [check, Bool.and_eq_true] at h
  have htube : c.TubeValid := of_decide_eq_true h.2.2.2.2
  intro i
  exact RationalInterval.mem_of_included (htube i)
    (JetChecker.step_mem h.2.1 x hx hs hc (n := c.order + 1) (by omega)
      (show t ∈ (⟨0, c.time⟩ : RationalInterval) from ⟨by simpa using ht.1, ht.2⟩)
      ht.1 i)

end FlowStepCertificate
end ABCFlow
