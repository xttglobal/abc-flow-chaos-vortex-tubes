/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSectionFlowout
import ABCFlow.KAMSectionGermRegularity
import Mathlib.Topology.Compactness.Compact

/-! The literal true-core closed-roof flowouts shrink into every open
neighborhood of the entire retained core orbit. No box invariance, constant
roof, or synchronized-phase stability is used. -/
set_option autoImplicit false
noncomputable section
open Set Filter Topology
open scoped Topology
namespace ABCFlow.KAM.AnalyticAreaReturnNeighborhood
variable {c : Core} {m : Plane} {T : ℝ} (N : AnalyticAreaReturnNeighborhood c m T)

theorem exists_trueCoreFlowTube_subset {U : Set Torus} (hU : IsOpen U)
    (hcore : range (fun t : ℝ => torusFlow t (physicalSection c m)) ⊆ U) :
    ∃ r0 : ℝ, 0 < r0 ∧ ∀ r : ℝ, 0 < r → r ≤ r0 → N.trueCoreFlowTube r ⊆ U := by
  have hf : Continuous (fun p : Plane × ℝ => torusFlow p.2 (physicalSection c p.1)) :=
    torusFlow.continuous continuous_snd ((physicalSection_continuous c).comp continuous_fst)
  have huniform : ∀ᶠ u in 𝓝 m, ∀ s ∈ Icc (0 : ℝ) (T+1),
      torusFlow s (physicalSection c u) ∈ U := by
    apply isCompact_Icc.eventually_forall_of_forall_eventually
      (P := fun u s => torusFlow s (physicalSection c u) ∈ U)
    intro s hs
    exact hf.continuousAt.eventually_mem (hU.mem_nhds (hcore ⟨s,rfl⟩))
  have hroof : ∀ᶠ u in 𝓝 m, N.time u < T+1 := by
    change ∀ᶠ u in 𝓝 m, N.time u ∈ Iio (T+1)
    apply N.time_analytic_at_core.continuousAt.eventually_mem
    exact Iio_mem_nhds (by rw [N.time_at_core]; linarith)
  obtain ⟨δ,hδ,hball⟩ := Metric.mem_nhds_iff.mp (inter_mem huniform hroof)
  refine ⟨δ/2,half_pos hδ,?_⟩
  intro r hr hrr y hy
  obtain ⟨u,hu,s,hs,rfl⟩ := hy
  have huball : u ∈ Metric.ball m δ := by
    rw [trueCoreBox_eq_closedBall m hr.le] at hu
    exact Metric.closedBall_subset_ball (by linarith) hu
  have h := hball huball
  exact h.1 s ⟨hs.1,hs.2.trans h.2.le⟩

end ABCFlow.KAM.AnalyticAreaReturnNeighborhood
