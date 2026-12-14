/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoverFlow
import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Topology.Instances.AddCircle.Real

/-!
# The ABC flow on the three-torus

The torus has period `2π` in each coordinate. The quotient flow is obtained
from deck equivariance of the ODE solution, with no change of physical time.
-/

namespace ABCFlow

abbrev Torus := Fin 3 → AddCircle (2 * Real.pi)

instance period_pos : Fact (0 < 2 * Real.pi) := ⟨by positivity⟩

/-- Projection from the Euclidean cover to the three-torus. -/
noncomputable def project (x : Space) : Torus := fun i => (x i : AddCircle (2 * Real.pi))

theorem project_openQuotient : IsOpenQuotientMap project :=
  IsOpenQuotientMap.piMap (fun _ : Fin 3 => QuotientAddGroup.isOpenQuotientMap_mk)

theorem project_continuous : Continuous project := project_openQuotient.continuous

theorem project_surjective : Function.Surjective project := project_openQuotient.surjective

theorem project_deck (x : Space) (k : Fin 3 → ℤ) : project (x + deck k) = project x := by
  ext i
  change ((x i + (k i : ℝ) * (2 * Real.pi) : ℝ) : AddCircle (2 * Real.pi)) = _
  rw [AddCircle.coe_add]
  have h : (((k i : ℝ) * (2 * Real.pi) : ℝ) : AddCircle (2 * Real.pi)) = 0 := by
    apply (AddCircle.coe_eq_zero_iff _).mpr
    exact ⟨k i, by simp [zsmul_eq_mul]⟩
  rw [h, add_zero]
  rfl

theorem project_eq_iff (x y : Space) :
    project x = project y ↔ ∃ k : Fin 3 → ℤ, y = x + deck k := by
  constructor
  · intro h
    have hex (i : Fin 3) : ∃ n : ℤ, n • (2 * Real.pi) = y i - x i := by
      apply (AddCircle.coe_eq_zero_iff _).mp
      rw [AddCircle.coe_sub]
      exact sub_eq_zero.mpr (congrFun h i).symm
    choose k hk using hex
    refine ⟨k, ?_⟩
    ext i
    have hi := hk i
    simp only [zsmul_eq_mul] at hi
    change y i = x i + (k i : ℝ) * (2 * Real.pi)
    linarith
  · rintro ⟨k, rfl⟩
    exact (project_deck x k).symm

theorem project_coverFlow_congr {x y : Space} (h : project x = project y) (t : ℝ) :
    project (coverFlow t x) = project (coverFlow t y) := by
  obtain ⟨k, rfl⟩ := (project_eq_iff x y).mp h
  rw [coverFlow_deck, project_deck]

noncomputable def representative : Torus → Space := Function.surjInv project_surjective

@[simp] theorem project_representative (x : Torus) : project (representative x) = x :=
  Function.surjInv_eq project_surjective x

noncomputable def torusTrajectory (t : ℝ) (x : Torus) : Torus :=
  project (coverFlow t (representative x))

@[simp] theorem torusTrajectory_project (t : ℝ) (x : Space) :
    torusTrajectory t (project x) = project (coverFlow t x) :=
  project_coverFlow_congr (project_representative (project x)) t

theorem torusTrajectory_continuous :
    Continuous (Function.uncurry torusTrajectory) := by
  apply (IsOpenQuotientMap.id.prodMap project_openQuotient).continuous_comp_iff.mp
  have hc := project_continuous.comp coverFlow.cont'
  simpa [Function.comp_def, Function.uncurry_def, Prod.map] using! hc

/-- The complete continuous ABC flow at `A = B = C = 1` on `(ℝ / 2πℤ)³`. -/
noncomputable def torusFlow : Flow ℝ Torus where
  toFun := torusTrajectory
  cont' := torusTrajectory_continuous
  map_add' s t x := by
    obtain ⟨y, rfl⟩ := project_surjective x
    simp only [torusTrajectory_project, Flow.map_add]
  map_zero' x := by
    obtain ⟨y, rfl⟩ := project_surjective x
    simp only [torusTrajectory_project, Flow.map_zero, id_eq]

@[simp] theorem torusFlow_project (t : ℝ) (x : Space) :
    torusFlow t (project x) = project (coverFlow t x) := torusTrajectory_project t x

end ABCFlow
