/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIMiranda

/-! The normalized parameter family covers every point of the exact recorded
core-ii rectangle, not only a subset of that rectangle. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM
open Set PlanarLoop

theorem intervalParam_preimage (I : RationalInterval) (hI : I.lo < I.hi)
    (x : ℝ) (hx : x ∈ I) : ∃ v ∈ Icc (-1 : ℝ) 1, intervalParam I v = x := by
  have hwidth : (0 : ℝ) < (I.hi : ℝ)-I.lo := sub_pos.mpr (Rat.cast_lt.mpr hI)
  let v := (2*x-(I.lo : ℝ)-I.hi)/((I.hi : ℝ)-I.lo)
  have hl : -1 ≤ v := by
    apply (le_div_iff₀ hwidth).mpr
    linarith [hx.1]
  have hu : v ≤ 1 := by
    apply (div_le_iff₀ hwidth).mpr
    linarith [hx.2]
  refine ⟨v,⟨hl,hu⟩,?_⟩
  dsimp [intervalParam,v]
  field_simp
  ring

theorem coreIIParam_preimage (m : Plane) (hm : m ∈ recordedFixedBox .ii) :
    ∃ v ∈ cube (Fin 2), coreIIParam v = m := by
  obtain ⟨v0,hv0,he0⟩ := intervalParam_preimage (recordedFixedA .ii) (by decide +kernel) (m 0) hm.1
  obtain ⟨v1,hv1,he1⟩ := intervalParam_preimage (recordedFixedB .ii) (by decide +kernel) (m 1) hm.2
  refine ⟨![v0,v1],mem_cube.mpr ?_,?_⟩
  · intro j
    fin_cases j
    · exact hv0
    · exact hv1
  · ext j
    fin_cases j
    · exact he0
    · exact he1

end ABCFlow.KAM
