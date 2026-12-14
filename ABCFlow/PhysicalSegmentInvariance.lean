/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalSegmentDescent
import ABCFlow.FullSectionTube

/-! The compact tube of actual chart-return orbits is invariant under every
real physical flow time and lies in the manuscript's full section flow tube.
Its definition is not silently identified with that larger tube. -/
set_option autoImplicit false
namespace ABCFlow.PhysicalReturnCocycle
noncomputable section
open Set CertifiedHyperbolicCocycle

theorem segmentPoint_flight (x : Base) (n : ℕ) :
    segmentPoint x (flightTime n x) = torusPhase (baseMap^[n] x) := by
  change torusFlow (flightTime n x) (project (phase x)) = project (phase (baseMap^[n] x))
  rw [torusFlow_project, flow_at_flightTime, project_deck]

theorem segmentPoint_remainder (x : Base) (n : ℕ) (t : ℝ) :
    segmentPoint x t = segmentPoint (baseMap^[n] x) (t - flightTime n x) := by
  change torusFlow t (torusPhase x) = torusFlow (t - flightTime n x) (torusPhase (baseMap^[n] x))
  rw [← segmentPoint_flight]
  change torusFlow t (torusPhase x) =
    torusFlow (t - flightTime n x) (torusFlow (flightTime n x) (torusPhase x))
  rw [← Flow.map_add, sub_add_cancel]

theorem segmentPoint_mem_tube_nonneg (x : Base) {t : ℝ} (ht : 0 ≤ t) :
    segmentPoint x t ∈ segmentTube := by
  obtain ⟨n, hn, _⟩ := exists_unique_flight_index x ht
  rw [segmentPoint_remainder x n t]
  apply segmentPoint_mem_tube
  rw [flightTime_succ_right] at hn
  constructor <;> linarith [hn.1, hn.2]

theorem segmentPoint_mem_tube_all (x : Base) (t : ℝ) : segmentPoint x t ∈ segmentTube := by
  obtain ⟨N, hN⟩ := exists_nat_gt (-t / 8)
  obtain ⟨y, hy⟩ := baseMap.surjective.iterate N x
  have hlarge := (div_lt_iff₀ (by norm_num : (0 : ℝ) < 8)).mp hN
  have hclock := (flightTime_bounds N y).1
  have ht : 0 ≤ t + flightTime N y := by linarith
  have hh := segmentPoint_mem_tube_nonneg y ht
  have he : segmentPoint y (t + flightTime N y) = segmentPoint x t := by
    change torusFlow (t + flightTime N y) (torusPhase y) = torusFlow t (torusPhase x)
    rw [Flow.map_add]
    change torusFlow t (segmentPoint y (flightTime N y)) = _
    rw [segmentPoint_flight, hy]
  rwa [he] at hh

theorem segmentTube_mapsTo (t : ℝ) : MapsTo (torusFlow t) segmentTube segmentTube := by
  rintro y ⟨p, rfl⟩
  change torusFlow t (torusFlow (parameterTime p) (torusPhase p.1)) ∈ segmentTube
  rw [← Flow.map_add]
  exact segmentPoint_mem_tube_all p.1 _

theorem segmentTube_image_eq (t : ℝ) : torusFlow t '' segmentTube = segmentTube := by
  refine Set.Subset.antisymm (Set.image_subset_iff.mpr (segmentTube_mapsTo t)) ?_
  intro x hx
  refine ⟨torusFlow (-t) x, segmentTube_mapsTo (-t) hx, ?_⟩
  rw [← Flow.map_add, add_neg_cancel]
  simp

theorem torusPhase_mem_full_invariantSet (x : Base) :
    torusPhase x ∈ FullSectionFactor.invariantSet certifiedLegData := by
  let y : FullSectionFactor.Orbit certifiedLegData :=
    ⟨x.val, fun n => ChartSymbolicSystem.relation_subset_physical certifiedLegData (x.property n)⟩
  exact ⟨y, rfl⟩

theorem segmentTube_subset_fullSectionTube :
    segmentTube ⊆ FullSectionFactor.flowTube certifiedLegData := by
  rintro y ⟨p, rfl⟩
  exact FullSectionFactor.mem_flowTube_of_time certifiedLegData
    ⟨torusPhase p.1, torusPhase_mem_full_invariantSet p.1⟩ (parameterTime p)

end
end ABCFlow.PhysicalReturnCocycle
