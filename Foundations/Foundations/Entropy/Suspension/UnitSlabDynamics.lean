/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Suspension.UnitSlabCoordinates

/-! The exact unit-time formula in real half-open strip coordinates. -/
noncomputable section
open MeasureTheory Set
namespace Foundations.Entropy.UnitSlab
open RealRoofSlab
variable {X : Type*} [MeasurableSpace X]

/-- Rotation by minus the actual real roof at the old base point. -/
def baseMap (P : X ≃ᵐ X) (τ : X → ℝ) (hτ : Measurable τ) :
    X × Circle ≃ᵐ X × Circle :=
  RotationSkewProduct.equiv P (fun x => -(τ x : Circle))
    ((AddCircle.measurable_mk'.comp hτ).neg)

@[simp] theorem baseMap_apply (P : X ≃ᵐ X) (τ : X → ℝ) (hτ : Measurable τ)
    (z : X × Circle) : baseMap P τ hτ z = (P z.1,z.2-(τ z.1 : Circle)) := by
  simp only [baseMap,RotationSkewProduct.equiv_apply,sub_eq_add_neg,add_comm]

/-- The tower automorphism transported through the literal height coordinates. -/
def unitMap (P : X ≃ᵐ X) (τ : X → ℝ) (hτ : Measurable τ)
    (hpos : ∀ x, 1 ≤ τ x) : Strip τ ≃ᵐ Strip τ :=
  (coordinates τ).symm.trans ((IntegerRoofTower.equiv (baseMap P τ hτ)
    (roof τ) (measurable_roof τ hτ) (roof_pos τ hpos)).trans (coordinates τ))

/-- In literal height coordinates, one unit of time has at most one crossing. -/
theorem coordinates_step_val (P : X ≃ᵐ X) (τ : X → ℝ) (hτ : Measurable τ)
    (hpos : ∀ x, 1 ≤ τ x) (z : Tower τ) :
    (toStrip τ (IntegerRoofTower.step (baseMap P τ hτ) (roof τ) (roof_pos τ hpos) z)).val =
      if (toStrip τ z).val.2+1 < τ (toStrip τ z).val.1 then
        ((toStrip τ z).val.1,(toStrip τ z).val.2+1)
      else (P (toStrip τ z).val.1,(toStrip τ z).val.2+1-τ (toStrip τ z).val.1) := by
  have he : z.val.2+1 < roof τ z.val.1 ↔
      (toStrip τ z).val.2+1 < τ (toStrip τ z).val.1 := by
    simpa only [roof,toStrip,Nat.cast_add,Nat.cast_one,add_assoc] using
      unitLevel_lt_returnCount (τ z.val.1.1) z.val.1.2 (z.val.2+1)
  by_cases h : z.val.2+1 < roof τ z.val.1
  · rw [if_pos (he.mp h),IntegerRoofTower.step,dif_pos h]
    simp only [toStrip,Nat.cast_add,Nat.cast_one,add_assoc]
  · have ht : roof τ z.val.1 = z.val.2+1 := by
      have hz : z.val.2 < roof τ z.val.1 := z.property
      omega
    rw [IntegerRoofTower.step,dif_neg h,if_neg (fun hh => h (he.mpr hh))]
    simp only [IntegerRoofTower.base,toStrip,baseMap_apply,Nat.cast_zero,add_zero]
    rw [unitPhase_return _ (hpos _) _,returnPhase]
    change (P z.val.1.1, CircleGrid.phase 1 z.val.1.2+1*(roof τ z.val.1 : ℝ)-τ z.val.1.1) = _
    rw [ht]
    simp only [Nat.cast_add,Nat.cast_one,one_mul,toStrip,add_assoc]

/-- The strict branch assigns an exact roof hit to height zero over the next base. -/
theorem unitMap_apply_val (P : X ≃ᵐ X) (τ : X → ℝ) (hτ : Measurable τ)
    (hpos : ∀ x, 1 ≤ τ x) (z : Strip τ) :
    (unitMap P τ hτ hpos z).val =
      if z.val.2+1 < τ z.val.1 then (z.val.1,z.val.2+1)
      else (P z.val.1,z.val.2+1-τ z.val.1) := by
  change (toStrip τ (IntegerRoofTower.step (baseMap P τ hτ) (roof τ)
    (roof_pos τ hpos) (toTower τ z))).val = _
  rw [coordinates_step_val P τ hτ hpos,toStrip_toTower]

end Foundations.Entropy.UnitSlab
