/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnalyticEvent
import ABCFlow.HSet

/-! Local event uniqueness for a supplied continuous roof satisfying its
actual endpoint equation. The implicit event function is identified locally. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology

namespace ABCFlow

theorem retained_event_unique
    (ℓ : Space →L[ℝ] ℝ) (x : Space) (T : ℝ)
    (ht : ℓ (field (coverFlow T x)) ≠ 0)
    (j : Plane → Space) (m : Plane) (τ : Plane → ℝ)
    (hj : ContinuousAt j m) (hjm : j m=x)
    (hτ : ContinuousAt τ m) (hτm : τ m=T)
    (hendpoint : ∀ᶠ v in 𝓝 m, ℓ (coverFlow (τ v) (j v))=ℓ (coverFlow T x)) :
    ∀ᶠ p : Plane × ℝ in 𝓝 (m,T),
      ℓ (coverFlow p.2 (j p.1))=ℓ (coverFlow T x) ↔ τ p.1=p.2 := by
  obtain ⟨σ,_hσ0,_hσa,_hσpoint,_hσevent,hσunique⟩ := exists_analytic_event ℓ x T ht
  have hgraph0 : Tendsto (fun v : Plane => (j v,τ v)) (𝓝 m) (𝓝 (j m,τ m)) := hj.prodMk hτ
  have hgraph : Tendsto (fun v : Plane => (j v,τ v)) (𝓝 m) (𝓝 (x,T)) := by
    simpa only [hjm,hτm] using hgraph0
  have hmatch : ∀ᶠ v in 𝓝 m, σ (j v)=τ v := by
    filter_upwards [hgraph.eventually hσunique,hendpoint] with v hv he
    exact hv.mp he
  have hprod0 : ContinuousAt (fun p : Plane × ℝ => (j p.1,p.2)) (m,T) :=
    (hj.comp continuous_fst.continuousAt).prodMk continuous_snd.continuousAt
  have hprod : Tendsto (fun p : Plane × ℝ => (j p.1,p.2)) (𝓝 (m,T)) (𝓝 (x,T)) := by
    change Tendsto (fun p : Plane × ℝ => (j p.1,p.2)) (𝓝 (m,T)) (𝓝 (j m,T)) at hprod0
    simpa only [hjm] using hprod0
  filter_upwards [hprod.eventually hσunique,continuous_fst.continuousAt.eventually hmatch]
    with p hp hm
  change (ℓ (coverFlow p.2 (j p.1))=ℓ (coverFlow T x) ↔ σ (j p.1)=p.2) at hp
  rw [hm] at hp
  exact hp

theorem retained_zero_event_unique
    (ℓ : Space →L[ℝ] ℝ) (j : Plane → Space) (m : Plane)
    (ht : ℓ (field (j m)) ≠ 0) (hj : ContinuousAt j m)
    (hlevel : ∀ᶠ v in 𝓝 m, ℓ (j v)=ℓ (j m)) :
    ∀ᶠ p : Plane × ℝ in 𝓝 (m,(0 : ℝ)),
      ℓ (coverFlow p.2 (j p.1))=ℓ (j m) ↔ p.2=0 := by
  have he : ∀ᶠ v in 𝓝 m, ℓ (coverFlow 0 (j v))=ℓ (coverFlow 0 (j m)) := by
    simpa only [Flow.map_zero,id_eq] using hlevel
  have h := retained_event_unique ℓ (j m) 0 (by simpa only [Flow.map_zero,id_eq] using ht)
    j m (fun _ => 0) hj rfl continuousAt_const rfl he
  filter_upwards [h] with p hp
  simpa only [Flow.map_zero,id_eq,eq_comm] using hp

end ABCFlow

