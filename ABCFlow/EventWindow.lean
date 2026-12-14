/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FirstReturnWindow
import ABCFlow.FieldInterval
import ABCFlow.EventInterval

/-!
A rational certificate constructs an actual crossing window from proved
endpoint and complete time-tube enclosures. It certifies the field over the
whole tube, the target periodic level and the lower neighbouring level.
No event time, local branch, or first-return conclusion is an input verdict.
-/

set_option autoImplicit false

namespace ABCFlow

open Set Filter
open scoped Topology

def sectionLevelBox (k : ℤ) : RationalInterval :=
  (RationalInterval.point (2 * (k : ℚ) + 1)).mul TrigInterval.piBounds

theorem sectionLevel_mem (k : ℤ) : sectionLevel k ∈ sectionLevelBox k := by
  have h := RationalInterval.mul_mem
    (RationalInterval.mem_point (2 * (k : ℚ) + 1)) TrigInterval.pi_mem
  convert! h using 1
  push_cast
  unfold sectionLevel
  ring

structure EventWindowCertificate where
  left : ℚ
  right : ℚ
  winding : ℤ
  leftBox : FieldInterval.Box
  rightBox : FieldInterval.Box
  tubeBox : FieldInterval.Box
  trigOrder : ℕ
  reductionWinding : Fin 3 → ℤ
  reflect : Fin 3 → Bool
  fieldBox : FieldInterval.Box

namespace EventWindowCertificate

def Valid (c : EventWindowCertificate) : Prop :=
  0 < c.left ∧ c.left ≤ c.right ∧ 0 < (c.fieldBox 2).lo ∧
    (∀ i : Fin 3,
      (FieldInterval.enclosure c.trigOrder c.tubeBox c.reductionWinding c.reflect i).Included
        (c.fieldBox i)) ∧
    (c.leftBox 2).hi ≤ (sectionLevelBox c.winding).lo ∧
    (sectionLevelBox c.winding).hi ≤ (c.rightBox 2).lo ∧
    (sectionLevelBox (c.winding - 1)).hi < (c.tubeBox 2).lo

instance (c : EventWindowCertificate) : Decidable c.Valid := by
  unfold Valid
  infer_instance

def check (c : EventWindowCertificate) : Bool := decide c.Valid

theorem valid_of_check {c : EventWindowCertificate} (hc : c.check = true) : c.Valid :=
  of_decide_eq_true hc

/-- These are actual-flow enclosures to be supplied by checked trace soundness,
including every intermediate time of the window. -/
structure Encloses (c : EventWindowCertificate) (D : Set Space) : Prop where
  left : ∀ x ∈ D, ∀ i, coverFlow (c.left : ℝ) x i ∈ c.leftBox i
  right : ∀ x ∈ D, ∀ i, coverFlow (c.right : ℝ) x i ∈ c.rightBox i
  tube : ∀ x ∈ D, ∀ t ∈ Icc (c.left : ℝ) (c.right : ℝ),
    ∀ i, coverFlow t x i ∈ c.tubeBox i

theorem field_mem (c : EventWindowCertificate) (hc : c.check = true)
    {y : Space} (hy : ∀ i, y i ∈ c.tubeBox i) (i : Fin 3) : field y i ∈ c.fieldBox i :=
  RationalInterval.mem_of_included ((valid_of_check hc).2.2.2.1 i)
    (FieldInterval.enclosure_mem c.trigOrder c.tubeBox c.reductionWinding c.reflect hy i)

noncomputable def window (c : EventWindowCertificate) (hc : c.check = true)
    (D : Set Space) (hD : c.Encloses D) : CrossingWindow where
  domain := D
  level := sectionLevel c.winding
  left := c.left
  right := c.right
  speed := (c.fieldBox 2).lo
  ordered := by exact_mod_cast (valid_of_check hc).2.1
  speed_pos := by exact_mod_cast (valid_of_check hc).2.2.1
  left_below x hx := by
    have hn : ((c.leftBox 2).hi : ℝ) ≤ (sectionLevelBox c.winding).lo := by
      exact_mod_cast (valid_of_check hc).2.2.2.2.1
    exact (hD.left x hx 2).2.trans (hn.trans (sectionLevel_mem c.winding).1)
  right_above x hx := by
    have hn : ((sectionLevelBox c.winding).hi : ℝ) ≤ (c.rightBox 2).lo := by
      exact_mod_cast (valid_of_check hc).2.2.2.2.2.1
    exact (sectionLevel_mem c.winding).2.trans (hn.trans (hD.right x hx 2).1)
  speed_le x hx t ht := (c.field_mem hc (hD.tube x hx t ht) 2).1

theorem lower_height (c : EventWindowCertificate) (hc : c.check = true)
    {D : Set Space} (hD : c.Encloses D) {x : Space} (hx : x ∈ D) {t : ℝ}
    (ht : t ∈ Icc (c.left : ℝ) (c.right : ℝ)) :
    sectionLevel c.winding - 2 * Real.pi < coverFlow t x 2 := by
  have hn : ((sectionLevelBox (c.winding - 1)).hi : ℝ) < (c.tubeBox 2).lo := by
    exact_mod_cast (valid_of_check hc).2.2.2.2.2.2
  rw [sectionLevel_sub_period]
  exact (sectionLevel_mem (c.winding - 1)).2.trans_lt (hn.trans_le (hD.tube x hx t ht 2).1)

theorem hitPoint_mem (c : EventWindowCertificate) (hc : c.check = true)
    (D : Set Space) (hD : c.Encloses D) (x : D) (i : Fin 3) :
    (c.window hc D hD).hitPoint x i ∈ c.tubeBox i :=
  hD.tube x x.property _ ((c.window hc D hD).hitTime_mem x) i

theorem isFirstReturn (c : EventWindowCertificate) (hc : c.check = true)
    (D : Set Space) (hD : c.Encloses D) (x : D) {N : Set Torus}
    (hN : ∀ y ∈ N, y 2 = (Real.pi : AddCircle (2 * Real.pi)))
    (hearly : ∀ t ∈ Ioo 0 (c.left : ℝ), torusFlow t (project x) ∉ N)
    (hreturn : project ((c.window hc D hD).hitPoint x) ∈ N) :
    IsFirstReturn N (project x) ((c.window hc D hD).hitTime x) := by
  apply (c.window hc D hD).isFirstReturn x
    (by change (0 : ℝ) < (c.left : ℝ); exact_mod_cast (valid_of_check hc).1)
    (sectionLevel_project c.winding) hN hearly
    (fun t ht => c.lower_height hc hD x.property ht) hreturn

theorem isFirstSectionReturn (c : EventWindowCertificate) (hc : c.check = true)
    (D : Set Space) (hD : c.Encloses D) (x : D)
    (hearly : ∀ t ∈ Ioo 0 (c.left : ℝ),
      torusFlow t (project x) 2 ≠ (Real.pi : AddCircle (2 * Real.pi))) :
    IsFirstReturn sectionPlane (project x) ((c.window hc D hD).hitTime x) := by
  apply (c.window hc D hD).isFirstSectionReturn x
    (by change (0 : ℝ) < (c.left : ℝ); exact_mod_cast (valid_of_check hc).1)
    (sectionLevel_project c.winding) hearly (fun t ht => c.lower_height hc hD x.property ht)

/-- The existing event derivative correction now applies to the root whose
existence, uniqueness and local differentiability have been established. -/
theorem eventDerivative_mem (c : EventWindowCertificate) (hc : c.check = true)
    (D : Set Space) (hD : c.Encloses D) (x : D) (u : Space) (U : FieldInterval.Box)
    (hU : ∀ t ∈ Icc (c.left : ℝ) (c.right : ℝ), ∀ i, flowDerivative t x u i ∈ U i)
    (i : Fin 3) :
    eventPointDerivative ((c.window hc D hD).hitTime x) x u i ∈
      EventInterval.corrected U c.fieldBox i := by
  apply EventInterval.corrected_mem (valid_of_check hc).2.2.1
  · exact hU _ ((c.window hc D hD).hitTime_mem x)
  · exact c.field_mem hc (c.hitPoint_mem hc D hD x)

end EventWindowCertificate
end ABCFlow
