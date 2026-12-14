/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSectionFlowout

/-! Localization of the same compact positive-volume disjoint analytic torus
family in the manuscript's true-core N_r. Whole-box first return is available
at sufficiently small radii; no solid filling or core stability is claimed. -/
set_option autoImplicit false
noncomputable section
open Set Filter MeasureTheory
open scoped Topology
namespace ABCFlow.KAM

theorem LocalDiscReturnNeighborhood.exists_trueCoreBox_subset
    {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
    (R : LocalDiscReturnNeighborhood N) :
    ∃ r1 : ℝ, 0 < r1 ∧ ∀ r : ℝ, 0 < r → r ≤ r1 → trueCoreBox m r ⊆ R.domain := by
  obtain ⟨ε,hε,hεsub⟩ := Metric.mem_nhds_iff.mp R.domain_nhds
  refine ⟨ε/2,half_pos hε,?_⟩
  intro r hr hrr
  rw [trueCoreBox_eq_closedBall m hr.le]
  exact (Metric.closedBall_subset_ball (show r < ε by linarith)).trans hεsub

namespace NormalFormChartNeighborhood
open Moser Annular NormalForm
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {Ω : Set ℝ}
variable (S : InvariantLiftFamily (scaledPhysicalMap K ρ) F Ω)

structure LocalizedTorusFamily (R : LocalDiscReturnNeighborhood N) (hρ : ρ ≠ 0) (r : ℝ) : Prop where
  geometry : C.FamilyGeometry S R.domain
  compact : IsCompact (C.familyTubeUnion S R hρ geometry)
  positive : 0 < (volume : Measure Torus) (C.familyTubeUnion S R hρ geometry)
  contained : C.familyTubeUnion S R hρ geometry ⊆ N.trueCoreFlowTube r
  separated : Pairwise (fun ω η : Ω =>
    Disjoint (C.familyCircleReturnData S R hρ geometry ω).flowTube
      (C.familyCircleReturnData S R hρ geometry η).flowTube)
  analytic : ∀ η : Ω, Nonempty (EmbeddedAnalyticInvariantTorus
    (C.familyCircleReturnData S R hρ geometry η).flowTube)

theorem uniform_localized_analytic_tori (R : LocalDiscReturnNeighborhood N)
    (hm : m ∈ fluxBox c) {α τ s r : ℝ} (D : ExtensionData K α τ)
    (hs : 0 < s) (hτ : τ ≠ 0) (hK : SmallRadialIntersection K) (hr : 0 < r) :
    ∃ C' : NormalFormChartNeighborhood N z H I K, C'.domain ⊆ C.domain ∧
      ∃ A a q t0 : ℝ, 0 < A ∧ 0 < a ∧ 0 < q ∧ q ≤ 1 ∧
        0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
        ∀ (t : ℝ) (ht : 0 < t), t ≤ t0 →
          ∃ P : PerfectInvariantFamily D a q t A,
          ∃ S' : InvariantLiftFamily (scaledPhysicalMap K (t^2)) (D.lift (t^2)) P.frequencies,
            S'.lowerRadius=1/2 ∧ S'.upperRadius=5/2 ∧
            C'.LocalizedTorusFamily S' R (pow_pos ht 2).ne' r := by
  obtain ⟨C0,hsub0,himage⟩ := C.exists_restrict_neighborhood (Metric.ball_mem_nhds m hr)
  obtain ⟨C',hsub,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,hfamilies⟩ :=
    C0.uniform_positive_volume_analytic_tori R hm D hs hτ hK
  refine ⟨C',hsub.trans hsub0,A,a,q,t0,hA,ha,hq,hq1,ht0,ht02,hwidth,?_⟩
  intro t ht htt0
  obtain ⟨P,S',hlo,hup,G,hcompact,hpositive,hanalytic⟩ := hfamilies t ht htt0
  have hE : C'.sectionUnion S' ⊆ trueCoreBox m r := by
    rintro u ⟨w,hw,rfl⟩
    rw [trueCoreBox_eq_closedBall m hr.le]
    exact Metric.ball_subset_closedBall (himage w (hsub (G.physical_mem hw)))
  exact ⟨P,S',hlo,hup,⟨G,hcompact,hpositive,
    C'.familyTubeUnion_subset_trueCoreFlowTube S' R (pow_pos ht 2).ne' G hE,
    C'.family_tubes_pairwise_disjoint S' R (pow_pos ht 2).ne' G,hanalytic⟩⟩

end NormalFormChartNeighborhood
end ABCFlow.KAM
