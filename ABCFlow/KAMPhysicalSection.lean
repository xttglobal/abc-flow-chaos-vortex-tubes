/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSectionFamilyGeometry
import ABCFlow.KAMCoreIPhysicalOrbit

/-! Literal physical section, same-time endpoint identity and least period
for any retained closing witness with either recorded winding vector. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology

namespace ABCFlow.KAM

def physicalSection (c : Core) (u : Plane) : Torus :=
  project (Real.pi • chart c u)

theorem physicalSection_continuous (c : Core) : Continuous (physicalSection c) := by
  have hj : Continuous (chart c) := continuous_iff_continuousAt.mpr
    (fun u => (chart_analyticAt c u).continuousAt)
  exact project_continuous.comp (hj.const_smul Real.pi)

theorem physical_return_of_event {c : Core} {τ : Plane → ℝ} {P : Plane → Plane} {u : Plane}
    (he : ReturnEquation c τ P u) :
    torusFlow (τ u) (physicalSection c u)=physicalSection c (P u) := by
  have he0 := he.self_of_nhds
  have hp : coverFlow (τ u) (Real.pi • chart c u)=
      Real.pi • chart c (P u)+deck (winding c) := by
    rw [← pi_smul_scaledFlow,← he0,smul_add,pi_smul_scaledDeck]
  simp only [physicalSection,torusFlow_project,hp,project_deck]

theorem least_period_of_retained_closing {c : Core} {m : Plane} {T : ℝ}
    (hT : 0 < T) (hclose : scaledFlow T (chart c m)=chart c m+scaledDeck (winding c)) :
    IsLeast {t : ℝ | 0<t ∧ torusFlow t (physicalSection c m)=physicalSection c m} T := by
  have hp : coverFlow T (Real.pi • chart c m)=Real.pi • chart c m+deck (winding c) := by
    rw [← pi_smul_scaledFlow,hclose,smul_add,pi_smul_scaledDeck]
  have hu : ∃ i : Fin 3, winding c i=1 := by
    cases c with
    | i => exact ⟨0,by simp [winding]⟩
    | ii => exact ⟨2,by simp [winding]⟩
  obtain ⟨i,hi⟩ := hu
  have hn := torus_nonstationary_of_unit_deck hT hp i hi
  exact CoverDrift.least_period_of_unit_deck_coordinate hT hp hn i (by rw [hi]; rfl)

theorem retained_core_no_intermediate_return {c : Core} {m : Plane} {T : ℝ}
    (hT : 0 < T) (hclose : scaledFlow T (chart c m)=chart c m+scaledDeck (winding c))
    {t : ℝ} (ht : t ∈ Ioo 0 T) :
    torusFlow t (physicalSection c m) ≠ physicalSection c m := by
  intro he
  exact (not_le_of_gt ht.2) ((least_period_of_retained_closing hT hclose).2 ⟨ht.1,he⟩)

end ABCFlow.KAM

