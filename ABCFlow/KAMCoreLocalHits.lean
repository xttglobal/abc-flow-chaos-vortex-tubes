/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMLocalHitPullback
import ABCFlow.KAMSectionGermRegularity

/-! Both local endpoint hit implications for the literal stored KAM roof,
using its own closing event and the prescribed physical deck translate. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology

namespace ABCFlow.KAM.AnalyticAreaReturnNeighborhood
variable {c : Core} {m : Plane} {T : ℝ} (N : AnalyticAreaReturnNeighborhood c m T)

include N in
theorem retained_scaled_closing :
    scaledFlow T (chart c m)=chart c m+scaledDeck (winding c) := by
  have he := N.event_at_core.self_of_nhds
  rw [N.time_at_core,N.return_at_core] at he
  exact he.symm

theorem local_endpoint_hit_targets (hm : m ∈ fluxBox c) :
    ∃ V₀ ∈ 𝓝 m, ∃ V₁ ∈ 𝓝 m,
      (∀ᶠ p : Plane × ℝ in 𝓝 (m,(0 : ℝ)),
        torusFlow p.2 (physicalSection c p.1) ∈ physicalSection c '' V₀ → p.2=0) ∧
      (∀ᶠ p : Plane × ℝ in 𝓝 (m,T),
        torusFlow p.2 (physicalSection c p.1) ∈ physicalSection c '' V₁ → p.2=N.time p.1) := by
  let j : Plane → Space := fun v => Real.pi • chart c v
  have hj : ContinuousAt j m := (chart_analyticAt c m).continuousAt.const_smul Real.pi
  have hconstant : ∀ v : Plane, normal c (j v)=normal c (j m) := by
    intro v
    simp only [j,map_smul,normal_chart]
  have hlevel : ∀ᶠ v in 𝓝 m, normal c (j v)=normal c (j m) := Eventually.of_forall hconstant
  have hsource : normal c (field (j m)) ≠ 0 := by
    intro hz
    apply normal_field_ne_zero_on_fluxBox c hm
    simp only [scaledField,map_smul,show normal c (field (Real.pi • chart c m))=0 from hz,smul_zero]
  have hclose : coverFlow T (j m)=j m+deck (winding c) := by
    change coverFlow T (Real.pi • chart c m)=Real.pi • chart c m+deck (winding c)
    rw [← pi_smul_scaledFlow,N.retained_scaled_closing,smul_add,pi_smul_scaledDeck]
  have harrival : normal c (field (coverFlow T (j m))) ≠ 0 := by
    rw [hclose,field_deck]
    exact hsource
  have hendpoint : ∀ᶠ v in 𝓝 m,
      normal c (coverFlow (N.time v) (j v))=normal c (coverFlow T (j m)) := by
    filter_upwards [N.event_at_core] with v hv
    have hp : coverFlow (N.time v) (j v)=j (N.returnMap v)+deck (winding c) := by
      change coverFlow (N.time v) (Real.pi • chart c v)=
        Real.pi • chart c (N.returnMap v)+deck (winding c)
      rw [← pi_smul_scaledFlow,← hv,smul_add,pi_smul_scaledDeck]
    rw [hp,hclose,map_add,map_add,hconstant]
  obtain ⟨V₀,hV₀,hzero⟩ := local_hit_implies_zero (normal c) j m hj hlevel hsource
  obtain ⟨V₁,hV₁,hhit⟩ := local_hit_implies_retained_time (normal c) j m T (winding c) N.time
    hj hlevel hclose harrival N.time_analytic_at_core.continuousAt N.time_at_core hendpoint
  refine ⟨V₀,hV₀,V₁,hV₁,?_,?_⟩
  · simpa only [Function.comp_def,physicalSection,torusFlow_project,j] using hzero
  · simpa only [Function.comp_def,physicalSection,torusFlow_project,j] using hhit

end ABCFlow.KAM.AnalyticAreaReturnNeighborhood

