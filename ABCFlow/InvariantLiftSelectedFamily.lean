/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.InvariantLiftRegularProfile
import ABCFlow.InvariantLiftGraphOrder
import ABCFlow.SelectedGraphCompactness
import ABCFlow.IntervalAreaTopology
import ABCFlow.IntervalAreaOrder

/-! Compactness of the original selected invariant radial graphs, using sharp
lift bounds. The maps, whole-band continuity and nonlinear twist remain explicit. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser

local instance : Fact (0 < 2 * Real.pi) := ⟨mul_pos (by norm_num) Real.pi_pos⟩

def AnalyticInvariantLift.intervalRadius {K : ℂ → ℂ} {ω : ℝ}
    {F : (ℂ × ℂ) → ℂ × ℂ} {D : Set (ℂ × ℂ)} (L : AnalyticInvariantLift K ω F D) :
    RotationAverage.IntervalProfile (2*Real.pi) :=
  RotationAverage.restrictProfile (2*Real.pi) L.graphRadiusReal L.graph_radius_lipschitz.continuous

theorem AnalyticInvariantLift.interval_identity {K : ℂ → ℂ} {ω m M : ℝ}
    {F : (ℂ × ℂ) → ℂ × ℂ} {D : Set (ℂ × ℂ)} (L : AnalyticInvariantLift K ω F D)
    (hm : m ≤ L.center-L.displacement) (hM : L.center+L.displacement ≤ M) :
    NormalizedProfiles.radialIntervalProfile (L.asRegular hm hM)=L.intervalRadius := by
  apply ContinuousMap.ext
  intro θ
  exact L.regular_profile_radius hm hM θ

structure InvariantLiftFamily (K : ℂ → ℂ) (F : (ℂ × ℂ) → ℂ × ℂ) (Ω : Set ℝ) where
  domain : Ω → Set (ℂ × ℂ)
  data : (ω : Ω) → AnalyticInvariantLift K (ω : ℝ) F (domain ω)
  lowerRadius : ℝ
  upperRadius : ℝ
  lower : ∀ ω, lowerRadius ≤ (data ω).center-(data ω).displacement
  upper : ∀ ω, (data ω).center+(data ω).displacement ≤ upperRadius
  frequency_compact : IsCompact Ω
  irrational : ∀ ω : Ω, Irrational ((ω : ℝ)/(2*Real.pi))
  continuous : ContinuousOn F (NormalizedProfiles.realBand lowerRadius upperRadius)
  twist : (∀ θ, StrictMonoOn (NormalizedProfiles.angularMap F θ) (Set.Icc lowerRadius upperRadius)) ∨
    (∀ θ, StrictAntiOn (NormalizedProfiles.angularMap F θ) (Set.Icc lowerRadius upperRadius))

namespace InvariantLiftFamily
variable {K : ℂ → ℂ} {F : (ℂ × ℂ) → ℂ × ℂ} {Ω : Set ℝ} (S : InvariantLiftFamily K F Ω)

def select (ω : Ω) : NormalizedProfiles.regular (T := 2*Real.pi) S.lowerRadius S.upperRadius :=
  (S.data ω).asRegular (S.lower ω) (S.upper ω)

def graphs : Set (RotationAverage.IntervalProfile (2*Real.pi)) :=
  Set.range (fun ω : Ω => (S.data ω).intervalRadius)

def areaLabel (ω : Ω) : ℝ :=
  RotationAverage.intervalArea (Fact.out : 0 < 2*Real.pi).le (S.data ω).intervalRadius

theorem select_order (ω η : Ω) :
    (∀ θ, NormalizedProfiles.profileRadius (S.select ω) θ ≤ NormalizedProfiles.profileRadius (S.select η) θ) ∨
    (∀ θ, NormalizedProfiles.profileRadius (S.select η) θ ≤ NormalizedProfiles.profileRadius (S.select ω) θ) := by
  have he (ξ : Ω) (θ : ℝ) : NormalizedProfiles.profileRadius (S.select ξ) θ=
      (S.data ξ).graphRadiusReal θ :=
    (S.data ξ).regular_profile_radius (S.lower ξ) (S.upper ξ) θ
  rcases (S.data ω).graph_radius_real_order (S.data η) (S.irrational ω) with hh | hh
  · exact Or.inl (fun θ => by rw [he,he]; exact hh θ)
  · exact Or.inr (fun θ => by rw [he,he]; exact hh θ)

theorem graphs_nonnegative : ∀ f ∈ S.graphs, ∀ θ, 0 ≤ f θ := by
  rintro _ ⟨ω,rfl⟩ θ
  exact ((S.data ω).radial_margin.trans_le ((S.data ω).graph_radius_bounds θ).1).le

theorem graphs_order : ∀ f ∈ S.graphs, ∀ g ∈ S.graphs,
    (∀ θ, f θ ≤ g θ) ∨ (∀ θ, g θ ≤ f θ) := by
  rintro _ ⟨ω,rfl⟩ _ ⟨η,rfl⟩
  rcases (S.data ω).graph_radius_real_order (S.data η) (S.irrational ω) with hh | hh
  · exact Or.inl (fun θ => hh θ)
  · exact Or.inr (fun θ => hh θ)

theorem graphs_compact : IsCompact S.graphs := by
  have hh := NormalizedProfiles.selected_radial_profiles_compact S.select F S.frequency_compact
    S.continuous (fun ω => (S.data ω).regular_profile_conjugacy (S.lower ω) (S.upper ω))
    S.select_order S.twist
  have he : (fun ω : Ω => NormalizedProfiles.radialIntervalProfile (S.select ω))=
      (fun ω : Ω => (S.data ω).intervalRadius) := by
    funext ω
    exact (S.data ω).interval_identity (S.lower ω) (S.upper ω)
  rw [he] at hh
  exact hh

theorem area_closed_embedding :
    Topology.IsClosedEmbedding (fun f : S.graphs =>
      RotationAverage.intervalArea (Fact.out : 0 < 2*Real.pi).le f.val) :=
  RotationAverage.interval_area_closedEmbedding (Fact.out : 0 < 2*Real.pi)
    S.graphs_compact S.graphs_nonnegative S.graphs_order

theorem area_labels_compact :
    IsCompact (RotationAverage.intervalArea (Fact.out : 0 < 2*Real.pi).le '' S.graphs) :=
  RotationAverage.interval_area_compact_image (Fact.out : 0 < 2*Real.pi).le S.graphs_compact

theorem area_label_eq (ω : Ω) :
    S.areaLabel ω=RotationAverage.radialArea (2*Real.pi) (S.data ω).graphRadiusReal :=
  RotationAverage.interval_area_restrict (Fact.out : 0 < 2*Real.pi).le
    (S.data ω).graphRadiusReal (S.data ω).graph_radius_lipschitz.continuous

end InvariantLiftFamily
end ABCFlow.Moser

