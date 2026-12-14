/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RadialDiskInvariant
import ABCFlow.AnnularPhysicalArea

/-! The actual filling of the same physical invariant circle: exact boundary,
compactness, core interior and bounds for the entire closed radial disc.
Map invariance retains the same local homeomorphism and full-source gate. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.Moser
open Annular
namespace AnalyticInvariantLift
variable {K : ℂ → ℂ} {ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift K ω F V)

def physicalRadius (ρ : ℝ) (w : Circle) : ℝ := ρ * L.graphRadius w
def physicalOpenDisc (ρ : ℝ) : Set ℂ := RadialGeometry.disk (L.physicalRadius ρ)
def physicalClosedDisc (ρ : ℝ) : Set ℂ := closure (L.physicalOpenDisc ρ)

theorem graph_radius_bounds_circle (w : Circle) :
    L.center-L.displacement ≤ L.graphRadius w ∧ L.graphRadius w ≤ L.center+L.displacement := by
  obtain ⟨θ,rfl⟩ := Circle.exp_surjective w
  simpa only [graphRadius,CircleRadialLift.radius_exp] using L.graph_radius_bounds θ

theorem physical_radius_continuous (ρ : ℝ) : Continuous (L.physicalRadius ρ) :=
  (continuous_const : Continuous (fun _ : Circle => ρ)).mul L.graph_radius_continuous

theorem physical_radius_pos {ρ : ℝ} (hρ : 0 < ρ) (w : Circle) :
    0 < L.physicalRadius ρ w := mul_pos hρ (L.graph_radius_pos w)

theorem physical_circle_graph (ρ : ℝ) :
    range (L.physicalCircle ρ)=RadialGeometry.graph (L.physicalRadius ρ) := by
  have he : range (L.physicalCircle ρ)=(fun z : ℂ => ρ • z) '' range L.invariantCircle := by
    ext z
    constructor
    · rintro ⟨w,rfl⟩
      exact ⟨L.invariantCircle w,⟨w,rfl⟩,rfl⟩
    · rintro ⟨_,⟨w,rfl⟩,rfl⟩
      exact ⟨w,rfl⟩
  rw [he,L.invariant_circle_radial_graph]
  ext z
  constructor
  · rintro ⟨_,⟨w,rfl⟩,rfl⟩
    exact ⟨w,mul_smul ρ (L.graphRadius w) (w : ℂ)⟩
  · rintro ⟨w,rfl⟩
    exact ⟨L.graphRadius w • (w : ℂ),⟨w,rfl⟩,(mul_smul ρ (L.graphRadius w) (w : ℂ)).symm⟩

theorem physical_open_disc_frontier {ρ : ℝ} (hρ : 0 < ρ) :
    frontier (L.physicalOpenDisc ρ)=range (L.physicalCircle ρ) :=
  (RadialGeometry.disk_frontier_graph (L.physical_radius_continuous ρ)
    (L.physical_radius_pos hρ)).trans (L.physical_circle_graph ρ).symm

theorem physical_closed_disc_frontier {ρ : ℝ} (hρ : 0 < ρ) :
    frontier (L.physicalClosedDisc ρ)=range (L.physicalCircle ρ) := by
  have hi : interior (L.physicalClosedDisc ρ)=L.physicalOpenDisc ρ :=
    RadialGeometry.disk_regular (L.physical_radius_continuous ρ) (L.physical_radius_pos hρ)
  have ho : IsOpen (L.physicalOpenDisc ρ) :=
    RadialGeometry.disk_open (L.physical_radius_continuous ρ) (L.physical_radius_pos hρ)
  rw [frontier,hi,physicalClosedDisc,closure_closure,← ho.frontier_eq]
  exact L.physical_open_disc_frontier hρ

theorem physical_closed_disc_compact {ρ : ℝ} (hρ : 0 < ρ) :
    IsCompact (L.physicalClosedDisc ρ) :=
  RadialGeometry.disk_closure_compact (L.physical_radius_continuous ρ) (L.physical_radius_pos hρ)

theorem zero_mem_physical_closed_disc_interior {ρ : ℝ} (hρ : 0 < ρ) :
    (0 : ℂ) ∈ interior (L.physicalClosedDisc ρ) := by
  change (0 : ℂ) ∈ interior (closure (RadialGeometry.disk (L.physicalRadius ρ)))
  rw [RadialGeometry.disk_regular (L.physical_radius_continuous ρ) (L.physical_radius_pos hρ)]
  exact RadialGeometry.zero_mem_disk _

theorem physical_closed_disc_norm_le {ρ : ℝ} (hρ : 0 < ρ) {z : ℂ}
    (hz : z ∈ L.physicalClosedDisc ρ) : ‖z‖ ≤ ρ * (L.center+L.displacement) := by
  change z ∈ closure (RadialGeometry.disk (L.physicalRadius ρ)) at hz
  rw [RadialGeometry.disk_closure (L.physical_radius_continuous ρ) (L.physical_radius_pos hρ)] at hz
  have hb : ‖z‖ ≤ L.physicalRadius ρ (RadialGeometry.direction z) := by
    change ‖z‖ / L.physicalRadius ρ (RadialGeometry.direction z) ≤ 1 at hz
    simpa only [one_mul] using (div_le_iff₀ (L.physical_radius_pos hρ _)).mp hz
  exact hb.trans (mul_le_mul_of_nonneg_left (L.graph_radius_bounds_circle _).2 hρ.le)

end AnalyticInvariantLift

theorem InvariantLiftFamily.physical_closed_disc_norm_le
    {K : ℂ → ℂ} {F : (ℂ × ℂ) → ℂ × ℂ} {Ω : Set ℝ}
    (S : InvariantLiftFamily K F Ω) {ρ : ℝ} (hρ : 0 < ρ) (η : Ω) {z : ℂ}
    (hz : z ∈ (S.data η).physicalClosedDisc ρ) : ‖z‖ ≤ ρ * S.upperRadius :=
  ((S.data η).physical_closed_disc_norm_le hρ hz).trans
    (mul_le_mul_of_nonneg_left (S.upper η) hρ.le)

theorem AnalyticInvariantLift.physical_closed_disc_invariant
    {K : ℂ → ℂ} {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
    (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V) (hρ : 0 < ρ)
    (e : OpenPartialHomeomorph ℂ ℂ) (he : (e : ℂ → ℂ)=K) (hzero : K 0=0)
    (hsource : L.physicalClosedDisc ρ ⊆ e.source) :
    K '' L.physicalClosedDisc ρ=L.physicalClosedDisc ρ := by
  have hb : e '' RadialGeometry.graph (L.physicalRadius ρ)=RadialGeometry.graph (L.physicalRadius ρ) := by
    rw [he,← L.physical_circle_graph ρ]
    exact L.physical_circle_range hρ.ne'
  have hz : e 0=0 := by rw [he]; exact hzero
  have hi : e '' L.physicalClosedDisc ρ=L.physicalClosedDisc ρ :=
    RadialGeometry.closed_disk_invariant e (L.physical_radius_continuous ρ)
      (L.physical_radius_pos hρ) hsource hz hb
  simpa only [he] using hi

end ABCFlow.Moser
