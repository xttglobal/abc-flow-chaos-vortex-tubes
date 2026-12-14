/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSmallRoofCohomology
import ABCFlow.RotationRoofLevels

/-! Descend the actual analytic roof transfer to the original circle, retaining
its literal mean, phase, stored first-return data and all-real analytic trace. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)

theorem exists_circle_roof_data (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
    (hL : range (L.physicalCircle ρ) ⊆ C.domain)
    (hR : range (C.sectionCircle L) ⊆ R.domain)
    (hc : C.HasPositiveRoofCohomology L) :
    ∃ Q : RotationRoofData (C.circleReturnData L R hρ hL hR) ω,
      Q.mean=C.circleRoofMean L ∧
      ∀ u : ℝ, AnalyticAt ℝ (fun v : ℝ => Q.transfer (Circle.exp v)) u := by
  obtain ⟨hmean,g,ha,hp,he⟩ := hc
  let gC : Circle → ℝ := fun w => hp.lift (AddCircle.homeomorphCircle'.symm w)
  have htrace (u : ℝ) : gC (Circle.exp u)=g u := by
    dsimp [gC]
    rw [← AddCircle.homeomorphCircle'_apply_mk u,Homeomorph.symm_apply_apply]
    exact Function.Periodic.lift_coe hp u
  have hgc : Continuous gC := by
    have hreal : Continuous g := continuous_iff_continuousAt.mpr (fun u => (ha u).continuousAt)
    have hlift : Continuous (hp.lift : AddCircle (2*Real.pi) → ℝ) := by
      unfold Function.Periodic.lift
      exact hreal.quotient_liftOn' _
    exact hlift.comp AddCircle.homeomorphCircle'.symm.continuous
  let Q : RotationRoofData (C.circleReturnData L R hρ hL hR) ω := {
    mean := C.circleRoofMean L
    mean_pos := hmean
    transfer := gC
    transfer_continuous := hgc
    base_rotation := fun _ => rfl
    roof_eq := by
      intro w
      obtain ⟨u,rfl⟩ := Circle.exp_surjective w
      change N.time (C.sectionCircle L (Circle.exp u))=
        C.circleRoofMean L+gC (Circle.exp u*Circle.exp ω)-gC (Circle.exp u)
      rw [← Circle.exp_add,htrace,htrace]
      exact he u }
  refine ⟨Q,rfl,?_⟩
  intro u
  have hid : (fun v : ℝ => Q.transfer (Circle.exp v))=g := funext htrace
  rw [hid]
  exact ha u

end ABCFlow.KAM.NormalFormChartNeighborhood

