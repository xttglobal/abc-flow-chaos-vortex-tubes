/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Suspension.UnitSlabArithmetic
import Foundations.Entropy.Suspension.IntegerTower
import Foundations.Entropy.Metric.RotationSkewProduct

/-! Literal measurable coordinates between the unit-step integer tower and
 the real half-open roof strip. The real roof itself is not rounded. -/
noncomputable section
open MeasureTheory Set
namespace Foundations.Entropy.UnitSlab
open RealRoofSlab
variable {X : Type*} [MeasurableSpace X]

abbrev Circle := AddCircle (1 : ℝ)

def roof (τ : X → ℝ) (z : X × Circle) : ℕ :=
  returnCount 1 (τ z.1) (CircleGrid.phase 1 z.2)

theorem measurable_roof (τ : X → ℝ) (hτ : Measurable τ) : Measurable (roof τ) := by
  change Measurable (fun z : X × Circle => ⌈(τ z.1-CircleGrid.phase 1 z.2)/1⌉₊)
  exact (((hτ.comp measurable_fst).sub
    ((CircleGrid.measurable_phase 1).comp measurable_snd)).div_const 1).nat_ceil

theorem roof_pos (τ : X → ℝ) (hτ : ∀ x, 1 ≤ τ x) (z : X × Circle) :
    0 < roof τ z :=
  returnCount_pos 1 _ _ (by norm_num) (hτ z.1) (CircleGrid.phase_mem 1 z.2).2

theorem roof_bound (τ : X → ℝ) (C : ℝ) (hτ : ∀ x, τ x ≤ C) (z : X × Circle) :
    roof τ z ≤ ⌈C⌉₊ := by
  simpa only [roof,div_one] using returnCount_bound 1 (τ z.1) (CircleGrid.phase 1 z.2) C
    (by norm_num) (CircleGrid.phase_mem 1 z.2).1 (hτ z.1)

abbrev strip (τ : X → ℝ) : Set (X × ℝ) := {z | 0 ≤ z.2 ∧ z.2 < τ z.1}
abbrev Strip (τ : X → ℝ) := {z : X × ℝ // z ∈ strip τ}
abbrev Tower (τ : X → ℝ) := IntegerRoofTower.Space (roof τ)

def toStrip (τ : X → ℝ) (z : Tower τ) : Strip τ :=
  ⟨(z.val.1.1,CircleGrid.phase 1 z.val.1.2 + (z.val.2 : ℝ)),
    add_nonneg (CircleGrid.phase_mem 1 _).1 (Nat.cast_nonneg _),
    (unitLevel_lt_returnCount _ _ _).mp z.property⟩

def toTower (τ : X → ℝ) (z : Strip τ) : Tower τ :=
  ⟨((z.val.1,(z.val.2 : Circle)),⌊z.val.2⌋₊),
    (unitLevel_lt_returnCount _ _ _).mpr (by
      rw [unitPhase_add_floor _ z.property.1]
      exact z.property.2)⟩

theorem toTower_toStrip (τ : X → ℝ) (z : Tower τ) :
    toTower τ (toStrip τ z) = z := by
  apply Subtype.ext
  simp only [toTower,toStrip,coe_unitPhase_add_nat,floor_unitPhase_add_nat]

theorem toStrip_toTower (τ : X → ℝ) (z : Strip τ) :
    toStrip τ (toTower τ z) = z := by
  apply Subtype.ext
  exact Prod.ext rfl (unitPhase_add_floor _ z.property.1)

theorem measurable_toStrip (τ : X → ℝ) : Measurable (toStrip τ) := by
  apply Measurable.subtype_mk
  have hb : Measurable (fun z : Tower τ => z.val.1) := measurable_fst.comp measurable_subtype_coe
  have hj : Measurable (fun z : Tower τ => (z.val.2 : ℝ)) :=
    (measurable_of_countable (fun n : ℕ => (n : ℝ))).comp
      (measurable_snd.comp measurable_subtype_coe)
  exact (measurable_fst.comp hb).prodMk
    (((CircleGrid.measurable_phase 1).comp (measurable_snd.comp hb)).add hj)

theorem measurable_toTower (τ : X → ℝ) : Measurable (toTower τ) := by
  apply Measurable.subtype_mk
  have hx : Measurable (fun z : Strip τ => z.val.1) := measurable_fst.comp measurable_subtype_coe
  have hs : Measurable (fun z : Strip τ => z.val.2) := measurable_snd.comp measurable_subtype_coe
  exact (hx.prodMk (AddCircle.measurable_mk'.comp hs)).prodMk hs.nat_floor

/-- Exact measurable coordinates, with no regularity or positivity premise on the roof. -/
def coordinates (τ : X → ℝ) : Tower τ ≃ᵐ Strip τ where
  toFun := toStrip τ
  invFun := toTower τ
  left_inv := toTower_toStrip τ
  right_inv := toStrip_toTower τ
  measurable_toFun := measurable_toStrip τ
  measurable_invFun := measurable_toTower τ

@[simp] theorem coordinates_apply (τ : X → ℝ) (z : Tower τ) :
    coordinates τ z = toStrip τ z := rfl
@[simp] theorem coordinates_symm_apply (τ : X → ℝ) (z : Strip τ) :
    (coordinates τ).symm z = toTower τ z := rfl

end Foundations.Entropy.UnitSlab
