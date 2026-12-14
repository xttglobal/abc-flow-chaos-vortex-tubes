/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RadialDisk
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-! Concrete boundary and exterior image descriptions supply separation for
continuous radial graphs without assuming their images are radial graphs. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.RadialGeometry
open Set

def graph (ρ : Circle → ℝ) : Set ℂ := Set.range (fun u : Circle => ρ u • (u : ℂ))

theorem gauge_reconstruction {ρ : Circle → ℝ} (hp : ∀ u, 0<ρ u) (z : ℂ) :
    (gauge ρ z*ρ (direction z)) • (direction z : ℂ)=z := by
  rw [gauge,div_mul_cancel₀ _ (hp _).ne',norm_smul_direction]

theorem graph_eq_level {ρ : Circle → ℝ} (hp : ∀ u, 0<ρ u) :
    graph ρ={z | gauge ρ z=1} := by
  ext z
  constructor
  · rintro ⟨u,rfl⟩
    exact gauge_radial_point hp u
  · intro hz
    refine ⟨direction z,?_⟩
    have h := gauge_reconstruction hp z
    rw [show gauge ρ z=1 from hz,one_mul] at h
    exact h

theorem graph_continuous {ρ : Circle → ℝ} (hc : Continuous ρ) :
    Continuous (fun u : Circle => ρ u • (u : ℂ)) := hc.smul continuous_subtype_val

theorem disk_frontier_graph {ρ : Circle → ℝ} (hc : Continuous ρ) (hp : ∀ u, 0<ρ u) :
    frontier (disk ρ)=graph ρ := (disk_frontier hc hp).trans (graph_eq_level hp).symm

theorem graph_nonempty (ρ : Circle → ℝ) : (graph ρ).Nonempty := ⟨ρ 1 • (1 : ℂ),1,rfl⟩

theorem graph_preconnected {ρ : Circle → ℝ} (hc : Continuous ρ) :
    IsPreconnected (graph ρ) := by
  rw [graph,← image_univ]
  exact isPreconnected_univ.image _ (graph_continuous hc).continuousOn

theorem exterior_image {ρ : Circle → ℝ} (hc : Continuous ρ) (hp : ∀ u, 0<ρ u) :
    (closure (disk ρ))ᶜ=
      (fun p : Circle × ℝ => (p.2*ρ p.1) • (p.1 : ℂ)) '' (univ ×ˢ Ioi 1) := by
  rw [disk_closure hc hp]
  ext z
  constructor
  · intro hz
    have hzq : 1<gauge ρ z := lt_of_not_ge hz
    exact ⟨(direction z,gauge ρ z),⟨mem_univ _,hzq⟩,gauge_reconstruction hp z⟩
  · rintro ⟨⟨u,t⟩,ht,rfl⟩
    change ¬gauge ρ ((t*ρ u) • (u : ℂ))≤1
    rw [mul_smul,gauge_smul (show 0≤t from le_trans (by norm_num) ht.2.le),gauge_radial_point hp,mul_one]
    exact not_le_of_gt ht.2

theorem disk_exterior_preconnected {ρ : Circle → ℝ} (hc : Continuous ρ) (hp : ∀ u, 0<ρ u) :
    IsPreconnected (closure (disk ρ))ᶜ := by
  rw [exterior_image hc hp]
  have hf : Continuous (fun p : Circle × ℝ => (p.2*ρ p.1) • (p.1 : ℂ)) :=
    (continuous_snd.mul (hc.comp continuous_fst)).smul (continuous_subtype_val.comp continuous_fst)
  exact (isPreconnected_univ.prod isPreconnected_Ioi).image _ hf.continuousOn

theorem disk_frontier_preconnected {ρ : Circle → ℝ} (hc : Continuous ρ) (hp : ∀ u, 0<ρ u) :
    IsPreconnected (frontier (disk ρ)) := by
  rw [disk_frontier_graph hc hp]
  exact graph_preconnected hc

theorem disk_frontier_nonempty {ρ : Circle → ℝ} (hc : Continuous ρ) (hp : ∀ u, 0<ρ u) :
    (frontier (disk ρ)).Nonempty := by
  rw [disk_frontier_graph hc hp]
  exact graph_nonempty ρ

end ABCFlow.RadialGeometry

