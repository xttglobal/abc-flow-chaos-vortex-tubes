/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EventWindow
import ABCFlow.QuadraticTrace
import ABCFlow.QuadraticTangentTrace

/-!
Checked quadratic traces supply event-window endpoint and time-tube
enclosures. A second finite condition excludes every periodic section plane
throughout a corridor. Shifted tangent tubes keep the original direction.
-/

set_option autoImplicit false

namespace ABCFlow

open Set

namespace QuadraticDoubleton

def rangeBox (D : QuadraticDoubleton) : JetChecker.Box := fun i =>
  ((RationalInterval.point (D.center i)).add (D.linearOffsetBox i)).add (D.nonlinearOffsetBox i)

theorem mem_rangeBox {D : QuadraticDoubleton} {ξ : Fin 2 → ℝ} {y : Space}
    (hy : D.MemAt ξ y) (i : Fin 3) : y i ∈ D.rangeBox i := by
  obtain ⟨hξ, η, hη, rfl⟩ := hy
  have h := RationalInterval.add_mem
    (RationalInterval.add_mem (RationalInterval.mem_point (D.center i)) (D.linearOffset_mem hξ i))
    (D.nonlinearOffset_mem hξ hη i)
  simpa only [rangeBox, point, Pi.add_apply, rationalVector, add_assoc] using! h

end QuadraticDoubleton

namespace QuadraticTrace

theorem shifted_exists_tube (initial : QuadraticDoubleton) (cs : List QuadraticStepCertificate)
    (h : check initial cs = true) (hne : cs ≠ []) {a t : ℝ} {ξ : Fin 2 → ℝ} {x : Space}
    (hx : initial.MemAt ξ (coverFlow a x)) (ht : t ∈ Icc a (a + (elapsed cs : ℝ))) :
    ∃ c ∈ cs, ∀ i, coverFlow t x i ∈ c.tubeBox i := by
  obtain ⟨c, hc, hh⟩ := exists_tube initial cs h hne hx
    (t := t - a) (by constructor <;> linarith [ht.1, ht.2])
  exact ⟨c, hc, by simpa only [← Flow.map_add, sub_add_cancel] using hh⟩

end QuadraticTrace

namespace EventWindowCertificate

def TraceValid (c : EventWindowCertificate) (initial : QuadraticDoubleton)
    (cs : List QuadraticStepCertificate) : Prop :=
  c.right = c.left + QuadraticTrace.elapsed cs ∧ cs.isEmpty = false ∧
    (∀ i : Fin 3, (initial.rangeBox i).Included (c.leftBox i)) ∧
    (∀ i : Fin 3, ((QuadraticTrace.finish initial cs).rangeBox i).Included (c.rightBox i)) ∧
    ∀ step ∈ cs, ∀ i : Fin 3, (step.tubeBox i).Included (c.tubeBox i)

instance (c : EventWindowCertificate) (initial : QuadraticDoubleton)
    (cs : List QuadraticStepCertificate) : Decidable (c.TraceValid initial cs) := by
  unfold TraceValid
  infer_instance

def traceCheck (c : EventWindowCertificate) (initial : QuadraticDoubleton)
    (cs : List QuadraticStepCertificate) : Bool :=
  QuadraticTrace.check initial cs && decide (c.TraceValid initial cs)

theorem traceEncloses (c : EventWindowCertificate) (initial : QuadraticDoubleton)
    (cs : List QuadraticStepCertificate) (h : c.traceCheck initial cs = true)
    (D : Set Space)
    (hD : ∀ x ∈ D, ∃ ξ, initial.MemAt ξ (coverFlow (c.left : ℝ) x)) : c.Encloses D := by
  have hh := h
  simp only [traceCheck, Bool.and_eq_true] at hh
  have hv : c.TraceValid initial cs := of_decide_eq_true hh.2
  have he : (c.right : ℝ) = (c.left : ℝ) + (QuadraticTrace.elapsed cs : ℝ) := by
    exact_mod_cast hv.1
  have hne : cs ≠ [] := by
    intro hn
    simpa only [hn, List.isEmpty_nil, Bool.true_eq_false] using hv.2.1
  constructor
  · intro x hx i
    obtain ⟨ξ, hξ⟩ := hD x hx
    exact RationalInterval.mem_of_included (hv.2.2.1 i) (QuadraticDoubleton.mem_rangeBox hξ i)
  · intro x hx i
    obtain ⟨ξ, hξ⟩ := hD x hx
    have hs := QuadraticTrace.sound initial cs hh.1 hξ
    have ht : (QuadraticTrace.elapsed cs : ℝ) + (c.left : ℝ) = (c.right : ℝ) := by linarith
    rw [← Flow.map_add, ht] at hs
    exact RationalInterval.mem_of_included (hv.2.2.2.1 i) (QuadraticDoubleton.mem_rangeBox hs i)
  · intro x hx t ht i
    obtain ⟨ξ, hξ⟩ := hD x hx
    obtain ⟨step, hm, hs⟩ := QuadraticTrace.shifted_exists_tube initial cs hh.1 hne hξ
      (t := t) (by simpa only [he] using ht)
    exact RationalInterval.mem_of_included (hv.2.2.2.2 step hm i) (hs i)

end EventWindowCertificate

namespace EventTrace

/-- A strict interval between adjacent periodic section levels. -/
def SlabValid (k : ℤ) (B : JetChecker.Box) : Prop :=
  (sectionLevelBox (k - 1)).hi < (B 2).lo ∧ (B 2).hi < (sectionLevelBox k).lo

instance (k : ℤ) (B : JetChecker.Box) : Decidable (SlabValid k B) :=
  inferInstanceAs (Decidable (_ ∧ _))

theorem not_on_section_of_slab {k : ℤ} {B : JetChecker.Box} (h : SlabValid k B)
    {y : Space} (hy : ∀ i, y i ∈ B i) :
    project y 2 ≠ (Real.pi : AddCircle (2 * Real.pi)) := by
  apply project_not_on_section_of_height (sectionLevel_project k)
  constructor
  · rw [sectionLevel_sub_period]
    have hn : ((sectionLevelBox (k - 1)).hi : ℝ) < (B 2).lo := by exact_mod_cast h.1
    exact (sectionLevel_mem (k - 1)).2.trans_lt (hn.trans_le (hy 2).1)
  · have hn : ((B 2).hi : ℝ) < (sectionLevelBox k).lo := by exact_mod_cast h.2
    exact (hy 2).2.trans_lt (hn.trans_le (sectionLevel_mem k).1)

/-- Every time in the corridor is covered by a checked step, including the
shared endpoints. The winding may be chosen separately for each tube. -/
theorem no_section_of_trace (initial : QuadraticDoubleton) (cs : List QuadraticStepCertificate)
    (h : QuadraticTrace.check initial cs = true) (hne : cs ≠ [])
    (winding : QuadraticStepCertificate → ℤ)
    (hslab : ∀ step ∈ cs, SlabValid (winding step) step.tubeBox)
    {a t : ℝ} {ξ : Fin 2 → ℝ} {x : Space} (hx : initial.MemAt ξ (coverFlow a x))
    (ht : t ∈ Icc a (a + (QuadraticTrace.elapsed cs : ℝ))) :
    torusFlow t (project x) 2 ≠ (Real.pi : AddCircle (2 * Real.pi)) := by
  obtain ⟨step, hm, hs⟩ := QuadraticTrace.shifted_exists_tube initial cs h hne hx ht
  simpa only [torusFlow_project] using not_on_section_of_slab (hslab step hm) hs

end EventTrace

namespace QuadraticTangentTrace

theorem shifted_exists_tube (initial : QuadraticTangentState)
    (cs : List QuadraticTangentStepCertificate) (h : check initial cs = true) (hne : cs ≠ [])
    {a t : ℝ} {ξ : Fin 2 → ℝ} {x u : Space} {j : Fin 2}
    (hx : initial.Represents ξ (coverFlow a x) j (flowDerivative a x u))
    (ht : t ∈ Icc a (a + (elapsed cs : ℝ))) :
    ∃ c ∈ cs, ∀ i, flowDerivative t x u i ∈ c.tubeBox j i := by
  obtain ⟨c, hc, hh⟩ := exists_tube initial cs h hne hx
    (t := t - a) (by constructor <;> linarith [ht.1, ht.2])
  have hd : flowDerivative (t - a) (coverFlow a x) (flowDerivative a x u) =
      flowDerivative t x u := by
    rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, sub_add_cancel]
  exact ⟨c, hc, by simpa only [hd] using hh⟩

end QuadraticTangentTrace
end ABCFlow
