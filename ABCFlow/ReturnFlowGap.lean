/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ShiftEntropy
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
Uniform physical-time bounds and separation for the actual return
horseshoe. The middle of every return arc stays uniformly away from N0.
These facts prepare the comparison of symbolic itineraries with physical
flow separation; no flow-entropy inequality is asserted here.
-/

set_option autoImplicit false

namespace ABCFlow.ReturnHorseshoe

open Set
open scoped Uniformity

theorem returnTime_uniform_bounds (S : ReturnHorseshoe) :
    ∃ r R : ℝ, 0 < r ∧ ∀ x, S.returnTime x ∈ Icc r R := by
  letI : CompactSpace S.invariantSet := isCompact_iff_compactSpace.mp S.compact
  obtain ⟨r, hr, hmin⟩ := isCompact_univ.exists_forall_le'
    S.continuous_returnTime.continuousOn (fun x _ => (S.firstReturn x).1)
  obtain ⟨x, hx⟩ := S.nonempty
  obtain ⟨y, _, hmax⟩ := isCompact_univ.exists_isMaxOn
    (show (univ : Set S.invariantSet).Nonempty from ⟨⟨x, hx⟩, mem_univ _⟩)
    S.continuous_returnTime.continuousOn
  exact ⟨r, S.returnTime y, hr, fun z => ⟨hmin z (mem_univ z), hmax (mem_univ z)⟩⟩

def middleDomain (S : ReturnHorseshoe) (ε : ℝ) : Set (S.invariantSet × ℝ) :=
  {p | ε ≤ p.2 ∧ p.2 ≤ S.returnTime p.1 - ε}

noncomputable def middleImage (S : ReturnHorseshoe) (ε : ℝ) : Set Torus :=
  (fun p : S.invariantSet × ℝ => torusFlow p.2 p.1) '' S.middleDomain ε

theorem middleDomain_closed (S : ReturnHorseshoe) (ε : ℝ) : IsClosed (S.middleDomain ε) :=
  (isClosed_le continuous_const continuous_snd).inter
    (isClosed_le continuous_snd ((S.continuous_returnTime.comp continuous_fst).sub continuous_const))

theorem middleDomain_compact (S : ReturnHorseshoe) {ε : ℝ} (hε : 0 ≤ ε) :
    IsCompact (S.middleDomain ε) := by
  letI : CompactSpace S.invariantSet := isCompact_iff_compactSpace.mp S.compact
  obtain ⟨r, R, _, hbounds⟩ := S.returnTime_uniform_bounds
  apply (isCompact_univ.prod (isCompact_Icc (a := (0 : ℝ)) (b := R))).of_isClosed_subset
    (S.middleDomain_closed ε)
  intro p hp
  exact ⟨mem_univ _, hε.trans hp.1, (hp.2.trans (sub_le_self _ hε)).trans (hbounds p.1).2⟩

theorem middleImage_compact (S : ReturnHorseshoe) {ε : ℝ} (hε : 0 ≤ ε) :
    IsCompact (S.middleImage ε) :=
  (S.middleDomain_compact hε).image
    (torusFlow.continuous continuous_snd (continuous_subtype_val.comp continuous_fst))

theorem middleImage_disjoint (S : ReturnHorseshoe) {ε : ℝ} (hε : 0 < ε) :
    Disjoint (S.middleImage ε) N0 := by
  apply disjoint_left.mpr
  intro y hy hyN
  obtain ⟨p, hp, rfl⟩ := hy
  exact (S.firstReturn p.1).2.2 p.2 ⟨hε.trans_le hp.1, by linarith [hp.2]⟩ hyN

/-- This single distance works for every return arc, including arcs whose
length depends on the entire symbolic itinerary. -/
theorem exists_middle_gap (S : ReturnHorseshoe) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x : S.invariantSet, ∀ t ∈ Icc ε (S.returnTime x - ε),
      ∀ y ∈ N0, δ ≤ dist (torusFlow t x) y := by
  have hpositive : ∀ z ∈ S.middleImage ε, 0 < Metric.infDist z N0 := by
    intro z hz
    apply (N0_compact.isClosed.notMem_iff_infDist_pos N0_nonempty).mp
    exact fun hn => disjoint_left.mp (S.middleImage_disjoint hε) hz hn
  obtain ⟨δ, hδ, hbound⟩ := (S.middleImage_compact hε.le).exists_forall_le'
    (Metric.continuous_infDist_pt N0).continuousOn hpositive
  exact ⟨δ, hδ, fun x t ht y hy =>
    (hbound _ ⟨(x, t), ht, rfl⟩).trans (Metric.infDist_le_dist_of_mem hy)⟩

theorem exists_phase_control (S : ReturnHorseshoe) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x : S.invariantSet, ∀ t : ℝ, ∀ y ∈ N0,
      dist (torusFlow t x) y < δ → t < ε ∨ S.returnTime x - ε < t := by
  obtain ⟨δ, hδ, hg⟩ := S.exists_middle_gap hε
  refine ⟨δ, hδ, ?_⟩
  intro x t y hy hd
  by_contra h
  push Not at h
  exact (hg x t h y hy).not_gt hd

theorem exists_symbol_distance (S : ReturnHorseshoe) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x y : S.invariantSet, dist (x : Torus) y < δ →
      S.code x 0 = S.code y 0 := by
  letI : CompactSpace S.invariantSet := isCompact_iff_compactSpace.mp S.compact
  have hu : UniformContinuous S.code :=
    CompactSpace.uniformContinuous_of_continuous S.continuous_code
  have hU : {p : S.invariantSet × S.invariantSet | S.code p.1 0 = S.code p.2 0} ∈
      𝓤 S.invariantSet := hu ShiftEntropy.symbolEntourage_mem
  obtain ⟨δ, hδ, hd⟩ := Metric.mem_uniformity_dist.mp hU
  exact ⟨δ, hδ, fun x y hxy => hd hxy⟩

end ABCFlow.ReturnHorseshoe
