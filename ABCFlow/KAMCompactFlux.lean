/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCompactFluxTrig
import ABCFlow.KAMSharedFluxContextBounds

/-! Six compact dyadic flux inclusions over the original core-II rectangle.
Exact trig cache equalities are reused; no actual raw return jets are claimed. -/
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
namespace ABCFlow.KAM.CompactFlux
open CompactFluxTrig
def boxes : Fin 6 → RationalInterval := ![
  ⟨(184824289350545103 : ℚ) / 288230376151711744, (739299403479537805 : ℚ) / 1152921504606846976⟩,
  ⟨(-197129773046164977 : ℚ) / 1152921504606846976, (-197127604857770081 : ℚ) / 1152921504606846976⟩,
  ⟨(2105608702785468129 : ℚ) / 1152921504606846976, (1052806798096925811 : ℚ) / 576460752303423488⟩,
  ⟨(-577505455571684883 : ℚ) / 72057594037927936, (-9240080477582225129 : ℚ) / 1152921504606846976⟩,
  ⟨(-4766512229774747931 : ℚ) / 1152921504606846976, (-4766512213009158045 : ℚ) / 1152921504606846976⟩,
  ⟨(-1411508793466086803 : ℚ) / 576460752303423488, (-2823002213836345011 : ℚ) / 1152921504606846976⟩]
theorem included0 : (FluxDensityBounds.boxes 12 .ii 0).Included (boxes 0) := by
  simp only [FluxDensityBounds.boxes, sin0_eq, sin1_eq, sin2_eq,
    cos0_eq, cos1_eq, cos2_eq]
  decide +kernel
theorem included1 : (FluxDensityBounds.boxes 12 .ii 1).Included (boxes 1) := by
  simp only [FluxDensityBounds.boxes, sin0_eq, sin1_eq, sin2_eq,
    cos0_eq, cos1_eq, cos2_eq]
  decide +kernel
theorem included2 : (FluxDensityBounds.boxes 12 .ii 2).Included (boxes 2) := by
  simp only [FluxDensityBounds.boxes, sin0_eq, sin1_eq, sin2_eq,
    cos0_eq, cos1_eq, cos2_eq]
  decide +kernel
theorem included3 : (FluxDensityBounds.boxes 12 .ii 3).Included (boxes 3) := by
  simp only [FluxDensityBounds.boxes, sin0_eq, sin1_eq, sin2_eq,
    cos0_eq, cos1_eq, cos2_eq]
  decide +kernel
theorem included4 : (FluxDensityBounds.boxes 12 .ii 4).Included (boxes 4) := by
  simp only [FluxDensityBounds.boxes, sin0_eq, sin1_eq, sin2_eq,
    cos0_eq, cos1_eq, cos2_eq]
  decide +kernel
theorem included5 : (FluxDensityBounds.boxes 12 .ii 5).Included (boxes 5) := by
  simp only [FluxDensityBounds.boxes, sin0_eq, sin1_eq, sin2_eq,
    cos0_eq, cos1_eq, cos2_eq]
  decide +kernel
theorem included (j : Fin 6) :
    (FluxDensityBounds.boxes 12 .ii j).Included (boxes j) := by
  fin_cases j
  · exact included0
  · exact included1
  · exact included2
  · exact included3
  · exact included4
  · exact included5

theorem values_mem {m : Plane} (hm : m ∈ recordedFixedBox .ii) (j : Fin 6) :
    FluxDensityBounds.values .ii m j ∈ boxes j :=
  SharedNumeratorCore.flux_mem_of_included 12 hm included j
end ABCFlow.KAM.CompactFlux
