/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TorusFlow
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.MeasureTheory.Constructions.Pi

/-! Physical, unnormalized torus volume from a half-open fundamental cube.
Only a local cover set contained in this cube is used for volume transfer. -/
set_option autoImplicit false
noncomputable section
open Set Filter MeasureTheory
open scoped Topology
namespace ABCFlow

def fundamentalCube (a : Space) : Set Space :=
  univ.pi (fun i => Ioc (a i) (a i+2*Real.pi))

theorem fundamentalCube_measurable (a : Space) : MeasurableSet (fundamentalCube a) :=
  MeasurableSet.univ_pi (fun _ => measurableSet_Ioc)

theorem fundamentalCube_mem_nhds (x : Space) :
    fundamentalCube (fun i => x i-Real.pi) ∈ 𝓝 x := by
  apply set_pi_mem_nhds finite_univ
  intro i hi
  apply Ioc_mem_nhds <;> linarith [Real.pi_pos]

theorem project_measurePreserving_cube (a : Space) :
    MeasurePreserving project (volume.restrict (fundamentalCube a)) (volume : Measure Torus) := by
  change MeasurePreserving (fun (x : Space) i => (x i : AddCircle (2*Real.pi)))
    ((Measure.pi (fun _ : Fin 3 => (volume : Measure ℝ))).restrict (fundamentalCube a))
    (Measure.pi (fun _ : Fin 3 => (volume : Measure (AddCircle (2*Real.pi)))))
  rw [fundamentalCube,Measure.restrict_pi_pi]
  exact measurePreserving_pi _ _ (fun i => AddCircle.measurePreserving_mk (2*Real.pi) (a i))

theorem positive_project_image {a : Space} {A : Set Space}
    (hA : MeasurableSet A) (hsub : A ⊆ fundamentalCube a) (hpos : 0 < volume A) :
    0 < (volume : Measure Torus) (project '' A) := by
  have hp := project_measurePreserving_cube a
  have hle := Measure.le_map_apply_image hp.aemeasurable A
  rw [hp.map_eq,Measure.restrict_apply hA,inter_eq_left.mpr hsub] at hle
  exact hpos.trans_le hle

end ABCFlow
