/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoverBallistic
import ABCFlow.KAMCircleRoofData
import ABCFlow.TorusAngleCharts

/-! Transport to every actual physical lift over the original KAM tube,
retaining the literal roof mean and continuous real-time limits. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)
variable (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0)
variable (hL : range (L.physicalCircle ρ) ⊆ C.domain)
variable (hR : range (C.sectionCircle L) ⊆ R.domain)
variable (Q : RotationRoofData (C.circleReturnData L R hρ hL hR) ω)

theorem tube_cover_lift_representation (x : Space)
    (hx : project x ∈ (C.circleReturnData L R hρ hL hR).flowTube) :
    ∃ (q : ℝ × ℝ) (k : Fin 3 → ℤ), x=C.conjugacyInverseCover L R hρ hL hR Q q+deck k := by
  obtain ⟨q,hq⟩ := angleProjection_surjective (Q.tubeCoordinates ⟨project x,hx⟩)
  have he : project (C.conjugacyInverseCover L R hρ hL hR Q q)=project x := by
    rw [C.conjugacyInverseCover_project,hq,Homeomorph.symm_apply_apply]
  obtain ⟨k,hk⟩ := (project_eq_iff _ x).mp he
  exact ⟨q,k,hk⟩

variable (ha : ∀ u : ℝ, AnalyticAt ℝ (fun v : ℝ => Q.transfer (Circle.exp v)) u)
include ha

theorem tube_cover_displacement_bounded :
    ∃ B : ℝ, ∀ x : Space, project x ∈ (C.circleReturnData L R hρ hL hR).flowTube →
      ∀ t : ℝ, ‖coverFlow t x-x-(t/Q.mean) • deck (winding c)‖ ≤ B := by
  obtain ⟨B,hB⟩ := C.conjugacyCover_displacement_bounded L R hρ hL hR Q ha
  refine ⟨B,?_⟩
  intro x hx t
  obtain ⟨q,k,rfl⟩ := C.tube_cover_lift_representation L R hρ hL hR Q x hx
  have he : coverFlow t (C.conjugacyInverseCover L R hρ hL hR Q q+deck k)-
      (C.conjugacyInverseCover L R hρ hL hR Q q+deck k)-(t/Q.mean) • deck (winding c)=
      coverFlow t (C.conjugacyInverseCover L R hρ hL hR Q q)-
        C.conjugacyInverseCover L R hρ hL hR Q q-(t/Q.mean) • deck (winding c) := by
    rw [coverFlow_deck]
    abel
  rw [he]
  exact hB q t

theorem tube_cover_average (x : Space)
    (hx : project x ∈ (C.circleReturnData L R hρ hL hR).flowTube) (i : Fin 3) :
    Tendsto (fun t : ℝ => coverFlow t x i/t) atTop (𝓝 (deck (winding c) i/Q.mean)) := by
  obtain ⟨q,k,rfl⟩ := C.tube_cover_lift_representation L R hρ hL hR Q x hx
  have hc : Tendsto (fun t : ℝ => deck k i/t) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_id
  have h := (C.conjugacyInverseCover_average L R hρ hL hR Q ha q i).add hc
  simpa only [coverFlow_deck,Pi.add_apply,add_div,add_zero] using h

theorem tube_cover_displacement_average (x : Space)
    (hx : project x ∈ (C.circleReturnData L R hρ hL hR).flowTube) (i : Fin 3) :
    Tendsto (fun t : ℝ => (coverFlow t x i-x i)/t)
      atTop (𝓝 (deck (winding c) i/Q.mean)) := by
  have hc : Tendsto (fun t : ℝ => x i/t) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop tendsto_id
  simpa only [sub_div,sub_zero] using (C.tube_cover_average L R hρ hL hR Q ha x hx i).sub hc

omit ha in
theorem circle_tube_ballistic (hc : C.HasPositiveRoofCohomology L) :
    ∃ B : ℝ, ∀ x : Space, project x ∈ (C.circleReturnData L R hρ hL hR).flowTube →
      (∀ t : ℝ, ‖coverFlow t x-x-(t/C.circleRoofMean L) • deck (winding c)‖ ≤ B) ∧
      ∀ i : Fin 3,
        Tendsto (fun t : ℝ => coverFlow t x i/t) atTop (𝓝 (deck (winding c) i/C.circleRoofMean L)) ∧
        Tendsto (fun t : ℝ => (coverFlow t x i-x i)/t) atTop (𝓝 (deck (winding c) i/C.circleRoofMean L)) := by
  obtain ⟨Q,hm,ha⟩ := C.exists_circle_roof_data L R hρ hL hR hc
  obtain ⟨B,hB⟩ := C.tube_cover_displacement_bounded L R hρ hL hR Q ha
  refine ⟨B,?_⟩
  intro x hx
  refine ⟨?_,?_⟩
  · simpa only [hm] using hB x hx
  · intro i
    constructor
    · simpa only [hm] using C.tube_cover_average L R hρ hL hR Q ha x hx i
    · simpa only [hm] using C.tube_cover_displacement_average L R hρ hL hR Q ha x hx i

end ABCFlow.KAM.NormalFormChartNeighborhood

