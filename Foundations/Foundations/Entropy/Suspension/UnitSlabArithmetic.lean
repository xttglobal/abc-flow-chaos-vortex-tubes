/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.CircleGrid
import Foundations.Entropy.Suspension.RealRoofSlabArithmetic

/-! Exact arithmetic of unit-step slab/tower coordinates; no real roof is rounded. -/
noncomputable section
open Set
namespace Foundations.Entropy.RealRoofSlab

@[simp] theorem unitCircle_nat (n : ℕ) : ((n : ℝ) : AddCircle (1 : ℝ)) = 0 := by
  have he : (n : ℝ) = n • (1 : ℝ) := by simp
  rw [he,AddCircle.coe_nsmul,AddCircle.coe_period,nsmul_zero]

theorem unitPhase_coe_mem (s : ℝ) (hs : s ∈ Ico 0 1) :
    CircleGrid.phase 1 (s : AddCircle (1 : ℝ)) = s := by
  unfold CircleGrid.phase
  rw [AddCircle.equivIco_coe_eq (by simpa only [zero_add] using hs)]

theorem unitPhase_coe (s : ℝ) (hs : 0 ≤ s) :
    CircleGrid.phase 1 (s : AddCircle (1 : ℝ)) = s - ⌊s⌋₊ := by
  have hmem : s-(⌊s⌋₊ : ℝ) ∈ Ico 0 1 :=
    ⟨sub_nonneg.mpr (Nat.floor_le hs),by linarith [Nat.lt_floor_add_one s]⟩
  have hcoe : ((s-(⌊s⌋₊ : ℝ) : ℝ) : AddCircle (1 : ℝ)) = (s : AddCircle (1 : ℝ)) := by
    rw [AddCircle.coe_sub,unitCircle_nat,sub_zero]
  rw [← hcoe]
  exact unitPhase_coe_mem _ hmem

theorem unitPhase_add_floor (s : ℝ) (hs : 0 ≤ s) :
    CircleGrid.phase 1 (s : AddCircle (1 : ℝ)) + (⌊s⌋₊ : ℝ) = s := by
  rw [unitPhase_coe s hs]
  ring

theorem floor_unitPhase_add_nat (u : AddCircle (1 : ℝ)) (j : ℕ) :
    ⌊CircleGrid.phase 1 u + (j : ℝ)⌋₊ = j := by
  have hu := CircleGrid.phase_mem 1 u
  apply (Nat.floor_eq_iff (add_nonneg hu.1 (Nat.cast_nonneg j))).mpr
  constructor <;> linarith [hu.1,hu.2]

@[simp] theorem coe_unitPhase_add_nat (u : AddCircle (1 : ℝ)) (j : ℕ) :
    ((CircleGrid.phase 1 u+(j : ℝ) : ℝ) : AddCircle (1 : ℝ)) = u := by
  rw [AddCircle.coe_add,CircleGrid.coe_phase,unitCircle_nat,add_zero]

/-- The exact returned phase is the circle rotation by the actual real roof. -/
theorem unitPhase_return (t : ℝ) (ht : 1 ≤ t) (u : AddCircle (1 : ℝ)) :
    CircleGrid.phase 1 (u-(t : AddCircle (1 : ℝ))) = returnPhase 1 t (CircleGrid.phase 1 u) := by
  have hmem := returnPhase_mem 1 t (CircleGrid.phase 1 u) (by norm_num) ht (CircleGrid.phase_mem 1 u)
  have hcoe : ((returnPhase 1 t (CircleGrid.phase 1 u) : ℝ) : AddCircle (1 : ℝ)) =
      u-(t : AddCircle (1 : ℝ)) := by
    simp only [returnPhase,one_mul,AddCircle.coe_sub,AddCircle.coe_add,CircleGrid.coe_phase,
      unitCircle_nat,add_zero]
  rw [← hcoe]
  exact unitPhase_coe_mem _ hmem

/-- Valid tower levels correspond exactly to heights strictly below the real roof. -/
theorem unitLevel_lt_returnCount (t : ℝ) (u : AddCircle (1 : ℝ)) (j : ℕ) :
    j < returnCount 1 t (CircleGrid.phase 1 u) ↔ CircleGrid.phase 1 u+(j : ℝ) < t := by
  rw [returnCount,Nat.lt_ceil,div_one]
  constructor <;> intro h <;> linarith

end Foundations.Entropy.RealRoofSlab
