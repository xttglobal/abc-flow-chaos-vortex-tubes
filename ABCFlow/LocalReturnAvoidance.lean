/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Statements
import Mathlib.Topology.Compactness.Compact
import Mathlib.Tactic.Linarith

/-! Uniform source/target separation of a compact middle orbit, followed by
first-return gluing from endpoint implications and an actual endpoint hit. -/
set_option autoImplicit false
namespace ABCFlow
open Set Filter
open scoped Topology

theorem compact_middle_avoidance
    (j : Plane → Torus) (hj : Continuous j)
    (m : Plane) (E : Set ℝ) (hE : IsCompact E)
    (havoid : ∀ s ∈ E, torusFlow s (j m) ≠ j m) :
    ∃ V ∈ 𝓝 m, ∃ U ∈ 𝓝 (j m),
      ∀ v ∈ V, ∀ s ∈ E, torusFlow s (j v) ∉ U := by
  have huniform : ∀ᶠ p : Plane × Torus in 𝓝 (m,j m),
      ∀ s ∈ E, torusFlow s (j p.1) ≠ p.2 := by
    apply hE.eventually_forall_of_forall_eventually
      (P := fun (p : Plane × Torus) s => torusFlow s (j p.1) ≠ p.2)
    intro s hs
    have hf : Continuous (fun p : (Plane × Torus) × ℝ => torusFlow p.2 (j p.1.1)) :=
      torusFlow.cont'.comp (continuous_snd.prodMk
        (hj.comp (continuous_fst.comp continuous_fst)))
    have hg : Continuous (fun p : (Plane × Torus) × ℝ => p.1.2) :=
      continuous_snd.comp continuous_fst
    exact (isOpen_ne_fun hf hg).mem_nhds (havoid s hs)
  rw [nhds_prod_eq] at huniform
  obtain ⟨V,hV,U,hU,hVU⟩ := mem_prod_iff.mp huniform
  refine ⟨V,hV,U,hU,?_⟩
  intro v hv s hs hmem
  have hne := hVU (a := (v,torusFlow s (j v))) ⟨hv,hmem⟩ s hs
  exact hne rfl

theorem firstReturn_of_endpoint_middle
    (S : Set Torus) (x : Torus) (τ T a b : ℝ)
    (ha : 0 < a) (hbT : b < T)
    (hnear : τ ∈ Ioo (T-b) (T+b))
    (hreturn : torusFlow τ x ∈ S)
    (hzero : ∀ s ∈ Ioo (-a) a, torusFlow s x ∈ S → s=0)
    (hhit : ∀ s ∈ Ioo (T-b) (T+b), torusFlow s x ∈ S → s=τ)
    (hmid : ∀ s ∈ Icc a (T-b), torusFlow s x ∉ S) :
    IsFirstReturn S x τ := by
  refine ⟨by linarith [hnear.1],hreturn,?_⟩
  intro s hs hh
  by_cases hsa : s < a
  · have hs0 : s ∈ Ioo (-a) a := ⟨by linarith [hs.1],hsa⟩
    exact hs.1.ne' (hzero s hs0 hh)
  · by_cases hsb : s ≤ T-b
    · exact hmid s ⟨le_of_not_gt hsa,hsb⟩ hh
    · have hsT : s ∈ Ioo (T-b) (T+b) := ⟨lt_of_not_ge hsb,lt_trans hs.2 hnear.2⟩
      exact hs.2.ne (hhit s hsT hh)

theorem firstReturn_eventually_of_endpoint_middle
    (j : Plane → Torus) (S : Set Torus)
    (m : Plane) (τ : Plane → ℝ) (T a b : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hbT : b < T)
    (hτ : ContinuousAt τ m) (hτ0 : τ m=T)
    (hreturn : ∀ᶠ v in 𝓝 m, torusFlow (τ v) (j v) ∈ S)
    (hzero : ∀ᶠ v in 𝓝 m, ∀ s ∈ Ioo (-a) a, torusFlow s (j v) ∈ S → s=0)
    (hhit : ∀ᶠ v in 𝓝 m, ∀ s ∈ Ioo (T-b) (T+b), torusFlow s (j v) ∈ S → s=τ v)
    (hmid : ∀ᶠ v in 𝓝 m, ∀ s ∈ Icc a (T-b), torusFlow s (j v) ∉ S) :
    ∀ᶠ v in 𝓝 m, IsFirstReturn S (j v) (τ v) := by
  have hnear : ∀ᶠ v in 𝓝 m, τ v ∈ Ioo (T-b) (T+b) := by
    apply hτ.eventually
    rw [hτ0]
    exact Ioo_mem_nhds (by linarith) (by linarith)
  filter_upwards [hreturn,hzero,hhit,hmid,hnear] with v hr hz hh hm hn
  exact firstReturn_of_endpoint_middle S (j v) (τ v) T a b ha hbT hn hr hz hh hm

end ABCFlow

