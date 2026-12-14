/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMLocalDeckSheet
import ABCFlow.RetainedEventUniqueness

/-! One fixed target neighborhood controls every candidate projected hit.
The supplied roof is retained after identifying the prescribed local sheet. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology

namespace ABCFlow

theorem local_hit_implies_retained_time
    (ℓ : Space →L[ℝ] ℝ) (j : Plane → Space) (m : Plane)
    (T : ℝ) (k : Fin 3 → ℤ) (τ : Plane → ℝ)
    (hj : ContinuousAt j m)
    (hlevel : ∀ᶠ v in 𝓝 m, ℓ (j v)=ℓ (j m))
    (hclose : coverFlow T (j m)=j m+deck k)
    (htrans : ℓ (field (coverFlow T (j m))) ≠ 0)
    (hτ : ContinuousAt τ m) (hτm : τ m=T)
    (hendpoint : ∀ᶠ v in 𝓝 m, ℓ (coverFlow (τ v) (j v))=ℓ (coverFlow T (j m))) :
    ∃ V ∈ 𝓝 m, ∀ᶠ p : Plane × ℝ in 𝓝 (m,T),
      project (coverFlow p.2 (j p.1)) ∈ (project ∘ j) '' V → p.2=τ p.1 := by
  have hsheet := eventually_project_eq_iff_deck (j m) k
  rw [nhds_prod_eq] at hsheet
  obtain ⟨A,hA,B,hB,hAB⟩ := mem_prod_iff.mp hsheet
  let V : Set Plane := {v | j v ∈ A ∧ ℓ (j v)=ℓ (j m)}
  have hV : V ∈ 𝓝 m := (hj.eventually_mem hA).and hlevel
  have hpair : ContinuousAt (fun p : Plane × ℝ => (p.2,j p.1)) (m,T) :=
    continuous_snd.continuousAt.prodMk (hj.comp continuous_fst.continuousAt)
  have hflow : ContinuousAt (fun p : Plane × ℝ => coverFlow p.2 (j p.1)) (m,T) :=
    coverFlow.cont'.continuousAt.comp hpair
  have hBflow : B ∈ 𝓝 (coverFlow T (j m)) := by
    rw [hclose]
    exact hB
  have hnearB : ∀ᶠ p : Plane × ℝ in 𝓝 (m,T), coverFlow p.2 (j p.1) ∈ B :=
    hflow.eventually_mem hBflow
  have hunique := retained_event_unique ℓ (j m) T htrans j m τ hj rfl hτ hτm hendpoint
  refine ⟨V,hV,?_⟩
  filter_upwards [hnearB,hunique] with p hpB hpUnique
  rintro ⟨v,hv,he⟩
  have hvA : j v ∈ A := hv.1
  have hvLevel : ℓ (j v)=ℓ (j m) := hv.2
  have heProj : project (j v)=project (coverFlow p.2 (j p.1)) := he
  have heLift : coverFlow p.2 (j p.1)=j v+deck k :=
    (hAB (a := (j v,coverFlow p.2 (j p.1))) ⟨hvA,hpB⟩).mp heProj
  have hscalar : ℓ (coverFlow p.2 (j p.1))=ℓ (coverFlow T (j m)) := by
    calc
      ℓ (coverFlow p.2 (j p.1)) = ℓ (j v)+ℓ (deck k) := by rw [heLift,map_add]
      _ = ℓ (j m)+ℓ (deck k) := by rw [hvLevel]
      _ = ℓ (coverFlow T (j m)) := by rw [hclose,map_add]
  exact (hpUnique.mp hscalar).symm

theorem local_hit_implies_zero
    (ℓ : Space →L[ℝ] ℝ) (j : Plane → Space) (m : Plane)
    (hj : ContinuousAt j m) (hlevel : ∀ᶠ v in 𝓝 m, ℓ (j v)=ℓ (j m))
    (htrans : ℓ (field (j m)) ≠ 0) :
    ∃ V ∈ 𝓝 m, ∀ᶠ p : Plane × ℝ in 𝓝 (m,(0 : ℝ)),
      project (coverFlow p.2 (j p.1)) ∈ (project ∘ j) '' V → p.2=0 := by
  apply local_hit_implies_retained_time ℓ j m 0 0 (fun _ => 0) hj hlevel
  · have hz : deck (0 : Fin 3 → ℤ)=0 := by ext i; simp [ABCFlow.deck]
    simp only [Flow.map_zero,id_eq,hz,add_zero]
  · simpa only [Flow.map_zero,id_eq] using htrans
  · exact continuousAt_const
  · rfl
  · simpa only [Flow.map_zero,id_eq] using hlevel

end ABCFlow

