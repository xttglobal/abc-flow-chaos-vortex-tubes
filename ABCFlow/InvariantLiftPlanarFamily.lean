/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.InvariantLiftSelectedFamily
import ABCFlow.CircleProfileIsometry
import ABCFlow.RadialFamilyArea

/-! The original invariant-lift circles form the exact compact radial family.
Its planar volume is the measure of its original area-label range. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Set MeasureTheory

variable {K : ℂ → ℂ} {ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {D : Set (ℂ × ℂ)}

def AnalyticInvariantLift.circleRadius (L : AnalyticInvariantLift K ω F D) : C(Circle, ℝ) :=
  ⟨L.graphRadius,L.graph_radius_continuous⟩

theorem AnalyticInvariantLift.circle_radius_exp (L : AnalyticInvariantLift K ω F D) (θ : ℝ) :
    L.circleRadius (Circle.exp θ)=L.graphRadiusReal θ :=
  CircleRadialLift.radius_exp L.graph_radius_periodic θ

theorem AnalyticInvariantLift.circle_profile_identity (L : AnalyticInvariantLift K ω F D) :
    RadialGeometry.circleProfile L.circleRadius=L.intervalRadius := by
  ext θ
  exact L.circle_radius_exp θ

theorem AnalyticInvariantLift.circle_radius_graph (L : AnalyticInvariantLift K ω F D) :
    RadialGeometry.graph L.circleRadius=range L.invariantCircle :=
  L.invariant_circle_radial_graph.symm

namespace InvariantLiftFamily
variable {Ω : Set ℝ} (S : InvariantLiftFamily K F Ω)

def circleRadii : Set C(Circle, ℝ) := range (fun ω : Ω => (S.data ω).circleRadius)

theorem circle_profiles_image : RadialGeometry.circleProfile '' S.circleRadii=S.graphs := by
  ext f
  constructor
  · rintro ⟨ρ,⟨ω,rfl⟩,rfl⟩
    exact ⟨ω,(S.data ω).circle_profile_identity.symm⟩
  · rintro ⟨ω,rfl⟩
    exact ⟨(S.data ω).circleRadius,⟨ω,rfl⟩,(S.data ω).circle_profile_identity⟩

theorem circle_radii_compact : IsCompact S.circleRadii := by
  apply RadialGeometry.circle_profile_isometry.isEmbedding.isCompact_iff.mpr
  rw [S.circle_profiles_image]
  exact S.graphs_compact

def radialFamily : RadialGeometry.CompactRadialFamily where
  radii := S.circleRadii
  compact := S.circle_radii_compact
  positive := by
    rintro _ ⟨ω,rfl⟩ w
    exact (S.data ω).graph_radius_pos w
  ordered := by
    rintro _ ⟨ω,rfl⟩ _ ⟨η,rfl⟩
    exact (S.data ω).graph_radius_order (S.data η) (S.irrational ω)

def planarUnion : Set ℂ := ⋃ ω : Ω, range (S.data ω).invariantCircle

theorem radial_family_union : RadialGeometry.familyUnion S.radialFamily.radii=S.planarUnion := by
  ext z
  constructor
  · intro hz
    obtain ⟨ρ,hρ⟩ := mem_iUnion.mp hz
    obtain ⟨⟨ω,rfl⟩,hz⟩ := mem_iUnion.mp hρ
    rw [(S.data ω).circle_radius_graph] at hz
    exact mem_iUnion.mpr ⟨ω,hz⟩
  · intro hz
    obtain ⟨ω,hz⟩ := mem_iUnion.mp hz
    rw [← (S.data ω).circle_radius_graph] at hz
    exact mem_iUnion.mpr ⟨(S.data ω).circleRadius,mem_iUnion.mpr ⟨⟨ω,rfl⟩,hz⟩⟩

theorem planar_union_compact : IsCompact S.planarUnion := by
  rw [← S.radial_family_union]
  exact RadialGeometry.family_union_compact S.radialFamily.compact

theorem circle_area_label (ω : Ω) :
    RadialGeometry.circleArea (S.data ω).circleRadius=S.areaLabel ω := by
  unfold RadialGeometry.circleArea
  rw [(S.data ω).circle_profile_identity]
  rfl

theorem radial_family_labels : S.radialFamily.labels=range S.areaLabel := by
  ext a
  constructor
  · rintro ⟨ρ,hρ⟩
    obtain ⟨ω,hω⟩ := ρ.property
    change (S.data ω).circleRadius=ρ.val at hω
    refine ⟨ω,?_⟩
    rw [← S.circle_area_label ω,hω]
    exact hρ
  · rintro ⟨ω,rfl⟩
    exact ⟨⟨(S.data ω).circleRadius,⟨ω,rfl⟩⟩,S.circle_area_label ω⟩

theorem planar_union_volume : volume S.planarUnion=volume (range S.areaLabel) := by
  rw [← S.radial_family_union,← S.radial_family_labels]
  exact S.radialFamily.family_union_volume

end InvariantLiftFamily
end ABCFlow.Moser

