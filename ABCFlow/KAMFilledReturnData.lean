/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.DiscRotationIsotopy
import ABCFlow.KAMFilledFamilies

/-! Physical first-return suspension of the whole same section filling.
The base is the standard disc with its original-phase monodromy. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm DiscGeometry
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)

def filledDiscSection (_C : NormalFormChartNeighborhood N z H I K)
    (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V) (hρ : 0<ρ) (x : Disc) : Plane :=
  N.normalFormSectionChart z H (L.phaseDiscHomeomorph hρ x)

theorem filled_disc_section_mem (hρ : 0<ρ) (x : Disc) :
    C.filledDiscSection L hρ x ∈ C.sectionFilledDisc L :=
  ⟨L.phaseDiscHomeomorph hρ x,(L.phaseDiscHomeomorph hρ x).property,rfl⟩

theorem filled_disc_section_range (hρ : 0<ρ) :
    range (C.filledDiscSection L hρ)=C.sectionFilledDisc L := by
  apply Subset.antisymm
  · rintro _ ⟨x,rfl⟩
    exact C.filled_disc_section_mem L hρ x
  · rintro u ⟨w,hw,rfl⟩
    obtain ⟨x,hx⟩ := (L.phaseDiscHomeomorph hρ).surjective ⟨w,hw⟩
    exact ⟨x,congrArg (fun v : L.physicalClosedDisc ρ => N.normalFormSectionChart z H v) hx⟩

theorem filled_disc_section_continuous (hρ : 0<ρ) (hdom : L.physicalClosedDisc ρ ⊆ C.domain) :
    Continuous (C.filledDiscSection L hρ) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  exact ((C.section_analytic _ (hdom (L.phaseDiscHomeomorph hρ x).property)).continuousAt.comp
    continuous_subtype_val.continuousAt).comp (L.phaseDiscHomeomorph hρ).continuous.continuousAt

theorem filled_disc_roof_continuous (hρ : 0<ρ) (hdom : L.physicalClosedDisc ρ ⊆ C.domain) :
    Continuous (fun x => N.time (C.filledDiscSection L hρ x)) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  exact ((C.section_return_event (hdom (L.phaseDiscHomeomorph hρ x).property)).1.continuousAt.comp
    continuous_subtype_val.continuousAt).comp (L.phaseDiscHomeomorph hρ).continuous.continuousAt

variable (R : LocalDiscReturnNeighborhood N) (hρ : 0<ρ)
variable (e : OpenPartialHomeomorph ℂ ℂ) (he : (e : ℂ → ℂ)=K) (hzero : K 0=0)
variable (hs : L.physicalClosedDisc ρ ⊆ e.source) (hdom : L.physicalClosedDisc ρ ⊆ C.domain)
variable (hR : C.sectionFilledDisc L ⊆ R.domain)

def filledReturnData : CompactReturnData Disc where
  sectionSet := physicalSection c '' Metric.closedBall m R.radius
  point := fun x => physicalSection c (C.filledDiscSection L hρ x)
  point_continuous := (physicalSection_continuous c).comp (C.filled_disc_section_continuous L hρ hdom)
  point_injective := by
    intro x y hxy
    apply (L.phaseDiscHomeomorph hρ).injective
    apply Subtype.ext
    apply C.section_injOn (hdom (L.phaseDiscHomeomorph hρ x).property)
      (hdom (L.phaseDiscHomeomorph hρ y).property)
    exact R.section_injective
      (Metric.ball_subset_closedBall (R.domain_ball (hR (C.filled_disc_section_mem L hρ x))))
      (Metric.ball_subset_closedBall (R.domain_ball (hR (C.filled_disc_section_mem L hρ y)))) hxy
  point_mem := fun x => ⟨C.filledDiscSection L hρ x,
    Metric.ball_subset_closedBall (R.domain_ball (hR (C.filled_disc_section_mem L hρ x))),rfl⟩
  baseMap := L.phaseDiscReturnHomeomorph hρ e he hzero hs
  roof := fun x => N.time (C.filledDiscSection L hρ x)
  roof_continuous := C.filled_disc_roof_continuous L hρ hdom
  firstReturn := fun x => R.first_return _ (hR (C.filled_disc_section_mem L hρ x))
  endpoint := by
    intro x
    rw [R.endpoint _ (hR (C.filled_disc_section_mem L hρ x))]
    apply congrArg (physicalSection c)
    change N.returnMap (N.normalFormSectionChart z H (L.phaseDiscHomeomorph hρ x))=
      N.normalFormSectionChart z H (L.phaseDiscHomeomorph hρ (L.phaseDiscReturnHomeomorph hρ e he hzero hs x))
    rw [C.conjugacy _ (hdom (L.phaseDiscHomeomorph hρ x).property),L.phase_disc_return_conjugacy]

theorem filled_return_point_boundary (w : Circle) :
    (C.filledReturnData L R hρ e he hzero hs hdom hR).point (boundary w)=
      physicalSection c (C.sectionCircle L w) := by
  change physicalSection c (N.normalFormSectionChart z H (L.phaseDiscHomeomorph hρ (boundary w)))=_
  rw [show ((L.phaseDiscHomeomorph hρ (boundary w)) : ℂ)=L.physicalCircle ρ w from
    L.phase_disc_homeomorph_boundary hρ w]
  rfl

theorem filled_return_roof_boundary (w : Circle) :
    (C.filledReturnData L R hρ e he hzero hs hdom hR).roof (boundary w)=
      N.time (C.sectionCircle L w) := by
  change N.time (N.normalFormSectionChart z H (L.phaseDiscHomeomorph hρ (boundary w)))=_
  rw [show ((L.phaseDiscHomeomorph hρ (boundary w)) : ℂ)=L.physicalCircle ρ w from
    L.phase_disc_homeomorph_boundary hρ w]
  rfl

theorem filled_return_point_center :
    (C.filledReturnData L R hρ e he hzero hs hdom hR).point center=physicalSection c m := by
  change physicalSection c (N.normalFormSectionChart z H (L.phaseDiscHomeomorph hρ center))=_
  rw [show ((L.phaseDiscHomeomorph hρ center) : ℂ)=0 from L.phase_disc_homeomorph_zero hρ,C.section_zero]

def filledReturnIsotopy : RotatingIsotopy
    (C.filledReturnData L R hρ e he hzero hs hdom hR).baseMap ω :=
  L.discReturnIsotopy hρ e he hzero hs

theorem filled_return_flowTube :
    (C.filledReturnData L R hρ e he hzero hs hdom hR).flowTube=
      sectionFlowout c N.time (C.sectionFilledDisc L) := by
  ext y
  constructor
  · rintro ⟨p,rfl⟩
    exact ⟨C.filledDiscSection L hρ p.val.1,C.filled_disc_section_mem L hρ p.val.1,
      p.val.2,p.property,rfl⟩
  · rintro ⟨u,hu,s,hst,rfl⟩
    have hu' : u ∈ range (C.filledDiscSection L hρ) := (C.filled_disc_section_range L hρ).symm.subset hu
    obtain ⟨x,rfl⟩ := hu'
    exact ⟨⟨(x,s),hst⟩,rfl⟩

end ABCFlow.KAM.NormalFormChartNeighborhood
