/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.GenericReturnSuspension

/-! Normalizing the actual roof for arbitrary base spaces. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.CompactReturnData
variable {B : Type*} [TopologicalSpace B] (D : CompactReturnData B)

def normalizedFraction (p : D.closedStrip) : ℝ := p.val.2 / D.roof p.val.1

theorem normalizedFraction_mem (p : D.closedStrip) : D.normalizedFraction p ∈ Icc 0 1 :=
  ⟨div_nonneg p.property.1 (D.roof_pos _).le,(div_le_one (D.roof_pos _)).mpr p.property.2⟩

theorem normalizedFraction_mul_roof (p : D.closedStrip) :
    D.normalizedFraction p * D.roof p.val.1=p.val.2 := div_mul_cancel₀ _ (D.roof_pos _).ne'

theorem normalizedFraction_continuous : Continuous D.normalizedFraction :=
  (continuous_snd.comp continuous_subtype_val).div
    (D.roof_continuous.comp (continuous_fst.comp continuous_subtype_val))
    (fun p => (D.roof_pos p.val.1).ne')

theorem normalizedFraction_eq_zero_iff (p : D.closedStrip) : D.normalizedFraction p=0 ↔ p.val.2=0 := by
  constructor
  · intro h
    rw [← D.normalizedFraction_mul_roof p,h,zero_mul]
  · intro h
    simp only [normalizedFraction,h,zero_div]

theorem normalizedFraction_eq_one_iff (p : D.closedStrip) :
    D.normalizedFraction p=1 ↔ p.val.2=D.roof p.val.1 := by
  constructor
  · intro h
    rw [← D.normalizedFraction_mul_roof p,h,one_mul]
  · intro h
    simp only [normalizedFraction,h,div_self (D.roof_pos _).ne']

def fractionPoint (p : D.closedStrip) : Icc (0 : ℝ) 1 :=
  ⟨D.normalizedFraction p,D.normalizedFraction_mem p⟩

theorem fractionPoint_continuous : Continuous D.fractionPoint :=
  D.normalizedFraction_continuous.subtype_mk _

end ABCFlow.CompactReturnData
