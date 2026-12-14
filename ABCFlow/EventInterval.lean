/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EventDerivative
import ABCFlow.VariationalODE
import ABCFlow.RationalInterval

/-!
# Exact interval correction from fixed-time to section-event derivatives

The vertical-speed denominator is proved positive over its full interval.
No event time or first-return property is assumed to exist by the checker;
these bounds apply to an independently established transverse event.
-/

set_option autoImplicit false

namespace ABCFlow.RationalInterval

def reciprocalPositive (I : RationalInterval) : RationalInterval := ⟨1 / I.hi, 1 / I.lo⟩

theorem reciprocalPositive_mem {I : RationalInterval} (hI : 0 < I.lo) {x : ℝ} (hx : x ∈ I) :
    1 / x ∈ I.reciprocalPositive := by
  have hlo : (0 : ℝ) < I.lo := by exact_mod_cast hI
  change ((1 / I.hi : ℚ) : ℝ) ≤ 1 / x ∧ 1 / x ≤ ((1 / I.lo : ℚ) : ℝ)
  push_cast
  exact ⟨one_div_le_one_div_of_le (hlo.trans_le hx.1) hx.2,
    one_div_le_one_div_of_le hlo hx.1⟩

def dividePositive (I J : RationalInterval) : RationalInterval := I.mul J.reciprocalPositive

theorem dividePositive_mem {I J : RationalInterval} (hJ : 0 < J.lo) {x y : ℝ}
    (hx : x ∈ I) (hy : y ∈ J) : x / y ∈ I.dividePositive J := by
  simpa only [div_eq_mul_inv, one_mul, dividePositive] using mul_mem hx (reciprocalPositive_mem hJ hy)

end ABCFlow.RationalInterval

namespace ABCFlow

theorem eventPointDerivative_apply_flowDerivative (t : ℝ) (x u : Space) :
    eventPointDerivative t x u = flowDerivative t x u -
      ((flowDerivative t x u 2) / field (coverFlow t x) 2) • field (coverFlow t x) := by
  have he : fderiv ℝ (fun y => coverFlow t y 2) x =
      (ContinuousLinearMap.proj 2).comp (flowDerivative t x) := by
    simpa only [Function.comp_apply] using!
      ((hasFDerivAt_apply 2 (coverFlow t x)).comp x
        (coverFlow_differentiable t x).hasFDerivAt).fderiv
  rw [eventPointDerivative_apply, he]
  rfl

namespace EventInterval

abbrev Box := Fin 3 → RationalInterval

def corrected (U F : Box) (i : Fin 3) : RationalInterval :=
  (U i).add (((U 2).dividePositive (F 2)).mul (F i)).neg

/-- Apply the linear functional before boxing. The row bounds can retain
cancellation between the transported coordinate components. -/
def correctedRow (Urow Uz Frow Fz : RationalInterval) : RationalInterval :=
  Urow.add ((Uz.dividePositive Fz).mul Frow).neg

theorem correctedRow_mem (L : Space →L[ℝ] ℝ)
    {Urow Uz Frow Fz : RationalInterval} (hFz : 0 < Fz.lo) (t : ℝ) (x u : Space)
    (hUrow : L (flowDerivative t x u) ∈ Urow)
    (hUz : flowDerivative t x u 2 ∈ Uz)
    (hFrow : L (field (coverFlow t x)) ∈ Frow)
    (hfieldz : field (coverFlow t x) 2 ∈ Fz) :
    L (eventPointDerivative t x u) ∈ correctedRow Urow Uz Frow Fz := by
  rw [eventPointDerivative_apply_flowDerivative, map_sub, map_smul]
  exact RationalInterval.add_mem hUrow (RationalInterval.neg_mem
    (RationalInterval.mul_mem (RationalInterval.dividePositive_mem hFz hUz hfieldz) hFrow))

/-- The correction includes the change of event time and applies to any
actual initial direction, including a section-chart derivative column. -/
theorem corrected_mem {U F : Box} (hF : 0 < (F 2).lo) (t : ℝ) (x u : Space)
    (hU : ∀ i, flowDerivative t x u i ∈ U i)
    (hfield : ∀ i, field (coverFlow t x) i ∈ F i) (i : Fin 3) :
    eventPointDerivative t x u i ∈ corrected U F i := by
  rw [eventPointDerivative_apply_flowDerivative]
  have hh := RationalInterval.add_mem (hU i) (RationalInterval.neg_mem
    (RationalInterval.mul_mem (RationalInterval.dividePositive_mem hF (hU 2) (hfield 2)) (hfield i)))
  simpa only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul, sub_eq_add_neg] using! hh

structure Certificate where
  direction : Box
  fieldBox : Box
  output : Box

def Certificate.Valid (c : Certificate) : Prop :=
  0 < (c.fieldBox 2).lo ∧ ∀ i : Fin 3, (corrected c.direction c.fieldBox i).Included (c.output i)

instance (c : Certificate) : Decidable c.Valid := by
  unfold Certificate.Valid
  infer_instance

def Certificate.check (c : Certificate) : Bool := decide c.Valid

theorem Certificate.sound (c : Certificate) (h : c.check = true) (t : ℝ) (x u : Space)
    (hU : ∀ i, flowDerivative t x u i ∈ c.direction i)
    (hF : ∀ i, field (coverFlow t x) i ∈ c.fieldBox i) (i : Fin 3) :
    eventPointDerivative t x u i ∈ c.output i := by
  have hv : c.Valid := of_decide_eq_true h
  exact RationalInterval.mem_of_included (hv.2 i) (corrected_mem hv.1 t x u hU hF i)

structure RowCertificate where
  directionRow : RationalInterval
  directionVertical : RationalInterval
  fieldRow : RationalInterval
  fieldVertical : RationalInterval
  output : RationalInterval

def RowCertificate.Valid (c : RowCertificate) : Prop :=
  0 < c.fieldVertical.lo ∧
    (correctedRow c.directionRow c.directionVertical c.fieldRow c.fieldVertical).Included c.output

instance (c : RowCertificate) : Decidable c.Valid := by
  unfold RowCertificate.Valid
  infer_instance

def RowCertificate.check (c : RowCertificate) : Bool := decide c.Valid

theorem RowCertificate.sound (c : RowCertificate) (hc : c.check = true)
    (L : Space →L[ℝ] ℝ) (t : ℝ) (x u : Space)
    (hUrow : L (flowDerivative t x u) ∈ c.directionRow)
    (hUz : flowDerivative t x u 2 ∈ c.directionVertical)
    (hFrow : L (field (coverFlow t x)) ∈ c.fieldRow)
    (hFz : field (coverFlow t x) 2 ∈ c.fieldVertical) :
    L (eventPointDerivative t x u) ∈ c.output := by
  have hv : c.Valid := of_decide_eq_true hc
  exact RationalInterval.mem_of_included hv.2
    (correctedRow_mem L hv.1 t x u hUrow hUz hFrow hFz)

end EventInterval
end ABCFlow
