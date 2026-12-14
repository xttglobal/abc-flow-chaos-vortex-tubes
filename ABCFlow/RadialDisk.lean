/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RadialGauge
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Normed.Group.Bounded

/-! The actual positive-radius disk is regular open, has compact closure, and
has exactly the gauge-one level as frontier. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.RadialGeometry
open Set

def disk (ρ : Circle → ℝ) : Set ℂ := {z | gauge ρ z<1}

theorem disk_open {ρ : Circle → ℝ} (hc : Continuous ρ) (hp : ∀ u, 0<ρ u) :
    IsOpen (disk ρ) := isOpen_lt (gauge_continuous hc hp) continuous_const

theorem zero_mem_disk (ρ : Circle → ℝ) : (0 : ℂ)∈disk ρ := by simp [disk]

theorem disk_closure {ρ : Circle → ℝ} (hc : Continuous ρ) (hp : ∀ u, 0<ρ u) :
    closure (disk ρ)={z | gauge ρ z≤1} := by
  apply Subset.antisymm
  · exact closure_minimal (fun _ hz => (show gauge ρ _<1 from hz).le)
      (isClosed_le (gauge_continuous hc hp) continuous_const)
  · intro z hz
    have hmap : (fun t : ℝ => t • z) '' Ioo 0 1⊆disk ρ := by
      rintro _ ⟨t,ht,rfl⟩
      change gauge ρ (t • z)<1
      rw [gauge_smul ht.1.le]
      exact (mul_le_mul_of_nonneg_left hz ht.1.le).trans_lt (by simpa using ht.2)
    have h1 : (1 : ℝ)∈closure (Ioo (0 : ℝ) 1) := by
      rw [closure_Ioo (by norm_num : (0 : ℝ)≠1)]
      exact ⟨by norm_num,le_rfl⟩
    have hcont : ContinuousAt (fun t : ℝ => t • z) 1 := continuousAt_id.smul continuousAt_const
    simpa only [one_smul] using closure_mono hmap (mem_closure_image hcont h1)

theorem gauge_ge_one_mem_closure_exterior {ρ : Circle → ℝ} {z : ℂ}
    (hz : 1≤gauge ρ z) : z∈closure {w | 1<gauge ρ w} := by
  have hmap : (fun t : ℝ => t • z) '' Ioi 1⊆{w | 1<gauge ρ w} := by
    rintro _ ⟨t,ht,rfl⟩
    change 1<gauge ρ (t • z)
    have ht0 : (0 : ℝ)≤t := le_trans (by norm_num) ht.le
    rw [gauge_smul ht0]
    exact ht.trans_le (by simpa using mul_le_mul_of_nonneg_left hz ht0)
  have h1 : (1 : ℝ)∈closure (Ioi (1 : ℝ)) := by simp only [closure_Ioi,mem_Ici,le_refl]
  have hcont : ContinuousAt (fun t : ℝ => t • z) 1 := continuousAt_id.smul continuousAt_const
  simpa only [one_smul] using closure_mono hmap (mem_closure_image hcont h1)

theorem disk_regular {ρ : Circle → ℝ} (hc : Continuous ρ) (hp : ∀ u, 0<ρ u) :
    interior (closure (disk ρ))=disk ρ := by
  apply Subset.antisymm
  · intro z hz
    change gauge ρ z<1
    by_contra hn
    have hcl := gauge_ge_one_mem_closure_exterior (le_of_not_gt hn)
    obtain ⟨w,hwi,hwe⟩ := mem_closure_iff.mp hcl _ isOpen_interior hz
    have hw := interior_subset hwi
    rw [disk_closure hc hp] at hw
    exact (not_lt_of_ge (show gauge ρ w≤1 from hw)) (show 1<gauge ρ w from hwe)
  · exact (disk_open hc hp).subset_interior_closure

theorem disk_frontier {ρ : Circle → ℝ} (hc : Continuous ρ) (hp : ∀ u, 0<ρ u) :
    frontier (disk ρ)={z | gauge ρ z=1} := by
  rw [(disk_open hc hp).frontier_eq,disk_closure hc hp]
  ext z
  simp only [mem_sdiff,mem_setOf_eq,disk,not_lt]
  exact ⟨fun h => le_antisymm h.1 h.2,fun h => ⟨h.le,h.ge⟩⟩

theorem disk_preconnected {ρ : Circle → ℝ} (hp : ∀ u, 0<ρ u) :
    IsPreconnected (disk ρ) := by
  have hstar : StarConvex ℝ (0 : ℂ) (disk ρ) := by
    rw [starConvex_zero_iff]
    intro z hz t ht ht1
    change gauge ρ (t • z)<1
    rw [gauge_smul ht]
    exact (mul_le_mul_of_nonneg_right ht1 (gauge_nonneg hp z)).trans_lt (by simpa [disk] using hz)
  exact (hstar.isPathConnected (zero_mem_disk ρ)).isConnected.isPreconnected

theorem disk_closure_compact {ρ : Circle → ℝ} (hc : Continuous ρ) (hp : ∀ u, 0<ρ u) :
    IsCompact (closure (disk ρ)) := by
  obtain ⟨u,_,hu⟩ := isCompact_univ.exists_isMaxOn (Set.univ_nonempty : (univ : Set Circle).Nonempty) hc.continuousOn
  apply Metric.isCompact_of_isClosed_isBounded isClosed_closure
  rw [isBounded_iff_forall_norm_le]
  refine ⟨ρ u,?_⟩
  intro z hz
  rw [disk_closure hc hp] at hz
  have hnorm : ‖z‖≤ρ (direction z) := by
    have h := (div_le_iff₀ (hp (direction z))).mp hz
    simpa using h
  exact hnorm.trans (hu (mem_univ _))

end ABCFlow.RadialGeometry

