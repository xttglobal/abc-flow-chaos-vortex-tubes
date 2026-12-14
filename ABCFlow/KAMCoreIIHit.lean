/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIMiranda

/-! A common unique event gives a continuous two-parameter shooting map.
The refined period interval is attached to the same event used by all faces. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM
open Set PlanarLoop

theorem core_ii_exists_of_unique_events (a b tL tU : ℝ) (hp : 0 < tL)
    (hfamily : ∀ v ∈ cube (Fin 2), ∃! t : ℝ,
      t ∈ Icc a b ∧ coreIIEvent (coverFlow t (coreIIStart v)) = Real.pi*(6-sectionC))
    (hperiod : ∀ v ∈ cube (Fin 2), ∀ t ∈ Icc a b,
      coreIIEvent (coverFlow t (coreIIStart v)) = Real.pi*(6-sectionC) → t ∈ Icc tL tU)
    (hlo : ∀ i, ∀ v ∈ cube (Fin 2), v i = -1 → ∀ t ∈ Icc a b,
      coreIIEvent (coverFlow t (coreIIStart v)) = Real.pi*(6-sectionC) →
      coreIIRows (fun _ => t) v i ≤ 0)
    (hhi : ∀ i, ∀ v ∈ cube (Fin 2), v i = 1 → ∀ t ∈ Icc a b,
      coreIIEvent (coverFlow t (coreIIStart v)) = Real.pi*(6-sectionC) →
      0 ≤ coreIIRows (fun _ => t) v i) :
    ∃ m ∈ recordedFixedBox .ii, ∃ T ∈ Icc tL tU, 0 < T ∧
      scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) := by
  classical
  let τ : cube (Fin 2) → Icc a b := fun v =>
    ⟨(hfamily v v.property).choose, (hfamily v v.property).choose_spec.1.1⟩
  have hhit (v : cube (Fin 2)) :
      coreIIEvent (coverFlow (τ v) (coreIIStart v)) = Real.pi*(6-sectionC) :=
    (hfamily v v.property).choose_spec.1.2
  have hc : Continuous τ := by
    apply continuous_of_unique_compact_root
      (fun p : cube (Fin 2) × Icc a b => coreIIEvent (coverFlow p.2 (coreIIStart p.1)))
      (coreIIEvent.continuous.comp (coverFlow.cont'.comp
        ((continuous_subtype_val.comp continuous_snd).prodMk
          (coreIIStart_continuous.comp (continuous_subtype_val.comp continuous_fst)))))
      (Real.pi*(6-sectionC)) τ hhit
    intro v t ht
    exact Subtype.ext ((hfamily v v.property).choose_spec.2 t ⟨t.property,ht⟩)
  let τ' : Plane → ℝ := fun v => if h : v ∈ cube (Fin 2) then (τ ⟨v,h⟩ : ℝ) else 0
  have hext (v : Plane) (hv : v ∈ cube (Fin 2)) : τ' v = (τ ⟨v,hv⟩ : ℝ) := by
    simp only [τ', dif_pos hv]
  have hc' : ContinuousOn τ' (cube (Fin 2)) := by
    apply continuousOn_iff_continuous_restrict.mpr
    have he : (cube (Fin 2)).restrict τ' = fun v => (τ v : ℝ) := by
      funext v
      exact hext v v.property
    rw [he]
    exact continuous_subtype_val.comp hc
  apply core_ii_exists_of_face_signs τ' hc' hp
  · intro v hv
    rw [hext v hv]
    exact hperiod v hv (τ ⟨v,hv⟩) (τ ⟨v,hv⟩).property (hhit ⟨v,hv⟩)
  · intro v hv
    rw [hext v hv]
    exact hhit ⟨v,hv⟩
  · intro i v hv hface
    have h := hlo i v hv hface (τ ⟨v,hv⟩) (τ ⟨v,hv⟩).property (hhit ⟨v,hv⟩)
    simpa only [coreIIRows, coreIIPrecondition, coreIIResidual, hext v hv] using h
  · intro i v hv hface
    have h := hhi i v hv hface (τ ⟨v,hv⟩) (τ ⟨v,hv⟩).property (hhit ⟨v,hv⟩)
    simpa only [coreIIRows, coreIIPrecondition, coreIIResidual, hext v hv] using h

end ABCFlow.KAM
